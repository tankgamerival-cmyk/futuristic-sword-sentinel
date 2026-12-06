local SentinelBuilder = true
-- Neon Sentinel: standalone static display model
-- Installation: paste this Script into ServerScriptService and run the place.
-- It creates one anchored, non-combat statue in Workspace. Running it again replaces
-- the previous NeonSentinel model. No external assets or plugins are required.

local Workspace = game:GetService("Workspace")

local MODEL_NAME = "NeonSentinel"
local ORIGIN = CFrame.new(0, 0, 0) -- statue's feet rest on the ground at this point

local oldModel = Workspace:FindFirstChild(MODEL_NAME)
if oldModel then
    oldModel:Destroy()
end

local model = Instance.new("Model")
model.Name = MODEL_NAME
model.Parent = Workspace

local COLORS = {
    armor = Color3.fromRGB(32, 42, 54),
    armorLight = Color3.fromRGB(57, 70, 83),
    armorDark = Color3.fromRGB(17, 24, 33),
    silver = Color3.fromRGB(153, 177, 190),
    cyan = Color3.fromRGB(0, 230, 255),
    cyanSoft = Color3.fromRGB(67, 255, 255),
    blackGlass = Color3.fromRGB(5, 17, 25),
}

local function worldCFrame(localCFrame)
    return ORIGIN * localCFrame
end

local function makePart(name, size, localCFrame, color, material, shape)
    local part = Instance.new("Part")
    part.Name = name
    part.Size = size
    part.CFrame = worldCFrame(localCFrame)
    part.Color = color
    part.Material = material or Enum.Material.Metal
    part.Shape = shape or Enum.PartType.Block
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.CastShadow = true
    part.TopSurface = Enum.SurfaceType.Smooth
    part.BottomSurface = Enum.SurfaceType.Smooth
    part.Parent = model
    return part
end

local function armor(name, size, position, color, rotation)
    local cf = CFrame.new(position) * (rotation or CFrame.new())
    return makePart(name, size, cf, color or COLORS.armor, Enum.Material.Metal)
end

local function orb(name, size, position, color, material)
    return makePart(name, size, CFrame.new(position), color, material or Enum.Material.Metal, Enum.PartType.Ball)
end

local function cyl(name, size, position, color, rotation, material)
    local cf = CFrame.new(position) * (rotation or CFrame.new())
    return makePart(name, size, cf, color, material or Enum.Material.Metal, Enum.PartType.Cylinder)
end

local function frontPanel(name, size, position, color, material)
    local part = armor(name, size, position, color, nil)
    part.Material = material or Enum.Material.Metal
    return part
end

-- Grounded boots and articulated-looking legs. The overlapping rounded plates
-- keep the silhouette continuous while all geometry remains a lightweight static set.
for _, side in ipairs({-1, 1}) do
    local suffix = side < 0 and "L" or "R"
    local x = side * 0.66
    armor("BootCore_" .. suffix, Vector3.new(1.02, 0.58, 1.28), Vector3.new(x, 0.39, -0.12), COLORS.armorDark)
    armor("BootToe_" .. suffix, Vector3.new(0.98, 0.28, 0.48), Vector3.new(x, 0.31, -0.56), COLORS.armorLight)
    armor("AnkleSeal_" .. suffix, Vector3.new(0.72, 0.28, 0.72), Vector3.new(x, 0.82, 0), COLORS.silver)

    armor("Shin_" .. suffix, Vector3.new(0.9, 1.48, 0.88), Vector3.new(x, 1.75, 0.02), COLORS.armor)
    armor("ShinFrontPlate_" .. suffix, Vector3.new(0.68, 1.02, 0.16), Vector3.new(x, 1.78, -0.49), COLORS.armorLight)
    armor("KneeJoint_" .. suffix, Vector3.new(0.76, 0.54, 0.72), Vector3.new(x, 2.62, -0.02), COLORS.armorDark)
    orb("KneeCap_" .. suffix, Vector3.new(0.72, 0.54, 0.26), Vector3.new(x, 2.68, -0.42), COLORS.silver)
    armor("Thigh_" .. suffix, Vector3.new(1.02, 1.52, 0.94), Vector3.new(x, 3.55, 0.02), COLORS.armor)
    armor("ThighInset_" .. suffix, Vector3.new(0.62, 0.98, 0.18), Vector3.new(x, 3.58, -0.51), COLORS.armorLight)
end

