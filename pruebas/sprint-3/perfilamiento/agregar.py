#!/usr/bin/env python3
"""Mediana de las repeticiones de perfilar-hu.sh por dispositivo y versión.

Uso: agregar.py <carpeta csv> <api>...
Escribe apiNN-antes.csv y apiNN-despues.csv (mediana por celda) y apiNN-resumen.json con medianas, mínimos y máximos.
"""
import csv, glob, json, os, statistics, sys

CAMPOS = ["pss_mb", "java_heap_mb", "native_heap_mb", "graficos_mb", "fotogramas", "tirones_pct",
          "p50_ms", "p90_ms", "cpu_ms", "arranque_frio_ms", "arranque_caliente_ms"]


def leer(ruta):
    with open(ruta, newline="") as f:
        return list(csv.DictReader(f))


def mediana(valores):
    v = [float(x) for x in valores if x != ""]
    return statistics.median(v) if v else None


def fmt(x):
    if x is None:
        return ""
    return str(int(x)) if float(x).is_integer() else f"{x:.2f}".rstrip("0").rstrip(".")


def main():
    carpeta, apis = sys.argv[1], sys.argv[2:]
    for api in apis:
        resumen = {}
        for version in ("antes", "despues"):
            reps = [leer(p) for p in sorted(glob.glob(f"{carpeta}/api{api}-{version}-r*.csv"))]
            if not reps:
                continue
            filas = {}
            for rep in reps:
                for fila in rep:
                    filas.setdefault(fila["hu"], []).append(fila)
            salida = []
            resumen[version] = {"repeticiones": len(reps), "filas": {}}
            for hu, lista in filas.items():
                base = dict(lista[0])
                datos = {}
                for campo in CAMPOS:
                    valores = [f[campo] for f in lista if f[campo] != ""]
                    m = mediana(valores)
                    base[campo] = fmt(m)
                    if m is not None:
                        v = [float(x) for x in valores]
                        datos[campo] = {"mediana": m, "min": min(v), "max": max(v), "n": len(v)}
                resumen[version]["filas"][hu] = datos
                salida.append(base)
            destino = f"{carpeta}/api{api}-{version}.csv"
            with open(destino, "w", newline="") as f:
                w = csv.DictWriter(f, fieldnames=list(reps[0][0].keys()), lineterminator="\n")
                w.writeheader()
                w.writerows(salida)
        with open(f"{carpeta}/api{api}-resumen.json", "w") as f:
            json.dump(resumen, f, indent=1)


if __name__ == "__main__":
    main()
