"""Blender 5.3: blender -b -P art/blender/scripts/districts.py
Catálogo de fachadas. El eje Z local de Roblox crece hacia el interior.
"""
from pathlib import Path
from math import sin, cos, pi, radians
import json
import bpy as b
from mathutils import Matrix
root = Path(__file__).resolve().parents[3]
b.ops.wm.read_factory_settings(use_empty=True)
scene = b.context.scene
styles = [
    ('Casita de campo','FFDA91','C34932','663937','1C9194','FFDA65','8AE6E5'),
    ('Fábrica de cobre','C56949','384559','292D47','B4492F','FDB43C','FFE09B'),
    ('Villa jardín','FFF2CF','2361AD','1A3857','31B8AF','FCCD67','80DDFF'),
    ('Mansión de lavanda','FFE9D5','64468F','332756','AB6AC4','F7CB71','B1E7FF'),
    ('Mirador esmeralda','FCF2CC','157C6E','123E47','28AF95','FFBF3F','92EACE'),
    ('Club náutico','FFF9E7','244A90','153459','E44545','FFCA66','51D8FF'),
    ('Banco metropolitano','D9F1FF','1C3451','0F1C34','437997','5BEAF0','4AB6DF'),
    ('Bungaló isleño','FFE3AB','CE7631','684336','13A5A7','FAEF83','84FFE9'),
    ('Observatorio de cristal','CAE6FF','663EBA','2B266F','8975F1','7CFFFF','9AFAFF'),
    ('Templo del sol','FFF2B1','DF8214','703921','C34B2B','FFE568','43CED4'),
    ('Pabellón imperial','FFDDD0','173C51','681D30','D6323E','FFD354','FFE39D'),
    ('Santuario de las horas','B7ADFC','393080','18183E','663593','FFD467','63FFF1'),
]
# Mallas compartidas por las doce colecciones.
shapes = {}
for key, op, args in [('b',b.ops.mesh.primitive_cube_add,dict(size=1)),
                      ('s',b.ops.mesh.primitive_ico_sphere_add,dict(radius=.5,subdivisions=2)),
                      ('c',b.ops.mesh.primitive_cylinder_add,dict(radius=.5,depth=1,vertices=48))]:
    op(**args)
    ob=b.context.object
    shapes[key]=ob.data
    b.data.objects.remove(ob,do_unlink=True)
materials={}
catalog=[]
def part(color,x,y,z,w,h,d,a=0,k='b',axis='Z'):
    assert min(w,h,d)>0
    rows.append([color,x,y,z,w,h,d,a,k,axis])
    mat=palette[color]
    if mat not in materials:
        m=b.data.materials.new(mat)
        rgb=tuple((v/255)**2.2 for v in bytes.fromhex(mat))
        m.diffuse_color=(*rgb,1)
        m.node_tree.nodes.get('Principled BSDF').inputs['Base Color'].default_value=(*rgb,1)
        materials[mat]=m
    key=(k,mat)
    if key not in shapes:
        shapes[key]=shapes[k].copy()
        shapes[key].materials.append(materials[mat])
    o=b.data.objects.new(k,shapes[key])
    group.objects.link(o)
    o.matrix_world=(Matrix.Translation((x+dx,-z+dy,y)) @ Matrix.Rotation(pi/2,4,'X')
                    @ Matrix.Rotation(radians(a),4,axis) @ Matrix.Diagonal((w,h,d,1)))

def clock(x,y,z,r):
    for i,(c,f) in enumerate([(2,1),(4,.91),(6,.8)]):
        part(c,x,y,z-i*.13,2*r*f,2*r*f,.24,0,'c')
    for i in range(12):
        a=i*pi/6
        part(2,x+.65*r*sin(a),y+.65*r*cos(a),z-.44,.08*r,.19*r,.12,-30*i)
    for ang,ln in [(-58,.57),(54,.44)]:
        q=radians(ang)
        part(2,x-sin(q)*r*ln/2,y+cos(q)*r*ln/2,z-.57,.11*r,ln*r,.16,ang)
    part(3,x,y,z-.69,.23*r,.23*r,.14,0,'c')

def eaves(y,w,levels):
    for i in range(levels):
        part(1,0,y+1.02*i,0,w-3*i,1.12,29-i*3)
        part(4,0,y+1.02*i-.46,0,w-3*i+.1,.14,29.2-i*3)

