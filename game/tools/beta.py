"""Validación previa a una beta privada. No contacta servicios ni publica la place."""
import argparse,json,struct,subprocess,sys
from hashlib import sha256
from pathlib import Path
root=Path(__file__).resolve().parents[2]
art=root/'art'
def check(ok,what):
    if not ok: raise SystemExit('ERROR '+what)
def check_local():
    subprocess.run([sys.executable,str(root/'game/tools/build.py'),'--check'],check=True,stdout=subprocess.DEVNULL)
    assets=json.loads((art/'referencias/RecursosPendientes.json').read_text(encoding='utf8'))
    check(len(assets)==30,'inventario incompleto')
    for entry in assets:
        f=root/entry['archivo']
        check(sha256(f.read_bytes()).hexdigest()==entry['sha256'],str(f))
    watches=json.loads((art/'export/collection/catalog.json').read_text(encoding='utf8'))
    check(len(watches)==18,'colección')
    for name,rows in watches.items():
        check({row[0] for row in rows}=={'Caja','Calibre','Esfera','Manecillas'},name)
        check(all(min(row[5:8])>0 for row in rows),name)
    for key in ('icon','santo','astronomia','tourbillon'):
        raw=(art/f'promo/{key}.png').read_bytes()
        size=(512,512) if key=='icon' else (1920,1080)
        check(struct.unpack('>II',raw[16:24])==size and b'IEND' in raw,key)
    check((art/'promo/BuildAWatch.mp4').read_bytes()[4:8]==b'ftyp','avance')
    audio=json.loads((art/'referencias/AudioQA.json').read_text(encoding='utf8'))
    check(len(audio)==26,'audio')
    print('Integridad local correcta. Audio sin ID en el último informe:',sum(not a['asset'] for a in audio))
if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--evidencias',type=Path,help='JSON con referencias a resultados de la beta, sin datos personales')
    args=parser.parse_args()
    check_local()
    gates=['dos_clientes','reconexion_persistente','primera_cuenta','movil_fisico','mando','progresion_real','revision_equipo']
    evidence=json.loads(args.evidencias.read_text(encoding='utf8')) if args.evidencias else {}
    missing=[k for k in gates if not isinstance(evidence.get(k),str) or not evidence[k].strip()]
    if missing:
        print('Evidencia todavía necesaria para cerrar la beta:',', '.join(missing))
        if args.evidencias:sys.exit(2)
    else:print('Referencias presentes. Requieren revisión humana.')
