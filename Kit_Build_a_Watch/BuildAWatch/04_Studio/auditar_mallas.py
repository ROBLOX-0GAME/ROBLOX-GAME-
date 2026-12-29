"""En Blender, audita la geometría evaluada de la escena activa, con modificadores.
Uso desde la raíz: blender -b BuildAWatch/04_Studio/Plaza.blend --python-exit-code 1 -P BuildAWatch/04_Studio/auditar_mallas.py -- auditoria.csv
No modifica, exporta, publica ni guarda la escena. Para props de escenario, no para avatares.
"""
import bpy, bmesh, csv, sys
from pathlib import Path
LIMIT=20000
rows=[]
deps=bpy.context.evaluated_depsgraph_get()
for obj in sorted(bpy.context.scene.objects,key=lambda a:a.name):
    if obj.type!="MESH":continue
    ev=obj.evaluated_get(deps)
    m=ev.to_mesh()
    try:
        m.calc_loop_triangles()
        tris=len(m.loop_triangles)
        bm=bmesh.new()
        bm.from_mesh(m)
        edges=sum(not e.is_manifold for e in bm.edges)
        ngons=sum(len(f.verts)>4 for f in bm.faces)
        deg=sum(f.calc_area()<1e-9 for f in bm.faces)
        bm.free()
        state="EXCEDE" if tris>LIMIT else "REVISAR" if not tris or edges or ngons or deg else "OK"
        rows.append([obj.name,tris,LIMIT,edges,ngons,deg,state])
    finally:
        ev.to_mesh_clear()
args=sys.argv[sys.argv.index('--')+1:] if '--' in sys.argv else []
dest=Path(args[0] if args else bpy.path.abspath("//auditoria.csv"))
with dest.open('w',encoding='utf-8-sig',newline='') as f:
    out=csv.writer(f)
    out.writerow(['objeto','triangulos_evaluados','maximo_individual','aristas_no_manifold','caras_mayores_de_4','caras_degeneradas','resultado'])
    out.writerows(rows)
print("Mallas",len(rows),"total de escena",sum(r[1] for r in rows),"máximo individual",max((r[1] for r in rows),default=0))
if not rows or any(r[-1]!="OK" for r in rows):
    raise RuntimeError("Corregir la geometría indicada en "+str(dest))
