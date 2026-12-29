"""Render de producto con geometría de la colección. Blender 5.3."""
import bpy as b, math as m, sys
from pathlib import Path
root=Path(__file__).resolve().parents[3]
out=root/'art/promo'
out.mkdir(exist_ok=True)
b.ops.wm.open_mainfile(filepath=str(root/'art/blender/Collection.blend'))
s=b.context.scene
for mat in b.data.materials:
    if not mat.users:continue
    mat.use_nodes=True
    shader=mat.node_tree.nodes.get('Principled BSDF')
    for field,value in [('Base Color',mat.diffuse_color),('Metallic',mat.metallic),('Roughness',mat.roughness)]:
        shader.inputs[field].default_value=value
b.context.preferences.filepaths.save_version=0
b.ops.wm.save_as_mainfile(filepath=str(root/'art/blender/Collection.blend'),compress=True)
s.render.engine='CYCLES'
s.cycles.samples=5
s.cycles.max_bounces=3
s.cycles.use_denoising=True
s.render.resolution_percentage=100
s.world=b.data.worlds.new('Midnight')
s.world.color=(.08,.11,.22)
s.view_settings.view_transform='AgX'
s.view_settings.look='AgX - Medium High Contrast'
b.ops.object.camera_add(location=(0,0,15))
cam=s.camera=b.context.object
cam.data.type='ORTHO'
def shade(obj,c,glow=0):
    mat=b.data.materials.new('Tono')
    mat.use_nodes=True
    n=mat.node_tree.nodes.get('Principled BSDF')
    n.inputs['Base Color'].default_value=(*c,1)
    n.inputs['Emission Color'].default_value=(*c,1)
    n.inputs['Emission Strength'].default_value=glow
    obj.data.materials.append(mat)
    return obj
for loc,power,col in [((-3,4,6),780,(1,.82,.6)),((5,1,4),610,(.44,.81,1)),((2,-5,3),270,(1,.32,.16))]:
    b.ops.object.light_add(type='AREA',location=loc)
    ob=b.context.object
    ob.data.energy=power
    ob.data.color=col
    ob.data.shape='DISK'
    ob.data.size=4
    ob.rotation_euler=(-ob.location).to_track_quat('-Z','Y').to_euler()
b.ops.mesh.primitive_plane_add(size=30,location=(0,0,-1.6))
shade(b.context.object,(.005,.011,.045))
font=b.data.fonts.load('C:/Windows/Fonts/seguibl.ttf')
objects=[o for o in s.objects if o.type=='EMPTY']
def title(text,x,y,w,color):
    b.ops.object.text_add(location=(x,y,1))
    ob=shade(b.context.object,color,.6)
    ob.data.body=text
    ob.data.font=font
    ob.data.align_y='CENTER'
    ob.data.extrude=.008
    b.context.view_layer.update()
    ob.scale*=w/ob.dimensions.x
    return ob
def render(key,side,headline,sub,icon=False):
    for o in objects:o.location.x=40
    hero=b.data.objects[key]
    hero.location=(0 if icon else 2.12,0,0)
    hero.rotation_euler=(.18,-.28,-.39)
    if side:
        other=b.data.objects[side]
        other.location=(3.94,.55,-.76)
        other.rotation_euler=(.13,.26,.15)
        other.scale=(.73,)*3
    created=[]
    for r in [2.06,2.15,2.65,3.55,3.6]:
        b.ops.mesh.primitive_torus_add(major_radius=r,minor_radius=.012 if r!=2.06 else .035,major_segments=100,minor_segments=6,location=(hero.location.x,0,-1.35))
        created.append(shade(b.context.object,(.025,.32,.54) if r!=2.06 else (.9,.36,.045),.5))
    if not icon:
        created.extend([title('B U I L D   A   W A T C H !',-4.24,1.42,2.54,(.06,.85,.96)),
            title(headline,-4.28,.48,4.14,(1,.8,.46)),title(sub,-4.28,-.58,3.93,(.86,.95,1)),
            title('12 ZONAS     /     18 RELOJES',-4.22,-1.65,2.84,(.21,.84,.98))])
    cam.data.ortho_scale=4.57 if icon else 9.6
    s.render.resolution_x=512 if icon else 1920
    s.render.resolution_y=512 if icon else 1080
    s.render.filepath=str(out/(('icon' if icon else key)+'.png'))
    b.ops.render.render(write_still=True)
    for o in created:o.hide_render=True
render('astronomia',None,'','',True)
render('astronomia','roblereal','BUSCA','LAS PIEZAS')
render('santo','daytona','ARMA','TU RELOJ')
render('tourbillon','bigbang','EXHIBE','TU COLECCIÓN')
