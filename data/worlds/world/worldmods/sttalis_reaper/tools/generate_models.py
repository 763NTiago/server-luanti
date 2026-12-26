import bpy
import math
import os

OUT = "/var/www/luanti/data/worlds/world/worldmods/sttalis_reaper"
os.makedirs(OUT + "/models", exist_ok=True)
os.makedirs(OUT + "/previews", exist_ok=True)

bpy.ops.wm.read_factory_settings(use_empty=True)

def mat(name, color, metallic=0.0, emission=None):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    bsdf = m.node_tree.nodes.get("Principled BSDF")
    bsdf.inputs["Base Color"].default_value = (*color, 1)
    bsdf.inputs["Metallic"].default_value = metallic
    bsdf.inputs["Roughness"].default_value = 0.72
    if emission:
        bsdf.inputs["Emission Color"].default_value = (*emission, 1)
        bsdf.inputs["Emission Strength"].default_value = 3.0
    return m

M_VOID = mat("VoidBlack", (0.012, 0.012, 0.020))
M_CLOTH = mat("DarkCloth", (0.025, 0.025, 0.035))
M_IRON = mat("BlackIron", (0.12, 0.12, 0.14), 0.35)
M_BONE = mat("AncientBone", (0.68, 0.64, 0.54))
M_BONE_HI = mat("BoneHighlight", (0.87, 0.84, 0.74))
M_BLOOD = mat("BloodRed", (0.42, 0.050, 0.075), 0.15)
M_SPIRIT = mat("SpiritBlue", (0.08, 0.38, 0.48), 0.1, (0.20, 0.72, 1.0))
M_EYE = mat("SpectralEye", (0.75, 0.93, 1.0), 0.1, (0.75, 0.93, 1.0))

def cube(name, loc, scale, material, bevel=0.02):
    bpy.ops.mesh.primitive_cube_add(size=1, location=loc)
    o = bpy.context.object
    o.name = name
    o.scale = scale
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    if bevel:
        mod = o.modifiers.new("WornBevel", "BEVEL")
        mod.width = bevel
        mod.segments = 1
        bpy.context.view_layer.objects.active = o
        bpy.ops.object.modifier_apply(modifier=mod.name)
    o.data.materials.append(material)
    return o

def sphere(name, loc, scale, material, segments=12, rings=6):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=segments, ring_count=rings, radius=1, location=loc)
    o = bpy.context.object
    o.name = name
    o.scale = scale
    bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    o.data.materials.append(material)
    return o

def cone(name, loc, radius1, radius2, depth, material, vertices=8):
    bpy.ops.mesh.primitive_cone_add(vertices=vertices, radius1=radius1, radius2=radius2, depth=depth, location=loc)
    o = bpy.context.object
    o.name = name
    o.data.materials.append(material)
    return o

# Torso armor
cube("ChestArmor", (0, 0, 1.55), (0.52, 0.24, 0.52), M_IRON, 0.04)
cube("ChestVoid", (0, -0.252, 1.58), (0.34, 0.012, 0.38), M_VOID, 0)

# Ribs
for i, z in enumerate((1.48, 1.66, 1.84)):
    for side in (-1, 1):
        cube("Rib", (side * (0.18 + i * 0.01), -0.27, z), (0.16, 0.025, 0.025), M_BONE, 0.015)
cube("SpiritChest", (0, -0.285, 1.62), (0.11, 0.012, 0.20), M_SPIRIT, 0)

# Templar crosses on chest
cube("ChestCrossVertical", (0, -0.305, 1.92), (0.035, 0.012, 0.20), M_BLOOD)
cube("ChestCrossHorizontal", (0, -0.305, 1.95), (0.16, 0.012, 0.035), M_BLOOD)

# Hood
sphere("Hood", (0, 0.02, 2.42), (0.48, 0.34, 0.52), M_CLOTH, 16, 8)
cube("HoodInterior", (0, -0.31, 2.43), (0.31, 0.02, 0.30), M_VOID)
cube("Jaw", (0, -0.345, 2.25), (0.19, 0.035, 0.09), M_BONE)
for x in (-0.11, -0.055, 0, 0.055, 0.11):
    cube("Tooth", (x, -0.37, 2.26), (0.018, 0.012, 0.055), M_BONE_HI)
cube("LeftEye", (-0.12, -0.375, 2.46), (0.025, 0.012, 0.018), M_EYE)
cube("RightEye", (0.12, -0.375, 2.46), (0.025, 0.012, 0.018), M_EYE)

# Shoulders
for side in (-1, 1):
    x = side * 0.66
    cube("Pauldron", (x, 0, 1.95), (0.30, 0.30, 0.18), M_IRON, 0.04)
    cube("PauldronCrossV", (x, -0.305, 1.96), (0.025, 0.012, 0.11), M_BLOOD)
    cube("PauldronCrossH", (x, -0.305, 1.99), (0.11, 0.012, 0.025), M_BLOOD)

