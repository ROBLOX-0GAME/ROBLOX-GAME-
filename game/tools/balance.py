"""Compara entrenamiento y tiempos de ruta. Entradas de DEV-034 o CSV de ensayos."""
import argparse,csv,math,statistics
from collections import defaultdict
from pathlib import Path

def summary(rows):
    groups=defaultdict(list)
    for row in rows:
        if row['closed']=='1' or row['mixed']=='1': continue
        z,n,t=int(row['zone']),int(row['count']),float(row['seconds'])
        if not (1<=z<=12 and n>0 and math.isfinite(t) and t>0):raise ValueError(row)
        groups[z].append((n,t))
    for zone,values in sorted(groups.items()):
        per=sum(t for _,t in values)/sum(n for n,_ in values)
        print(f'Z{zone:02} n={len(values)} {per:.2f} s/pieza, 30 piezas {per*30/60:.2f} min, mediana por viaje {statistics.median(t for n,t in values):.2f} s')
if __name__=='__main__':
    p=argparse.ArgumentParser()
    p.add_argument('--csv',type=Path,help='zone,count,seconds,closed,mixed (0/1)')
    args=p.parse_args()
    if args.csv:
        with args.csv.open(encoding='utf-8-sig',newline='') as f:summary(csv.DictReader(f))
    else:
        print('Proyección de desplazamiento con tres piezas, sin búsquedas')
        summary(dict(zone=z,count=3,seconds=t,closed='0',mixed='0') for z,t in [(1,6),(6,31),(10,81),(11,104),(12,132)])
    for rate in (.5,.6):
        print(f'Tiempo de 0 a 100 a x1 con tasa {rate}: {math.ceil(100/rate)} s')
