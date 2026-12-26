"""Inventario de arte local. No sube archivos ni comprueba permisos de cuentas."""
from pathlib import Path
import json
import re
import struct
from hashlib import sha256

root = Path(__file__).resolve().parents[2]
assets = root/'art'
config = (root/'game/src/ReplicatedStorage/Shared/Config.luau').read_text(encoding='utf8')
icons = sorted((assets/'texturas/export').glob('ico_pz_*.png'))
icons += sorted((assets/'texturas/export').glob('ico_calibre_*.png'))
fx = sorted((assets/'texturas/export').glob('vfx_*.png'))
sounds = sorted((assets/'audio/export').glob('sfx_armar_*.ogg'))
sounds += [assets/'audio/export'/f'sfx_{key}.ogg' for key in ('encajar','reloj_perfecto')]
music = [assets/'audio/export'/f'mus_{key}.ogg' for key in ('base','persecucion')]
if [len(group) for group in (icons,fx,sounds,music)] != [7,7,14,2]:
    raise ValueError('Revisar cantidades de archivos')
report=[]
for path in icons+fx+sounds+music:
    raw=path.read_bytes()
    item={'archivo':path.relative_to(root).as_posix(),'bytes':len(raw),'sha256':sha256(raw).hexdigest()}
    if path.suffix=='.png':
        if not raw.startswith(b'\x89PNG\r\n\x1a\n') or b'IEND' not in raw:
            raise ValueError(path)
        w,h=struct.unpack('>II',raw[16:24])
        item['tamano']=[w,h]
        frames=re.search(r'_(\d+)x(\d+)$',path.stem)
        if frames and (w%int(frames[1]) or h%int(frames[2])):
            raise ValueError(path)
    else:
        if not raw.startswith(b'OggS') or b'vorbis' not in raw[:160]:
            raise ValueError(path)
        item['frecuencia']=int.from_bytes(raw[raw.index(b'vorbis')+11:raw.index(b'vorbis')+15],'little')
    keys={path.stem,path.stem.removeprefix('sfx_').removeprefix('ico_')}
    item['id_en_config']=any(re.search(r'\b'+key+r'\s*=\s*[1-9]\d{5,}',config) for key in keys)
    report.append(item)
out=assets/'referencias/RecursosPendientes.json'
out.write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
print(len(report),'archivos comprobados.',sum(x['id_en_config'] for x in report),'IDs en Config.')
