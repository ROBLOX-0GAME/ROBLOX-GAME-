"""UI-010. Ejecutar blender -b -P art/blender/scripts/ui_atlas.py.
Texturas de la bóveda en RGB555, índice 0 transparente, canales sin gestión de color.
"""
import bpy
import base64, math, struct
from pathlib import Path

root = Path(__file__).resolve().parents[3]
dest = root / 'game/src/ReplicatedStorage/Shared'
def source(name):
    img = bpy.data.images.load(str(root/name))
    img.colorspace_settings.name = 'Non-Color'
    w,h = img.size
    a = img.pixels[:]
    def tex(x,y):
        i = (w*(h-1-min(h-1,max(0,int(y*h/520))))+min(w-1,max(0,int(x*w/520))))*4
        r,g,b = (round(c*255) for c in a[i:i+3])
        if a[i+3]<.35 or (name.endswith('.jpeg') and min(r,g,b)>232):
            return 0
        return max(1,((r>>3)<<10)+((g>>3)<<5)+(b>>3))
    return tex

def save(name,items):
    lines=['-- UI-010. Generado con ui_atlas.py a partir de las referencias de la raíz.','return {']
    for key,w,h,pixel in items:
        raw=bytearray()
        for j in range(h):
            for i in range(w):
                raw.extend(struct.pack('<H',pixel((i+.5)/w,(j+.5)/h)))
        lines.append('\t'+key+'={'+str(w)+','+str(h)+',"'+base64.b64encode(raw).decode()+'"},')
    lines.append('}')
    text='\n'.join(lines)+'\n'
    assert len(text.encode()) < 190000
    (dest/(name+'.luau')).write_text(text,encoding='utf8')
def icon(tex,key,x,y,s,size,radius=.13):
    def sample(u,v):
        a=max(0,abs(u-.5)-.5+radius)
        b=max(0,abs(v-.5)-.5+radius)
        if a*a+b*b>radius*radius:return 0
        return tex(x+(u-.5)*s,y+(v-.5)*s)
    return key,size,size,sample
pets=source('art/referencias/MascotasRelojeras.png')
def portrait(key,x,y,span):
    return icon(lambda u,v:pets(u*520/1400,v*520/1220),key,x,y,span,52,.2)
companions=[portrait('Mouse',248,235,330),portrait('Cat',700,235,330),portrait('Fox',1160,235,330),
            portrait('Hawk',245,603,370),portrait('Dragon',700,603,370)]
parts=[icon(source('art/texturas/export/ico_pz_'+name+'.png'),key,260,260,396,48)
       for key,name in [('Case','caja'),('Movement','calibre'),('Dial','esfera'),('Hands','manecillas')]]
dock=source('ui3.jpeg')
hud=source('ui4.jpeg')
save('UIDockArt',companions+[icon(dock,key,[110,260,410][i%3],[179,342][i//3],136,88)
    for i,key in enumerate(['Backpack','Bolt','Gift','Wheel','Robux','Settings'])]+
    [icon(hud,key,x,201,102,54,.24) for key,x in [('Coin',76),('Star',196),('Blueprint',451)]])
cards=source('UI2.jpeg')
save('UICardArt',parts+[icon(cards,key,[71,197,323,449][i%4],[189,330][i//4],119,86)
    for i,key in enumerate(['SupremePet','GoldCapsule','CosmicCapsule','ChronoPhoenix','QuartzTitan','TimeLord','SpeedDial','PartsCrate'])])
wheel=source('ui6.jpeg')
def bezel(u,v):
    x,y=(u-.5)*422,(v-.5)*422
    if not 151<math.hypot(x,y)<206:return 0
    if y < -130 and abs(x)<43:y=-y
    return wheel(259+x,263+y)
def pointer(u,v):
    x=(u-.5)*75
    if abs(x)>min(35,4+56*(1-v)):return 0
    return wheel(259+x,48+112*v)
save('UIWheelArt',[('Bezel',241,241,bezel),('Pointer',54,78,pointer)])
def face(u,v):
    x,y=u-.5,v-.5
    r=math.hypot(x,y)*310
    if r>155:return 0
    if r<50:return wheel(259+x*310,263+y*310)
    # Siete sectores, uno por premio. Evitar los dos sectores ocultos por el puntero.
    n=math.atan2(x,-y)*7/math.tau
    slot=math.floor(n+.5)
    a=([2,3,4,6,7,9,10][slot%7]+n-slot)*math.tau/12
    return wheel(259+r*math.sin(a),263-r*math.cos(a))
save('UIFaceArt',[('WheelDisc',240,240,face)])
