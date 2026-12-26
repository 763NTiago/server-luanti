from PIL import Image, ImageDraw

OUT = "/var/www/luanti/data/worlds/world/worldmods/sttalis_reaper/textures"

C = {
    "void": (3, 3, 5),
    "deep": (9, 9, 13),
    "cloth": (21, 21, 28),
    "shadow": (37, 37, 47),
    "iron": (53, 53, 63),
    "bone": (184, 172, 150),
    "bone_light": (222, 212, 190),
    "blood": (139, 21, 34),
    "blood_dark": (80, 13, 22),
    "spirit": (50, 104, 122),
    "blue": (131, 217, 255),
    "eye": (227, 247, 255),
}

im = Image.new("RGBA", (64, 32), C["cloth"] + (255,))
d = ImageDraw.Draw(im)

def rect(box, color):
    d.rectangle(box, fill=color + (255,))

def noise(box, colors, seed=0):
    import random
    random.seed(seed)
    x0, y0, x1, y1 = box
    for y in range(y0, y1):
        for x in range(x0, x1):
            if random.random() < 0.42:
                c = random.choice(colors)
                d.point((x, y), fill=c + (255,))

# Blank/transparent layer keeps the standard Minecraft UV layout usable.
noise((0, 0, 64, 32), [C["deep"], C["shadow"], C["iron"]], 11)

# Head: front
rect((8, 8, 15, 15), C["cloth"])
rect((9, 9, 14, 14), C["deep"])
rect((10, 10, 13, 13), C["void"])
rect((10, 11, 10, 12), C["eye"])
rect((13, 11, 13, 12), C["eye"])
rect((11, 12, 12, 14), C["bone"])
rect((11, 14, 12, 14), C["bone_light"])

# Left/right jaw and exposed teeth
for x in range(11, 14):
    rect((x, 13, x, 13), C["bone"])
for x in (10, 11, 12, 13):
    rect((x, 15, x, 15), C["bone_light"])
rect((9, 10, 9, 13), C["iron"])
rect((14, 10, 14, 13), C["iron"])

# Head sides and back
rect((0, 8, 7, 15), C["cloth"])
rect((16, 8, 23, 15), C["cloth"])
rect((24, 8, 31, 15), C["deep"])
noise((24, 8, 31, 15), [C["cloth"], C["shadow"]], 12)

# Hood top
rect((8, 0, 15, 7), C["cloth"])
rect((9, 1, 14, 6), C["shadow"])
rect((10, 2, 13, 5), C["deep"])
rect((16, 0, 23, 7), C["deep"])

# Torso front
rect((20, 20, 27, 31), C["deep"])
rect((21, 20, 26, 31), C["iron"])
# Shoulder armor and chest plates
rect((20, 20, 27, 22), C["shadow"])
rect((21, 21, 26, 21), C["iron"])
rect((22, 22, 25, 27), C["deep"])

# Exposed ribs
for y in (23, 25):
    rect((21, y, 26, y), C["bone"])
    rect((22, y + 1, 25, y + 1), C["deep"])
rect((23, 23, 24, 27), C["spirit"])
rect((23, 24, 24, 24), C["blue"])

# Blood-red templar cross on upper chest
rect((23, 20, 24, 23), C["blood"])
rect((22, 21, 25, 22), C["blood"])

# Torso back: large templar cross
rect((32, 20, 39, 31), C["deep"])
rect((34, 20, 36, 30), C["blood_dark"])
rect((32, 23, 39, 25), C["blood_dark"])
noise((32, 20, 39, 31), [C["cloth"], C["shadow"], C["blood_dark"]], 13)

# Arms
for box in ((36, 52, 39, 63), (44, 52, 47, 63)):
    pass
rect((16, 20, 19, 31), C["iron"])
rect((28, 20, 31, 31), C["iron"])
noise((16, 20, 19, 31), [C["shadow"], C["bone"], C["blood_dark"]], 14)
noise((28, 20, 31, 31), [C["shadow"], C["bone"], C["blood_dark"]], 15)

# Skeleton hands
rect((16, 28, 19, 31), C["bone"])
rect((28, 28, 31, 31), C["bone"])
for x in (16, 18, 28, 30):
    rect((x, 30, x, 31), C["bone_light"])

# Legs and boots
rect((4, 20, 7, 31), C["cloth"])
rect((8, 20, 11, 31), C["cloth"])
rect((4, 28, 7, 31), C["deep"])
rect((8, 28, 11, 31), C["deep"])
rect((4, 30, 7, 31), C["iron"])
rect((8, 30, 11, 31), C["iron"])

# Dark cape texture region in the right/back layout is represented by cloth.
noise((32, 20, 39, 31), [C["void"], C["deep"], C["blood_dark"]], 16)
rect((34, 22, 36, 29), C["blood"])
rect((32, 24, 39, 25), C["blood"])

# Small worn highlights and cracks
for x, y in ((4, 22), (7, 24), (18, 22), (29, 25), (22, 29), (26, 26), (38, 21)):
    rect((x, y, x + 1, y), C["blue"] if (x == 23) else C["bone_light"])

# The playable atlas is generated separately by node tools/skin.cjs.
im.convert("RGB").save(f"{OUT}/sttalis_reaper_preview_texture.png")

# 512x512 emissive-style 3D atlas.
atlas = Image.new("RGBA", (512, 512), C["void"] + (255,))
da = ImageDraw.Draw(atlas)
da.rectangle((0, 0, 511, 511), fill=C["void"] + (255,))
da.rectangle((16, 16, 495, 495), fill=C["cloth"] + (255,))
da.rectangle((32, 32, 480, 480), fill=C["deep"] + (255,))
for i in range(2500):
    import random
    x = random.randrange(32, 480)
    y = random.randrange(32, 480)
    color = random.choice([C["cloth"], C["shadow"], C["iron"], C["blood_dark"]])
    da.rectangle((x, y, x + random.randrange(1, 5), y + random.randrange(1, 5)), fill=color + (255,))
da.rectangle((220, 220, 292, 292), fill=C["blood"] + (255,))
da.rectangle((240, 184, 272, 328), fill=C["blood"] + (255,))
da.rectangle((184, 240, 328, 272), fill=C["blood"] + (255,))
atlas.save(f"{OUT}/sttalis_reaper_3d_atlas.png")

# Soft alpha particle textures.
smoke = Image.new("RGBA", (32, 32), (0, 0, 0, 0))
sd = ImageDraw.Draw(smoke)
for radius, alpha in ((14, 24), (10, 58), (6, 110), (3, 150)):
    sd.ellipse((16 - radius, 16 - radius, 16 + radius, 16 + radius),
               fill=(12, 12, 18, alpha))
smoke.save(f"{OUT}/sttalis_smoke.png")

spirit = Image.new("RGBA", (32, 32), (0, 0, 0, 0))
pd = ImageDraw.Draw(spirit)
for radius, alpha in ((14, 18), (10, 70), (6, 120), (2, 220)):
    pd.ellipse((16 - radius, 16 - radius, 16 + radius, 16 + radius),
               fill=(82, 180, 210, alpha))
spirit.save(f"{OUT}/sttalis_spirit.png")
