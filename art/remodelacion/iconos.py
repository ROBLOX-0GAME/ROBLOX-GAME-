"""Convertir iconos aportados a RGB555 con transparencia para UIAssets."""
from pathlib import Path
from PIL import Image
import base64,struct
root=Path(__file__).resolve().parents[2]
icons=root/'Kit_Build_a_Watch/BuildAWatch/03_Recursos/PNG'
client=root/'game/src/StarterPlayer/StarterPlayerScripts/Client'
keys='Settings Lock PartsCrate Home Nursery Chrono Bolt Gem Map Upgrade Menu Blueprint Backpack Coin Star Robux Gift Clock Wheel Exit Shop Tiko SpeedDial Sell'.split()
files='ajustes candado carga casa criadero crono energia gema mapa mejoras menu mision mochila moneda nivel pases premios reloj ruleta salir tienda tiko velocidad vender'.split()
lines=['-- ART-036. Fuente en el kit del equipo.','return {']
for key,name in zip(keys,files):
    im=Image.open(icons/(name+'.png')).convert('RGBA').resize((48,48),Image.Resampling.LANCZOS)
    raw=bytearray()
    for r,g,b,a in im.getdata():
        raw.extend(struct.pack('<H',max(1,((r>>3)<<10)+((g>>3)<<5)+(b>>3)) if a>=100 else 0))
    lines.append('\t'+key+'={48,48,"'+base64.b64encode(raw).decode()+'"},')
(client/'InterfazArt.luau').write_text('\n'.join(lines+['}'])+'\n',encoding='utf8')
