import android.app.UiAutomation;
import android.graphics.Rect;
import android.os.HandlerThread;
import android.os.Looper;
import android.view.accessibility.AccessibilityNodeInfo;
import java.lang.reflect.Constructor;
import java.util.ArrayList;
import java.util.List;

/**
 * Ayudante de pruebas (NO forma parte de la app). Corre como shell con app_process y usa UiAutomation
 * (sin suprimir TalkBack) para poner el foco de accesibilidad en nodos concretos: TalkBack reacciona al
 * evento de foco y habla como si el usuario hubiera navegado. Uso: Ax list | next | prev | focus N | at X Y | click | scroll | focused
 */
public class Ax {
    static UiAutomation ua;

    public static void main(String[] a) throws Exception {
        Looper.prepareMainLooper();
        HandlerThread ht = new HandlerThread("ax");
        ht.start();
        Class<?> ic = Class.forName("android.app.IUiAutomationConnection");
        Object conn = Class.forName("android.app.UiAutomationConnection").getDeclaredConstructor().newInstance();
        Constructor<UiAutomation> k = UiAutomation.class.getDeclaredConstructor(Looper.class, ic);
        ua = k.newInstance(ht.getLooper(), conn);
        UiAutomation.class.getMethod("connect", int.class).invoke(ua, 1);
        try {
            run(a);
        } finally {
            ua.getClass().getMethod("disconnect").invoke(ua);
            System.exit(0);
        }
    }

    static AccessibilityNodeInfo root() throws Exception {
        for (int i = 0; i < 20; i++) {
            AccessibilityNodeInfo r = ua.getRootInActiveWindow();
            if (r != null) return r;
            Thread.sleep(200);
        }
        throw new RuntimeException("sin ventana activa");
    }