-- Pelvis and waist transition.
armor("Pelvis_Core", Vector3.new(2.0, 0.82, 1.06), Vector3.new(0, 4.66, 0), COLORS.armorDark)
armor("Belt_Outer", Vector3.new(2.14, 0.34, 1.14), Vector3.new(0, 4.98, -0.01), COLORS.silver)
armor("Belt_Center", Vector3.new(0.58, 0.48, 0.2), Vector3.new(0, 4.97, -0.61), COLORS.armorLight)
frontPanel("Belt_Glow", Vector3.new(0.22, 0.12, 0.08), Vector3.new(0, 4.98, -0.73), COLORS.cyan, Enum.Material.Neon)

-- Broad torso, layered chest plating, and a recessed-looking luminous reactor.
armor("Torso_Core", Vector3.new(2.54, 2.52, 1.28), Vector3.new(0, 6.37, 0), COLORS.armorDark)
armor("Chest_UpperPlate", Vector3.new(2.72, 1.08, 0.36), Vector3.new(0, 7.03, -0.68), COLORS.armor)
armor("Chest_LowerPlate", Vector3.new(2.32, 0.7, 0.32), Vector3.new(0, 6.31, -0.72), COLORS.armorLight)
armor("Chest_Collar", Vector3.new(1.46, 0.38, 0.46), Vector3.new(0, 7.84, -0.34), COLORS.silver)
armor("Core_Rim", Vector3.new(0.78, 0.78, 0.22), Vector3.new(0, 6.78, -0.91), COLORS.silver)
local core = orb("Chest_Reactor", Vector3.new(0.53, 0.53, 0.24), Vector3.new(0, 6.78, -1.04), COLORS.cyan, Enum.Material.Neon)
local coreLight = Instance.new("PointLight")
coreLight.Name = "ReactorGlow"
coreLight.Color = COLORS.cyan
coreLight.Brightness = 1.3
coreLight.Range = 8
coreLight.Shadows = false
coreLight.Parent = core

-- Two short, clean chest inlays frame the reactor without clutter.
for _, side in ipairs({-1, 1}) do
    local x = side * 0.83
    armor("Chest_Rib_" .. tostring(side), Vector3.new(0.16, 0.72, 0.12), Vector3.new(x, 6.56, -0.91), COLORS.silver)
end

-- Neck and helmet: a rounded armored shell with a single dark visor and cyan eye slit.
cyl("Neck_Collar", Vector3.new(0.38, 0.78, 0.78), Vector3.new(0, 8.02, 0), COLORS.armorLight, CFrame.Angles(0, 0, math.rad(90)))
orb("Helmet_Shell", Vector3.new(1.78, 1.72, 1.48), Vector3.new(0, 9.02, 0), COLORS.armor)
armor("Helmet_Crown", Vector3.new(1.18, 0.26, 1.04), Vector3.new(0, 9.79, -0.02), COLORS.armorLight)
armor("Visor_Frame", Vector3.new(1.58, 0.48, 0.18), Vector3.new(0, 9.15, -0.69), COLORS.silver)
armor("Visor_Glass", Vector3.new(1.38, 0.29, 0.11), Vector3.new(0, 9.16, -0.81), COLORS.blackGlass, nil)
frontPanel("Visor_Light", Vector3.new(1.02, 0.075, 0.06), Vector3.new(0, 9.17, -0.885), COLORS.cyanSoft, Enum.Material.Neon)
-- Side helmet fins are restrained and mirror each other.
for _, side in ipairs({-1, 1}) do
    armor("Helmet_SideFin_" .. tostring(side), Vector3.new(0.18, 0.74, 0.58), Vector3.new(side * 0.88, 9.0, 0.02), COLORS.armorDark)
    orb("Helmet_SideLamp_" .. tostring(side), Vector3.new(0.12, 0.12, 0.12), Vector3.new(side * 0.91, 9.1, -0.32), COLORS.cyan, Enum.Material.Neon)
end

