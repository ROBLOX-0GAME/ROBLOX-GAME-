"""DEV-036. Exporta los tres renders de calibre al formato de UIAssets."""
import base64
from pathlib import Path
import struct
import bpy

root = Path(__file__).resolve().parents[3]
lines = ["-- Generado con caliber_icons.py", "return {"]
for source, key in [('automatico', 'Automatic'), ('cuarzo', 'Quartz'), ('mecanico', 'Mechanical')]:
    path = root / 'art/texturas/export' / ('ico_calibre_' + source + '.png')
    img = bpy.data.images.load(str(path))
    img.colorspace_settings.name = 'Non-Color'
    img.scale(128, 128)
    pixels = img.pixels[:]
    raw = bytearray()
    for y in reversed(range(16, 112)):
        for x in range(16, 112):
            i = 4 * (128*y + x)
            r,g,b,a = [max(0,min(255,round(v*255))) for v in pixels[i:i+4]]
            v = ((r>>3)<<10)+((g>>3)<<5)+(b>>3)
            raw.extend(struct.pack('<H', max(1,v) if a>125 else 0))
    lines.append('\t'+key+'={96,96,"'+base64.b64encode(raw).decode()+'"},')
lines.append('}')
(root/'game/src/ReplicatedStorage/Shared/UICaliberArt.luau').write_text('\n'.join(lines)+'\n',encoding='utf8')