# Arms
for side in (-1, 1):
    x = side * 0.58
    cube("TornSleeve", (x, 0, 1.42), (0.12, 0.13, 0.42), M_CLOTH)
    cube("Bracelet", (x, -0.02, 1.05), (0.15, 0.15, 0.12), M_IRON)
    cone("Hand", (x, 0, 0.78), 0.11, 0.09, 0.22, M_BONE, 8)
    for offset in (-0.055, 0, 0.055):
        cube("Finger", (x + offset, -0.10, 0.64), (0.018, 0.018, 0.11), M_BONE_HI)

# Waist
cube("Belt", (0, 0, 1.08), (0.50, 0.25, 0.09), M_VOID)
cube("BeltBuckle", (0, -0.267, 1.08), (0.12, 0.025, 0.10), M_IRON)
cube("RedTear", (0.28, -0.05, 0.88), (0.10, 0.04, 0.32), M_BLOOD)
cube("Chain", (0.34, -0.27, 0.82), (0.025, 0.025, 0.38), M_IRON)

# Legs and boots
for side in (-1, 1):
    x = side * 0.25
    cube("Leg", (x, 0, 0.64), (0.19, 0.19, 0.52), M_CLOTH)
    cube("Boot", (x, -0.04, 0.18), (0.21, 0.28, 0.16), M_IRON)

# Cape: torn, long, and with a large back cross
cape_verts = [
    (-0.70, 0.22, 1.92), (0.70, 0.22, 1.92),
    (0.82, 0.22, 0.30), (0.60, 0.22, 0.05),
    (0.35, 0.22, 0.35), (0.12, 0.22, 0.02),
    (-0.12, 0.22, 0.35), (-0.38, 0.22, 0.06),
    (-0.62, 0.22, 0.32),
]
cape_faces = [(0, 1, 2), (0, 2, 8), (8, 2, 7), (7, 2, 6), (6, 2, 5), (5, 2, 4), (4, 2, 3)]
mesh = bpy.data.meshes.new("CapeMesh")
cape = bpy.data.objects.new("Cape", mesh)
bpy.context.collection.objects.link(cape)
mesh.from_pydata(cape_verts, [], cape_faces)
mesh.update()
cape.data.materials.append(M_CLOTH)

# Back cross on the cape
cube("CapeCrossVertical", (0, 0.205, 1.05), (0.09, 0.018, 0.48), M_BLOOD)
cube("CapeCrossHorizontal", (0, 0.205, 1.28), (0.38, 0.018, 0.09), M_BLOOD)

# Dissolving smoke wisps
for i, side in enumerate((-1, 1)):
    for j in range(3):
        z = 0.05 + j * 0.16
        sphere("Smoke", (side * (0.72 + j * 0.05), 0.05, z), (0.08, 0.04, 0.10), M_SPIRIT, 8, 4)

bpy.ops.object.select_all(action="SELECT")
bpy.ops.wm.obj_export(filepath=OUT + "/models/sttalis_reaper.obj", export_selected_objects=True, export_materials=True)

# Render low-poly previews.
scene = bpy.context.scene
scene.render.engine = "BLENDER_EEVEE"
scene.render.resolution_x = 720
scene.render.resolution_y = 900
scene.render.resolution_percentage = 100
scene.render.image_settings.file_format = "PNG"
world = bpy.data.worlds.new("ReaperWorld")
world.use_nodes = True
world.node_tree.nodes["Background"].inputs["Color"].default_value = (0.018, 0.025, 0.055, 1)
world.node_tree.nodes["Background"].inputs["Strength"].default_value = 0.25
scene.world = world

for obj in bpy.context.scene.objects:
    if hasattr(obj.data, "materials"):
        pass

bpy.ops.object.light_add(type="AREA", location=(3, -4, 5))
key = bpy.context.object
key.data.energy = 900
key.data.color = (0.38, 0.48, 0.70)

bpy.ops.object.light_add(type="POINT", location=(-2, -3, 2))
rim = bpy.context.object
rim.data.energy = 300
rim.data.color = (0.10, 0.55, 0.85)

bpy.ops.object.camera_add(location=(0, -5.5, 1.5))
cam = bpy.context.object
cam.rotation_euler = (math.radians(79), 0, 0)
bpy.context.scene.camera = cam

# Front/back/side render all from the same low-poly model.
for label, yaw in (("front", 0), ("back", math.pi), ("side", math.pi / 2)):
    bpy.ops.object.empty_add(type="PLAIN_AXES", location=(0, 0, 1.3))
    pivot = bpy.context.object
    for obj in list(bpy.context.scene.objects):
        if obj.type == "MESH" or obj.type == "CAMERA":
            pass
    # Camera orbit is simpler for this preview: rotate the model around Z.
    for obj in bpy.context.scene.objects:
        if obj.type == "MESH":
            obj.rotation_euler.z = yaw
    scene.render.filepath = OUT + "/previews/" + label + ".png"
    bpy.ops.render.render(write_still=True)