    static boolean isTarget(AccessibilityNodeInfo n) {
        if (!n.isVisibleToUser()) return false;
        if (!n.getActionList().contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_ACCESSIBILITY_FOCUS)
                && !n.getActionList().contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_CLEAR_ACCESSIBILITY_FOCUS)) {
            // sin acción de foco accesible: no es alcanzable por TalkBack
        }
        return n.isScreenReaderFocusable();
    }

    static void collect(AccessibilityNodeInfo n, List<AccessibilityNodeInfo> out, boolean all) {
        if (n == null) return;
        if (all || isTarget(n)) out.add(n);
        for (int i = 0; i < n.getChildCount(); i++) collect(n.getChild(i), out, all);
    }

    static String lbl(AccessibilityNodeInfo n) {
        Rect b = new Rect();
        n.getBoundsInScreen(b);
        return String.format("%s | text=%s | desc=%s | clickable=%b | b=[%d,%d][%d,%d]",
                n.getClassName(), n.getText(), n.getContentDescription(), n.isClickable(), b.left, b.top, b.right, b.bottom);
    }

    static boolean same(AccessibilityNodeInfo x, AccessibilityNodeInfo y) {
        Rect b1 = new Rect(), b2 = new Rect();
        x.getBoundsInScreen(b1);
        y.getBoundsInScreen(b2);
        return b1.equals(b2) && String.valueOf(x.getClassName()).equals(String.valueOf(y.getClassName()))
                && String.valueOf(x.getText()).equals(String.valueOf(y.getText()))
                && String.valueOf(x.getContentDescription()).equals(String.valueOf(y.getContentDescription()));
    }

    static List<AccessibilityNodeInfo> targets() throws Exception {
        List<AccessibilityNodeInfo> l = new ArrayList<>();
        collect(root(), l, false);
        final Rect r1 = new Rect(), r2 = new Rect();
        l.sort((x, y) -> {
            x.getBoundsInScreen(r1);
            y.getBoundsInScreen(r2);
            if (r1.top != r2.top) return Integer.compare(r1.top, r2.top);
            return Integer.compare(r1.left, r2.left);
        });
        return l;
    }

    static int focusedIndex(List<AccessibilityNodeInfo> l) throws Exception {
        AccessibilityNodeInfo f = root().findFocus(AccessibilityNodeInfo.FOCUS_ACCESSIBILITY);
        if (f == null) return -1;
        for (int i = 0; i < l.size(); i++) if (same(l.get(i), f)) return i;
        return -2;
    }

    static boolean focus(AccessibilityNodeInfo n) {
        boolean ok = n.performAction(AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS);
        System.out.println("FOCUS " + ok + " :: " + lbl(n));
        return ok;
    }

    static boolean scroll() throws Exception {
        List<AccessibilityNodeInfo> all = new ArrayList<>();
        collect(root(), all, true);
        for (AccessibilityNodeInfo n : all) {
            if (n.isScrollable() && n.isVisibleToUser() && n.getActionList().contains(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD)) {
                boolean ok = n.performAction(AccessibilityNodeInfo.ACTION_SCROLL_FORWARD);
                if (ok) { Thread.sleep(800); return true; }
            }
        }
        return false;
    }

    static void run(String[] a) throws Exception {
        String c = a.length > 0 ? a[0] : "list";
        switch (c) {
            case "list": {
                List<AccessibilityNodeInfo> l = targets();
                for (int i = 0; i < l.size(); i++) System.out.println(i + " :: " + lbl(l.get(i)));
                System.out.println("TOTAL " + l.size());
                break;
            }
            case "all": {
                List<AccessibilityNodeInfo> l = new ArrayList<>();
                collect(root(), l, true);
                for (AccessibilityNodeInfo n : l)
                    System.out.println((n.isScreenReaderFocusable() ? "SRF " : "    ") + (n.isVisibleToUser() ? "VIS " : "    ") + lbl(n));
                break;
            }
            case "focused": {
                AccessibilityNodeInfo f = root().findFocus(AccessibilityNodeInfo.FOCUS_ACCESSIBILITY);
                System.out.println(f == null ? "NONE" : lbl(f));
                break;
            }
            case "next":
            case "prev": {
                List<AccessibilityNodeInfo> l = targets();
                int i = focusedIndex(l);
                int j = c.equals("next") ? i + 1 : i - 1;
                if (i == -1) j = c.equals("next") ? 0 : l.size() - 1;
                if (j >= l.size() && c.equals("next")) {
                    if (scroll()) {
                        l = targets();
                        i = focusedIndex(l);
                        j = i + 1;
                    }
                }
                if (j < 0 || j >= l.size()) { System.out.println("END"); break; }
                focus(l.get(j));
                break;
            }
            case "focus": {
                List<AccessibilityNodeInfo> l = targets();
                int j = Integer.parseInt(a[1]);
                if (j >= l.size()) System.out.println("END"); else focus(l.get(j));
                break;
            }
            case "at": {
                int x = Integer.parseInt(a[1]), y = Integer.parseInt(a[2]);
                AccessibilityNodeInfo best = null;
                Rect b = new Rect();
                for (AccessibilityNodeInfo n : targets()) {
                    n.getBoundsInScreen(b);
                    if (b.contains(x, y)) {
                        Rect bb = new Rect();
                        if (best != null) best.getBoundsInScreen(bb);
                        if (best == null || (long) b.width() * b.height() <= (long) bb.width() * bb.height()) best = n;
                    }
                }
                if (best == null) System.out.println("NONE at " + x + "," + y); else focus(best);
                break;
            }
            case "clearfocus": {
                AccessibilityNodeInfo f = root().findFocus(AccessibilityNodeInfo.FOCUS_ACCESSIBILITY);
                System.out.println(f == null ? "NONE" : "CLEAR " + f.performAction(AccessibilityNodeInfo.ACTION_CLEAR_ACCESSIBILITY_FOCUS));
                break;
            }
            case "scroll":
                System.out.println("SCROLL " + scroll());
                break;
            case "click": {
                AccessibilityNodeInfo f = root().findFocus(AccessibilityNodeInfo.FOCUS_ACCESSIBILITY);
                if (f == null) { System.out.println("NONE"); break; }
                System.out.println("CLICK " + f.performAction(AccessibilityNodeInfo.ACTION_CLICK) + " :: " + lbl(f));
                break;
            }
            default:
                System.out.println("comando desconocido");
        }
    }
}