-- Shoulders and arms. The right hand is posed around the sword grip; the left arm
-- hangs naturally with a visible articulated glove and matching forearm shell.
for _, side in ipairs({-1, 1}) do
    local suffix = side < 0 and "L" or "R"
    local shoulderX = side * 1.66
    orb("ShoulderJoint_" .. suffix, Vector3.new(0.9, 0.9, 0.92), Vector3.new(shoulderX, 7.47, 0.02), COLORS.armorDark)
    armor("ShoulderShell_" .. suffix, Vector3.new(1.14, 0.88, 1.0), Vector3.new(shoulderX, 7.66, -0.03), COLORS.armorLight)
    armor("ShoulderInset_" .. suffix, Vector3.new(0.68, 0.45, 0.16), Vector3.new(shoulderX, 7.68, -0.56), COLORS.armor)

    local elbowX = side * 1.91
    armor("UpperArm_" .. suffix, Vector3.new(0.72, 1.22, 0.76), Vector3.new(elbowX, 6.73, 0.01), COLORS.armor)
    orb("ElbowJoint_" .. suffix, Vector3.new(0.58, 0.52, 0.58), Vector3.new(elbowX, 6.05, 0.01), COLORS.armorDark)
    armor("Forearm_" .. suffix, Vector3.new(0.82, 1.12, 0.84), Vector3.new(side * 2.08, 5.66, 0.0), COLORS.armorLight)
    armor("Forearm_Gauntlet_" .. suffix, Vector3.new(0.9, 0.42, 0.94), Vector3.new(side * 2.08, 5.29, 0), COLORS.armorDark)
end

-- Left glove rests beside the thigh. Right glove wraps around the hilt; the fist is
-- rotated slightly to align with the diagonally raised sword.
orb("Left_Glove", Vector3.new(0.62, 0.62, 0.62), Vector3.new(-2.08, 4.99, -0.01), COLORS.armor)
orb("Right_Glove", Vector3.new(0.66, 0.62, 0.64), Vector3.new(2.08, 5.02, -0.01), COLORS.armor)

-- Sword, positioned in the right hand. The blade's long axis is tilted 25 degrees
-- from vertical, rising out and forward; guard, grip, pommel and edge-lines follow it.
local swordAngle = math.rad(-25)
local swordRotation = CFrame.Angles(0, 0, swordAngle)
local handPos = Vector3.new(2.08, 5.02, -0.02)
local bladeCenter = Vector3.new(2.73, 6.38, -0.12)
armor("Sword_Grip", Vector3.new(0.2, 0.72, 0.22), handPos + Vector3.new(0.08, 0.13, -0.02), COLORS.armorDark, swordRotation)
armor("Sword_Grip_Wrap", Vector3.new(0.23, 0.36, 0.25), handPos + Vector3.new(0.08, 0.14, -0.16), COLORS.silver, swordRotation)
orb("Sword_Pommel", Vector3.new(0.3, 0.3, 0.3), handPos + Vector3.new(-0.08, -0.28, -0.02), COLORS.cyan, Enum.Material.Neon)
armor("Sword_Guard", Vector3.new(0.94, 0.17, 0.3), handPos + Vector3.new(0.19, 0.5, -0.03), COLORS.silver, swordRotation)
armor("Sword_Guard_Core", Vector3.new(0.28, 0.23, 0.34), handPos + Vector3.new(0.19, 0.5, -0.08), COLORS.cyan, swordRotation)
armor("Sword_Blade", Vector3.new(0.27, 2.58, 0.16), bladeCenter, COLORS.cyan, swordRotation).Material = Enum.Material.Neon
armor("Sword_Blade_Ridge", Vector3.new(0.075, 2.38, 0.07), bladeCenter + Vector3.new(-0.08, 0.02, -0.12), COLORS.cyanSoft, swordRotation).Material = Enum.Material.Neon
armor("Sword_Edge_Left", Vector3.new(0.06, 2.42, 0.08), bladeCenter + Vector3.new(-0.17, 0.02, -0.015), COLORS.silver, swordRotation)
armor("Sword_Edge_Right", Vector3.new(0.06, 2.42, 0.08), bladeCenter + Vector3.new(0.17, 0.02, -0.015), COLORS.silver, swordRotation)
orb("Sword_Tip", Vector3.new(0.25, 0.25, 0.16), Vector3.new(3.26, 7.55, -0.12), COLORS.cyan, Enum.Material.Neon)

-- A compact, dark footing gives the statue a definite ground contact without
-- adding collision or extending beyond the character's stance.
local base = cyl("Display_Base", Vector3.new(0.18, 2.65, 2.2), Vector3.new(0, 0.09, 0.02), COLORS.armorDark, CFrame.Angles(0, 0, math.rad(90)))
base.Material = Enum.Material.Metal

local root = model:FindFirstChild("Torso_Core")
if root then
    model.PrimaryPart = root
end

print(("Built %s as an anchored static display model with %d parts."):format(MODEL_NAME, #model:GetChildren()))