def build(n):
    # Estructura visual hueca sobre la planta de 26 x 24 de HouseService.
    part(7,0,.43,0,24,.4,26)
    part(0,0,6,13,24.9,12,1)
    part(0,0,10.5,-13,8,3,1)
    part(2,0,12.44,0,26,1,28)
    part(4,0,11.98,0,26.25,.2,28.2)
    for s in (-1,1):
        part(0,s*12,6,0,1,12,26)
        part(0,s*8,6,-13,8,12,1)
        for x in (4.35,11.9):
            part(2,s*x,6,-13.55,.66,12,1.1)
            for y in (1,9.25):
                part(4,s*x,y,-13.6,.7,.44,1.22)
        # Marcos de ventanas, persianas y antepechos.
        x=s*8.1
        part(2,x,5.95,-13.62,5.46,5.47,.36)
        part(5,x,5.95,-13.86,4.9,4.86,.16)
        part(6,x,5.95,-13.99,.19,4.95,.12)
        part(6,x,6.75,-14.02,4.98,.2,.14)
        part(3,x,3.18,-14.12,5.93,.52,1.25)
        part(2,x,1.15,-13.7,6.94,1,.36)
        for lateral in (-1,1):
            part(2,s*12.6,6,lateral*6,.24,5,6.2)
            part(5,s*12.78,6,lateral*6,.16,4.42,5.6)
            part(2,s*12.9,6,lateral*6,.18,4.58,.24)
        # Tapiz interior y molduras, sin nuevos objetos en el volumen de paso.
        part(2,s*11.4,1.1,0,.16,.94,25)
        part(3,s*7,5.8,12.42,4,7,.22)
        part(4,s*7,5.8,12.25,2,2,.28,45)
        part(4,s*3.63,.68,-4,.2,.055,17)
        part(2,s*4.55,7.8,-14.42,.9,1.94,.86)
        part(8,s*4.55,7.8,-14.9,.65,1.4,.33)
        # Acceso desde el borde del camino.
        if s==1:
            for i in range(7):
                part(9 if i%2 else 6,0,.257,-15.2-3.54*i,7.85,.09,3.46)
        part(3,s*4.13,.26,-25.65,.32,.12,24.6)
        if n in (1,3,4,5,8,11):
            for i in (-1,0,1):
                part(10,x+i*1.5,3.76,-14.42,1.93,1.25,1.36,0,'s')
                part(4 if i else 11,x+i*1.5,4.22,-14.73,.73,.69,.66,0,'s')
        if n in (1,3,6,8):
            for i in range(-2,3):
                part(3 if i%2==0 else 6,x+i*1.12,8.98,-14.5,1.13,.37,2.7,-24,'b','X')
        if n in (4,5,10,11,12):
            part(3,s*5.48,6,-16,1.05,11,1.05)
            for y in (1.2,10.85):
                part(4,s*5.48,y,-16,1.67,.7,1.67)
            part(1,s*5.48,11.6,-15.3,2,1,3.7)
    part(3,0,.667,-4,7,.055,17)
    front = -16.65 if n in (4,5,10,11,12) else -13.95
    part(2,0,10.44,front,9.44,2.48,.46)
    part(4,0,11.73,front-.22,9.72,.16,.21)
    part(4,0,9.18,front-.22,9.72,.14,.19)
    for s in (-1,1):
        part(4,4.52*s,10.45,front-.26,.34,.34,.12,45)
        part(2,10.78*s,11.53,0,.4,.99,25)
        for z in (-5,5):
            part(2,11.38*s,6,z,.22,5.35,5)
            part(5,11.21*s,6,z,.18,4.8,4.5)
            part(6,11.06*s,6,z,.14,.19,4.6)
            part(6,11.04*s,6,z,.14,4.81,.16)
    part(4,0,11.48,0,3.45,.42,3.45,45)
    part(8,0,11.12,0,2.75,.45,2.75,45)
    part(2,0,6.85,12.34,6,7,.33)
    clock(0,6.99,11.99,2.63)
    if n in (1,3,8):
        slope={1:24,3:31,8:17}[n]
        for s in (-1,1):
            for z,d,c in [(0,29,1),(-14.72,.48,6)]:
                part(c,s*6.64,13+6.6*sin(radians(slope))/cos(radians(slope)),z,
                     13.6/cos(radians(slope)),.84,d,-s*slope)
        for i in range(int(12.3*sin(radians(slope))/cos(radians(slope)))):
            part(0,0,13.16+i,0,max(1,24-i*2*cos(radians(slope))/sin(radians(slope))),1.06,26.7)
        if n!=8:
            part(2,-8,16,6,2.5,7,3)
            part(3,-8,19.54,6,3.14,.7,3.62)
        if n==3:
            clock(0,15.4,-13.8,2.25)
        if n==8:
            for s in (-1,1):
                part(3,s*11,6,-17,.62,11.8,.65)
            part(1,0,12,-16.3,26,.76,6,-12,'b','X')
    elif n==2:
        for x in (-8,0,8):
            part(2,x,14,0,7.84,3,25)
            part(5,x,14,-12.6,7,2,.2)
            part(1,x,15.65,0,8.22,.68,27,12)
        for x in (5,9):
            part(3,x,19,5,2.6,13,2.6)
            for y in (20,23,25.4):
                part(4,x,y,5,2.86,.71,2.86)
    elif n==4:
        eaves(13,28,4)
        for s in (-1,1):
            part(0,s*8,15,-10,5,5,6)
            part(5,s*8,15,-13.15,3.6,3.6,.3)
            part(1,s*8,17.8,-10,6,.78,7)
        clock(0,14.55,-14.7,2.55)
    elif n in (5,7):
        for j in range(2 if n==5 else 4):
            w=22-3*j
            part(2,0,14.5+4*j,0,w,3.4,22-2*j)
            for i in range(-2,3):
                part(5,i*w/5,14.5+4*j,-11.2+j,w/5-.38,2.72,.4)
            part(4 if n==7 else 6,0,16.36+4*j,0,w+2,.54,24-2*j)
        if n==7:
            part(2,0,31,0,1,8,1)
            part(4,0,35.2,0,1.6,1.6,1.6,0,'s')
    elif n==6:
        part(6,0,14.4,0,22,3.65,19)
        part(1,0,16.5,0,24,.62,20)
        for x in range(-8,9,4):
            part(2,x,14.5,-9.6,2.6,2.6,.28,0,'c')
            part(5,x,14.5,-9.85,2.03,2.03,.3,0,'c')
        part(2,0,20,0,.28,9,.28)
        part(3,2,23,0,4,2,.2)
    elif n==9:
        for i in range(-2,3):
            h=12-abs(i)*3
            part(1,i*4,13+h/2,0,3.7,h,16)
            part(5,i*4,13+h/2,-8.25,2.94,h-.42,.4)
            part(4,i*4,13+h,-1,2.62,2.62,14,45)
    elif n==10:
        eaves(13,28,8)
        part(4,0,23,0,4,4,4,45)
        part(4,0,15,-14.9,5,5,.46,0,'c')
    elif n==11:
        for j in range(3):
            w=29-7*j
            y=13+4*j
            part(1,0,y,0,w,1,w)
            part(4,0,y-.61,0,w+.15,.24,w+.15)
            for s in (-1,1):
                part(1,s*w/2,y+.7,0,3,.7,w,30*s)
            part(3,0,y+1.85,0,w-9,3,w-9)
        part(4,0,26,0,1,5,1)
    else:
        for x in (-9,0,9):
            h=9 if x else 15
            part(2,x,13+h/2,0,7,h,14)
            for dx in (-2,2):
                part(5,x+dx,13+h/2,-7.25,.5,h,.35)
            for j in range(4):
                part(1,x,13+h+j,0,8-j*1.8,1.1,15-3*j)
            part(4,x,18+h,0,1.7,1.7,1.7,45)
        clock(0,20.55,-9,5.68)

for n,(name,*colors) in enumerate(styles,1):
    dx,dy=((n-1)%4)*52,((n-1)//4)*80
    group=b.data.collections.new(f'{n:02} {name}')
    scene.collection.children.link(group)
    palette=colors+['FFF3DB','AB7356','FFF3A4','DAB997','399760','FD7762']
    rows=[]
    build(n)
    catalog.append([palette,rows])
scene.world=b.data.worlds.new('Día')
scene.world.color=(.48,.65,.87)
b.ops.object.light_add(type='SUN',rotation=(.6,-.3,.2))
b.context.object.data.energy=3
b.context.preferences.filepaths.save_version=0
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/fuentes/CasasZonas.blend'),compress=True)
out=root/'game/src/StarterPlayer/StarterPlayerScripts/Client/DistrictsGeometry.luau'
out.write_text('-- Generado por art/blender/scripts/districts.py\nreturn [=[' +
    json.dumps(catalog,separators=(',',':'))+']=]\n',encoding='utf8')
print(len(catalog),out.stat().st_size, [len(row[1]) for row in catalog])
