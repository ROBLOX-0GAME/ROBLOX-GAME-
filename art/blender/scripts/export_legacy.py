"""Exporta ART-021 a primitivas nativas. Ejecutar con Blender -b -P desde la raíz."""
import bpy
import json
import math
from pathlib import Path
from mathutils import Matrix, Vector

ROOT = Path(__file__).resolve().parents[3]
bpy.ops.wm.open_mainfile(filepath=str(ROOT / "art/blender/fuentes/PlazaLegado.blend"))
scene = bpy.context.scene
scene.frame_set(76)
basis = Matrix.Rotation(-math.pi / 2, 4, "X")
groups = {}
parts = []
palette = []


def pose(matrix):
    p, q, _ = matrix.decompose()
    return [round(x, 5) for x in (*p, q.x, q.y, q.z, q.w)]


def group(obj):
    while obj:
        if obj.animation_data and obj.animation_data.action:
            return obj
        obj = obj.parent


def color(material):
    rgb = [round(255 * c ** (1 / 2.2)) for c in material.diffuse_color[:3]]
    if rgb not in palette:
        palette.append(rgb)
    return palette.index(rgb) + 1


def add(kind, index, size, matrix, parent):
    parts.append([parent, kind, index, *[round(x, 4) for x in size], *pose(matrix)])


for o in scene.objects:
    if o.type not in ("MESH", "FONT"):
        continue
    root = group(o)
    parent = 0
    if root:
        parent = groups.setdefault(root, len(groups) + 1)
    matrix = basis @ o.matrix_world
    if root:
        matrix = (basis @ root.matrix_world).normalized().inverted() @ matrix
    size = o.dimensions.copy()
    matrix.normalize()
    index = color(o.active_material)
    if o.type == "FONT":
        # El cartel se compone con letras de bloques en LegacyScene.
        continue
    count = len(o.data.vertices)
    if count == 720:
        radius = (size.x - size.z) / 2
        steps = 48 if radius > 2 else 24
        for i in range(steps):
            angle = i * 2 * math.pi / steps
            seg = matrix @ Matrix.Rotation(angle, 4, "Z") @ Matrix.Translation((radius, 0, 0))
            add("B", index, (size.z, 2.04 * radius * math.tan(math.pi / steps), size.z), seg, parent)
    elif count == 162:
        add("S", index, size, matrix, parent)
    elif count == 8 and o.data.name.startswith("Cube"):
        add("B", index, size, matrix, parent)
    elif o.data.name.startswith("Cone"):
        # Tejados y pinos escalonados para mantener la silueta sin MeshIds.
        for i in range(6):
            h = size.z / 6
            seg = matrix @ Matrix.Translation((0, 0, (i - 2.5) * h))
            k = 1 - i * .145
            if count == 8:
                add("B", index, (size.x*k*.72, size.y*k*.72, h), seg @ Matrix.Rotation(math.pi/4, 4, "Z"), parent)
            else:
                add("C", index, (h, size.y*k, size.x*k), seg @ Matrix.Rotation(math.pi/2, 4, "Y"), parent)
    else:
        add("C", index, (size.z, size.y, size.x), matrix @ Matrix.Rotation(math.pi/2, 4, "Y"), parent)

tracks = []
for obj in [scene.camera, *groups]:
    frames = []
    for fr in sorted(set(range(1, 149, 3)) | {30, 38, 43, 45, 48, 67, 71, 90, 99, 115, 148}):
        scene.frame_set(fr)
        value = pose(basis @ obj.matrix_world)
        if len(frames) >= 2 and frames[-1][1:] == frames[-2][1:] == value:
            frames.pop()
        frames.append([fr, *value])
    tracks.append([obj.name, frames])

data = dict(parts=parts, palette=palette, tracks=tracks, fps=scene.render.fps, last=scene.frame_end)
target = ROOT / "game/src/StarterPlayer/StarterPlayerScripts/Client/LegacyGeometry.luau"
target.write_text("-- Generado por art/blender/scripts/export_legacy.py\nreturn [=[" +
                  json.dumps(data, separators=(",", ":"), ensure_ascii=False) + "]=]\n", encoding="utf8")
print(len(parts), len(tracks), target.stat().st_size, [o.name for o in groups])
