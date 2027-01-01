local cloneref = cloneref or function(object) return object end
local getService = setmetatable({}, {
    __index = function(self, serviceName)
        local service = cloneref(game:GetService(serviceName))
        rawset(self, serviceName, service)
        return service
    end,
})
local TweenService = getService.TweenService
local UserInputService = getService.UserInputService
local RunService = getService.RunService
local CoreGui = getService.CoreGui
local Workspace = getService.Workspace
local Players = getService.Players
local TextService = getService.TextService

local lucideSheetData
local LucideCell, LucideStride, LucideColumns = 48, 52, 16
local LucideIndex = {["search"]=0,["minus"]=1,["plus"]=2,["x"]=3,["check"]=4,["chevron-down"]=5,["chevron-up"]=6,["chevron-left"]=7,["chevron-right"]=8,["info"]=9,["circle-check"]=10,["circle-x"]=11,["triangle-alert"]=12,["circle-alert"]=13,["circle-help"]=14,["ban"]=15,["loader-circle"]=16,["rotate-ccw"]=17,["refresh-cw"]=18,["copy"]=19,["clipboard"]=20,["external-link"]=21,["link"]=22,["user"]=23,["users"]=24,["circle-user"]=25,["keyboard"]=26,["command"]=27,["settings"]=28,["sliders-horizontal"]=29,["log-out"]=30,["power"]=31,["eye"]=32,["eye-off"]=33,["lock"]=34,["lock-open"]=35,["key-round"]=36,["bell"]=37,["bell-off"]=38,["volume-2"]=39,["volume-x"]=40,["music"]=41,["image"]=42,["film"]=43,["palette"]=44,["paintbrush"]=45,["sparkles"]=46,["star"]=47,["heart"]=48,["crown"]=49,["trophy"]=50,["medal"]=51,["award"]=52,["gift"]=53,["coins"]=54,["wallet"]=55,["banknote"]=56,["gem"]=57,["shopping-cart"]=58,["shopping-bag"]=59,["store"]=60,["tag"]=61,["ticket"]=62,["package"]=63,["flag"]=64,["target"]=65,["crosshair"]=66,["sword"]=67,["swords"]=68,["shield"]=69,["shield-check"]=70,["zap"]=71,["flame"]=72,["rocket"]=73,["timer"]=74,["clock"]=75,["hourglass"]=76,["calendar"]=77,["activity"]=78,["chart-line"]=79,["chart-column"]=80,["gauge"]=81,["cpu"]=82,["server"]=83,["wifi"]=84,["globe"]=85,["house"]=86,["layout-grid"]=87,["layout-dashboard"]=88,["list"]=89,["scroll-text"]=90,["file-text"]=91,["terminal"]=92,["code"]=93,["bot"]=94,["brain"]=95,["message-circle"]=96,["message-square"]=97,["megaphone"]=98,["send"]=99,["mail"]=100,["map"]=101,["map-pin"]=102,["compass"]=103,["mouse-pointer-click"]=104,["hand"]=105,["fish"]=106,["egg"]=107,["leaf"]=108,["sprout"]=109,["tree-pine"]=110,["snowflake"]=111,["recycle"]=112,["repeat"]=113,["shuffle"]=114,["play"]=115,["pause"]=116,["square"]=117,["skip-forward"]=118,["download"]=119,["upload"]=120,["trash-2"]=121,["pencil"]=122,["save"]=123,["filter"]=124,["wand-sparkles"]=125,["moon"]=126,["sun"]=127,["ghost"]=128,["skull"]=129,["dices"]=130,["puzzle"]=131,["briefcase"]=132,["hammer"]=133,["wrench"]=134,["pickaxe"]=135,["axe"]=136,["anchor"]=137,["ship"]=138,["plane"]=139,["car"]=140,["footprints"]=141,["mountain"]=142,["gamepad-2"]=143,["menu"]=144,["ellipsis"]=145,["maximize-2"]=146,["minimize-2"]=147,["pin"]=148,["bookmark"]=149,["history"]=150,["magnet"]=151,["bug"]=152,["party-popper"]=153,["candy"]=154,["cake"]=155,["pizza"]=156,["flask-conical"]=157,["lightbulb"]=158,["folder"]=159,["monitor"]=160,["radio-tower"]=161,["battery-full"]=162,["move"]=163,["grip-vertical"]=164,["circle-dot"]=165,["radar"]=166,["scan"]=167,["smile-plus"]=168,["reply"]=169,["arrow-down"]=170,["check-check"]=171,["at-sign"]=172,["wifi-off"]=173,["smile"]=174}
local LucideSheetVersion = "9174258682"

local Tones = {
    success = Color3.fromRGB(96, 222, 158), warning = Color3.fromRGB(255, 188, 92), danger = Color3.fromRGB(255, 108, 120),
    info = Color3.fromRGB(122, 180, 255), shadow = Color3.fromRGB(0, 0, 0), light = Color3.fromRGB(255, 255, 255),
}

local NeutralSpecs = {
    bg = { 0.24, 0.064 }, bgTop = { 0.28, 0.115 }, surface = { 0.2, 0.104 }, surfaceHover = { 0.2, 0.135 }, raised = { 0.19, 0.17 },
    field = { 0.24, 0.05 }, fieldHover = { 0.22, 0.08 }, stroke = { 0.17, 0.16 }, strokeStrong = { 0.17, 0.25 },
    text = { 0.014, 0.97 }, textSoft = { 0.045, 0.84 }, muted = { 0.09, 0.62 }, dim = { 0.12, 0.44 },
    toggleOff = { 0.17, 0.17 }, knobOff = { 0.09, 0.58 },
}

local AccentSpecs = {
    { "Lavender", Color3.fromRGB(178, 160, 255), Color3.fromRGB(152, 124, 255), Color3.fromRGB(112, 80, 238), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255) },
    { "Crimson", Color3.fromRGB(255, 118, 130), Color3.fromRGB(248, 84, 100), Color3.fromRGB(204, 42, 64), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255) },
    { "Emerald", Color3.fromRGB(92, 226, 162), Color3.fromRGB(70, 214, 146), Color3.fromRGB(22, 162, 102), Color3.fromRGB(4, 32, 20), Color3.fromRGB(255, 255, 255) },
    { "Ocean", Color3.fromRGB(116, 186, 255), Color3.fromRGB(78, 154, 255), Color3.fromRGB(36, 106, 234), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255) },
    { "Amber", Color3.fromRGB(255, 194, 98), Color3.fromRGB(255, 188, 88), Color3.fromRGB(238, 146, 38), Color3.fromRGB(44, 25, 4), Color3.fromRGB(255, 255, 255) },
    { "Rose", Color3.fromRGB(255, 146, 198), Color3.fromRGB(248, 104, 174), Color3.fromRGB(208, 54, 128), Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255) },
    { "Mono", Color3.fromRGB(240, 240, 246), Color3.fromRGB(250, 250, 252), Color3.fromRGB(204, 204, 214), Color3.fromRGB(17, 17, 20), Color3.fromRGB(17, 17, 20) },
}

local Themes, ThemeNames = {}, {}
for _, spec in ipairs(AccentSpecs) do
    local hue, saturation = spec[2]:ToHSV()
    local tint = math.min(1, saturation / 0.36) * (hue < 0.18 and 0.6 or hue > 0.96 and 0.85 or 1)
    local values = table.clone(Tones)
    for role, neutral in pairs(NeutralSpecs) do values[role] = Color3.fromHSV(hue, neutral[1] * tint, neutral[2]) end
    values.accent, values.fillTop, values.fillBottom, values.onAccent, values.knobOn = spec[2], spec[3], spec[4], spec[5], spec[6]
    values.accentDeep = spec[4]
    values.accentText = spec[2]:Lerp(Color3.new(1, 1, 1), 0.22)
    Themes[spec[1]] = values
    table.insert(ThemeNames, spec[1])
end

local Theme = {
    fontFamily = "rbxasset://fonts/families/GothamSSm.json",
    cardTransparency = 0,
    glassTransparency = 0.24,
    tweenFast = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    tweenMed = TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    tweenSnap = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    tweenSpring = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    tweenSlide = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    tweenPop = TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    tweenLeave = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
    tweenHide = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
    tweenNoticeIn = TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    tweenNoticeOut = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    backgroundStrengths = { Low = 0.78, Medium = 0.58, High = 0.38 },
}

local WindowRadius = 20

local ThemeAliases = {
    textPri = "text", textMuted = "muted", textDim = "dim", gold = "warning", bg0 = "field", bg1 = "bg", bg2 = "surface",
    bg3 = "raised", hover = "surfaceHover", border = "stroke", inputBg = "field", activeTabText = "text", segment = "field",
    toggleOn = "accent", knob = "knobOn", accentHover = "accent",
}

local function loadThemeValues(source)
    for key, value in pairs(source) do Theme[key] = value end
    for alias, role in pairs(ThemeAliases) do Theme[alias] = Theme[role] end
end
loadThemeValues(Themes.Lavender)

local Library = {
    Name = "Zelqyn Hub",
    Version = "57",
    IsTouch = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled,
    Active = nil,
    Theme = Theme,
    Themes = Themes,
    ThemeNames = ThemeNames,
    ThemeName = "Lavender",
    IconCredits = "Icons by Lucide (ISC License) · lucide.dev",
    Profiles = {
        Desktop = {
            Width = 404, MinHeight = 300, MaxHeight = 704, Header = 66, Nav = 58, Row = 48, Section = 28, Status = 42,
            Display = 98, Button = 40, Input = 34, Field = 38, ToggleW = 44, ToggleH = 26, Knob = 20, Text = 15, Small = 13,
            Title = 19, HeaderButton = 28, Avatar = 40, Gap = 8, Pad = 14, Corner = 14, Compact = false,
        },
        Touch = {
            Width = 356, MinHeight = 280, MaxHeight = 520, Header = 62, Nav = 56, Row = 46, Section = 28, Status = 42,
            Display = 94, Button = 40, Input = 34, Field = 38, ToggleW = 44, ToggleH = 26, Knob = 20, Text = 15, Small = 13,
            Title = 18, HeaderButton = 28, Avatar = 38, Gap = 8, Pad = 12, Corner = 14, Compact = true,
        },
    },
}

local Window = {}
Window.__index = Window
local Tab = {}
Tab.__index = Tab
local Section = {}
Section.__index = Section

local FontFamilies = { "rbxassetid://12187365364", "rbxasset://fonts/families/GothamSSm.json" }
local Fonts = {}
local FontState = { Tried = false }

local function useFontFamily(family)
    Theme.fontFamily = family
    Fonts.Regular = Font.new(family, Enum.FontWeight.Regular)
    Fonts.Medium = Font.new(family, Enum.FontWeight.Medium)
    Fonts.SemiBold = Font.new(family, Enum.FontWeight.SemiBold)
    Fonts.Bold = Font.new(family, Enum.FontWeight.Bold)
end
useFontFamily(FontFamilies[2])

local function prepareFont()
    if FontState.Tried then return end
    FontState.Tried = true
    local ready
    task.spawn(function()
        ready = pcall(function()
            local params = Instance.new("GetTextBoundsParams")
            params.Text, params.Size, params.Width = "Zelqyn Hub", 14, 500
            params.Font = Font.new(FontFamilies[1], Enum.FontWeight.Medium)
            TextService:GetTextBoundsAsync(params)
        end)
    end)
    local deadline = os.clock() + 2
    while ready == nil and os.clock() < deadline do task.wait(0.03) end
    if ready == true then useFontFamily(FontFamilies[1]) end
end
Library.Fonts = Fonts

local Bindings = {}
local GradientBindings = {}
local Role = setmetatable({}, { __index = function(_, name) return { Role = name } end })
Library.Role = Role
local bindingCount, sweepQueued = 0, false

local function sweepBindings()
    sweepQueued = false
    for object in pairs(Bindings) do
        if object.Parent == nil then Bindings[object] = nil end
    end
    for gradient in pairs(GradientBindings) do
        if gradient.Parent == nil then GradientBindings[gradient] = nil end
    end
end

local function bindRole(object, property, role)
    local map = Bindings[object]
    if not map then
        map = {}
        Bindings[object] = map
        bindingCount = bindingCount + 1
        if bindingCount % 1500 == 0 and not sweepQueued then
            sweepQueued = true
            task.delay(2, sweepBindings)
        end
    end
    map[property] = role
end

local function create(className, properties, parent)
    local object = Instance.new(className)
    for property, value in pairs(properties or {}) do
        if type(value) == "table" and value.Role then
            bindRole(object, property, value.Role)
            object[property] = Theme[value.Role]
        else
            object[property] = value
        end
    end
    if parent then object.Parent = parent end
    return object
end

local function tween(object, info, goal)
    local animation = TweenService:Create(object, info, goal)
    animation:Play()
    return animation
end

local Motion = { On = true }
Library.Motion = Motion

function Library.SetMotion(enabled)
    Motion.On = enabled ~= false
end

local function pop(object, shown, from)
    local scale = object:FindFirstChild("PopScale") or create("UIScale", { Name = "PopScale" }, object)
    local token = (object:GetAttribute("PopToken") or 0) + 1
    object:SetAttribute("PopToken", token)
    if not Motion.On then
        scale.Scale = 1
        object.Visible = shown
    elseif shown then
        if not object.Visible then scale.Scale = from or 0.86 end
        object.Visible = true
        tween(scale, Theme.tweenPop, { Scale = 1 })
    elseif object.Visible then
        tween(scale, Theme.tweenSnap, { Scale = from or 0.9 })
        task.delay(Theme.tweenSnap.Time, function()
            if object.Parent and object:GetAttribute("PopToken") == token then object.Visible = false end
        end)
    end
end

local function bump(object, from)
    if not Motion.On or not object or not object.Parent then return end
    local scale = object:FindFirstChild("PopScale") or create("UIScale", { Name = "PopScale" }, object)
    scale.Scale = from or 1.3
    tween(scale, Theme.tweenPop, { Scale = 1 })
end

local function setRole(object, property, role, instant)
    if not object then return end
    bindRole(object, property, role)
    local value = Theme[role]
    if value == nil then return end
    if instant then object[property] = value else tween(object, Theme.tweenFast, { [property] = value }) end
end

local function setColor(object, property, color, instant)
    if not object then return end
    local map = Bindings[object]
    if map then map[property] = nil end
    if instant then object[property] = color else tween(object, Theme.tweenFast, { [property] = color }) end
end

local function corner(parent, radius)
    return create("UICorner", { CornerRadius = radius or UDim.new(0, 10) }, parent)
end

local function stroke(parent, role, thickness, transparency)
    return create("UIStroke", {
        Color = Role[role or "stroke"], Thickness = thickness or 1, Transparency = transparency or 0,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border, LineJoinMode = Enum.LineJoinMode.Round,
    }, parent)
end

local function pressed(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function ripple(card, input, radius, role, transparency)
    if not Motion.On or not card.Parent then return end
    local size, place = card.AbsoluteSize, card.AbsolutePosition
    if size.X <= 0 or size.Y <= 0 then return end
    local x, y = math.clamp(input.Position.X - place.X, 0, size.X), math.clamp(input.Position.Y - place.Y, 0, size.Y)
    local reach = 2 * math.sqrt(math.max(x, size.X - x) ^ 2 + math.max(y, size.Y - y) ^ 2)
    local layer = create("CanvasGroup", { Name = "Ripple", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5 }, card)
    corner(layer, radius)
    local wave = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x / size.X, y / size.Y), Size = UDim2.fromScale(0.04, 0.04 * size.X / size.Y), BackgroundColor3 = Role[role or "light"],
        BackgroundTransparency = transparency or 0.8, BorderSizePixel = 0,
    }, layer)
    corner(wave, UDim.new(1, 0))
    tween(wave, TweenInfo.new(0.55, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromScale(reach / size.X, reach / size.Y), BackgroundTransparency = 1 })
    task.delay(0.56, function() layer:Destroy() end)
end

local function sheen(card, radius)
    if not Motion.On or not card.Parent or card:FindFirstChild("Sheen") then return end
    local layer = create("CanvasGroup", { Name = "Sheen", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5 }, card)
    corner(layer, radius)
    local beam = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(-0.25, 0.5), Size = UDim2.new(0, 46, 3, 0), Rotation = 18, BackgroundColor3 = Role.light, BackgroundTransparency = 0.72, BorderSizePixel = 0,
    }, layer)
    create("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, beam)
    tween(beam, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), { Position = UDim2.fromScale(1.25, 0.5) })
    task.delay(0.62, function() layer:Destroy() end)
end

local function padding(parent, left, right, top, bottom)
    return create("UIPadding", {
        PaddingLeft = UDim.new(0, left or 0), PaddingRight = UDim.new(0, right or 0),
        PaddingTop = UDim.new(0, top or 0), PaddingBottom = UDim.new(0, bottom or 0),
    }, parent)
end

local function label(parent, value, properties)
    local values = {
        Size = UDim2.new(1, -24, 1, 0), Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1, BorderSizePixel = 0, FontFace = Fonts.Medium, TextSize = 14,
        TextColor3 = Role.text, TextXAlignment = Enum.TextXAlignment.Left, Text = value or "",
    }
    for key, setting in pairs(properties or {}) do values[key] = setting end
    return create("TextLabel", values, parent)
end

local function colorHex(color)
    return string.format("%02X%02X%02X",
        math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
end

local function escapeRichText(value)
    return (tostring(value or ""):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local function gradientSequence(roles)
    if #roles == 1 then return ColorSequence.new(Theme[roles[1]]) end
    local points = {}
    for index, role in ipairs(roles) do
        points[index] = ColorSequenceKeypoint.new((index - 1) / (#roles - 1), Theme[role])
    end
    return ColorSequence.new(points)
end

local function themedGradient(parent, roles, properties)
    local values = properties or {}
    values.Color = gradientSequence(roles)
    local gradient = create("UIGradient", values, parent)
    GradientBindings[gradient] = roles
    return gradient
end

local EffectSupport = {}

local function shadow(parent, props)
    if EffectSupport.Shadow == false then return nil end
    local ok, object = pcall(create, "UIShadow", {
        Color = props.Color or Role[props.Role or "shadow"], Transparency = props.Transparency or 0.5,
        BlurRadius = UDim.new(0, props.Blur or 12), Offset = UDim2.fromOffset(props.X or 0, props.Y or 0),
        Spread = UDim2.fromOffset(props.Spread or 0, props.Spread or 0), Inset = props.Inset == true,
        ShowBehindParent = props.Solid == true, ZIndex = props.ZIndex or -1,
    })
    EffectSupport.Shadow = ok
    if not ok then return nil end
    object.Parent = parent
    return object
end

local function edge(parent, topRole, bottomRole, thickness)
    local outline = create("UIStroke", {
        Color = Color3.new(1, 1, 1), Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        LineJoinMode = Enum.LineJoinMode.Round,
    }, parent)
    themedGradient(outline, { topRole or "strokeStrong", bottomRole or "stroke" }, { Rotation = 90 })
    return outline
end

local function light(parent, props)
    local strength = props.Strength or 0.2
    local frame = create("Frame", {
        Name = props.Name or "Light", Size = props.Size or UDim2.fromScale(1, 1), Position = props.Position or UDim2.new(),
        BackgroundColor3 = Role[props.Role or "accent"], BackgroundTransparency = props.Transparency or 0, BorderSizePixel = 0,
        ZIndex = props.ZIndex or 1,
    }, parent)
    if props.Corner then corner(frame, UDim.new(0, props.Corner)) end
    local gradient = create("UIGradient", {
        Offset = props.Offset or Vector2.zero,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1 - strength), NumberSequenceKeypoint.new(0.3, 1 - strength * 0.62),
            NumberSequenceKeypoint.new(0.62, 1 - strength * 0.2), NumberSequenceKeypoint.new(1, 1),
        }),
    }, frame)
    local radial = pcall(function()
        gradient.Type = Enum.GradientType.Radial
        gradient.Scale = props.Scale or 1
    end)
    if not radial then
        gradient.Offset = Vector2.zero
        gradient.Rotation = 90
    end
    return frame, gradient, radial
end

local function measureText(window, text, font, size)
    local ruler = window.View.Ruler
    local width = 0
    if ruler and ruler.Parent then
        ruler.FontFace, ruler.TextSize, ruler.Text = font, size, text
        width = ruler.TextBounds.X
    end
    return width > 0 and width or math.ceil(#text * size * 0.56)
end

local LegacyTones = {
    FF8E9D = "danger", B0FFC2 = "success", FFCA5C = "warning", FFD678 = "warning",
    ["51E8FF"] = "info", ["5CCFFF"] = "info", ["15C6FF"] = "info",
    E51FDA = "accentText", A39BCA = "muted",
}
local ToneNames = {
    success = "success", warning = "warning", error = "danger", danger = "danger",
    info = "info", muted = "muted", accent = "accentText", gold = "warning", text = "text",
}
local ToneRoles = { "text", "textSoft", "muted", "dim", "accent", "accentText", "success", "warning", "danger", "info" }

local function toneRole(tone)
    if typeof(tone) == "Color3" then
        local legacy = LegacyTones[colorHex(tone)]
        if legacy then return legacy end
        for _, role in ipairs(ToneRoles) do
            if Theme[role] == tone then return role end
        end
        return nil, tone
    end
    if type(tone) == "string" then return ToneNames[tone] end
    return nil
end

local function applyTone(object, property, tone, fallbackRole, instant)
    local role, color = toneRole(tone)
    if role then
        setRole(object, property, role, instant)
    elseif color then
        setColor(object, property, color, instant)
    else
        setRole(object, property, fallbackRole or "text", instant)
    end
end

local function resolveTone(tone, fallback)
    local role, color = toneRole(tone)
    if role then return Theme[role] end
    return color or fallback
end
Library.ResolveTone = resolveTone

local function safeCall(callback, ...)
    if type(callback) ~= "function" then return nil end
    local results = table.pack(pcall(callback, ...))
    if not results[1] then
        warn("[" .. Library.Name .. " UI] " .. tostring(results[2]))
        return nil
    end
    return table.unpack(results, 2, results.n)
end

local function guiParent()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and typeof(hui) == "Instance" then return hui end
    return CoreGui
end

local function viewportSize()
    local camera = Workspace.CurrentCamera
    return camera and camera.ViewportSize or Vector2.new(1280, 720)
end

local function connect(window, signal, callback)
    local connection = signal:Connect(callback)
    table.insert(window.Connections, connection)
    return connection
end

local Base64Lookup = {}
do
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    for index = 1, 64 do Base64Lookup[string.byte(alphabet, index)] = index - 1 end
end

local function base64Decode(data)
    data = (string.gsub(data, "[^%w%+/]", ""))
    local length = #data
    local full = math.floor(length / 4)
    local rest = length % 4
    local size = full * 3 + (rest == 3 and 2 or rest == 2 and 1 or 0)
    local padded = data .. string.rep("=", (4 - rest) % 4)
    local decoders = {
        crypt and crypt.base64decode, crypt and crypt.base64_decode,
        crypt and type(crypt.base64) == "table" and crypt.base64.decode,
        base64_decode, base64decode,
    }
    for index = 1, 5 do
        local decoder = decoders[index]
        if type(decoder) == "function" then
            local ok, result = pcall(decoder, padded)
            if ok and type(result) == "string" and #result == size then return result end
        end
    end
    local out = buffer.create(size)
    local position = 0
    for group = 0, full - 1 do
        local a, b, c, d = string.byte(data, group * 4 + 1, group * 4 + 4)
        local value = Base64Lookup[a] * 262144 + Base64Lookup[b] * 4096 + Base64Lookup[c] * 64 + Base64Lookup[d]
        buffer.writeu8(out, position, bit32.rshift(value, 16))
        buffer.writeu8(out, position + 1, bit32.band(bit32.rshift(value, 8), 255))
        buffer.writeu8(out, position + 2, bit32.band(value, 255))
        position = position + 3
    end
    if rest >= 2 then
        local a, b, c = string.byte(data, full * 4 + 1, full * 4 + 3)
        local value = Base64Lookup[a] * 262144 + Base64Lookup[b] * 4096 + (rest == 3 and Base64Lookup[c] * 64 or 0)
        buffer.writeu8(out, position, bit32.rshift(value, 16))
        if rest == 3 then buffer.writeu8(out, position + 1, bit32.band(bit32.rshift(value, 8), 255)) end
    end
    return buffer.tostring(out)
end

local IconAliases = {
    home = "house", cog = "settings", gear = "settings", close = "x", ["alert-triangle"] = "triangle-alert",
    ["alert-circle"] = "circle-alert", ["check-circle"] = "circle-check", ["x-circle"] = "circle-x",
    ["help-circle"] = "circle-help", ["user-circle"] = "circle-user", ["bar-chart"] = "chart-column",
    ["line-chart"] = "chart-line", loader = "loader-circle", edit = "pencil", trash = "trash-2", unlock = "lock-open",
    ["wand-2"] = "wand-sparkles", dice = "dices", discord = "message-circle", chat = "message-circle", stop = "square",
}

local EmojiIcons = {
    ["🏠"] = "house", ["⚡"] = "zap", ["🛡"] = "shield", ["🤖"] = "bot", ["🎨"] = "palette", ["📈"] = "activity",
    ["🏆"] = "trophy", ["🎁"] = "gift", ["📣"] = "megaphone", ["💬"] = "message-circle", ["🔑"] = "key-round",
    ["🧠"] = "brain", ["🛒"] = "shopping-cart", ["💰"] = "coins", ["🚩"] = "flag", ["🎞"] = "film", ["🖼"] = "image",
    ["🔔"] = "bell", ["⚙"] = "settings", ["📜"] = "scroll-text", ["📨"] = "send", ["🎯"] = "target", ["♻"] = "recycle",
    ["🔍"] = "search", ["🎄"] = "tree-pine", ["❄"] = "snowflake", ["⭐"] = "star", ["🔥"] = "flame", ["💎"] = "gem",
    ["🚀"] = "rocket", ["⏱"] = "timer", ["🕒"] = "clock", ["📊"] = "chart-column", ["📋"] = "clipboard",
    ["🔒"] = "lock", ["🔓"] = "lock-open", ["👤"] = "user", ["👥"] = "users", ["🗺"] = "map", ["📍"] = "map-pin",
    ["🎮"] = "gamepad-2", ["🐟"] = "fish", ["🥚"] = "egg", ["🌱"] = "sprout", ["⚔"] = "swords", ["🗡"] = "sword",
    ["💀"] = "skull", ["🎲"] = "dices", ["🧩"] = "puzzle", ["🔧"] = "wrench", ["🔨"] = "hammer", ["⛏"] = "pickaxe",
    ["🧪"] = "flask-conical", ["📦"] = "package", ["🏪"] = "store", ["🏷"] = "tag", ["🎟"] = "ticket",
    ["🔊"] = "volume-2", ["🔇"] = "volume-x", ["🎵"] = "music", ["✨"] = "sparkles", ["👑"] = "crown", ["❤"] = "heart",
    ["🌙"] = "moon", ["☀"] = "sun", ["👻"] = "ghost", ["💡"] = "lightbulb", ["📁"] = "folder", ["📝"] = "pencil",
    ["💾"] = "save", ["🗑"] = "trash-2", ["⬇"] = "download", ["⬆"] = "upload", ["▶"] = "play", ["⏸"] = "pause",
    ["🔁"] = "repeat", ["🔀"] = "shuffle", ["🧲"] = "magnet", ["🐛"] = "bug", ["🏅"] = "medal", ["🎉"] = "party-popper",
    ["🍬"] = "candy", ["🎂"] = "cake", ["🍕"] = "pizza", ["📡"] = "radio-tower", ["🌐"] = "globe", ["📶"] = "wifi",
    ["🖥"] = "monitor", ["⌨"] = "keyboard", ["🖱"] = "mouse-pointer-click", ["✋"] = "hand", ["👣"] = "footprints",
    ["⛰"] = "mountain", ["⚓"] = "anchor", ["🚢"] = "ship", ["✈"] = "plane", ["🚗"] = "car", ["💼"] = "briefcase",
    ["🪓"] = "axe", ["📌"] = "pin", ["🔖"] = "bookmark", ["🕘"] = "history", ["🔋"] = "battery-full", ["📃"] = "file-text",
    ["💻"] = "terminal", ["🎚"] = "sliders-horizontal", ["🧭"] = "compass", ["🛍"] = "shopping-bag", ["🎫"] = "ticket",
    ["💵"] = "banknote", ["👛"] = "wallet", ["🌳"] = "tree-pine", ["🍃"] = "leaf", ["🖌"] = "paintbrush", ["⌛"] = "hourglass",
    ["📅"] = "calendar", ["🗓"] = "calendar", ["📬"] = "mail", ["✉"] = "mail", ["🔗"] = "link", ["⏹"] = "square",
}

local GlyphFallback = {
    x = "╳", minus = "—", plus = "＋", check = "✓", info = "i", search = "ⓘ", ["chevron-down"] = "▼", ["chevron-up"] = "▲",
    ["chevron-left"] = "‹", ["chevron-right"] = "›", ["circle-check"] = "✓", ["circle-x"] = "╳", ["triangle-alert"] = "!",
    ["circle-alert"] = "!", smile = "☺", ["smile-plus"] = "☺", reply = "↩", ["arrow-down"] = "↓", ["rotate-ccw"] = "↺", ["refresh-cw"] = "↻", ["layout-grid"] = "▦", ["minimize-2"] = "↙",
}

local IconState = { Asset = nil, Tried = false }

local function iconName(icon)
    if type(icon) ~= "string" or icon == "" then return nil end
    local key = (string.gsub(icon, "\u{FE0F}", ""))
    key = (string.gsub(key, "^%s+", ""))
    key = (string.gsub(key, "%s+$", ""))
    local emoji = EmojiIcons[key]
    if emoji then return emoji end
    key = string.lower((string.gsub(key, "^lucide:", "")))
    key = IconAliases[key] or key
    if LucideIndex[key] then return key end
    return nil
end

local function imageLoads(asset, timeout)
    local status
    local finished = false
    local probe = Instance.new("ImageLabel")
    probe.Image = asset
    task.spawn(function()
        pcall(function()
            getService.ContentProvider:PreloadAsync({ probe }, function(_, fetchStatus) status = fetchStatus end)
        end)
        finished = true
    end)
    local deadline = os.clock() + (timeout or 3)
    while not finished and os.clock() < deadline do task.wait(0.05) end
    probe:Destroy()
    if status == nil then return nil end
    return status == Enum.AssetFetchStatus.Success
end

local function loadIconSheet()
    if IconState.Tried then return IconState.Asset end
    IconState.Tried = true
    local getAsset = getcustomasset or getsynasset
    if type(getAsset) ~= "function" or type(writefile) ~= "function" or type(lucideSheetData) ~= "function" then return nil end
    local ok, asset = pcall(function()
        local path = "zelqyn-lucide-" .. LucideSheetVersion .. ".png"
        if type(isfolder) == "function" and type(makefolder) == "function" then
            if not isfolder("ZelqynHub") then makefolder("ZelqynHub") end
            path = "ZelqynHub/lucide-" .. LucideSheetVersion .. ".png"
        end
        local data = (string.gsub(lucideSheetData(), "[^%w%+/]", ""))
        local rest = #data % 4
        local expected = math.floor(#data / 4) * 3 + (rest == 3 and 2 or rest == 2 and 1 or 0)
        local canCheck = type(isfile) == "function" and type(readfile) == "function"
        local function saved()
            if not canCheck or not isfile(path) then return false end
            local readOk, existing = pcall(readfile, path)
            return readOk and type(existing) == "string" and #existing == expected and string.sub(existing, 1, 4) == "\137PNG"
        end
        if not saved() then
            local bytes = base64Decode(data)
            if #bytes ~= expected or string.sub(bytes, 1, 4) ~= "\137PNG" then error("The icon sheet did not decode") end
            writefile(path, bytes)
            if canCheck and not saved() then error("The icon sheet was not saved correctly") end
        end
        return getAsset(path)
    end)
    if not ok or type(asset) ~= "string" or asset == "" then return nil end
    if imageLoads(asset, 3) == false then return nil end
    IconState.Asset = asset
    return asset
end
Library.PrepareIcons = loadIconSheet

local function iconOffset(name)
    local index = LucideIndex[name]
    return Vector2.new((index % LucideColumns) * LucideStride + 2, math.floor(index / LucideColumns) * LucideStride + 2)
end

local function iconColorProperty(object)
    return object:IsA("ImageLabel") and "ImageColor3" or "TextColor3"
end

local function setIcon(object, icon)
    if not object then return end
    local name = iconName(icon)
    if object:IsA("ImageLabel") then
        if name and object.ImageRectSize.X > 0 then object.ImageRectOffset = iconOffset(name) end
    elseif name then
        object.Text = GlyphFallback[name] or "•"
    end
end

local function iconObject(parent, icon, props)
    props = props or {}
    local size = props.Size or UDim2.fromOffset(16, 16)
    local base = {
        Size = size, Position = props.Position or UDim2.new(), AnchorPoint = props.AnchorPoint or Vector2.zero,
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = props.ZIndex or 5, LayoutOrder = props.LayoutOrder or 0,
    }
    if type(icon) == "string" and string.find(icon, "^rbxasset") then
        base.Image, base.ScaleType = icon, Enum.ScaleType.Fit
        base.ImageColor3 = props.Tint == false and Color3.new(1, 1, 1) or (props.Color or Role.muted)
        return create("ImageLabel", base, parent)
    end
    local name = iconName(icon)
    local asset = name and loadIconSheet()
    if name and asset then
        base.Image, base.ScaleType = asset, Enum.ScaleType.Fit
        base.ImageRectOffset, base.ImageRectSize = iconOffset(name), Vector2.new(LucideCell, LucideCell)
        base.ImageColor3 = props.Color or Role.muted
        return create("ImageLabel", base, parent)
    end
    local glyph
    if type(icon) == "string" and string.find(icon, "[\128-\255]") then
        glyph = icon
    else
        glyph = (name and GlyphFallback[name]) or "•"
    end
    base.FontFace, base.Text = Fonts.Bold, glyph
    base.TextSize = props.TextSize or math.max(10, size.Y.Offset - 2)
    base.TextColor3 = props.Color or Role.muted
    base.TextXAlignment, base.TextYAlignment = Enum.TextXAlignment.Center, Enum.TextYAlignment.Center
    return create("TextLabel", base, parent)
end

function Library.Icon(parent, icon, props)
    return iconObject(parent, icon, props)
end

function Library.GetIcon(icon)
    local name = iconName(icon)
    local asset = name and loadIconSheet()
    if not asset then return nil end
    return { Image = asset, ImageRectOffset = iconOffset(name), ImageRectSize = Vector2.new(LucideCell, LucideCell) }
end

local function makePill(parent, value, toneRoleName, properties)
    properties = properties or {}
    local pill = create("Frame", {
        AnchorPoint = properties.AnchorPoint or Vector2.new(1, 0.5), Position = properties.Position or UDim2.new(1, -12, 0.5, 0),
        Size = UDim2.new(0, 0, 0, properties.Height or 22), AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = properties.ZIndex or 6,
    }, parent)
    corner(pill, UDim.new(1, 0))
    padding(pill, properties.Dot and 9 or 10, 10, 0, 0)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, pill)
    local dot
    if properties.Dot then
        dot = create("Frame", {
            Size = UDim2.fromOffset(6, 6), BackgroundColor3 = Role[toneRoleName or "muted"], BorderSizePixel = 0,
            LayoutOrder = 1, ZIndex = pill.ZIndex + 1,
        }, pill)
        corner(dot, UDim.new(1, 0))
    end
    local text = label(pill, value, {
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(),
        FontFace = Fonts.Bold, TextSize = properties.TextSize or 11,
        TextColor3 = Role[properties.Dot and "textSoft" or (toneRoleName or "muted")], LayoutOrder = 2, ZIndex = pill.ZIndex + 1,
    })
    return { Frame = pill, Dot = dot, Label = text }
end

local function setPill(pill, value, tone, fallbackRole)
    if not pill then return end
    pill.Label.Text = tostring(value or "")
    if pill.Dot then
        applyTone(pill.Dot, "BackgroundColor3", tone, fallbackRole or "muted")
    else
        applyTone(pill.Label, "TextColor3", tone, fallbackRole or "muted")
    end
end

local function logRole(message)
    local lower = tostring(message or ""):lower()
    if lower:find("error", 1, true) or lower:find("failed", 1, true) or lower:find("malformed", 1, true) or lower:find("unavailable", 1, true) then
        return "danger"
    end
    if lower:find("cancel", 1, true) or lower:find("waiting", 1, true) or lower:find("nothing pending", 1, true) then
        return "warning"
    end
    if lower:find("detected", 1, true) or lower:find("scanned", 1, true) or lower:find("question", 1, true) or lower:find("queued", 1, true) then
        return "info"
    end
    if lower:find("answer", 1, true) or lower:find("redeemed", 1, true) or lower:find("loaded", 1, true)
        or lower:find("ready", 1, true) or lower:find("enabled", 1, true) or lower:find("sent", 1, true) or lower:find("captured", 1, true)
    then
        return "success"
    end
    return "textSoft"
end

local function sectionLabel(parent, text, properties)
    local values = {
        FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role.muted, Text = string.upper(tostring(text or "")),
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
    }
    for key, value in pairs(properties or {}) do values[key] = value end
    return label(parent, values.Text, values)
end

local function dotField(parent, props)
    local zIndex = props.ZIndex or 2
    local holder = create("Frame", {
        Name = props.Name or "Dots", Position = props.Position or UDim2.new(), Size = props.Size or UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1, BorderSizePixel = 0, Visible = props.Visible ~= false, ZIndex = zIndex,
    }, parent)
    local random = Random.new(props.Seed or 73)
    local groups = {}
    local built, problem = pcall(function()
        for index = 1, props.Groups or 7 do
            local group = create("CanvasGroup", {
                Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = zIndex,
            }, holder)
            local mask = create("UIGradient", { Rotation = props.Rotation or 90, Transparency = props.Mask }, group)
            if props.Radial then
                pcall(function()
                    mask.Type = Enum.GradientType.Radial
                    mask.Offset = props.Radial.Offset
                    mask.Scale = props.Radial.Scale
                end)
            end
            groups[index] = {
                Frame = group, Speed = random:NextNumber(0.6, 1.6), Phase = random:NextNumber(0, math.pi * 2),
                Floor = random:NextNumber(0.1, 0.2), Peak = random:NextNumber(0.78, 1),
            }
        end
        local spacing, size = props.Spacing or 14, props.DotSize or 3
        local insetX, insetY = props.InsetX or props.Inset or 9, props.InsetY or props.Inset or 9
        local columns = math.max(1, math.floor((props.Width - insetX * 2) / spacing) + 1)
        local rows = math.max(1, math.floor((props.Height - insetY * 2) / spacing) + 1)
        local startX = math.floor((props.Width - (columns - 1) * spacing) / 2)
        for row = 0, rows - 1 do
            for column = 0, columns - 1 do
                local dot = create("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(startX + column * spacing, insetY + row * spacing),
                    Size = UDim2.fromOffset(size, size), BackgroundColor3 = Role[props.Role or "accent"], BorderSizePixel = 0, ZIndex = zIndex,
                }, groups[random:NextInteger(1, #groups)].Frame)
                corner(dot, UDim.new(1, 0))
            end
        end
    end)
    if not built then
        holder:Destroy()
        error(problem, 0)
    end
    return holder, groups
end

local function animateDots(groups, now)
    for _, group in ipairs(groups) do
        local wave = 0.5 + 0.5 * math.sin(now * group.Speed + group.Phase)
        group.Frame.GroupTransparency = 1 - (group.Floor + (group.Peak - group.Floor) * wave * wave)
    end
end

function Window:_register(section, card, searchText)
    local entry = {
        Card = card, Section = section, Tab = section.Tab, Hidden = false,
        Text = string.lower(tostring(searchText or "")),
    }
    table.insert(self.Searchable, entry)
    table.insert(section.Entries, entry)
    return entry
end

function Window:_onTheme(callback)
    table.insert(self.ThemeHooks, callback)
end

function Window:Clamp(position)
    local viewport = viewportSize()
    local absoluteX = position.X.Scale * viewport.X + position.X.Offset
    local absoluteY = position.Y.Scale * viewport.Y + position.Y.Offset
    local size = self.View.Window.AbsoluteSize
    local maxX = math.max(6, viewport.X - size.X - 6)
    local maxY = math.max(6, viewport.Y - size.Y - 6)
    local x = math.clamp(absoluteX, 6, maxX)
    local y = math.clamp(absoluteY, 6, maxY)
    return UDim2.new(position.X.Scale, x - position.X.Scale * viewport.X, position.Y.Scale, y - position.Y.Scale * viewport.Y)
end

function Window:UpdateScale(instant)
    local viewport = viewportSize()
    local M = self.M
    local target
    if self.UserScale then
        local height = self.CurrentHeight or M.MaxHeight
        local fit = math.min((viewport.X - 12) / M.Width, (viewport.Y - 12) / height)
        local low = self:_scaleLimits()
        target = math.max(low, math.min(self.UserScale, fit))
    elseif M.Compact then
        local shortSide = math.min(viewport.X, viewport.Y)
        target = math.clamp(math.min(shortSide / 520, (viewport.X - 24) / M.Width, 0.9), 0.62, 0.9)
    else
        local height = self.CurrentHeight or M.MaxHeight
        local fit = math.min((viewport.X - 24) / M.Width, (viewport.Y - 24) / height)
        target = math.clamp(math.min(fit, math.clamp(viewport.Y / 1080, 0.74, 1.15)), 0.6, 1.15)
    end
    self.ScaleValue = target
    if self.View.NotificationScale then self.View.NotificationScale.Scale = M.Compact and target or 1 end
    if instant then
        self.View.Scale.Scale = target
    else
        tween(self.View.Scale, Theme.tweenMed, { Scale = target })
    end
    return target
end

function Window:_scaleLimits()
    if self.M.Compact then return 0.5, 1.2 end
    return 0.6, 1.5
end

function Window:SetUserScale(scale, instant)
    if not self.CanScale then return nil end
    if scale == nil then
        self.UserScale = nil
    else
        local low, high = self:_scaleLimits()
        self.UserScale = math.clamp(tonumber(scale) or 1, low, high)
    end
    self:UpdateScale(instant == true)
    if instant == true then
        self.View.Window.Position = self:Clamp(self.View.Window.Position)
    else
        task.delay(Theme.tweenMed.Time + 0.03, function()
            if not self.Destroyed and not self.Moving then self.View.Window.Position = self:Clamp(self.View.Window.Position) end
        end)
    end
    self:_queueResize()
    return self.UserScale
end

function Window:GetScale()
    return self.ScaleValue, self.UserScale
end

function Window:_maxHeight()
    local M = self.M
    if not M.Compact then return M.MaxHeight end
    local fit = math.floor(viewportSize().Y * 0.82 / math.max(self.ScaleValue or 0.85, 0.01))
    return math.max(M.MinHeight, math.min(M.MaxHeight, fit))
end

function Window:GetContentHeight()
    local M = self.M
    return self:_maxHeight() - M.Header - M.Nav - M.Pad - 8
end

function Window:_desiredHeight()
    local M = self.M
    if self.Minimized then return M.Header end
    local tab = self.ActiveTab
    if not tab then return M.MinHeight end
    local scale = math.max(self.View.Scale.Scale, 0.01)
    local content = tab.Layout.AbsoluteContentSize.Y / scale + M.Pad + 8
    local height = M.Header + M.Nav + content
    return math.clamp(math.ceil(height - 0.02), M.MinHeight, self:_maxHeight())
end

function Window:Resize(instant)
    if self.Destroyed then return end
    if not self.Minimized then
        for _, fit in ipairs(self.Fitters) do safeCall(fit) end
    end
    if self.Moving and not instant then
        self.ResizeLater = true
        return
    end
    local height = self:_desiredHeight()
    self.CurrentHeight = height
    local size = UDim2.new(0, self.M.Width, 0, height)
    if instant then
        self.View.Window.Size = size
        self.View.Window.Position = self:Clamp(self.View.Window.Position)
        return
    end
    if self.View.Window.Size == size then return end
    local resize = tween(self.View.Window, Theme.tweenMed, { Size = size })
    resize.Completed:Connect(function()
        if not self.Destroyed and not self.Moving then self.View.Window.Position = self:Clamp(self.View.Window.Position) end
    end)
end

function Window:_queueResize()
    if self.ResizeQueued or self.Destroyed then return end
    self.ResizeQueued = true
    task.defer(function()
        self.ResizeQueued = false
        if not self.Destroyed then self:Resize(false) end
    end)
end

function Window:SetMinimized(value, instant)
    local before = self.Minimized
    self.Minimized = value == true
    local view = self.View
    local function settle()
        view.Nav.Visible = not self.Minimized
        view.Content.Visible = not self.Minimized
    end
    self.FoldToken = (self.FoldToken or 0) + 1
    local token = self.FoldToken
    if self.Minimized and not before and not instant and Motion.On then
        task.delay(Theme.tweenMed.Time + 0.02, function()
            if self.FoldToken == token and not self.Destroyed then settle() end
        end)
    else
        settle()
    end
    if view.ResizeGrip then view.ResizeGrip.Visible = not self.Minimized end
    if view.FadeBottom then view.FadeBottom.Visible = not self.Minimized end
    if view.DotMatrix then
        local dots = UDim2.new(1, 0, 0, self.Minimized and self.M.Header or view.DotHeight)
        if instant then view.DotMatrix.Size = dots else tween(view.DotMatrix, Theme.tweenMed, { Size = dots }) end
    end
    setIcon(view.MinimizeIcon, self.Minimized and "plus" or "minus")
    self:_hideTooltip()
    self:Resize(instant)
    if before and not self.Minimized and not instant and self.ActiveTab then self:_enter(self.ActiveTab, 1) end
    if not instant then safeCall(self.Options.OnMinimizedChanged, self.Minimized) end
end

function Window:_settle()
    local view = self.View
    self.Moving = false
    for _, move in ipairs(self.Moves or {}) do move:Cancel() end
    self.Moves = nil
    view.Window.Visible = self.Visible
    if self.ScaleValue then view.Scale.Scale = self.ScaleValue end
    if self.RestPosition then view.Window.Position = self.RestPosition end
    self.RestPosition = nil
    if self.ResizeLater then
        self.ResizeLater = false
        self:_queueResize()
    end
end

function Window:SetVisible(visible, instant)
    visible = visible ~= false
    local before, view = self.Visible, self.View
    self.Visible = visible
    if view.Shadow then view.Shadow.Visible = visible end
    if self.TradePanel then self.TradePanel.Gui.Enabled = visible end
    if self.ListPanel then self.ListPanel.Frame.Visible = visible end
    for _, panel in pairs(self.ChatPanels or {}) do
        if not panel.Closed and panel.Frame.Parent then
            if visible and panel.Tucked then
                panel.Tucked, panel.Frame.Visible = nil, true
            elseif not visible and panel.Frame.Visible then
                panel.Tucked, panel.Frame.Visible = true, false
            end
        end
    end
    if not visible and self.Viewer then self.Viewer:Close(true) end
    self:_hideTooltip()
    self.ShowToken = (self.ShowToken or 0) + 1
    local token, frame, scale = self.ShowToken, view.Window, view.Scale
    if instant or not Motion.On or before == visible or not self.ScaleValue then
        self:_settle()
        view.Reopen.Visible = not visible
        return
    end
    local small, screen = self.ScaleValue * 0.14, viewportSize()
    local far = UDim2.fromOffset(screen.X / 2 - self.M.Width * small / 2, view.Reopen.Position.Y.Offset - (self.CurrentHeight or self.M.MinHeight) * small / 2)
    self.RestPosition = self.RestPosition or frame.Position
    if visible then
        if not self.Moving then frame.Position, scale.Scale = far, small end
        self.Moving = true
        frame.Visible = true
        pop(view.Reopen, false, 0.7)
        self.Moves = { tween(scale, Theme.tweenSlide, { Scale = self.ScaleValue }), tween(frame, Theme.tweenSlide, { Position = self.RestPosition }) }
    else
        self.Moving = true
        self.Moves = { tween(scale, Theme.tweenHide, { Scale = small }), tween(frame, Theme.tweenHide, { Position = far }) }
    end
    task.delay(visible and Theme.tweenSlide.Time or Theme.tweenHide.Time, function()
        if self.Destroyed or self.ShowToken ~= token then return end
        self:_settle()
        if not visible then pop(view.Reopen, true, 0.55) end
    end)
end

function Window:Toggle()
    self:SetVisible(not self.Visible)
end

function Window:_paintTab(tab, instant)
    local active = self.ActiveTab == tab
    local hovered = tab.Hovered and not active
    setRole(tab.Icon, iconColorProperty(tab.Icon), active and "accentText" or (hovered and "text" or "muted"), instant)
    local captionTransparency, hoverTransparency = active and 0 or 1, hovered and 0.93 or 1
    if instant then
        if tab.Caption then tab.Caption.TextTransparency = captionTransparency end
        tab.Hover.BackgroundTransparency = hoverTransparency
    else
        if tab.Caption then tween(tab.Caption, active and Theme.tweenMed or Theme.tweenFast, { TextTransparency = captionTransparency }) end
        tween(tab.Hover, Theme.tweenFast, { BackgroundTransparency = hoverTransparency })
    end
end

function Window:_refreshFades(instant)
    local view, tab = self.View, self.ActiveTab
    if not view.FadeBottom or not tab then return end
    local page = tab.Page
    local rest = page.AbsoluteCanvasSize.Y - page.AbsoluteWindowSize.Y - page.CanvasPosition.Y
    local states = { FadeBottom = rest > 5, FadeTop = page.CanvasPosition.Y > 3 }
    if tab.NoFade then states.FadeBottom = false end
    for name, on in pairs(states) do
        local fade = view[name]
        if fade and (instant or fade:GetAttribute("On") ~= on) then
            fade:SetAttribute("On", on)
            local transparency = on and 0 or 1
            if instant then fade.BackgroundTransparency = transparency else tween(fade, Theme.tweenFast, { BackgroundTransparency = transparency }) end
        end
    end
end

function Window:SelectTab(target, instant)
    local tab = type(target) == "table" and target or self.Tabs[math.clamp(math.floor(tonumber(target) or 1), 1, math.max(1, #self.Tabs))]
    if not tab then return end
    local previous = self.ActiveTab
    self.ActiveTab = tab
    for _, other in ipairs(self.Tabs) do
        other.Page.Visible = other == tab
        self:_paintTab(other, instant)
    end
    self:_layoutTabs(instant)
    self:_refreshCaption()
    for _, dropdown in ipairs(self.Dropdowns) do dropdown:SetOpen(false) end
    self:Resize(instant)
    self:_refreshFades(true)
    if instant or previous == tab then return end
    bump(tab.Icon, 0.7)
    self:_enter(tab, previous and previous.Index > tab.Index and -1 or 1)
end

function Window:_enter(tab, side)
    if not Motion.On or self.Destroyed then return end
    local number = 0
    for _, section in ipairs(tab.Sections) do
        if section.Frame.Visible then
            local info = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, math.min(number, 5) * 0.035)
            number = number + 1
            section.Content.Position = UDim2.fromOffset(30 * side, 0)
            tween(section.Content, info, { Position = UDim2.new() })
            section.TitleLabel.Position = UDim2.new(0, section.TitleX + 14 * side, 0, 0)
            tween(section.TitleLabel, info, { Position = UDim2.new(0, section.TitleX, 0, 0) })
        end
    end
    if self.View.PageCover and not self.Glass then
        self.View.PageCover.BackgroundTransparency = 0.05
        tween(self.View.PageCover, Theme.tweenSlide, { BackgroundTransparency = 1 })
    end
end

function Window:_refreshTitle()
    local title = tostring(self.Options.Title or Library.Name)
    local head, tail = title:match("^(.-)(%.[^%.]+)$")
    if not head or head == "" then head, tail = title:match("^(.*%S)(%s+%S+)$") end
    if not head or head == "" then
        self.View.Title.Text = escapeRichText(title)
        return
    end
    self.View.Title.Text = escapeRichText(head) .. string.format('<font color="#%s">%s</font>', colorHex(Theme.accent), escapeRichText(tail))
end

function Window:_refreshCaption()
    local view = self.View
    if not view.Mode then return end
    local named = view.UserName.Visible
    local note = ""
    if self.OnlineCount then
        note = self.OnlineCount == 1 and "1 user" or (self.OnlineCount .. " users")
    elseif not named then
        note = self.ActiveTab and self.ActiveTab.Subtitle or tostring(self.Options.Subtitle or "")
    end
    local dot = string.format('<font color="#%s">  ·  </font>', colorHex(Theme.dim))
    local color = self.StatusRole and Theme[self.StatusRole] or self.StatusColor or Theme.success
    if self.NoteText then note = self.NoteText end
    local text = (named and dot or "") .. string.format('<font color="#%s">%s</font>', colorHex(color), escapeRichText(self.StatusText or "Online"))
    if note ~= "" then text = text .. dot .. escapeRichText(note) end
    view.Mode.Text = text
end

function Window:SetStatus(text, tone, badge)
    self.StatusText = tostring(badge or text or "Online")
    self.StatusRole, self.StatusColor = toneRole(tone)
    if not self.StatusRole and not self.StatusColor then self.StatusRole = "success" end
    applyTone(self.View.StatusDot, "BackgroundColor3", tone, "success")
    if self.View.StatusPing then applyTone(self.View.StatusPing, "BackgroundColor3", tone, "success", true) end
    self:_refreshCaption()
end

function Window:SetOnlineCount(count)
    count = tonumber(count)
    self.OnlineCount = count and count >= 1 and math.floor(count) or nil
    self:_refreshCaption()
end

function Window:SetNote(text)
    self.NoteText = text ~= nil and tostring(text) or nil
    self:_refreshCaption()
end

function Window:SetSubtitle(text)
    self.Options.Subtitle = tostring(text or "")
    if self.ActiveTab and self.ActiveTab.SubtitleIsDefault then self.ActiveTab.Subtitle = self.Options.Subtitle end
    self:_refreshCaption()
end

function Window:SetUser(info)
    if type(info) ~= "table" then info = { Name = info } end
    local view = self.View
    if info.Name ~= nil then
        view.UserName.Text = tostring(info.Name)
        view.UserName.Visible = view.UserName.Text ~= ""
        view.AvatarLetter.Text = string.upper(string.match(view.UserName.Text, "%w") or "Z")
    end
    if info.Avatar ~= nil then view.Avatar.Image = tostring(info.Avatar) end
    if info.Visible ~= nil then
        local visible = info.Visible ~= false
        view.UserChip.Visible = visible
        view.UserName.Visible = visible and view.UserName.Text ~= ""
        local left = visible and view.TitleLeft or (view.TitleLeft - self.M.Avatar - 12)
        view.TitleBlock.Position = UDim2.new(0, left, 0, 0)
        view.TitleBlock.Size = UDim2.new(1, -(left + view.ControlsWidth + 10), 1, 0)
    end
    self.User = info
    self:_refreshCaption()
end

function Window:SetTheme(name)
    return Library.SetTheme(name)
end

function Window:_setGlass(enabled)
    enabled = enabled == true
    if self.Glass == enabled then return end
    self.Glass = enabled
    self.CardTransparency = enabled and Theme.glassTransparency or Theme.cardTransparency
    if self.View.Scrim then tween(self.View.Scrim, Theme.tweenMed, { BackgroundTransparency = enabled and 0 or 1 }) end
    for index = #self.Cards, 1, -1 do
        local card = self.Cards[index]
        if not card.Parent then
            table.remove(self.Cards, index)
        elseif not card:GetAttribute("Bare") then
            tween(card, Theme.tweenMed, { BackgroundTransparency = self.CardTransparency })
        end
    end
end

local function sheetPlayer(parent, sheets, props)
    if type(sheets) ~= "table" or type(sheets.Images) ~= "table" or #sheets.Images == 0 then return nil end
    local size, layers, places = Vector2.new(sheets.Width, sheets.Height), {}, {}
    for number, asset in ipairs(sheets.Images) do
        local plan = sheets.Plan[number]
        layers[number] = create("ImageLabel", {
            Name = "Sheet" .. number, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset, ImageRectSize = size, ImageRectOffset = Vector2.zero,
            ImageTransparency = props.Transparency or 0, ScaleType = props.ScaleType or Enum.ScaleType.Fit, ZIndex = props.ZIndex or 8, Visible = number == 1,
        }, parent)
        corner(layers[number], props.Corner or UDim.new(0, 8))
        for index = 0, plan[3] - 1 do
            table.insert(places, { number, Vector2.new((index % plan[1]) * size.X, math.floor(index / plan[1]) * size.Y) })
        end
    end
    local player = { Layers = layers, Index = 1, Elapsed = 0, Delay = math.max(0.02, tonumber(sheets.Delay) or 0.1), Count = #places }
    function player:Step(delta, speed)
        self.Elapsed = self.Elapsed + delta
        local wait = self.Delay * (speed or 1)
        if self.Elapsed < wait or #places < 2 then return end
        local steps = math.floor(self.Elapsed / wait)
        self.Elapsed = self.Elapsed - steps * wait
        local before = places[self.Index]
        self.Index = (self.Index - 1 + steps) % #places + 1
        local now = places[self.Index]
        if now[1] ~= before[1] then
            layers[before[1]].Visible = false
            layers[now[1]].Visible = true
        end
        layers[now[1]].ImageRectOffset = now[2]
    end
    return player
end

function Window:StopBackgroundFrames()
    local playback = self.BackgroundFrames
    self.BackgroundFrames = nil
    if not playback then return end
    if playback.Connection then playback.Connection:Disconnect() end
    if playback.Holder and playback.Holder.Parent then playback.Holder:Destroy() end
end

function Window:SetBackgroundFrames(frames, delays, strength)
    local background = self.View.Background
    if self.Destroyed or not background or type(frames) ~= "table" or #frames == 0 then return false end
    self:StopBackgroundFrames()
    background.Image = ""
    background.ImageTransparency = 1
    local transparency = Theme.backgroundStrengths[strength] or Theme.backgroundStrengths.Medium
    local holder = create("Frame", {
        Name = "BackgroundFrames", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = background.ZIndex,
    }, background)
    local layers = {}
    for index, asset in ipairs(frames) do
        layers[index] = create("ImageLabel", {
            Name = "Frame" .. index, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset,
            ImageTransparency = transparency, ScaleType = Enum.ScaleType.Crop, ZIndex = background.ZIndex, Visible = index == 1,
        }, holder)
        corner(layers[index], UDim.new(0, WindowRadius))
    end
    local playback = { Holder = holder, Layers = layers, Delays = type(delays) == "table" and delays or {}, Index = 1, Elapsed = 0, Speed = 1 }
    self.BackgroundFrames = playback
    if #layers > 1 then
        playback.Connection = connect(self, RunService.RenderStepped, function(delta)
            if self.BackgroundFrames ~= playback or not holder.Parent then
                playback.Connection:Disconnect()
                return
            end
            playback.Elapsed = playback.Elapsed + delta
            local frameTime = math.max(0.02, (tonumber(playback.Delays[playback.Index]) or 0.1) * playback.Speed)
            if playback.Elapsed >= frameTime then
                playback.Elapsed = math.min(playback.Elapsed - frameTime, 0.5)
                layers[playback.Index].Visible = false
                playback.Index = playback.Index % #layers + 1
                layers[playback.Index].Visible = true
            end
        end)
    end
    self:_setGlass(true)
    return true
end

function Window:SetBackgroundSheets(sheets, strength)
    local background = self.View.Background
    if self.Destroyed or not background or type(sheets) ~= "table" then return false end
    self:StopBackgroundFrames()
    background.Image = ""
    background.ImageTransparency = 1
    local holder = create("Frame", {
        Name = "BackgroundFrames", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = background.ZIndex,
    }, background)
    local player = sheetPlayer(holder, sheets, {
        Transparency = Theme.backgroundStrengths[strength] or Theme.backgroundStrengths.Medium, ScaleType = Enum.ScaleType.Crop, ZIndex = background.ZIndex, Corner = UDim.new(0, WindowRadius),
    })
    if not player then
        holder:Destroy()
        return false
    end
    local playback = { Holder = holder, Layers = player.Layers, Speed = 1 }
    self.BackgroundFrames = playback
    playback.Connection = connect(self, RunService.RenderStepped, function(delta)
        if self.BackgroundFrames ~= playback or not holder.Parent then
            playback.Connection:Disconnect()
            return
        end
        if self.Visible ~= false then player:Step(delta, playback.Speed) end
    end)
    self:_setGlass(true)
    return true
end

function Window:SetBackgroundSpeed(factor)
    if self.BackgroundFrames then self.BackgroundFrames.Speed = math.max(0.1, tonumber(factor) or 1) end
end

function Window:SetBackgroundStrength(strength)
    local transparency = Theme.backgroundStrengths[strength] or Theme.backgroundStrengths.Medium
    local playback = self.BackgroundFrames
    if playback then
        for _, layer in ipairs(playback.Layers) do layer.ImageTransparency = transparency end
    elseif self.View.Background and self.View.Background.Image ~= "" then
        tween(self.View.Background, Theme.tweenMed, { ImageTransparency = transparency })
    end
end

function Window:SetBackground(image, strength)
    local background = self.View.Background
    if self.Destroyed or not background then return end
    self:StopBackgroundFrames()
    if type(image) == "string" and image ~= "" then
        if background.Image ~= image then background.ImageTransparency = 1 end
        background.Image = image
        tween(background, Theme.tweenMed, {
            ImageTransparency = Theme.backgroundStrengths[strength] or Theme.backgroundStrengths.Medium,
        })
        self:_setGlass(true)
    else
        background.Image = ""
        background.ImageTransparency = 1
        self:_setGlass(false)
    end
end

local function topInset()
    local ok, inset = pcall(function() return getService.GuiService:GetGuiInset() end)
    return ok and typeof(inset) == "Vector2" and inset.Y or 58
end

function Window:_showTooltip(anchor, text)
    local tip = self.View.Tooltip
    if not tip or self.M.Compact or not anchor or not anchor.Parent or text == "" then return end
    local scale = math.max(self.View.Scale.Scale, 0.01)
    if self.View.TooltipScale then self.View.TooltipScale.Scale = scale end
    self.View.TooltipText.Text = text
    local width = (measureText(self, text, Fonts.SemiBold, 12) + 22) * scale
    local height = 26 * scale
    local screen = viewportSize()
    local inset = topInset()
    local position, size = anchor.AbsolutePosition, anchor.AbsoluteSize
    local x = math.clamp(position.X + size.X / 2, width / 2 + 6, math.max(width / 2 + 6, screen.X - width / 2 - 6))
    local y = position.Y + inset + size.Y + 6 * scale
    if y + height > screen.Y - 4 then y = position.Y + inset - height - 6 * scale end
    tip.Position = UDim2.fromOffset(math.floor(x), math.floor(math.max(2, y)))
    if Motion.On and not tip.Visible and self.View.TooltipScale then
        self.View.TooltipScale.Scale = scale * 0.82
        tween(self.View.TooltipScale, Theme.tweenPop, { Scale = scale })
    end
    tip.Visible = true
end

function Window:_hideTooltip()
    if self.View.Tooltip then self.View.Tooltip.Visible = false end
end

local NoticeIcons = { success = "circle-check", warning = "triangle-alert", error = "circle-x", info = "info" }

local function noticeOffscreen(window)
    local scale = window.View.NotificationScale and window.View.NotificationScale.Scale or 1
    return UDim2.new(0, viewportSize().X / math.max(scale, 0.01), window.M.Compact and 0 or 1, 0)
end

function Window:DismissNotification(entry)
    if not entry or entry.Closed then return end
    entry.Closed = true
    for _, connection in ipairs(entry.Connections or {}) do connection:Disconnect() end
    if entry.ProgressTween then entry.ProgressTween:Cancel() end
    if entry.Key and self.NotificationKeys[entry.Key] == entry then self.NotificationKeys[entry.Key] = nil end
    local index = table.find(self.Notifications, entry)
    if index then table.remove(self.Notifications, index) end
    local holder = entry.Holder
    if not holder or not holder.Parent then return end
    if self.Destroyed or not entry.Shown then
        holder:Destroy()
        return
    end
    tween(entry.Card, Theme.tweenNoticeOut, { Position = noticeOffscreen(self) })
    tween(holder, Theme.tweenNoticeOut, { Size = UDim2.new(1, 0, 0, -10) })
    task.delay(Theme.tweenNoticeOut.Time, function()
        if holder.Parent then holder:Destroy() end
    end)
end

function Window:_notificationList()
    if self.View.Notifications then return self.View.Notifications end
    local top = self.M.Compact
    local list = create("Frame", {
        Name = "Notifications", AnchorPoint = Vector2.new(1, top and 0 or 1),
        Position = top and UDim2.new(1, -12, 0, topInset() + 8) or UDim2.new(1, -18, 1, -18),
        Size = UDim2.new(1, -36, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 100,
    }, self.View.Gui)
    create("UISizeConstraint", { MaxSize = Vector2.new(350, math.huge) }, list)
    create("UIListLayout", {
        Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = top and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom,
    }, list)
    self.View.NotificationScale = create("UIScale", { Scale = self.M.Compact and (self.ScaleValue or 0.85) or 1 }, list)
    self.View.Notifications = list
    return list
end

local function noticeClose(parent, position)
    local close = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = position, Size = UDim2.fromOffset(24, 24),
        BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
        Text = "", ZIndex = 6,
    }, parent)
    corner(close, UDim.new(1, 0))
    iconObject(close, "x", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 14),
        Color = Role.muted, ZIndex = 7,
    })
    return close
end

local function noticeBadge(parent, icon, role, size)
    local badge = create("Frame", {
        Size = UDim2.fromOffset(size, size), BackgroundColor3 = Role[role], BackgroundTransparency = 0.86, BorderSizePixel = 0, ZIndex = 3,
    }, parent)
    corner(badge, UDim.new(0, math.floor(size * 0.32)))
    stroke(badge, role, 1, 0.72)
    iconObject(badge, icon, {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(math.floor(size * 0.52), math.floor(size * 0.52)),
        Color = Role[role], ZIndex = 4,
    })
    return badge
end

function Window:Notify(options)
    if self.Destroyed or not self.View.Gui or not self.View.Gui.Parent then return nil end
    options = type(options) == "table" and options or { Content = tostring(options or "") }
    local key = options.Key and tostring(options.Key)
    if key then self:DismissNotification(self.NotificationKeys[key]) end
    while #self.Notifications >= 3 do self:DismissNotification(self.Notifications[1]) end
    local list = self:_notificationList()
    local kind = (options.Type == "success" or options.Type == "warning" or options.Type == "error") and options.Type or "info"
    local toneRoleName = kind == "error" and "danger" or kind
    local duration = tonumber(options.Duration) or 6
    if duration ~= duration then duration = 6 end
    duration = math.clamp(duration, 2, options.Actions and 30 or 15)
    local content = tostring(options.Content or options.Message or "")
    if #content > 240 then content = content:sub(1, 237) .. "..." end
    self.NotificationOrder = self.NotificationOrder + 1
    local entry = { Key = key, Connections = {} }
    local actions = type(options.Actions) == "table" and #options.Actions > 0 and options.Actions or nil
    local pressable = actions ~= nil or type(options.OnClick) == "function"
    local holder = create("Frame", {
        Name = "Notice", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
        LayoutOrder = self.NotificationOrder,
    }, list)
    local card = create("Frame", {
        AnchorPoint = Vector2.new(0, self.M.Compact and 0 or 1), Position = noticeOffscreen(self), Size = UDim2.new(1, 0, 0, 80),
        BackgroundColor3 = Role.surface, BackgroundTransparency = 0, BorderSizePixel = 0, Active = true,
    }, holder)
    corner(card, UDim.new(0, 16))
    edge(card, "strokeStrong", "stroke")
    shadow(card, { Blur = 36, Y = 14, Spread = -6, Transparency = 0.4, ZIndex = -2 })
    shadow(card, { Blur = 8, Y = 2, Transparency = 0.6 })
    light(card, { Role = toneRoleName, Corner = 16, Strength = 0.17, Offset = Vector2.new(-0.5, -0.5), Scale = 1.7, ZIndex = 1 })
    local dotWidth = 132
    local dotsOk, _, noticeDots = pcall(dotField, card, {
        Name = "Dots", Position = UDim2.new(1, -dotWidth, 0, 34), Size = UDim2.new(0, dotWidth, 1, -54),
        Width = dotWidth, Height = 160, Spacing = 12, Inset = 7, DotSize = 3, Groups = self.M.Compact and 2 or 3,
        Seed = 11 + self.NotificationOrder * 7, Role = toneRoleName, Rotation = 0, ZIndex = 1,
        Mask = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 0.95), NumberSequenceKeypoint.new(1, 0.35),
        }),
    })
    if not dotsOk or type(noticeDots) ~= "table" then noticeDots = {} end
    local body = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 2,
    }, card)
    local function fitCard()
        local scale = self.View.NotificationScale and self.View.NotificationScale.Scale or 1
        card.Size = UDim2.new(1, 0, 0, math.ceil(body.AbsoluteSize.Y / math.max(scale, 0.01)))
    end
    padding(body, 14, 12, 14, 13)
    create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, body)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 2,
    }, body)
    noticeBadge(row, options.Icon or NoticeIcons[kind], toneRoleName, 36)
    local column = create("Frame", {
        Position = UDim2.new(0, 48, 0, 0), Size = UDim2.new(1, -48, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, ZIndex = 3,
    }, row)
    create("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, column)
    local titleRow = create("Frame", { Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 3 }, column)
    label(titleRow, tostring(options.Title or Library.Name):sub(1, 100), {
        Size = UDim2.new(1, -74, 1, 0), Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = 15,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4,
    })
    label(titleRow, os.date("%H:%M"), {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -28, 0, 0), Size = UDim2.new(0, 44, 1, 0),
        TextSize = 12, TextColor3 = Role.dim, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 4,
    })
    local close = noticeClose(titleRow, UDim2.new(1, 2, 0.5, 0))
    if options.Code and tostring(options.Code) ~= "" then
        local chip = create("Frame", {
            Size = UDim2.new(0, 0, 0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role[toneRoleName],
            BackgroundTransparency = 0.88, BorderSizePixel = 0, LayoutOrder = 2, ZIndex = 4,
        }, column)
        corner(chip, UDim.new(0, 8))
        stroke(chip, toneRoleName, 1, 0.7)
        padding(chip, 9, 9, 0, 0)
        create("UISizeConstraint", { MaxSize = Vector2.new(250, 26) }, chip)
        label(chip, tostring(options.Code):sub(1, 60), {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(),
            FontFace = Fonts.Bold, TextSize = 13, TextColor3 = Role[toneRoleName], TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
        })
    end
    if content ~= "" then
        label(column, content, {
            Size = UDim2.new(1, -72, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), LayoutOrder = 3,
            FontFace = Fonts.Regular, TextSize = 13, TextColor3 = Role.textSoft, TextWrapped = true, RichText = false, ZIndex = 4,
        })
    end
    if type(options.OnClick) == "function" then
        local hit = create("TextButton", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 1,
        }, card)
        table.insert(entry.Connections, hit.Activated:Connect(function()
            self:DismissNotification(entry)
            safeCall(options.OnClick)
        end))
    end
    if actions then
        local bar = create("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = 2, ZIndex = 4 }, body)
        for index, action in ipairs(actions) do
            Library.BuildButton({ M = self.M, Connections = entry.Connections }, bar, {
                Title = action.Title, Variant = action.Variant, TextSize = 13, ZIndex = 5,
                Size = UDim2.new(1 / #actions, -8 * (#actions - 1) / #actions, 1, 0), Position = UDim2.new((index - 1) / #actions, (index - 1) * 8 / #actions, 0, 0),
                Callback = function()
                    self:DismissNotification(entry)
                    safeCall(action.Callback)
                end,
            })
        end
    end
    local track = create("Frame", {
        Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = Role.raised, BorderSizePixel = 0, LayoutOrder = 3, ZIndex = 3,
    }, body)
    corner(track, UDim.new(1, 0))
    local fill = create("Frame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Role[toneRoleName], BorderSizePixel = 0, ZIndex = 4,
    }, track)
    corner(fill, UDim.new(1, 0))
    entry.Card, entry.Holder = card, holder
    table.insert(self.Notifications, entry)
    if key then self.NotificationKeys[key] = entry end
    local function measure()
        local scale = self.View.NotificationScale and self.View.NotificationScale.Scale or 1
        return card.AbsoluteSize.Y / math.max(scale, 0.01)
    end
    entry.ProgressTween = TweenService:Create(fill, TweenInfo.new(duration, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 1, 0) })
    entry.ProgressTween.Completed:Connect(function(state)
        if state == Enum.PlaybackState.Completed then self:DismissNotification(entry) end
    end)
    local dotElapsed = 0
    table.insert(entry.Connections, RunService.Heartbeat:Connect(function(delta)
        dotElapsed = dotElapsed + delta
        if dotElapsed < 1 / 30 then return end
        dotElapsed = 0
        animateDots(noticeDots, os.clock())
    end))
    table.insert(entry.Connections, close.Activated:Connect(function() self:DismissNotification(entry) end))
    table.insert(entry.Connections, close.MouseEnter:Connect(function() tween(close, Theme.tweenFast, { BackgroundTransparency = 0 }) end))
    table.insert(entry.Connections, close.MouseLeave:Connect(function() tween(close, Theme.tweenFast, { BackgroundTransparency = 1 }) end))
    table.insert(entry.Connections, card.MouseEnter:Connect(function()
        if entry.Shown and not entry.Closed then entry.ProgressTween:Pause() end
    end))
    table.insert(entry.Connections, card.MouseLeave:Connect(function()
        if entry.Shown and not entry.Closed then entry.ProgressTween:Play() end
    end))
    table.insert(entry.Connections, card.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch and not pressable then self:DismissNotification(entry) end
    end))
    table.insert(entry.Connections, body:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitCard))
    table.insert(entry.Connections, card:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if entry.Shown and not entry.Closed then tween(holder, Theme.tweenFast, { Size = UDim2.new(1, 0, 0, measure()) }) end
    end))
    fitCard()
    task.spawn(function()
        task.wait()
        if entry.Closed or not card.Parent then return end
        fitCard()
        entry.Shown = true
        tween(holder, Theme.tweenNoticeIn, { Size = UDim2.new(1, 0, 0, measure()) })
        tween(card, Theme.tweenNoticeIn, { Position = UDim2.new(0, 0, self.M.Compact and 0 or 1, 0) })
        entry.ProgressTween:Play()
    end)
    return entry
end

function Window:_announcementList()
    if self.View.Announcements and self.View.Announcements.Parent then return self.View.Announcements end
    local list = create("Frame", {
        Name = "Announcements", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, topInset() + 12),
        Size = UDim2.new(1, -40, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 110,
    }, self.View.Gui)
    create("UISizeConstraint", { MaxSize = Vector2.new(480, math.huge) }, list)
    create("UIListLayout", {
        Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }, list)
    create("UIScale", { Scale = self.M.Compact and (self.ScaleValue or 0.85) or 1 }, list)
    self.View.Announcements = list
    return list
end

function Window:Announce(options)
    if self.Destroyed or not self.View.Gui or not self.View.Gui.Parent then return nil end
    options = type(options) == "table" and options or { Content = tostring(options or "") }
    local content = tostring(options.Content or ""):sub(1, 240)
    if content == "" then return nil end
    local list = self:_announcementList()
    for _, old in ipairs(list:GetChildren()) do
        if old.Name == "Announcement" and #list:GetChildren() > 4 then old:Destroy() end
    end
    local duration = math.clamp(tonumber(options.Duration) or 12, 3, 30)
    self.NotificationOrder = self.NotificationOrder + 1
    local holder = create("Frame", {
        Name = "Announcement", Size = UDim2.new(1, 0, 0, 80), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = self.NotificationOrder, ZIndex = 111,
    }, list)
    local card = create("Frame", {
        Position = UDim2.fromOffset(0, -180), Size = UDim2.new(1, 0, 0, 80), BackgroundColor3 = Role.surface, BorderSizePixel = 0, ZIndex = 111,
    }, holder)
    corner(card, UDim.new(0, 18))
    edge(card, "accent", "stroke", 1.2)
    shadow(card, { Blur = 44, Y = 18, Spread = -8, Transparency = 0.38, ZIndex = -2 })
    shadow(card, { Role = "fillBottom", Blur = 40, Y = 6, Spread = -10, Transparency = 0.68, ZIndex = -3 })
    light(card, { Role = "accent", Corner = 18, Strength = 0.2, Offset = Vector2.new(-0.5, -0.5), Scale = 1.8, ZIndex = 1 })
    local body = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 2,
    }, card)
    padding(body, 16, 14, 14, 14)
    create("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, body)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 2,
    }, body)
    noticeBadge(row, options.Icon or "megaphone", "accent", 40)
    local column = create("Frame", {
        Position = UDim2.new(0, 54, 0, 1), Size = UDim2.new(1, -84, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, ZIndex = 3,
    }, row)
    create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, column)
    sectionLabel(column, options.Title or "Announcement", {
        Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(), TextColor3 = Role.accentText, LayoutOrder = 1, ZIndex = 4,
    })
    label(column, content, {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), FontFace = Fonts.Medium,
        TextSize = 15, TextWrapped = true, RichText = false, LayoutOrder = 2, ZIndex = 4,
    })
    local close = noticeClose(row, UDim2.new(1, 2, 0, 12))
    local track = create("Frame", {
        Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = Role.raised, BorderSizePixel = 0, LayoutOrder = 2, ZIndex = 3,
    }, body)
    corner(track, UDim.new(1, 0))
    local fill = create("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Role.accent, BorderSizePixel = 0, ZIndex = 4 }, track)
    corner(fill, UDim.new(1, 0))
    local closed = false
    local connections = {}
    local function fitCard()
        local scale = list:FindFirstChildOfClass("UIScale")
        local height = math.ceil(body.AbsoluteSize.Y / math.max(scale and scale.Scale or 1, 0.01))
        card.Size, holder.Size = UDim2.new(1, 0, 0, height), UDim2.new(1, 0, 0, height)
    end
    table.insert(connections, body:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitCard))
    fitCard()
    local function dismiss()
        if closed then return end
        closed = true
        for _, connection in ipairs(connections) do connection:Disconnect() end
        if not holder.Parent then return end
        tween(card, Theme.tweenNoticeOut, { Position = UDim2.fromOffset(0, -(card.AbsoluteSize.Y + topInset() + 60)) })
        task.delay(Theme.tweenNoticeOut.Time, function()
            if holder.Parent then holder:Destroy() end
        end)
    end
    table.insert(connections, close.Activated:Connect(dismiss))
    table.insert(connections, close.MouseEnter:Connect(function() tween(close, Theme.tweenFast, { BackgroundTransparency = 0 }) end))
    table.insert(connections, close.MouseLeave:Connect(function() tween(close, Theme.tweenFast, { BackgroundTransparency = 1 }) end))
    tween(card, Theme.tweenNoticeIn, { Position = UDim2.new() })
    local progress = tween(fill, TweenInfo.new(duration, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 1, 0) })
    progress.Completed:Connect(function(state)
        if state == Enum.PlaybackState.Completed then dismiss() end
    end)
    return { Dismiss = dismiss, Frame = holder }
end

function Window:Destroy()
    if self.Destroyed then return end
    self.Destroyed = true
    if self.TradePanel then self.TradePanel:Close(true) end
    if self.ListPanel then self.ListPanel:Close() end
    while #self.Notifications > 0 do self:DismissNotification(self.Notifications[1]) end
    for index = #self.Connections, 1, -1 do
        local connection = self.Connections[index]
        if connection then connection:Disconnect() end
        self.Connections[index] = nil
    end
    self.ThemeHooks = {}
    if self.View.Gui and self.View.Gui.Parent then self.View.Gui:Destroy() end
    if Library.Active == self then Library.Active = nil end
end

function Tab:SetBadge(tone)
    local on = tone ~= nil and tone ~= false
    if not self.Badge then
        if not on then return end
        self.Badge = create("Frame", {
            Name = "Badge", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, 0, 0, 1), Size = UDim2.fromOffset(8, 8),
            BackgroundColor3 = Role.success, BorderSizePixel = 0, ZIndex = 9,
        }, self.Icon)
        corner(self.Badge, UDim.new(1, 0))
        stroke(self.Badge, "field", 1.5)
    end
    if on and not self.Badge.Visible then bump(self.Badge, 0.2) end
    self.Badge.Visible = on
    if on then applyTone(self.Badge, "BackgroundColor3", tone, "success") end
end

function Tab:Section(options)
    options = type(options) == "table" and options or { Title = tostring(options or "") }
    local window = self.Window
    local M = window.M
    local section = setmetatable({
        Window = window, Tab = self, Entries = {}, Groups = {}, Order = 0, Collapsed = false,
        SearchTitle = string.lower(tostring(options.Title or "")),
    }, Section)
    local frame = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1,
        BorderSizePixel = 0, LayoutOrder = #self.Sections + 1, ZIndex = 3,
    }, self.Page)
    create("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }, frame)
    local titled = tostring(options.Title or "") ~= ""
    local collapsible = options.Collapsible ~= false and titled
    local header = create("TextButton", {
        Size = UDim2.new(1, 0, 0, M.Section), BackgroundTransparency = 1, AutoButtonColor = false, Text = "",
        LayoutOrder = 0, ZIndex = 4, Visible = titled,
    }, frame)
    local titleX = 4
    if options.Icon then
        iconObject(header, options.Icon, {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(16, 16),
            Color = Role.accent, ZIndex = 5,
        })
        titleX = 27
    end
    local titleLabel = sectionLabel(header, options.Title, {
        Position = UDim2.new(0, titleX, 0, 0), Size = UDim2.new(1, -(titleX + 34), 1, 0), TextSize = 12, TextColor3 = Role.textSoft,
    })
    local fold = create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(24, 24),
        BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = collapsible, ZIndex = 5,
    }, header)
    corner(fold, UDim.new(1, 0))
    local chevron = iconObject(fold, "chevron-down", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15),
        Color = Role.dim, ZIndex = 6,
    })
    local clip = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 4,
    }, frame)
    local content = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 4,
    }, clip)
    create("UIListLayout", { Padding = UDim.new(0, M.Gap), SortOrder = Enum.SortOrder.LayoutOrder }, content)
    section.Frame, section.Content, section.Chevron, section.Header, section.TitleLabel, section.TitleX, section.Side = frame, content, chevron, header, titleLabel, titleX, options.Side
    local foldRevision = 0
    local function releaseClip(visible)
        content.Visible = visible
        clip.Visible = visible
        clip.ClipsDescendants = false
        clip.Size = UDim2.new(1, 0, 0, 0)
        clip.AutomaticSize = Enum.AutomaticSize.Y
    end
    local function animateFold(open, revision)
        local scale = math.max(window.View.Scale.Scale, 0.01)
        local from = clip.Visible and clip.AbsoluteSize.Y / scale or 0
        clip.AutomaticSize = Enum.AutomaticSize.None
        clip.Size = UDim2.new(1, 0, 0, from)
        clip.ClipsDescendants = true
        clip.Visible, content.Visible = true, true
        if open then task.wait() end
        if revision ~= foldRevision or window.Destroyed then return end
        tween(clip, Theme.tweenMed, { Size = UDim2.new(1, 0, 0, open and content.AbsoluteSize.Y / scale or 0) })
        task.wait(Theme.tweenMed.Time + 0.02)
        if revision == foldRevision and not window.Destroyed then releaseClip(open) end
    end
    function section:SetCollapsed(collapsed, instant)
        self.Collapsed = collapsed == true
        foldRevision = foldRevision + 1
        local rotation = self.Collapsed and 0 or 180
        if instant then
            self.Chevron.Rotation = rotation
            releaseClip(not self.Collapsed)
        else
            tween(self.Chevron, Theme.tweenMed, { Rotation = rotation })
            task.spawn(animateFold, not self.Collapsed, foldRevision)
        end
    end
    if collapsible then
        connect(window, header.Activated, function()
            section.ExpandedBySearch = false
            section:SetCollapsed(not section.Collapsed)
        end)
        connect(window, header.MouseEnter, function()
            setRole(titleLabel, "TextColor3", "text")
            setRole(chevron, iconColorProperty(chevron), "text")
            tween(fold, Theme.tweenFast, { BackgroundTransparency = 0 })
        end)
        connect(window, header.MouseLeave, function()
            setRole(titleLabel, "TextColor3", "textSoft")
            setRole(chevron, iconColorProperty(chevron), "dim")
            tween(fold, Theme.tweenFast, { BackgroundTransparency = 1 })
        end)
    end
    section:SetCollapsed(options.Opened == false and collapsible, true)
    table.insert(self.Sections, section)
    return section
end

function Section:SetVisible(visible)
    local before = self.Frame.Visible
    self.Frame.Visible = visible ~= false
    if visible ~= false and not before and Motion.On and self.Window.ActiveTab == self.Tab then
        self.Content.Position = UDim2.fromOffset((self.Side or 1) * 28, 0)
        tween(self.Content, Theme.tweenSlide, { Position = UDim2.new() })
    end
    self.Window:_queueResize()
end

function Section:_nextOrder()
    self.Order = self.Order + 1
    return self.Order
end

function Section:_surface(height)
    local window = self.Window
    local M = window.M
    local card = create("Frame", {
        Size = UDim2.new(1, 0, 0, height or 0), AutomaticSize = height and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
        BackgroundColor3 = Role.surface, BackgroundTransparency = window.CardTransparency, BorderSizePixel = 0,
        LayoutOrder = self:_nextOrder(), ZIndex = 4,
    }, self.Content)
    corner(card, UDim.new(0, M.Corner))
    local outline = edge(card, "strokeStrong", "stroke")
    local depth = shadow(card, { Blur = 16, Y = 6, Spread = -4, Transparency = 0.7 })
    table.insert(window.Cards, card)
    return card, outline, depth
end

function Section:_card(height)
    self.Group = nil
    return (self:_surface(height or self.Window.M.Row))
end

function Section:_group()
    if self.Group then return self.Group end
    local card, outline, depth = self:_surface()
    create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, card)
    local group = { Card = card, Outline = outline, Depth = depth, Inset = padding(card, 0, 0, 4, 4), Items = {} }
    self.Group = group
    table.insert(self.Groups, group)
    return group
end

function Section:_refreshGroup(group)
    local window = self.Window
    local previous
    local chrome, shown = false, false
    for _, item in ipairs(group.Items) do
        if item.Frame.Visible then
            shown = true
            if item.Kind == "row" or item.Kind == "status" then chrome = true end
        end
    end
    for _, item in ipairs(group.Items) do
        if item.Frame.Visible then
            if item.Divider then item.Divider.Visible = chrome and previous ~= nil end
            if item.Note then
                local side = chrome and 14 or 5
                item.Note.PaddingLeft, item.Note.PaddingRight = UDim.new(0, side), UDim.new(0, side)
                item.Note.PaddingTop = UDim.new(0, chrome and 11 or (previous and 8 or 2))
                item.Note.PaddingBottom = UDim.new(0, chrome and 12 or 2)
            end
            if item.Inset then
                local side = chrome and 14 or 0
                item.Inset.PaddingLeft, item.Inset.PaddingRight = UDim.new(0, side), UDim.new(0, side)
                item.Inset.PaddingTop = UDim.new(0, chrome and (previous == nil and 10 or previous.Kind == "row" and 2 or 10) or (previous and 8 or 0))
                item.Inset.PaddingBottom = UDim.new(0, chrome and 12 or 0)
            end
            previous = item
        end
    end
    group.Card.Visible = shown
    group.Card:SetAttribute("Bare", not chrome)
    group.Card.BackgroundTransparency = chrome and window.CardTransparency or 1
    group.Outline.Enabled = chrome
    if group.Depth then group.Depth.Enabled = chrome end
    local pad = UDim.new(0, chrome and 4 or 0)
    group.Inset.PaddingTop, group.Inset.PaddingBottom = pad, pad
end

function Section:_item(kind, className)
    local group = self:_group()
    local frame = create(className or "Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0,
        LayoutOrder = #group.Items + 1, ZIndex = 5,
    }, group.Card)
    if className == "TextButton" then
        frame.AutoButtonColor = false
        frame.Text = ""
    end
    local item = { Frame = frame, Kind = kind, Group = group, Section = self }
    if kind == "buttons" then
        item.Inset = padding(frame, 14, 14, 0, 12)
    else
        item.Divider = create("Frame", {
            Name = "Divider", Position = UDim2.new(0, 14, 0, 0), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Role.stroke,
            BorderSizePixel = 0, Visible = false, ZIndex = 5,
        }, frame)
    end
    table.insert(group.Items, item)
    self:_refreshGroup(group)
    return item
end

local function hasDescription(options)
    return type(options.Description) == "string" and options.Description ~= ""
end

function Section:_row(options, rightWidth, asButton)
    local M = self.Window.M
    local item = self:_item("row", asButton and "TextButton" or nil)
    if asButton then
        item.Hover = create("Frame", {
            Name = "Hover", Position = UDim2.new(0, 5, 0, 2), Size = UDim2.new(1, -10, 1, -4), BackgroundColor3 = Role.light,
            BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4,
        }, item.Frame)
        corner(item.Hover, UDim.new(0, M.Corner - 4))
    end
    local inner = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 6,
    }, item.Frame)
    padding(inner, 14, 14, 12, 12)
    create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, inner)
    local body = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, ZIndex = 5,
    }, inner)
    local described = hasDescription(options)
    local column = create("Frame", {
        Size = UDim2.new(1, -(rightWidth > 0 and rightWidth + 14 or 0), 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, ZIndex = 5,
    }, body)
    create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, column)
    local title = label(column, tostring(options.Title or ""), {
        Size = UDim2.new(1, 0, 0, described and 19 or asButton and 26 or rightWidth > 0 and 32 or 22), Position = UDim2.new(), FontFace = Fonts.Medium,
        TextSize = M.Text, TextColor3 = Role.text, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, ZIndex = 5,
    })
    local descriptionLabel
    if described then
        descriptionLabel = label(column, tostring(options.Description), {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), FontFace = Fonts.Regular,
            TextSize = M.Small, TextColor3 = Role.muted, TextWrapped = true, LineHeight = 1.06, LayoutOrder = 2, ZIndex = 5,
        })
    end
    local right = create("Frame", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, rightWidth, 1, 0),
        BackgroundTransparency = 1, ZIndex = 5,
    }, body)
    return item, right, title, descriptionLabel, inner
end

local function elementBase(entry, target)
    local item = type(target) == "table" and target or nil
    local card = item and item.Frame or target
    return {
        Frame = card,
        SetVisible = function(_, visible)
            entry.Hidden = visible == false
            card.Visible = not entry.Hidden
            if item then item.Section:_refreshGroup(item.Group) end
        end,
    }
end

local function hoverRow(window, item)
    connect(window, item.Frame.InputBegan, function(input)
        if pressed(input) then ripple(item.Hover, input, UDim.new(0, window.M.Corner - 4), "light", 0.9) end
    end)
    connect(window, item.Frame.MouseEnter, function() tween(item.Hover, Theme.tweenFast, { BackgroundTransparency = 0.965 }) end)
    connect(window, item.Frame.MouseLeave, function() tween(item.Hover, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
end

local function placeKnob(control, instant, stretch)
    local width = control.KnobSize + (stretch and 5 or 0)
    local goal = {
        Size = UDim2.fromOffset(width, control.KnobSize),
        Position = control.Value and UDim2.new(1, -(width + 3), 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
    }
    if instant then
        control.Knob.Size, control.Knob.Position = goal.Size, goal.Position
    else
        tween(control.Knob, stretch and Theme.tweenFast or Theme.tweenSpring, goal)
    end
end

local function setToggleVisual(control, enabled, instant)
    control.Value = enabled == true
    local on = control.Value
    setRole(control.Knob, "BackgroundColor3", on and "knobOn" or "knobOff", instant)
    if instant then
        control.Lit.BackgroundTransparency = on and 0 or 1
        control.TrackStroke.Transparency = on and 1 or 0
        if control.Glow then control.Glow.Transparency = on and 0.6 or 1 end
    else
        tween(control.Lit, Theme.tweenMed, { BackgroundTransparency = on and 0 or 1 })
        tween(control.TrackStroke, Theme.tweenFast, { Transparency = on and 1 or 0 })
        if on and control.Glow and Motion.On then control.Glow.Transparency = 0.1 end
        if control.Glow then tween(control.Glow, Theme.tweenMed, { Transparency = on and 0.6 or 1 }) end
    end
    placeKnob(control, instant, false)
end

function Section:Toggle(options)
    options = type(options) == "table" and options or { Title = tostring(options or "") }
    local window = self.Window
    local M = window.M
    local item, right = self:_row(options, M.ToggleW, true)
    local track = create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(M.ToggleW, M.ToggleH),
        BackgroundColor3 = Role.toggleOff, BorderSizePixel = 0, ZIndex = 6,
    }, right)
    corner(track, UDim.new(1, 0))
    local trackStroke = stroke(track, "strokeStrong")
    local glow = shadow(track, { Role = "fillBottom", Blur = 14, Y = 3, Spread = -1, Transparency = 1 })
    local lit = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.light, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6,
    }, track)
    corner(lit, UDim.new(1, 0))
    themedGradient(lit, { "fillTop", "fillBottom" }, { Rotation = 90 })
    local knob = create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(M.Knob, M.Knob),
        BackgroundColor3 = Role.knobOff, BorderSizePixel = 0, ZIndex = 7,
    }, track)
    corner(knob, UDim.new(1, 0))
    shadow(knob, { Blur = 5, Y = 2, Transparency = 0.62 })
    local entry = window:_register(self, item.Frame, tostring(options.Title or "") .. " " .. tostring(options.Description or ""))
    local control = elementBase(entry, item)
    control.Track, control.TrackStroke, control.Lit, control.Glow, control.Knob, control.KnobSize = track, trackStroke, lit, glow, knob, M.Knob
    setToggleVisual(control, options.Value, true)
    function control:Set(value, fire)
        setToggleVisual(self, value, false)
        if fire then safeCall(options.Callback, self.Value) end
    end
    function control:Get() return self.Value end
    connect(window, item.Frame.Activated, function() control:Set(not control.Value, true) end)
    connect(window, item.Frame.MouseButton1Down, function() placeKnob(control, false, true) end)
    connect(window, item.Frame.MouseLeave, function() placeKnob(control, false, false) end)
    hoverRow(window, item)
    return control
end

local ButtonTones = {
    default = "textSoft", danger = "danger", warning = "warning", success = "success", accent = "accentText", gold = "warning", info = "info",
}

local function buttonCard(window, parent, options, order)
    local M = window.M
    local variant = options.Variant or (options.Primary and "primary") or "default"
    local primary = variant == "primary"
    local toneRoleName = ButtonTones[variant] or "textSoft"
    local tinted = not primary and variant ~= "default" and ButtonTones[variant] ~= nil
    local radius = options.Radius or UDim.new(0, 11)
    local card = create("Frame", {
        Size = options.Size or UDim2.new(1, 0, 0, options.Height or M.Button), Position = options.Position or UDim2.new(),
        BackgroundColor3 = primary and Role.light or Role[tinted and toneRoleName or options.Fill or "raised"],
        BackgroundTransparency = tinted and 0.89 or 0, BorderSizePixel = 0, LayoutOrder = order or 0, ZIndex = options.ZIndex or 4,
    }, parent)
    corner(card, radius)
    local outline
    if primary then
        themedGradient(card, { "fillTop", "fillBottom" }, { Rotation = 90 })
        shadow(card, { Role = "fillBottom", Blur = 18, Y = 6, Spread = -4, Transparency = 0.62 })
        shadow(card, { Role = "light", Blur = 1, Y = 1, Transparency = 0.72, Inset = true, ZIndex = -2 })
    elseif tinted then
        outline = stroke(card, toneRoleName, 1, 0.7)
    else
        outline = stroke(card, "strokeStrong")
    end
    local shine = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.light, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5,
    }, card)
    corner(shine, radius)
    local control = { Frame = card, Outline = outline, Variant = variant, Enabled = true }
    local button = create("TextButton", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, AutoButtonColor = false, FontFace = primary and Fonts.Bold or Fonts.SemiBold,
        TextSize = options.TextSize or (M.Text - 1), TextColor3 = primary and Role.onAccent or Role[toneRoleName],
        Text = tostring(options.Title or ""), TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6,
    }, card)
    padding(button, 8, 8, 0, 0)
    if options.TextColor ~= nil then applyTone(button, "TextColor3", options.TextColor, primary and "onAccent" or toneRoleName, true) end
    control.Button = button
    local scale = create("UIScale", {}, button)
    local hoverLight, pressLight = primary and 0.86 or 0.94, primary and 0.94 or 0.975
    connect(window, button.MouseEnter, function()
        if not control.Enabled then return end
        tween(shine, Theme.tweenFast, { BackgroundTransparency = hoverLight })
        if variant == "default" then setRole(button, "TextColor3", "text") end
    end)
    connect(window, button.MouseLeave, function()
        tween(shine, Theme.tweenFast, { BackgroundTransparency = 1 })
        if variant == "default" and options.TextColor == nil and control.Enabled then setRole(button, "TextColor3", "textSoft") end
        tween(scale, Theme.tweenFast, { Scale = 1 })
    end)
    connect(window, button.MouseButton1Down, function()
        if not control.Enabled then return end
        tween(shine, Theme.tweenSnap, { BackgroundTransparency = pressLight })
        tween(scale, Theme.tweenSnap, { Scale = 0.96 })
    end)
    connect(window, button.MouseButton1Up, function()
        if control.Enabled then tween(shine, Theme.tweenFast, { BackgroundTransparency = hoverLight }) end
        tween(scale, Theme.tweenSpring, { Scale = 1 })
    end)
    connect(window, button.InputBegan, function(input)
        if control.Enabled and pressed(input) then ripple(card, input, radius, primary and "light" or toneRoleName, primary and 0.66 or 0.8) end
    end)
    if primary then
        connect(window, button.MouseEnter, function()
            if control.Enabled then sheen(card, radius) end
        end)
    end
    connect(window, button.Activated, function()
        if control.Enabled then safeCall(options.Callback) end
    end)
    function control:SetText(value) self.Button.Text = tostring(value or "") end
    function control:SetTextColor(tone)
        applyTone(self.Button, "TextColor3", tone, primary and "onAccent" or toneRoleName)
        if tinted then
            applyTone(card, "BackgroundColor3", tone, toneRoleName)
            applyTone(outline, "Color", tone, toneRoleName)
        end
    end
    function control:SetEnabled(enabled)
        self.Enabled = enabled ~= false
        self.Button.Active = self.Enabled
        self.Button.TextTransparency = self.Enabled and 0 or 0.4
        if not self.Enabled then shine.BackgroundTransparency = 1 end
    end
    return control
end
Library.BuildButton = buttonCard

function Section:Button(options)
    local window = self.Window
    local item = self:_item("buttons")
    local control = buttonCard(window, item.Frame, options, 1)
    local entry = window:_register(self, item.Frame, options.Title)
    control.SetVisible = elementBase(entry, item).SetVisible
    return control
end

function Section:Buttons(list)
    local window = self.Window
    local M = window.M
    local item = self:_item("buttons")
    local row = create("Frame", { Size = UDim2.new(1, 0, 0, M.Button), BackgroundTransparency = 1, ZIndex = 4 }, item.Frame)
    local controls, titles, count, gap = {}, {}, #list, 8
    for index, options in ipairs(list) do
        options.Size = UDim2.new(1 / count, -gap * (count - 1) / count, 1, 0)
        options.Position = UDim2.new((index - 1) / count, (index - 1) * gap / count, 0, 0)
        controls[index] = buttonCard(window, row, options, index)
        titles[#titles + 1] = tostring(options.Title or "")
    end
    local entry = window:_register(self, item.Frame, table.concat(titles, " "))
    controls.Frame = item.Frame
    controls.SetVisible = elementBase(entry, item).SetVisible
    return controls
end

local function inputField(window, parent, options, position, size)
    local M = window.M
    local field = create("Frame", {
        AnchorPoint = options.Anchor or Vector2.zero, Position = position, Size = size,
        BackgroundColor3 = Role.field, BorderSizePixel = 0, ZIndex = 6,
    }, parent)
    corner(field, UDim.new(0, 10))
    local outline = stroke(field, "stroke")
    local ring = shadow(field, { Role = "accent", Blur = 0, Spread = 3, Transparency = 1 })
    local box = create("TextBox", {
        Position = UDim2.new(0, 12, 0, 0), Size = UDim2.new(1, -24, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
        ClearTextOnFocus = false, MultiLine = options.MultiLine == true, TextWrapped = options.MultiLine == true,
        FontFace = Fonts.Medium, TextSize = options.TextSize or (M.Text - 1), TextColor3 = Role.text,
        PlaceholderText = tostring(options.Placeholder or ""), PlaceholderColor3 = Role.dim,
        TextXAlignment = options.Align or Enum.TextXAlignment.Left,
        TextYAlignment = options.MultiLine and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
        Text = tostring(options.Value or ""), ClipsDescendants = true, ZIndex = 7,
    }, field)
    if options.MultiLine then
        padding(box, 0, 0, 10, 10)
    else
        box.TextTruncate = Enum.TextTruncate.AtEnd
        connect(window, box.Focused, function() box.TextTruncate = Enum.TextTruncate.None end)
        connect(window, box.FocusLost, function() box.TextTruncate = Enum.TextTruncate.AtEnd end)
    end
    local focused = false
    connect(window, box.Focused, function()
        focused = true
        setRole(outline, "Color", "accent")
        setRole(field, "BackgroundColor3", "fieldHover")
        if ring then tween(ring, Theme.tweenFast, { Transparency = 0.78 }) end
    end)
    connect(window, box.FocusLost, function()
        focused = false
        setRole(outline, "Color", "stroke")
        setRole(field, "BackgroundColor3", "field")
        if ring then tween(ring, Theme.tweenFast, { Transparency = 1 }) end
    end)
    connect(window, field.MouseEnter, function()
        if not focused then setRole(outline, "Color", "strokeStrong") end
    end)
    connect(window, field.MouseLeave, function()
        if not focused then setRole(outline, "Color", "stroke") end
    end)
    return field, box
end

function Section:Input(options)
    local window = self.Window
    local M = window.M
    local stacked = options.Stacked == true
    local width = options.Width or 96
    local item, right, box, inner, _
    if stacked then
        item, _, _, _, inner = self:_row(options, 0, false)
        local field
        field, box = inputField(window, inner, options, UDim2.new(), UDim2.new(1, 0, 0, M.Field))
        field.LayoutOrder = 2
    else
        item, right = self:_row(options, width, false)
        options.Anchor = Vector2.new(1, 0.5)
        box = select(2, inputField(window, right, options, UDim2.new(1, 0, 0.5, 0), UDim2.new(0, width, 0, M.Input)))
        box.TextXAlignment = options.Align or Enum.TextXAlignment.Center
    end
    local entry = window:_register(self, item.Frame, tostring(options.Title or "") .. " " .. tostring(options.Description or ""))
    local control = elementBase(entry, item)
    control.TextBox = box
    function control:Set(value) box.Text = tostring(value or "") end
    function control:Get() return box.Text end
    connect(window, box.FocusLost, function(enterPressed)
        if options.EnterOnly and not enterPressed then return end
        local replacement = safeCall(options.Callback, box.Text, enterPressed)
        if replacement ~= nil then box.Text = tostring(replacement) end
    end)
    if options.Changed then
        connect(window, box:GetPropertyChangedSignal("Text"), function() safeCall(options.Changed, box.Text) end)
    end
    return control
end

function Section:TextArea(options)
    local window = self.Window
    local height = options.Height or 82
    local item, _, _, _, inner = self:_row(options, 0, false)
    if not (options.Title and tostring(options.Title) ~= "") then
        for _, child in ipairs(inner:GetChildren()) do
            if child:IsA("Frame") then child.Visible = false end
        end
    end
    options.MultiLine = true
    local field, box = inputField(window, inner, options, UDim2.new(), UDim2.new(1, 0, 0, height))
    field.LayoutOrder = 2
    local entry = window:_register(self, item.Frame, options.Title)
    local control = elementBase(entry, item)
    control.TextBox = box
    function control:Set(value) box.Text = tostring(value or "") end
    function control:Get() return box.Text end
    return control
end

function Section:Segmented(options)
    local window = self.Window
    local M = window.M
    local items = options.Options or { "Low", "Medium", "High" }
    local width = options.Width or 196
    local item, right = self:_row(options, width, false)
    local frame = create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, width, 0, M.Input),
        BackgroundColor3 = Role.field, BorderSizePixel = 0, ZIndex = 6,
    }, right)
    corner(frame, UDim.new(0, 10))
    stroke(frame, "stroke")
    padding(frame, 3, 3, 3, 3)
    local highlight = create("Frame", {
        Size = UDim2.new(1 / #items, 0, 1, 0), BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 7,
    }, frame)
    corner(highlight, UDim.new(0, 8))
    edge(highlight, "strokeStrong", "stroke")
    shadow(highlight, { Blur = 6, Y = 2, Transparency = 0.6 })
    local entry = window:_register(self, item.Frame, tostring(options.Title or "") .. " " .. table.concat(items, " "))
    local control = elementBase(entry, item)
    local buttons = {}
    function control:Set(value, fire, instant)
        local index = table.find(items, value) or 1
        self.Value = items[index]
        for current, button in ipairs(buttons) do
            setRole(button, "TextColor3", current == index and "accentText" or "muted", instant)
        end
        local position = UDim2.new((index - 1) / #items, 0, 0, 0)
        if instant then highlight.Position = position else tween(highlight, Theme.tweenSlide, { Position = position }) end
        if fire then safeCall(options.Callback, self.Value) end
    end
    function control:Get() return self.Value end
    for index, name in ipairs(items) do
        local button = create("TextButton", {
            Size = UDim2.new(1 / #items, 0, 1, 0), Position = UDim2.new((index - 1) / #items, 0, 0, 0),
            BackgroundTransparency = 1, AutoButtonColor = false, FontFace = Fonts.SemiBold, TextSize = 13,
            TextColor3 = Role.muted, Text = tostring(name), ZIndex = 8,
        }, frame)
        buttons[index] = button
        connect(window, button.MouseEnter, function()
            if control.Value ~= name then setRole(button, "TextColor3", "text") end
        end)
        connect(window, button.MouseLeave, function()
            if control.Value ~= name then setRole(button, "TextColor3", "muted") end
        end)
        connect(window, button.Activated, function()
            if control.Value ~= name then control:Set(name, true) end
        end)
    end
    control:Set(options.Value or items[1], false, true)
    return control
end

local function themeSwatch(parent, name, position, zIndex)
    local swatch = create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Position = position, Size = UDim2.fromOffset(12, 12), BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0, ZIndex = zIndex,
    }, parent)
    corner(swatch, UDim.new(1, 0))
    local gradient = create("UIGradient", { Rotation = 90 }, swatch)
    local function paint(value)
        local source = Themes[value]
        if source then gradient.Color = ColorSequence.new(source.fillTop, source.fillBottom) end
    end
    paint(name)
    return paint
end

function Section:Dropdown(options)
    local window = self.Window
    local M = window.M
    local items = {}
    local multi = options.Multi == true
    local swatches = not multi and #(options.Options or {}) > 0
    for _, choice in ipairs(options.Options or {}) do
        items[#items + 1] = type(choice) == "table" and { Text = tostring(choice.Text or choice.Value), Value = choice.Value, Detail = choice.Detail }
            or { Text = tostring(choice), Value = choice }
        if not Themes[items[#items].Value] then swatches = false end
    end
    local width, rowHeight = options.Width or 156, 36
    local item, right, _, _, inner = self:_row(options, width, false)
    local head = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, width, 0, M.Input),
        BackgroundColor3 = Role.field, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 6,
    }, right)
    corner(head, UDim.new(0, 10))
    local headStroke = stroke(head, "stroke")
    local ring = shadow(head, { Role = "accent", Blur = 0, Spread = 3, Transparency = 1 })
    local textX = swatches and 32 or 12
    local paintHead = swatches and themeSwatch(head, items[1].Value, UDim2.new(0, 12, 0.5, 0), 7)
    local headText = label(head, "", {
        Position = UDim2.new(0, textX, 0, 0), Size = UDim2.new(1, -(textX + 26), 1, 0), FontFace = Fonts.SemiBold, TextSize = 14,
        TextColor3 = Role.text, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
    })
    local chevron = iconObject(head, "chevron-down", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(15, 15),
        Color = Role.muted, ZIndex = 7,
    })
    local menuHeight = #items * rowHeight + 8
    local menu = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = Role.field, BorderSizePixel = 0, ClipsDescendants = true, Visible = false,
        LayoutOrder = 2, ZIndex = 6,
    }, inner)
    corner(menu, UDim.new(0, 11))
    stroke(menu, "stroke")
    local texts = {}
    for _, choice in ipairs(items) do texts[#texts + 1] = choice.Text end
    local entry = window:_register(self, item.Frame, tostring(options.Title or "") .. " " .. table.concat(texts, " "))
    local control = elementBase(entry, item)
    control.Open = false
    local optionButtons, revision = {}, 0
    local function chosen(value)
        if not multi then return value == control.Value end
        return table.find(control.Value, value) ~= nil
    end
    local function known(values)
        local list = {}
        for _, choice in ipairs(items) do
            if type(values) == "table" and table.find(values, choice.Value) then list[#list + 1] = choice.Value end
        end
        return list
    end
    local function display(value)
        if multi then
            if #value == 0 then return tostring(options.Empty or "None") end
            if #value == #items and #value > 1 then return "All" end
            if #value > 1 then return #value .. " selected" end
            value = value[1]
        end
        for _, choice in ipairs(items) do
            if choice.Value == value then return choice.Text end
        end
        return tostring(value or "")
    end
    function control:SetOpen(open)
        local was = self.Open
        self.Open = open == true
        revision = revision + 1
        local current = revision
        if self.Open then
            for _, other in ipairs(window.Dropdowns) do
                if other ~= self and other.Open then other:SetOpen(false) end
            end
            menu.Visible = true
            tween(menu, Theme.tweenMed, { Size = UDim2.new(1, 0, 0, menuHeight) })
            if Motion.On and not was then
                for index, entry in ipairs(optionButtons) do
                    entry.Label.Position, entry.Label.TextTransparency = UDim2.new(0, textX - 12, 0, 0), 1
                    tween(entry.Label, TweenInfo.new(0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false, math.min(index - 1, 10) * 0.02), { Position = UDim2.new(0, textX, 0, 0), TextTransparency = 0 })
                end
            end
        elseif was then
            tween(menu, Theme.tweenMed, { Size = UDim2.new(1, 0, 0, 0) })
            task.delay(Theme.tweenMed.Time, function()
                if current == revision and menu.Parent then menu.Visible = false end
            end)
        end
        headText.Text = display(self.Value)
        if paintHead then paintHead(self.Value) end
        tween(chevron, Theme.tweenMed, { Rotation = self.Open and 180 or 0 })
        setRole(headStroke, "Color", self.Open and "accent" or "stroke")
        if ring then tween(ring, Theme.tweenFast, { Transparency = self.Open and 0.78 or 1 }) end
        for index, choice in ipairs(items) do
            local button = optionButtons[index]
            local selected = chosen(choice.Value)
            button.Frame.BackgroundTransparency = selected and 0 or 1
            setRole(button.Frame, "BackgroundColor3", "raised", true)
            setRole(button.Label, "TextColor3", selected and "text" or "textSoft", true)
            button.Check.Visible = selected
        end
    end
    function control:Set(value, fire)
        self.Value = multi and known(value) or value
        self:SetOpen(multi and self.Open)
        if fire then safeCall(options.Callback, multi and table.clone(self.Value) or value) end
    end
    function control:Get() return multi and table.clone(self.Value) or self.Value end
    local function pick(value)
        if not multi then return control:Set(value, true) end
        local values = table.clone(control.Value)
        local position = table.find(values, value)
        if position then table.remove(values, position) else values[#values + 1] = value end
        control:Set(values, true)
    end
    for index, choice in ipairs(items) do
        local detailWidth = choice.Detail and 96 or 0
        local button = create("TextButton", {
            Position = UDim2.new(0, 4, 0, 4 + (index - 1) * rowHeight), Size = UDim2.new(1, -8, 0, rowHeight), BackgroundColor3 = Role.raised,
            BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", LayoutOrder = index, ZIndex = 7,
        }, menu)
        corner(button, UDim.new(0, 8))
        if swatches then themeSwatch(button, choice.Value, UDim2.new(0, 12, 0.5, 0), 8) end
        local text = label(button, choice.Text, {
            Position = UDim2.new(0, textX, 0, 0), Size = UDim2.new(1, -(textX + 32 + detailWidth), 1, 0), FontFace = Fonts.Medium, TextSize = 14,
            TextColor3 = Role.textSoft, ZIndex = 8,
        })
        if choice.Detail then
            label(button, tostring(choice.Detail), {
                AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -36, 0, 0), Size = UDim2.new(0, detailWidth, 1, 0), FontFace = Fonts.Medium,
                TextSize = 13, TextColor3 = Role.muted, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 8,
            })
        end
        local check = iconObject(button, "check", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(15, 15),
            Color = Role.accent, ZIndex = 8,
        })
        optionButtons[index] = { Frame = button, Label = text, Check = check }
        connect(window, button.Activated, function() pick(choice.Value) end)
        connect(window, button.MouseEnter, function()
            if not chosen(choice.Value) then tween(button, Theme.tweenFast, { BackgroundTransparency = 0.5 }) end
        end)
        connect(window, button.MouseLeave, function()
            if not chosen(choice.Value) then tween(button, Theme.tweenFast, { BackgroundTransparency = 1 }) end
        end)
    end
    connect(window, head.Activated, function() control:SetOpen(not control.Open) end)
    connect(window, head.MouseEnter, function() setRole(head, "BackgroundColor3", "fieldHover") end)
    connect(window, head.MouseLeave, function() setRole(head, "BackgroundColor3", "field") end)
    table.insert(window.Dropdowns, control)
    if multi then
        control.Value = known(options.Value)
    else
        control.Value = options.Value ~= nil and options.Value or (items[1] and items[1].Value)
    end
    control:SetOpen(false)
    return control
end

function Section:Slider(options)
    local window = self.Window
    local M = window.M
    local minimum, maximum = tonumber(options.Min) or 0, tonumber(options.Max) or 100
    local step = tonumber(options.Step) or 1
    local item = self:_item("row")
    local card = create("Frame", { Size = UDim2.new(1, 0, 0, M.Row + 18), BackgroundTransparency = 1, ZIndex = 5 }, item.Frame)
    label(card, tostring(options.Title or ""), {
        Position = UDim2.new(0, 14, 0, 10), Size = UDim2.new(1, -100, 0, 20), FontFace = Fonts.Medium, TextSize = M.Text, ZIndex = 5,
    })
    local valueLabel = label(card, "", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 10), Size = UDim2.new(0, 80, 0, 20),
        FontFace = Fonts.Bold, TextSize = 14, TextColor3 = Role.accentText, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 5,
    })
    local bar = create("Frame", {
        Position = UDim2.new(0, 14, 0, M.Row - 2), Size = UDim2.new(1, -28, 0, 6), BackgroundColor3 = Role.toggleOff,
        BorderSizePixel = 0, ZIndex = 5,
    }, card)
    corner(bar, UDim.new(1, 0))
    local fill = create("Frame", { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Role.light, BorderSizePixel = 0, ZIndex = 6 }, bar)
    corner(fill, UDim.new(1, 0))
    themedGradient(fill, { "fillBottom", "fillTop" }, {})
    local knob = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(18, 18),
        BackgroundColor3 = Role.light, BorderSizePixel = 0, ZIndex = 7,
    }, bar)
    corner(knob, UDim.new(1, 0))
    stroke(knob, "accentDeep", 2, 0)
    shadow(knob, { Blur = 8, Y = 2, Transparency = 0.5 })
    local hit = create("TextButton", {
        Position = UDim2.new(0, 0, 0, M.Row - 14), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", ZIndex = 8,
    }, card)
    local entry = window:_register(self, item.Frame, options.Title)
    local control = elementBase(entry, item)
    local suffix = tostring(options.Suffix or "")
    function control:Set(value, fire)
        value = math.clamp(tonumber(value) or minimum, minimum, maximum)
        value = math.floor((value - minimum) / step + 0.5) * step + minimum
        self.Value = value
        local alpha = maximum > minimum and (value - minimum) / (maximum - minimum) or 0
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        valueLabel.Text = (step < 1 and string.format("%.2f", value) or tostring(math.floor(value + 0.5))) .. suffix
        if fire then safeCall(options.Callback, value) end
    end
    function control:Get() return self.Value end
    local dragging = false
    local function update(x)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        control:Set(minimum + alpha * (maximum - minimum), options.Live == true)
    end
    connect(window, hit.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            tween(knob, Theme.tweenSpring, { Size = UDim2.fromOffset(22, 22) })
            update(input.Position.X)
        end
    end)
    connect(window, UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input.Position.X)
        end
    end)
    connect(window, UserInputService.InputEnded, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
            tween(knob, Theme.tweenSpring, { Size = UDim2.fromOffset(18, 18) })
            if not options.Live then safeCall(options.Callback, control.Value) end
        end
    end)
    control:Set(options.Value or minimum)
    return control
end

function Section:Keybind(options)
    local window = self.Window
    local item, right = self:_row(options, 132, false)
    local keyButton = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -36, 0.5, 0), Size = UDim2.new(0, 96, 0, 30),
        BackgroundColor3 = Role.raised, BorderSizePixel = 0, AutoButtonColor = false, FontFace = Fonts.Bold, TextSize = 13,
        TextColor3 = Role.accentText, ZIndex = 6,
    }, right)
    corner(keyButton, UDim.new(0, 9))
    local keyStroke = stroke(keyButton, "strokeStrong")
    shadow(keyButton, { Blur = 0, Y = 2, Transparency = 0.5 })
    local reset = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.new(0, 30, 0, 30),
        BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 6,
    }, right)
    corner(reset, UDim.new(0, 9))
    iconObject(reset, "rotate-ccw", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15),
        Color = Role.muted, ZIndex = 7,
    })
    connect(window, reset.MouseEnter, function() tween(reset, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
    connect(window, reset.MouseLeave, function() tween(reset, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
    local entry = window:_register(self, item.Frame, options.Title)
    local control = elementBase(entry, item)
    control.Value = typeof(options.Value) == "EnumItem" and options.Value or Enum.KeyCode.F6
    control.Waiting = false
    local default = typeof(options.Default) == "EnumItem" and options.Default or control.Value
    function control:Set(key, fire)
        self.Value = key
        self.Waiting = false
        keyButton.Text = key.Name
        setRole(keyButton, "TextColor3", "accentText")
        setRole(keyStroke, "Color", "strokeStrong")
        if fire then safeCall(options.Callback, key) end
    end
    function control:Get() return self.Value end
    connect(window, keyButton.Activated, function()
        control.Waiting = not control.Waiting
        keyButton.Text = control.Waiting and "Press..." or control.Value.Name
        setRole(keyButton, "TextColor3", control.Waiting and "warning" or "accentText")
        setRole(keyStroke, "Color", control.Waiting and "warning" or "strokeStrong")
    end)
    connect(window, reset.Activated, function() control:Set(default, true) end)
    connect(window, UserInputService.InputBegan, function(input, processed)
        if control.Waiting then
            if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
            if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Unknown then
                control:Set(control.Value, false)
            else
                control:Set(input.KeyCode, true)
            end
            return
        end
        if processed or UserInputService:GetFocusedTextBox() then return end
        if input.KeyCode == control.Value then safeCall(options.OnPress) end
    end)
    control:Set(control.Value, false)
    return control
end

function Section:Paragraph(options)
    local window = self.Window
    local M = window.M
    local item = self:_item("note")
    local inner = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 5,
    }, item.Frame)
    item.Note = padding(inner, 14, 14, 11, 12)
    self:_refreshGroup(item.Group)
    iconObject(inner, options.Icon or "info", {
        Position = UDim2.fromOffset(0, 1), Size = UDim2.fromOffset(15, 15), Color = Role.dim, ZIndex = 6,
    })
    local column = create("Frame", {
        Position = UDim2.new(0, 25, 0, 0), Size = UDim2.new(1, -25, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 5,
    }, inner)
    create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, column)
    local title = label(column, tostring(options.Title or ""), {
        Position = UDim2.new(), Size = UDim2.new(1, 0, 0, 18), FontFace = Fonts.SemiBold, TextSize = M.Text - 1, TextColor3 = Role.textSoft,
        LayoutOrder = 1, ZIndex = 5,
    })
    title.Visible = title.Text ~= ""
    local body = label(column, tostring(options.Content or ""), {
        Position = UDim2.new(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        FontFace = Fonts.Regular, TextSize = M.Small, TextColor3 = Role.muted, TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Top, LineHeight = 1.12, LayoutOrder = 2, ZIndex = 5,
    })
    local entry = window:_register(self, item.Frame, tostring(options.Title or "") .. " " .. tostring(options.Content or ""))
    local control = elementBase(entry, item)
    function control:Set(newTitle, newContent)
        if newTitle ~= nil then
            title.Text = tostring(newTitle)
            title.Visible = title.Text ~= ""
        end
        if newContent ~= nil then body.Text = tostring(newContent) end
    end
    return control
end

function Section:Status(options)
    options = type(options) == "table" and options or { Text = tostring(options or "") }
    local window = self.Window
    local M = window.M
    local item = self:_item("status")
    local card = create("Frame", { Size = UDim2.new(1, 0, 0, M.Status), BackgroundTransparency = 1, ZIndex = 5 }, item.Frame)
    local halo = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 21, 0.5, 0), Size = UDim2.fromOffset(16, 16),
        BackgroundColor3 = Role.muted, BackgroundTransparency = 0.82, BorderSizePixel = 0, ZIndex = 5,
    }, card)
    corner(halo, UDim.new(1, 0))
    local dot = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(7, 7),
        BackgroundColor3 = Role.muted, BorderSizePixel = 0, ZIndex = 6,
    }, halo)
    corner(dot, UDim.new(1, 0))
    local text = label(card, tostring(options.Text or ""), {
        Position = UDim2.new(0, 39, 0, 0), Size = UDim2.new(1, -53, 1, 0), FontFace = Fonts.Medium, TextSize = M.Text - 1,
        TextColor3 = Role.textSoft, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
    })
    local entry = window:_register(self, item.Frame, options.Title or options.Text)
    local control = elementBase(entry, item)
    control.Label = text
    function control:Set(value, tone)
        text.Text = tostring(value or "")
        applyTone(text, "TextColor3", tone, "textSoft", true)
        applyTone(dot, "BackgroundColor3", tone, "muted", true)
        applyTone(halo, "BackgroundColor3", tone, "muted", true)
    end
    function control:Get() return text.Text end
    control:Set(options.Text, options.Tone)
    return control
end

function Section:Display(options)
    local window = self.Window
    local M = window.M
    local card = self:_card(M.Display)
    sectionLabel(card, options.Title, { Position = UDim2.new(0, 16, 0, 12), Size = UDim2.new(1, -130, 0, 22) })
    local badge = makePill(card, tostring(options.Badge or ""), "muted", {
        Dot = true, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 12), Height = 22, ZIndex = 6,
    })
    badge.Frame.Visible = options.Badge ~= nil
    local message = label(card, "", {
        Size = UDim2.new(1, -32, 0, M.Display - 56), Position = UDim2.new(0, 16, 0, 42), TextSize = M.Text + 1, FontFace = Fonts.SemiBold,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6,
    })
    local entry = window:_register(self, card, options.Title)
    local control = elementBase(entry, card)
    local placeholder = tostring(options.Placeholder or "")
    function control:Set(value, badgeText, tone)
        value = tostring(value or "")
        local has = value ~= ""
        message.Text = has and value or placeholder
        setRole(message, "TextColor3", has and "text" or "dim", true)
        if badgeText then
            badge.Frame.Visible = true
            setPill(badge, tostring(badgeText), tone, "muted")
        end
    end
    control:Set(options.Text, options.Badge, options.BadgeTone)
    return control
end

local function valueCard(section, options)
    local window = section.Window
    local M = window.M
    local card = section:_card(M.Display)
    local glow = light(card, {
        Role = "success", Corner = M.Corner, Strength = 0.24, Offset = Vector2.new(-0.42, 0.55), Scale = 1.9, Transparency = 1, ZIndex = 1,
    })
    local rim = stroke(card, "success", 1, 1)
    pcall(function() rim.ZIndex = 3 end)
    local buttonWidth = options.Button and 76 or 0
    local head = create("Frame", {
        Position = UDim2.new(0, 16, 0, 12), Size = UDim2.new(1, -(buttonWidth > 0 and buttonWidth + 40 or 32), 0, 24),
        BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 5,
    }, card)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, head)
    sectionLabel(head, options.Title, {
        Position = UDim2.new(), Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X,
        TextTruncate = Enum.TextTruncate.None, TextSize = 12, LayoutOrder = 1,
    })
    local bar = create("Frame", {
        Size = UDim2.fromOffset(1, 11), BackgroundColor3 = Role.strokeStrong, BorderSizePixel = 0, Visible = false, LayoutOrder = 2, ZIndex = 5,
    }, head)
    local meta = label(head, "", {
        Position = UDim2.new(), Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, FontFace = Fonts.Medium,
        TextSize = 13, TextColor3 = Role.muted, LayoutOrder = 3, ZIndex = 5,
    })
    local view = { Card = card, Meta = meta, Text = "", ButtonTitle = string.upper(tostring(options.Button or "")) }
    if options.Button then
        view.Button = buttonCard(window, card, {
            Title = view.ButtonTitle, Size = UDim2.fromOffset(buttonWidth, 26), Position = UDim2.new(1, -(buttonWidth + 12), 0, 11),
            TextSize = 11, TextColor = "text", Radius = UDim.new(1, 0), ZIndex = 5,
            Callback = options.Callback,
        })
    end
    local value = label(card, "", {
        Position = UDim2.new(0, 16, 0, 42), Size = UDim2.new(1, -32, 0, M.Display - 54), FontFace = Fonts.Medium,
        TextScaled = true, RichText = true, TextColor3 = Role.dim, ZIndex = 5,
    })
    local limit = create("UITextSizeConstraint", { MinTextSize = 11, MaxTextSize = M.Text }, value)
    local placeholder = escapeRichText(options.Placeholder or "")
    view.Label = value
    function view:Paint(markup, plain, tone, instant)
        plain = tostring(plain or "")
        local has = tostring(markup or "") ~= ""
        self.Text = plain
        value.FontFace = has and Fonts.Bold or Fonts.Medium
        limit.MaxTextSize = has and (M.Title + 6) or M.Text
        value.Text = has and markup or placeholder
        if has then
            applyTone(value, "TextColor3", tone, "text", instant)
            applyTone(glow, "BackgroundColor3", tone, "accent", true)
            applyTone(rim, "Color", tone, "accent", true)
        else
            setRole(value, "TextColor3", "dim", true)
        end
        if instant then
            glow.BackgroundTransparency, rim.Transparency = has and 0 or 1, has and 0.72 or 1
        else
            tween(glow, Theme.tweenMed, { BackgroundTransparency = has and 0 or 1 })
            tween(rim, Theme.tweenMed, { Transparency = has and 0.72 or 1 })
        end
    end
    function view:SetMeta(text)
        meta.Text = tostring(text or "")
        bar.Visible = meta.Text ~= ""
    end
    view:Paint("", "", nil, true)
    return view
end

function Section:Code(options)
    options = type(options) == "table" and options or { Title = tostring(options or "Code") }
    local window = self.Window
    local view = valueCard(self, {
        Title = options.Title or "Code", Placeholder = options.Placeholder or "Waiting for a code...",
        Button = options.Button == nil and "Delete" or options.Button, Callback = options.Callback,
    })
    local entry = window:_register(self, view.Card, options.Title or "Code")
    local control = elementBase(entry, view.Card)
    control.Button, control.Label, control.Parts = view.Button, view.Label, {}
    local unit = tostring(options.Unit or "word")
    local defaultTone = options.Tone or "success"
    local status, tone, revision = nil, defaultTone, 0
    local function render(fresh, instant)
        local pieces, plain = {}, {}
        for index, part in ipairs(control.Parts) do
            if part then
                plain[#plain + 1] = part
                local safe = escapeRichText(part)
                pieces[index] = fresh and fresh[index]
                    and string.format('<font color="#%s">%s</font>', colorHex(Theme.text), safe) or safe
            else
                pieces[index] = string.format('<font color="#%s">···</font>', colorHex(Theme.dim))
            end
        end
        local count = #control.Parts
        local words = count > 0 and (count .. " " .. unit .. (count == 1 and "" or "s")) or ""
        local note = status and tostring(status) or ""
        view:SetMeta(words ~= "" and note ~= "" and (words .. "  ·  " .. note) or (words ~= "" and words or note))
        view:Paint(table.concat(pieces), table.concat(plain), tone, instant)
    end
    function control:SetParts(parts, newStatus, newTone)
        local previous, list, fresh, changed = self.Parts, {}, {}, false
        for index = 1, type(parts) == "table" and #parts or 0 do
            local part = parts[index]
            list[index] = type(part) == "string" and part ~= "" and part or false
            if list[index] and list[index] ~= previous[index] then
                fresh[index] = true
                changed = true
            end
        end
        self.Parts = list
        status, tone = newStatus, newTone or defaultTone
        revision = revision + 1
        local current = revision
        render(changed and fresh or nil, false)
        if not changed then return end
        task.delay(0.5, function()
            if current == revision and view.Card.Parent then render(nil, false) end
        end)
    end
    function control:Set(text, newStatus, newTone)
        text = tostring(text or "")
        self:SetParts(text ~= "" and { text } or {}, newStatus, newTone)
    end
    function control:SetStatus(newStatus, newTone)
        status, tone = newStatus, newTone or tone
        revision = revision + 1
        render(nil, false)
    end
    function control:Clear(newStatus)
        self:SetParts({}, newStatus)
    end
    function control:Get() return view.Text end
    function control:Count() return #self.Parts end
    if options.Parts or options.Text then
        if options.Parts then control:SetParts(options.Parts, options.Status, options.Tone) else control:Set(options.Text, options.Status, options.Tone) end
    else
        status = options.Status
        render(nil, true)
    end
    return control
end

function Section:Riddle(options)
    options = type(options) == "table" and options or {}
    local window = self.Window
    local M = window.M
    local questionCard = self:_card()
    questionCard.Size, questionCard.AutomaticSize = UDim2.new(1, 0, 0, 0), Enum.AutomaticSize.Y
    padding(questionCard, 16, 16, 11, 15)
    create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, questionCard)
    sectionLabel(questionCard, options.QuestionTitle or "Question", {
        Position = UDim2.new(), Size = UDim2.new(1, 0, 0, 24), TextSize = 12, LayoutOrder = 1,
    })
    local question = label(questionCard, "", {
        Position = UDim2.new(), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, FontFace = Fonts.Medium,
        TextSize = M.Text, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, LineHeight = 1.12, LayoutOrder = 2, ZIndex = 5,
    })
    local questionPlaceholder = tostring(options.QuestionPlaceholder or "Waiting for a riddle...")
    local control = { Frame = questionCard, Question = "" }
    local view = valueCard(self, {
        Title = options.AnswerTitle or "Answer", Placeholder = options.AnswerPlaceholder or "No answer yet",
        Button = options.Button == nil and "Copy" or options.Button,
        Callback = function() control:Copy() end,
    })
    local entries = {
        window:_register(self, questionCard, tostring(options.QuestionTitle or "Question") .. " riddle"),
        window:_register(self, view.Card, tostring(options.AnswerTitle or "Answer") .. " riddle"),
    }
    control.AnswerFrame, control.Button, control.Label = view.Card, view.Button, view.Label
    local copyRevision = 0
    function control:SetVisible(visible)
        for _, entry in ipairs(entries) do
            entry.Hidden = visible == false
            entry.Card.Visible = not entry.Hidden
        end
    end
    function control:SetQuestion(text)
        text = tostring(text or "")
        self.Question = text
        question.Text = text ~= "" and text or questionPlaceholder
        setRole(question, "TextColor3", text ~= "" and "text" or "dim", true)
    end
    function control:SetAnswer(text, status, tone)
        text = tostring(text or "")
        view:SetMeta(status)
        view:Paint(escapeRichText(text), text, tone, false)
    end
    function control:SetStatus(status, tone)
        view:SetMeta(status)
        if tone ~= nil and view.Text ~= "" then view:Paint(escapeRichText(view.Text), view.Text, tone, false) end
    end
    function control:Set(questionText, answerText, status, tone)
        self:SetQuestion(questionText)
        self:SetAnswer(answerText, status, tone)
    end
    function control:Clear()
        self:SetQuestion("")
        self:SetAnswer("", "")
    end
    function control:GetQuestion() return self.Question end
    function control:GetAnswer() return view.Text end
    function control:Copy()
        local text = view.Text
        if text == "" then return false end
        local write = setclipboard or toclipboard
        local copied = type(write) == "function" and pcall(write, text) or false
        safeCall(options.OnCopy, text, copied)
        if copied and view.Button then
            copyRevision = copyRevision + 1
            local current = copyRevision
            view.Button:SetText("COPIED")
            task.delay(1.2, function()
                if current == copyRevision and view.Card.Parent then view.Button:SetText(view.ButtonTitle) end
            end)
        end
        return copied
    end
    control:SetQuestion(options.Question)
    control:SetAnswer(options.Answer, options.Status, options.Tone)
    return control
end

local function scrollPanel(window, card, top, height)
    create("Frame", {
        Position = UDim2.new(0, 14, 0, top - 1), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 5,
    }, card)
    local scroll = create("ScrollingFrame", {
        Position = UDim2.new(0, 4, 0, top), Size = UDim2.new(1, -8, 0, height), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = Role.strokeStrong, ScrollBarImageTransparency = 0.1,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
        ClipsDescendants = true, ZIndex = 5,
    }, card)
    return scroll
end

function Section:Log(options)
    options = options or {}
    local window = self.Window
    local M = window.M
    local height = options.Height or 260
    local card = self:_card(height + 44)
    sectionLabel(card, options.Title or "Latest events", { Position = UDim2.new(0, 16, 0, 2), Size = UDim2.new(1, -120, 0, 36), TextSize = 12 })
    local count = label(card, "0 lines", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 2), Size = UDim2.new(0, 90, 0, 36),
        TextSize = 12, FontFace = Fonts.Medium, TextColor3 = Role.dim, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 5,
    })
    local scroll = scrollPanel(window, card, 39, height)
    create("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
    padding(scroll, 12, 12, 11, 11)
    local entry = window:_register(self, card, tostring(options.Title or "Activity Log"))
    local control = elementBase(entry, card)
    control.Labels, control.Max = {}, options.MaxLines or (M.Compact and 80 or 140)
    local scrollPending, order = false, 0
    function control:Add(raw)
        raw = tostring(raw or "")
        local timestamp, message = raw:match("^%[([^%]]+)%]%s*(.*)$")
        timestamp, message = timestamp or "--:--:--", message or raw
        message = message:gsub("(" .. string.rep("%x", 8) .. ")" .. string.rep("%x", 24) .. "%x*", "%1…")
        order = order + 1
        local tone = logRole(message)
        local line = create("Frame", {
            Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 6,
        }, scroll)
        label(line, string.format('<font color="#%s">●</font>  %s', colorHex(Theme[tone == "textSoft" and "dim" or tone]), escapeRichText(timestamp)), {
            Size = UDim2.new(0, 76, 0, 16), Position = UDim2.new(), FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.dim,
            RichText = true, ZIndex = 6,
        })
        label(line, message, {
            Position = UDim2.new(0, 80, 0, 0), Size = UDim2.new(1, -80, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            FontFace = Fonts.Medium, TextSize = 13, TextColor3 = (tone == "danger" or tone == "warning") and Role[tone] or Role.textSoft,
            TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 6,
        })
        table.insert(self.Labels, line)
        while #self.Labels > self.Max do
            local oldest = table.remove(self.Labels, 1)
            if oldest and oldest.Parent then oldest:Destroy() end
        end
        count.Text = #self.Labels .. (#self.Labels == 1 and " line" or " lines")
        if scrollPending then return end
        scrollPending = true
        task.defer(function()
            scrollPending = false
            if scroll.Parent then scroll.CanvasPosition = Vector2.new(0, math.huge) end
        end)
    end
    function control:Clear()
        for _, line in ipairs(self.Labels) do
            if line.Parent then line:Destroy() end
        end
        self.Labels = {}
        count.Text = "0 lines"
    end
    function control:Count() return #self.Labels end
    return control
end

local ChatEmojis = {
    "😀", "😂", "🤣", "😊", "😍", "😎", "🤩", "🥳", "😭", "😢", "😡", "😱", "🤔", "🙄", "😴", "🤯",
    "🥶", "🥵", "🤑", "🤡", "💀", "👻", "😈", "🤖", "👍", "👎", "👏", "🙏", "🤝", "💪", "👀", "👋",
    "❤️", "💔", "🔥", "💯", "🎉", "⚡", "⭐", "💎", "✅", "❌", "🏆", "💰", "🎁", "🌮", "🐘", "🍀",
}
local QuickReactions = { "👍", "❤️", "😂", "🔥", "💀", "👀" }
Library.ChatEmojis = ChatEmojis
Library.QuickReactions = QuickReactions

local function chatDay(seconds)
    local day = os.date("%Y-%m-%d", seconds)
    if day == os.date("%Y-%m-%d") then return day, "Today" end
    if day == os.date("%Y-%m-%d", os.time() - 86400) then return day, "Yesterday" end
    return day, os.date("%B %d", seconds)
end

local function bigEmojis(text)
    if #text > 40 or not utf8.len(text) then return false end
    local count = 0
    for _, code in utf8.codes(text) do
        local tone = code >= 0x1F3FB and code <= 0x1F3FF
        if not tone and (code >= 0x1F000 and code <= 0x1FAFF or code >= 0x2600 and code <= 0x27BF or code == 0x2B50 or code == 0x26A1) then
            count = count + 1
        elseif not tone and code ~= 0xFE0F and code ~= 0x200D and code ~= 32 then
            return false
        end
    end
    return count > 0 and count <= 3
end

local function buildChat(window, host, props)
    local M = window.M
    local connections = {}
    local function link(signal, callback)
        local connection = connect(window, signal, callback)
        table.insert(connections, connection)
        return connection
    end
    local top, height = props.Top or 34, props.Height or 220
    local peopleHeight = props.People and 76 or 0
    local listTop = top + peopleHeight
    local replyRoom = 0
    local inputTop = listTop + height + 2
    local direct = props.Direct == true
    local avatarsOn = props.Avatars ~= false and not direct
    local room = math.max(180, (props.Width or 310) - 36)
    local menu = {}
    if type(props.OnReact) == "function" then table.insert(menu, { Id = "react", Icon = "smile-plus", Tip = "React" }) end
    for _, item in ipairs(type(props.Menu) == "table" and props.Menu or {}) do table.insert(menu, item) end
    local avatarAssets, avatarLabels = {}, {}
    local function forgetImages(key)
        local alive = {}
        for _, image in ipairs(avatarLabels[key] or {}) do
            if image.Parent then table.insert(alive, image) end
        end
        avatarLabels[key] = #alive > 0 and alive or nil
    end
    local function showFace(image, asset)
        if image.Image == asset then return end
        local fresh = image.Image == ""
        image.Image = asset
        if fresh and Motion.On then
            image.ImageTransparency = 1
            tween(image, Theme.tweenMed, { ImageTransparency = 0 })
        end
    end
    local function avatarCircle(parent, key, name, size, extra, onTap)
        local letter = string.match(tostring(name or ""), "%w") or "?"
        local values = {
            Size = UDim2.fromOffset(size, size), BackgroundColor3 = Role.raised, BorderSizePixel = 0, FontFace = Fonts.Bold, Text = string.upper(letter),
            TextSize = math.floor(size * 0.45), TextColor3 = Role.textSoft, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7,
        }
        for property, value in pairs(extra or {}) do values[property] = value end
        local holder = create(onTap and "TextButton" or "TextLabel", values, parent)
        corner(holder, UDim.new(1, 0))
        if onTap then
            holder.AutoButtonColor = false
            holder.Activated:Connect(onTap)
        end
        local image = create("ImageLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Crop,
            ZIndex = values.ZIndex + 2,
        }, holder)
        corner(image, UDim.new(1, 0))
        if key ~= nil then
            key = tostring(key)
            avatarLabels[key] = avatarLabels[key] or {}
            table.insert(avatarLabels[key], image)
            if avatarAssets[key] then image.Image = avatarAssets[key] end
        end
        return holder, image
    end
    local peopleFrame, peopleTitle, peopleList, peopleEmpty
    if props.People then
        peopleFrame = create("Frame", {
            Position = UDim2.new(0, 0, 0, top), Size = UDim2.new(1, 0, 0, peopleHeight), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5,
        }, host)
        create("Frame", {
            Position = UDim2.new(0, 14, 1, -1), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 5,
        }, peopleFrame)
        peopleTitle = label(peopleFrame, "ONLINE NOW", {
            Position = UDim2.new(0, 16, 0, 7), Size = UDim2.new(1, -32, 0, 13), FontFace = Fonts.Bold, TextSize = 11,
            TextColor3 = Role.dim, ZIndex = 6,
        })
        peopleList = create("ScrollingFrame", {
            Position = UDim2.new(0, 8, 0, 25), Size = UDim2.new(1, -16, 1, -28), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new(), ZIndex = 6,
        }, peopleFrame)
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Top,
        }, peopleList)
        peopleEmpty = label(peopleList, "Nobody is online right now", {
            Size = UDim2.new(0, 0, 0, 32), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), TextSize = 13,
            TextColor3 = Role.dim, LayoutOrder = 100000, ZIndex = 7,
        })
        padding(peopleEmpty, 8, 8, 0, 0)
    end
    local scroll = create("ScrollingFrame", {
        Position = UDim2.new(0, 4, 0, listTop), Size = UDim2.new(1, -8, 0, height), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = Role.strokeStrong, ScrollBarImageTransparency = 0.1,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
        ClipsDescendants = true, ZIndex = 5,
    }, host)
    create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
    padding(scroll, 12, 12, 6, 12)
    local empty = label(scroll, tostring(props.Empty or "No messages yet. Say hi!"), {
        Size = UDim2.new(1, 0, 0, 44), Position = UDim2.new(), TextSize = 14, TextColor3 = Role.dim, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 0, ZIndex = 6,
    })
    local composer = create("Frame", {
        Position = UDim2.new(0, 10, 0, inputTop), Size = UDim2.new(1, -20, 0, M.Field), BackgroundTransparency = 1, ZIndex = 6,
    }, host)
    local field, box = inputField(window, composer, {
        Placeholder = props.Placeholder or "Write a message...", TextSize = M.Text - 1,
    }, UDim2.new(), UDim2.new(1, -(M.Field + 8), 0, M.Field))
    box.Position, box.Size = UDim2.new(0, 40, 0, 0), UDim2.new(1, -52, 1, 0)
    box.ClearTextOnFocus = false
    local limit = props.MaxLength or 200
    local left = label(field, "", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(28, 16), FontFace = Fonts.Medium, TextSize = 11,
        TextColor3 = Role.muted, TextXAlignment = Enum.TextXAlignment.Right, Visible = false, ZIndex = 9,
    })
    local emojiButton = create("TextButton", {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 5, 0.5, 0), Size = UDim2.fromOffset(M.Field - 10, M.Field - 10),
        BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 8,
    }, field)
    corner(emojiButton, UDim.new(0, 8))
    local emojiIcon = iconObject(emojiButton, "smile", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(18, 18), Color = Role.muted, ZIndex = 9,
    })
    local sendButton = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(M.Field, M.Field),
        BackgroundColor3 = Role.light, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 6,
    }, composer)
    corner(sendButton, UDim.new(0, 10))
    themedGradient(sendButton, { "fillTop", "fillBottom" }, { Rotation = 90 })
    shadow(sendButton, { Role = "fillBottom", Blur = 14, Y = 4, Spread = -3, Transparency = 0.62 })
    local sendIcon = iconObject(sendButton, "send", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(17, 17), Color = Role.onAccent, ZIndex = 7,
    })
    local lock = create("Frame", {
        Position = UDim2.new(0, 10, 0, top + 6), Size = UDim2.new(1, -20, 0, peopleHeight + height - 4 + M.Field), BackgroundColor3 = Role.field,
        BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 40,
    }, host)
    corner(lock, UDim.new(0, 12))
    stroke(lock, "stroke")
    light(lock, { Role = "accent", Corner = 12, Strength = 0.14, Offset = Vector2.new(0, -0.2), Scale = 1.1, ZIndex = 40 })
    local lockMark = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, -42), Size = UDim2.fromOffset(48, 48),
        BackgroundColor3 = Role.accent, BackgroundTransparency = 0.86, BorderSizePixel = 0, ZIndex = 41,
    }, lock)
    corner(lockMark, UDim.new(0, 15))
    stroke(lockMark, "accent", 1, 0.7)
    iconObject(lockMark, "lock", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(22, 22), Color = Role.accent, ZIndex = 42,
    })
    local lockText = label(lock, "", {
        AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -6), Size = UDim2.new(1, -40, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, TextSize = 14, FontFace = Fonts.Medium, TextColor3 = Role.textSoft, TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 41,
    })
    local control = {
        Rows = {}, ById = {}, Max = props.Max or 80, TextBox = box, Scroll = scroll, Animations = {}, Locked = false, Connections = connections, Missed = 0,
    }
    local order, stick, lastDay, gliding, lastY = 0, true, nil, nil, 0
    local function maxScroll()
        return math.max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y)
    end
    local function stopGlide()
        local glide = gliding
        gliding = nil
        if glide then glide:Cancel() end
    end
    local function toBottom()
        if not scroll.Parent then return end
        stopGlide()
        scroll.CanvasPosition = Vector2.new(0, maxScroll())
    end
    local function glideToBottom()
        if not scroll.Parent then return end
        local goal = maxScroll()
        if not Motion.On or math.abs(goal - scroll.CanvasPosition.Y) > scroll.AbsoluteWindowSize.Y * 1.5 then return toBottom() end
        local glide = tween(scroll, Theme.tweenSlide, { CanvasPosition = Vector2.new(0, goal) })
        gliding = glide
        glide.Completed:Connect(function()
            if gliding == glide then gliding = nil end
        end)
    end
    local function effectiveScale()
        local width = sendButton.AbsoluteSize.X
        return width > 0 and width / M.Field or 1
    end

    local latest, latestText
    local function paintLatest()
        local away = maxScroll() - scroll.CanvasPosition.Y
        local shown = not stick and not control.Locked and (control.Missed > 0 or away > 260 * effectiveScale())
        if stick then control.Missed = 0 end
        if not latest then
            if not shown then return end
            latest = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, inputTop - replyRoom - 8), Size = UDim2.fromOffset(140, 27),
                BackgroundColor3 = Role.light, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 22,
            }, host)
            corner(latest, UDim.new(1, 0))
            themedGradient(latest, { "fillTop", "fillBottom" }, { Rotation = 90 })
            shadow(latest, { Blur = 16, Y = 5, Spread = -3, Transparency = 0.5 })
            iconObject(latest, "arrow-down", {
                AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 11, 0.5, 0), Size = UDim2.fromOffset(13, 13), Color = Role.onAccent, ZIndex = 23,
            })
            latestText = create("TextButton", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, FontFace = Fonts.Bold, TextSize = 12, TextColor3 = Role.onAccent,
                Text = "", ZIndex = 23,
            }, latest)
            padding(latestText, 17, 0, 0, 0)
            link(latestText.Activated, function() control:ScrollToBottom(true) end)
        end
        if (latest:GetAttribute("Shown") == true) ~= shown then
            latest:SetAttribute("Shown", shown)
            pop(latest, shown, 0.7)
        end
        if not shown then return end
        local text = control.Missed > 0 and (control.Missed == 1 and "1 new message" or control.Missed .. " new messages") or "Go to the latest"
        if latestText.Text ~= text then
            latestText.Text = text
            latest.Size = UDim2.fromOffset(math.ceil(measureText(window, text, Fonts.Bold, 12)) + 46, 27)
        end
    end

    local taps = M.Compact or Library.IsTouch
    local picker, pickerFor
    local tools, toolButtons, toolsFor, toolsOver, toolsArmed, hovered = nil, {}, nil, false, nil, nil
    local quick, quickFor, quickOver, quickMarks = nil, nil, false, {}
    local function myReaction(handle, emoji)
        for _, item in ipairs(handle and handle.Message.Reactions or {}) do
            if item.Emoji == emoji then return item.Mine == true end
        end
        return false
    end
    local function closePicker()
        pickerFor = nil
        if picker then pop(picker, false) end
    end
    local function hideQuick()
        quickFor, quickOver = nil, false
        if quick then pop(quick, false, 0.8) end
    end
    local function hideTools()
        toolsFor, toolsArmed = nil, nil
        if tools then tools.Visible = false end
    end
    local function react(handle, emoji)
        hideQuick()
        if pickerFor then closePicker() end
        hideTools()
        if control.Locked or not handle or not handle.Frame.Parent or handle.State then return end
        if props.Can and safeCall(props.Can, handle.Message, "react") == false then return end
        safeCall(props.OnReact, handle.Message, emoji, handle)
    end
    local function pickerHeight()
        return math.min(6 * 34 + 12, math.max(84, height + peopleHeight - replyRoom - 14))
    end
    local function openPicker(handle)
        if picker and picker.Visible and pickerFor == handle then return closePicker() end
        if not picker then
            picker = create("Frame", {
                AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 8), Size = UDim2.fromOffset(8 * 34 + 12, pickerHeight()),
                BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 30,
            }, host)
            corner(picker, UDim.new(0, 14))
            edge(picker, "strokeStrong", "stroke")
            shadow(picker, { Blur = 26, Y = 10, Spread = -4, Transparency = 0.45 })
            local grid = create("ScrollingFrame", {
                Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -12), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Role.strokeStrong,
                ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = UDim2.fromOffset(0, math.ceil(#ChatEmojis / 8) * 34), ZIndex = 31,
            }, picker)
            create("UIGridLayout", { CellSize = UDim2.fromOffset(32, 32), CellPadding = UDim2.fromOffset(2, 2), SortOrder = Enum.SortOrder.LayoutOrder }, grid)
            for index, emoji in ipairs(ChatEmojis) do
                local pick = create("TextButton", {
                    BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
                    Text = emoji, TextSize = 19, FontFace = Fonts.Regular, LayoutOrder = index, ZIndex = 32,
                }, grid)
                corner(pick, UDim.new(0, 9))
                pick.MouseEnter:Connect(function() tween(pick, Theme.tweenFast, { BackgroundTransparency = 0, TextSize = Motion.On and 23 or 19 }) end)
                pick.MouseLeave:Connect(function() tween(pick, Theme.tweenFast, { BackgroundTransparency = 1, TextSize = 19 }) end)
                pick.Activated:Connect(function()
                    if pickerFor then return react(pickerFor, emoji) end
                    if (utf8.len(box.Text) or #box.Text) + 2 <= limit then box.Text = box.Text .. emoji end
                end)
            end
        end
        pickerFor = handle
        picker.Size = UDim2.fromOffset(8 * 34 + 12, pickerHeight())
        picker.Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 8)
        pop(picker, true, 0.84)
    end
    local function placeQuick(handle)
        local scale = effectiveScale()
        local spot = handle.Bubble and handle.Bubble.Parent and handle.Bubble or handle.Frame
        local above = (spot.AbsolutePosition.Y - host.AbsolutePosition.Y) / scale - 7
        local below = above + spot.AbsoluteSize.Y / scale + 14
        local under = above - 42 < listTop
        local y = under and math.min(below, listTop + height - replyRoom - 46) or above
        local right = handle.Message.Mine == true
        quick.AnchorPoint = Vector2.new(right and 1 or 0, under and 0 or 1)
        quick.Position = UDim2.new(right and 1 or 0, right and -12 or 12, 0, y)
    end
    local function showQuick(handle)
        if type(props.OnReact) ~= "function" or control.Locked or handle.State or not handle.Frame.Parent then return end
        if not quick then
            quick = create("Frame", {
                Size = UDim2.fromOffset(#QuickReactions * 36 + 46, 42), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 27,
            }, host)
            corner(quick, UDim.new(1, 0))
            edge(quick, "strokeStrong", "stroke")
            shadow(quick, { Blur = 24, Y = 9, Spread = -4, Transparency = 0.42 })
            for index, emoji in ipairs(QuickReactions) do
                local mark = { Emoji = emoji }
                mark.Button = create("TextButton", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 6 + (index - 0.5) * 36, 0.5, 0), Size = UDim2.fromOffset(34, 34), BackgroundColor3 = Role.accent, BackgroundTransparency = 1,
                    BorderSizePixel = 0, AutoButtonColor = false, Text = emoji, TextSize = 21, FontFace = Fonts.Regular, ZIndex = 28,
                }, quick)
                corner(mark.Button, UDim.new(1, 0))
                mark.Scale = create("UIScale", {}, mark.Button)
                link(mark.Button.MouseEnter, function()
                    if Motion.On then tween(mark.Scale, Theme.tweenPop, { Scale = 1.28 }) end
                end)
                link(mark.Button.MouseLeave, function() tween(mark.Scale, Theme.tweenFast, { Scale = 1 }) end)
                link(mark.Button.Activated, function() react(quickFor, emoji) end)
                quickMarks[index] = mark
            end
            local more = create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = Role.raised, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 28,
            }, quick)
            corner(more, UDim.new(1, 0))
            iconObject(more, "plus", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), Color = Role.textSoft, ZIndex = 29,
            })
            link(more.Activated, function()
                local handle = quickFor
                hideQuick()
                hideTools()
                if handle then openPicker(handle) end
            end)
            link(quick.MouseEnter, function() quickOver = true end)
            link(quick.MouseLeave, function()
                quickOver = false
                if taps then return end
                local handle = quickFor
                task.delay(0.45, function()
                    if quickFor == handle and not quickOver then hideQuick() end
                end)
            end)
        end
        local fresh = quickFor ~= handle
        quickFor = handle
        placeQuick(handle)
        for index, mark in ipairs(quickMarks) do
            mark.Button.BackgroundTransparency = myReaction(handle, mark.Emoji) and 0.7 or 1
            if fresh and Motion.On then
                mark.Scale.Scale = 0.2
                tween(mark.Scale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (index - 1) * 0.022), { Scale = 1 })
            end
        end
        pop(quick, true, 0.8)
    end
    local function paintTools()
        for _, item in ipairs(menu) do
            local button, armed = toolButtons[item.Id], toolsArmed == item.Id
            local allowed = true
            if props.Can and toolsFor then allowed = safeCall(props.Can, toolsFor.Message, item.Id) ~= false end
            if taps and item.Id == "react" then allowed = false end
            button.Frame.Visible = allowed
            button.Frame.Text = armed and tostring(item.Confirm) or not item.Icon and item.Title and tostring(item.Title) or ""
            local wide = button.Frame.Text ~= ""
            button.Frame.AutomaticSize = wide and Enum.AutomaticSize.X or Enum.AutomaticSize.None
            button.Frame.Size = UDim2.fromOffset(wide and 0 or 28, 24)
            if button.Icon then button.Icon.Visible = not armed end
            setRole(button.Frame, "BackgroundColor3", armed and "danger" or "raised", true)
            setRole(button.Frame, "TextColor3", armed and "light" or "textSoft", true)
            button.Frame.BackgroundTransparency = armed and 0 or 1
        end
    end
    local function useTool(item)
        local handle = toolsFor
        if not handle then return end
        if item.Id == "react" then
            hideTools()
            return showQuick(handle)
        end
        if item.Confirm and toolsArmed ~= item.Id then
            toolsArmed = item.Id
            paintTools()
            task.delay(3, function()
                if toolsFor == handle and toolsArmed == item.Id then
                    toolsArmed = nil
                    paintTools()
                end
            end)
            return
        end
        hideTools()
        hideQuick()
        if item.Id == "reply" then
            control:SetReply(handle.Message)
            if not M.Compact then box:CaptureFocus() end
        end
        safeCall(props.OnAction, handle.Message, item.Id, handle)
    end
    local function buildTools()
        tools = create("Frame", {
            AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.surfaceHover,
            BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 25,
        }, host)
        corner(tools, UDim.new(0, 10))
        edge(tools, "strokeStrong", "stroke")
        shadow(tools, { Blur = 16, Y = 5, Spread = -3, Transparency = 0.5 })
        padding(tools, 3, 3, 3, 3)
        create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, tools)
        for index, item in ipairs(menu) do
            local button = create("TextButton", {
                Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0,
                AutoButtonColor = false, FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.textSoft, Text = "", LayoutOrder = index, ZIndex = 26,
            }, tools)
            corner(button, UDim.new(0, 8))
            padding(button, 9, 9, 0, 0)
            local symbol = item.Icon and iconObject(button, item.Icon, {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), Color = Role[item.Danger and "danger" or "textSoft"], ZIndex = 27,
            }) or nil
            toolButtons[item.Id] = { Frame = button, Icon = symbol }
            link(button.Activated, function()
                window:_hideTooltip()
                useTool(item)
            end)
            link(button.MouseEnter, function()
                if toolsArmed ~= item.Id then tween(button, Theme.tweenFast, { BackgroundTransparency = 0 }) end
                if item.Tip then window:_showTooltip(button, tostring(item.Tip)) end
            end)
            link(button.MouseLeave, function()
                if toolsArmed ~= item.Id then tween(button, Theme.tweenFast, { BackgroundTransparency = 1 }) end
                window:_hideTooltip()
            end)
        end
        link(tools.MouseEnter, function() toolsOver = true end)
        link(tools.MouseLeave, function()
            toolsOver = false
            task.delay(0.15, function()
                if not toolsOver and toolsFor and hovered ~= toolsFor then hideTools() end
            end)
        end)
    end
    local function showTools(handle)
        if #menu == 0 or control.Locked or handle.State then return end
        if not tools then buildTools() end
        if quickFor then hideQuick() end
        toolsFor, toolsArmed = handle, nil
        paintTools()
        local any = false
        for _, button in pairs(toolButtons) do any = any or button.Frame.Visible end
        if not any then
            hideTools()
            return
        end
        local scale = effectiveScale()
        local spot = handle.Bubble and handle.Bubble.Parent and handle.Bubble or handle.Frame
        local y = (spot.AbsolutePosition.Y - host.AbsolutePosition.Y) / scale
        local right = handle.Message.Mine == true
        if taps then
            y = y + spot.AbsoluteSize.Y / scale + 5
            right = not right
        else
            y = y - 19
        end
        tools.AnchorPoint = Vector2.new(right and 0 or 1, 0)
        tools.Position = UDim2.new(right and 0 or 1, right and 12 or -14, 0, math.clamp(y, listTop + 3, math.max(listTop + 3, listTop + height - replyRoom - 34)))
        tools.Visible = true
    end

    local replyBar, replyName, replyText
    local function layout(smooth)
        inputTop = listTop + height + 2
        local size = UDim2.new(1, -8, 0, math.max(40, height - replyRoom))
        if smooth and Motion.On then tween(scroll, Theme.tweenFast, { Size = size }) else scroll.Size = size end
        composer.Position = UDim2.new(0, 10, 0, inputTop)
        lock.Size = UDim2.new(1, -20, 0, peopleHeight + height - 4 + M.Field)
        if picker then
            picker.Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 8)
            picker.Size = UDim2.fromOffset(8 * 34 + 12, pickerHeight())
        end
        if latest then latest.Position = UDim2.new(0.5, 0, 0, inputTop - replyRoom - 8) end
        if replyBar then replyBar.Position = UDim2.new(0.5, 0, 0, inputTop - 5) end
        if control.Suggest then control.Suggest.Frame.Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 6) end
        if control.Ghosts then control.Ghosts.Size = UDim2.new(1, -24, 0, math.max(40, height - 12)) end
    end
    function control:SetReply(message)
        self.Reply = type(message) == "table" and message or nil
        if self.Reply and not replyBar then
            replyBar = create("Frame", { AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.new(1, -20, 0, 38), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, Visible = false, ZIndex = 21 }, host)
            corner(replyBar, UDim.new(0, 10))
            create("Frame", { Position = UDim2.fromOffset(9, 7), Size = UDim2.new(0, 3, 1, -14), BackgroundColor3 = Role.accent, BorderSizePixel = 0, ZIndex = 22 }, replyBar)
            replyName = label(replyBar, "", {
                Position = UDim2.fromOffset(20, 4), Size = UDim2.new(1, -54, 0, 15), FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role.accentText, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 22,
            })
            replyText = label(replyBar, "", {
                Position = UDim2.fromOffset(20, 18), Size = UDim2.new(1, -54, 0, 15), TextSize = 12, TextColor3 = Role.textSoft, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 22,
            })
            local stop = create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -4, 0.5, 0), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1, BorderSizePixel = 0,
                AutoButtonColor = false, Text = "", ZIndex = 22,
            }, replyBar)
            iconObject(stop, "x", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), Color = Role.muted, ZIndex = 23,
            })
            link(stop.Activated, function() control:SetReply(nil) end)
        end
        local shown = self.Reply ~= nil
        local moved = shown ~= (replyRoom > 0)
        replyRoom = shown and 43 or 0
        if replyBar then
            if shown then
                replyName.Text = "Replying to " .. (self.Reply.Mine and "yourself" or tostring(self.Reply.Name or "User"))
                replyText.Text = (string.gsub(tostring(self.Reply.Text or ""), "%s+", " "))
            end
            pop(replyBar, shown, 0.94)
        end
        if moved then layout(true) end
    end

    link(scroll:GetPropertyChangedSignal("CanvasPosition"), function()
        local y = scroll.CanvasPosition.Y
        if gliding and y < lastY - 1 then stopGlide() end
        lastY = y
        stick = gliding ~= nil or y >= maxScroll() - 24 * effectiveScale()
        if toolsFor then hideTools() end
        if quickFor then
            if gliding then placeQuick(quickFor) else hideQuick() end
        end
        paintLatest()
    end)
    link(scroll:GetPropertyChangedSignal("AbsoluteCanvasSize"), function()
        if not stick then return end
        if control.Fresh then
            control.Fresh = false
            glideToBottom()
        else
            toBottom()
        end
    end)
    link(scroll:GetPropertyChangedSignal("AbsoluteWindowSize"), function()
        if stick then toBottom() end
    end)
    link(scroll.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            hideTools()
            hideQuick()
            closePicker()
        end
    end)
    link(RunService.RenderStepped, function(delta)
        if #control.Animations == 0 then return end
        for index = #control.Animations, 1, -1 do
            local animation = control.Animations[index]
            if not animation.Image.Parent or (animation.Layers and not animation.Layers[1].Parent) then
                table.remove(control.Animations, index)
            elseif animation.Player then
                if host.Visible ~= false then animation.Player:Step(delta) end
            else
                animation.Elapsed = animation.Elapsed + delta
                local frameTime = math.max(0.02, tonumber(animation.Delays[animation.Index]) or 0.1)
                if animation.Elapsed >= frameTime then
                    animation.Elapsed = math.min(animation.Elapsed - frameTime, 0.5)
                    if animation.Layers then
                        animation.Layers[animation.Index].Visible = false
                        animation.Index = animation.Index % #animation.Layers + 1
                        animation.Layers[animation.Index].Visible = true
                    else
                        animation.Index = animation.Index % #animation.Frames + 1
                        animation.Image.Image = animation.Frames[animation.Index]
                    end
                end
            end
        end
    end)
    local function mediaSize(width, height)
        local available = room - (avatarsOn and 40 or 0) - 10
        local maxWidth = math.max(110, math.min(props.MediaWidth or 220, available))
        width, height = tonumber(width) or maxWidth, tonumber(height) or math.floor(maxWidth * 0.6)
        local fit = math.min(maxWidth / math.max(width, 1), 180 / math.max(height, 1), 1.5)
        return UDim2.fromOffset(math.max(24, math.floor(width * fit)), math.max(24, math.floor(height * fit)))
    end

    local function keep(handle)
        table.insert(control.Rows, handle)
        while #control.Rows > control.Max do
            local oldest = table.remove(control.Rows, 1)
            if oldest.Id and control.ById[oldest.Id] == oldest then control.ById[oldest.Id] = nil end
            if toolsFor == oldest then hideTools() end
            if quickFor == oldest then hideQuick() end
            if oldest.Frame.Parent then oldest.Frame:Destroy() end
        end
        local first = control.Rows[1]
        if first and first.Dress then first.Dress() end
    end
    function control:SetLoading(on)
        on = on == true and not self.Locked and #self.Rows == 0
        self.Loading = on
        if on == (self.Ghosts ~= nil) then return end
        empty.Visible = not on and #self.Rows == 0
        if not on then
            local ghosts = self.Ghosts
            self.Ghosts = nil
            ghosts:Destroy()
            return
        end
        local ghosts = create("Frame", {
            Name = "Ghosts", Position = UDim2.new(0, 12, 0, listTop + 6), Size = UDim2.new(1, -24, 0, math.max(40, height - 12)), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 6,
        }, host)
        self.Ghosts = ghosts
        local y = 0
        for index, spec in ipairs({ { 0.52, 34, false }, { 0.66, 50, false }, { 0.44, 34, true }, { 0.58, 34, false }, { 0.5, 50, true }, { 0.36, 34, false } }) do
            local inset = avatarsOn and not spec[3] and 38 or 0
            if inset > 0 then
                local face = create("Frame", { Position = UDim2.fromOffset(0, y), Size = UDim2.fromOffset(30, 30), BackgroundColor3 = Role.raised, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 6 }, ghosts)
                corner(face, UDim.new(1, 0))
            end
            local ghost = create("Frame", {
                AnchorPoint = Vector2.new(spec[3] and 1 or 0, 0), Position = UDim2.new(spec[3] and 1 or 0, inset, 0, y), Size = UDim2.new(spec[1], -inset, 0, spec[2]), BackgroundColor3 = Role.raised,
                BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 6,
            }, ghosts)
            corner(ghost, UDim.new(0, 14))
            local sweep = create("UIGradient", {
                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.55) }), Offset = Vector2.new(-0.9, 0),
            }, ghost)
            if Motion.On then tween(sweep, TweenInfo.new(1.15, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, index * 0.08), { Offset = Vector2.new(0.9, 0) }) end
            y = y + spec[2] + 12
        end
    end
    function control:Divider(text, tone)
        order = order + 1
        text = tostring(text or "")
        local color = tone or "dim"
        local wide = math.ceil(measureText(window, text, Fonts.SemiBold, 11)) + 20
        local row = create("Frame", { Size = UDim2.new(1, -4, 0, 28), BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 6 }, scroll)
        for side = 0, 1 do
            create("Frame", {
                AnchorPoint = Vector2.new(side, 0.5), Position = UDim2.new(side, 0, 0.5, 2), Size = UDim2.new(0.5, -wide / 2, 0, 1), BackgroundColor3 = Role[tone or "stroke"],
                BackgroundTransparency = tone and 0.55 or 0, BorderSizePixel = 0, ZIndex = 6,
            }, row)
        end
        label(row, text, {
            Position = UDim2.fromOffset(0, 2), Size = UDim2.fromScale(1, 1), FontFace = Fonts.SemiBold, TextSize = 11, TextColor3 = Role[color],
            TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 7,
        })
        local handle = { Frame = row, Divider = true, Text = text }
        function handle:Remove()
            local at = table.find(control.Rows, self)
            if at then table.remove(control.Rows, at) end
            if row.Parent then row:Destroy() end
        end
        empty.Visible = false
        keep(handle)
        return handle
    end

    function control:Add(message)
        if type(message) ~= "table" then message = { Text = tostring(message or "") } end
        if self.Ghosts then self:SetLoading(false) end
        local text = tostring(message.Text or "")
        local time = tonumber(message.Time)
        local seconds = time and math.floor(time > 1e11 and time / 1000 or time) or nil
        if seconds then
            local day, title = chatDay(seconds)
            if day ~= lastDay and (lastDay or title ~= "Today") then self:Divider(title) end
            lastDay = day
        end
        order = order + 1
        local before = self.Rows[#self.Rows]
        local writer = message.Handle or message.AvatarKey or message.Name
        local mine, system = message.Mine == true, message.System == true
        local follows = before ~= nil and before.Message ~= nil and not before.Message.System and not system and before.Writer == writer and (before.Message.Mine == true) == mine
            and seconds ~= nil and before.Seconds ~= nil and seconds - before.Seconds < 300
        local acts = #menu > 0 and not system
        local row = create(acts and "TextButton" or "Frame", {
            Size = UDim2.new(1, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = order, ZIndex = 6,
        }, scroll)
        local handle = { Frame = row, Message = message, Id = message.Id, Writer = writer, Seconds = seconds, First = false }
        if acts then
            row.AutoButtonColor, row.Text = false, ""
            if taps then
                row.Activated:Connect(function()
                    if toolsFor == handle or quickFor == handle then
                        hideTools()
                        hideQuick()
                    else
                        showTools(handle)
                        if not (props.Can and safeCall(props.Can, message, "react") == false) then showQuick(handle) end
                    end
                end)
            else
                row.MouseEnter:Connect(function()
                    hovered = handle
                    if toolsFor ~= handle and not toolsOver and quickFor == nil then showTools(handle) end
                end)
                row.MouseLeave:Connect(function()
                    if hovered == handle then hovered = nil end
                    task.delay(0.15, function()
                        if toolsFor == handle and hovered ~= handle and not toolsOver then hideTools() end
                    end)
                end)
            end
        end
        local clickable = props.OnName ~= nil and not mine and message.Clickable ~= false and not system
        local function openName() safeCall(props.OnName, message) end
        local inset = avatarsOn and not mine and not system and 38 or 0
        local most = room - inset - ((mine or direct) and 44 or 22)
        local body = row
        if not system then
            body = create("Frame", {
                Position = UDim2.fromOffset(inset, 0), Size = UDim2.new(1, -inset, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 6,
            }, row)
            create("UIListLayout", {
                Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = mine and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left,
            }, body)
        end
        local function dress()
            if handle.First or system then return end
            handle.First = true
            create("UIPadding", { PaddingTop = UDim.new(0, 8) }, row)
            if inset > 0 then
                local key = message.AvatarKey or message.Handle
                local _, image = avatarCircle(row, key, message.Name, 30, { Position = UDim2.fromOffset(0, 1) }, clickable and openName or nil)
                if type(message.Avatar) == "string" and message.Avatar ~= "" then
                    image.Image = message.Avatar
                    if key ~= nil then avatarAssets[tostring(key)] = message.Avatar end
                end
            end
            local clock = seconds and { Size = UDim2.new(0, 0, 0, 14), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Medium, TextSize = 11, TextColor3 = Role.dim, ZIndex = 8 } or nil
            if mine or direct then
                if clock then
                    clock.LayoutOrder = 0
                    label(body, os.date("%H:%M", seconds), clock)
                end
                return
            end
            local head = create("Frame", {
                Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = 0, ZIndex = 7,
            }, body)
            create("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }, head)
            local nameButton = create("TextButton", {
                Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, BorderSizePixel = 0,
                AutoButtonColor = false, FontFace = Fonts.Bold, TextSize = 13, Text = tostring(message.Name or "User"),
                TextColor3 = Role.textSoft, TextTruncate = Enum.TextTruncate.AtEnd, Active = clickable, LayoutOrder = 1, ZIndex = 8,
            }, head)
            create("UISizeConstraint", { MaxSize = Vector2.new(170, 18) }, nameButton)
            if clickable then
                nameButton.MouseEnter:Connect(function() setRole(nameButton, "TextColor3", "accentText") end)
                nameButton.MouseLeave:Connect(function() setRole(nameButton, "TextColor3", "textSoft") end)
                nameButton.Activated:Connect(openName)
            end
            if message.Badge then
                local badge = create("TextLabel", {
                    Size = UDim2.new(0, 0, 0, 16), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role[message.BadgeRole or "warning"], BackgroundTransparency = 0.84,
                    BorderSizePixel = 0, FontFace = Fonts.Bold, TextSize = 10, TextColor3 = Role[message.BadgeRole or "warning"], Text = tostring(message.Badge), LayoutOrder = 2, ZIndex = 8,
                }, head)
                corner(badge, UDim.new(1, 0))
                padding(badge, 7, 7, 0, 0)
            end
            if clock then
                clock.Size, clock.LayoutOrder = UDim2.new(0, 0, 1, 0), 3
                label(head, os.date("%H:%M", seconds), clock)
            end
        end
        handle.Dress = dress

        local bubble, quoteWide, rest = nil, 0, message.Mention and not mine and 0.8 or 0
        local function fitBubble()
            if not bubble then return end
            local words = handle.Text and handle.Text.Parent == bubble and handle.Text or nil
            local natural = words and math.ceil(measureText(window, words.Text, words.FontFace, words.TextSize)) or 0
            local free = quoteWide == 0 and natural <= most - 32
            if words then
                words.TextWrapped = not free
                words.AutomaticSize = free and Enum.AutomaticSize.XY or Enum.AutomaticSize.Y
                words.Size = free and UDim2.fromOffset(14, 0) or UDim2.new(1, 0, 0, 0)
            end
            bubble.AutomaticSize = free and Enum.AutomaticSize.XY or Enum.AutomaticSize.Y
            bubble.Size = free and UDim2.new() or UDim2.fromOffset(math.min(math.max(quoteWide, math.ceil(natural * 1.06) + 4) + 24, most), 0)
        end
        local function needBubble()
            if bubble then return bubble end
            bubble = create("Frame", {
                Name = "Bubble", Size = UDim2.fromOffset(60, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = mine and Role.light or message.Mention and Role.accent or Role.raised,
                BackgroundTransparency = rest, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 7,
            }, body)
            corner(bubble, UDim.new(0, 14))
            if mine then themedGradient(bubble, { "fillTop", "fillBottom" }, { Rotation = 90 }) end
            if message.Mention and not mine then stroke(bubble, "accent", 1, 0.45) end
            padding(bubble, 12, 12, 7, 8)
            handle.Bubble = bubble
            return bubble
        end
        local function dropBubble()
            if bubble and quoteWide == 0 and not (handle.Text and handle.Text.Parent == bubble) then
                bubble:Destroy()
                bubble, handle.Bubble = nil, nil
            end
        end
        local function writeText(value)
            if handle.Text and handle.Text.Parent then handle.Text:Destroy() end
            handle.Text = nil
            if value == "" then return dropBubble() end
            local big = quoteWide == 0 and bigEmojis(value)
            if big then dropBubble() end
            handle.Text = label(big and body or needBubble(), value, {
                Size = UDim2.new(big and 0 or 1, 0, 0, 0), AutomaticSize = big and Enum.AutomaticSize.XY or Enum.AutomaticSize.Y, Position = UDim2.fromOffset(0, quoteWide > 0 and 43 or 0), FontFace = Fonts.Medium,
                TextSize = big and 34 or 14, TextColor3 = mine and not big and Role.onAccent or Role.text, TextWrapped = false, RichText = false, LineHeight = 1.08, LayoutOrder = 2, ZIndex = 8,
            })
            if not big then fitBubble() end
        end
        if system then
            create("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 3) }, row)
            label(row, text, {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), FontFace = Fonts.Medium, TextXAlignment = Enum.TextXAlignment.Center,
                TextSize = 12, TextColor3 = Role.muted, TextWrapped = true, LayoutOrder = 1, ZIndex = 7,
            })
        else
            if not follows then dress() end
            if type(message.Reply) == "table" then
                local who, words = tostring(message.Reply.Name or "User"), (string.gsub(tostring(message.Reply.Text or ""), "%s+", " "))
                quoteWide = math.clamp(math.ceil(math.max(measureText(window, who, Fonts.Bold, 11), measureText(window, words, Fonts.Medium, 12))) + 28, 96, most - 24)
                local quote = create("TextButton", {
                    Name = "Quote", Size = UDim2.new(1, 0, 0, 37), BackgroundColor3 = mine and Role.light or Role.field, BackgroundTransparency = mine and 0.84 or 0.35, BorderSizePixel = 0,
                    AutoButtonColor = false, Text = "", ZIndex = 8,
                }, needBubble())
                corner(quote, UDim.new(0, 8))
                create("Frame", {
                    Position = UDim2.fromOffset(7, 7), Size = UDim2.new(0, 3, 1, -14), BackgroundColor3 = Role[mine and "onAccent" or "accent"], BorderSizePixel = 0, ZIndex = 9,
                }, quote)
                label(quote, who, {
                    Position = UDim2.fromOffset(17, 4), Size = UDim2.new(1, -24, 0, 14), FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role[mine and "onAccent" or "accentText"], TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 9,
                })
                label(quote, words, {
                    Position = UDim2.fromOffset(17, 18), Size = UDim2.new(1, -24, 0, 15), TextSize = 12, TextColor3 = Role[mine and "onAccent" or "textSoft"], TextTransparency = mine and 0.15 or 0, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 9,
                })
                quote.Activated:Connect(function() control:Jump(message.Reply.Id) end)
                fitBubble()
            end
            if text ~= "" then writeText(text) end
        end

        local media
        local function ensureMedia(width, height)
            if not media then
                media = create("ImageLabel", {
                    Size = mediaSize(width, height), BackgroundColor3 = Role.surface, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Fit,
                    Image = "", LayoutOrder = 3, ZIndex = 7,
                }, body)
                corner(media, UDim.new(0, 12))
                if props.OnMedia then
                    local open = create("TextButton", {
                        Name = "Open", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 12,
                    }, media)
                    local mark = create("Frame", {
                        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 6), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.35,
                        BorderSizePixel = 0, Visible = taps == true, ZIndex = 13,
                    }, open)
                    corner(mark, UDim.new(0, 8))
                    iconObject(mark, "maximize-2", {
                        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(13, 13), Color = Role.light, ZIndex = 14,
                    })
                    open.MouseEnter:Connect(function() mark.Visible = handle.HasMedia == true end)
                    open.MouseLeave:Connect(function() mark.Visible = taps == true and handle.HasMedia == true end)
                    open.Activated:Connect(function()
                        if handle.HasMedia then safeCall(props.OnMedia, message, handle) end
                    end)
                    handle.MediaMark = mark
                    mark.Visible = false
                end
            else
                media.Size = mediaSize(width, height)
            end
            return media
        end
        local function hasMedia()
            handle.HasMedia = true
            if handle.MediaMark then handle.MediaMark.Visible = taps == true end
        end
        local loadingIcon, loadingTween
        local function stopLoading()
            if loadingTween then
                loadingTween:Cancel()
                loadingTween = nil
            end
            if loadingIcon and loadingIcon.Parent then loadingIcon:Destroy() end
            loadingIcon = nil
            if media then media.BackgroundTransparency = 0 end
        end
        function handle:SetLoading(width, height)
            if not row.Parent then return end
            local image = ensureMedia(width or 220, height or 140)
            image.Image = ""
            if loadingIcon then return end
            loadingIcon = iconObject(image, "download", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(22, 22), Color = Role.muted, ZIndex = 8,
            })
            loadingTween = TweenService:Create(image, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { BackgroundTransparency = 0.6 })
            loadingTween:Play()
        end
        function handle:ClearMedia()
            stopLoading()
            if media and media.Parent then media:Destroy() end
            media, handle.HasMedia, handle.MediaMark = nil, false, nil
        end
        function handle:SetText(value)
            value = tostring(value or "")
            if not row.Parent or value == (handle.Text and handle.Text.Parent and handle.Text.Text or "") then return end
            writeText(value)
        end
        local function clearFrameLayers(image)
            for _, child in ipairs(image:GetChildren()) do
                if child.Name == "MediaFrame" or child.Name == "MediaSheets" then child:Destroy() end
            end
        end
        function handle:SetImage(asset, width, height)
            if type(asset) ~= "string" or asset == "" or not row.Parent then return end
            stopLoading()
            local image = ensureMedia(width, height)
            clearFrameLayers(image)
            image.Image = asset
            hasMedia()
        end
        function handle:SetSheets(sheets)
            if type(sheets) ~= "table" or not row.Parent then return end
            stopLoading()
            local image = ensureMedia(sheets.Width, sheets.Height)
            clearFrameLayers(image)
            image.Image = ""
            local holder = create("Frame", { Name = "MediaSheets", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8 }, image)
            local player = sheetPlayer(holder, sheets, { ZIndex = 8 })
            if not player then return end
            table.insert(control.Animations, { Image = holder, Player = player })
            hasMedia()
        end
        function handle:SetFrames(frames, delays, width, height)
            if type(frames) ~= "table" or #frames == 0 or not row.Parent then return end
            stopLoading()
            local image = ensureMedia(width, height)
            clearFrameLayers(image)
            image.Image = ""
            local layers = {}
            for index, asset in ipairs(frames) do
                layers[index] = create("ImageLabel", {
                    Name = "MediaFrame", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset,
                    ScaleType = Enum.ScaleType.Fit, ZIndex = 8, Visible = index == 1,
                }, image)
                corner(layers[index], UDim.new(0, 12))
            end
            if #layers > 1 then
                table.insert(control.Animations, { Image = image, Layers = layers, Delays = delays or {}, Index = 1, Elapsed = 0 })
            end
            hasMedia()
        end

        local chips, chipHolder, adder = {}, nil, nil
        local function newReaction(emoji)
            local chip = { Emoji = emoji, Count = 0, Wide = 0 }
            chip.Frame = create("TextButton", {
                AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(44, 26), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 10,
            }, chipHolder)
            corner(chip.Frame, UDim.new(1, 0))
            chip.Rim = stroke(chip.Frame, "strokeStrong", 1)
            chip.Tint = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.accent, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 10 }, chip.Frame)
            corner(chip.Tint, UDim.new(1, 0))
            chip.Face = label(chip.Frame, emoji, {
                Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0, 18, 1, 0), FontFace = Fonts.Regular, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 11,
            })
            chip.Label = label(chip.Frame, "", {
                Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -34, 1, 0), FontFace = Fonts.Bold, TextSize = 12, TextColor3 = Role.textSoft, ZIndex = 11,
            })
            chip.Scale = create("UIScale", {}, chip.Frame)
            chip.Frame.Activated:Connect(function()
                window:_hideTooltip()
                react(handle, emoji)
            end)
            chip.Frame.MouseEnter:Connect(function()
                if chip.Names and chip.Names ~= "" then window:_showTooltip(chip.Frame, chip.Names) end
            end)
            chip.Frame.MouseLeave:Connect(function() window:_hideTooltip() end)
            return chip
        end
        function handle:SetReactions(list)
            list = type(list) == "table" and list or {}
            message.Reactions = list
            if system or not row.Parent then return end
            if #list == 0 then
                if chipHolder then chipHolder:Destroy() end
                chips, chipHolder, adder = {}, nil, nil
                return
            end
            local lively = self.Reacted == true or message.Quiet ~= true
            self.Reacted = true
            if not chipHolder then
                chipHolder = create("Frame", { Name = "Reactions", Size = UDim2.fromOffset(most, 20), BackgroundTransparency = 1, LayoutOrder = 4, ZIndex = 9 }, body)
            end
            local shown, alive = {}, {}
            for _, item in ipairs(list) do
                local emoji = tostring(item.Emoji)
                local chip, count = chips[emoji], math.max(1, math.floor(tonumber(item.Count) or 1))
                local fresh = chip == nil
                if fresh then
                    chip = newReaction(emoji)
                    chips[emoji] = chip
                end
                if lively and Motion.On and (fresh or chip.Count ~= count) then
                    chip.Scale.Scale = fresh and 0.35 or 1.22
                    tween(chip.Scale, Theme.tweenPop, { Scale = 1 })
                end
                local instant = fresh or not lively
                chip.Count, chip.Names = count, item.Names and tostring(item.Names) or ""
                chip.Label.Text = count > 99 and "99+" or tostring(count)
                chip.Wide = 37 + math.ceil(measureText(window, chip.Label.Text, Fonts.Bold, 12))
                chip.Frame.Size = UDim2.fromOffset(chip.Wide, 26)
                setRole(chip.Label, "TextColor3", item.Mine and "accentText" or "textSoft", instant)
                setRole(chip.Rim, "Color", item.Mine and "accent" or "strokeStrong", instant)
                chip.Tint.BackgroundTransparency = item.Mine and 0.8 or 1
                alive[emoji] = true
                table.insert(shown, chip)
            end
            for emoji, chip in pairs(chips) do
                if not alive[emoji] then
                    chip.Frame:Destroy()
                    chips[emoji] = nil
                end
            end
            if not adder and type(props.OnReact) == "function" then
                adder = { Wide = 32 }
                adder.Frame = create("TextButton", {
                    Name = "Add", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(32, 26), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 10,
                }, chipHolder)
                corner(adder.Frame, UDim.new(1, 0))
                stroke(adder.Frame, "strokeStrong", 1)
                iconObject(adder.Frame, "smile-plus", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 14), Color = Role.muted, ZIndex = 11,
                })
                adder.Frame.Activated:Connect(function()
                    if quickFor == handle then return hideQuick() end
                    if not (props.Can and safeCall(props.Can, message, "react") == false) then showQuick(handle) end
                end)
            end
            if adder then table.insert(shown, adder) end
            local lines, line, x = {}, {}, 0
            for _, chip in ipairs(shown) do
                if x > 0 and x + chip.Wide > most then
                    table.insert(lines, { line, x - 4 })
                    line, x = {}, 0
                end
                table.insert(line, { chip, x })
                x = x + chip.Wide + 4
            end
            table.insert(lines, { line, x - 4 })
            for number, entry in ipairs(lines) do
                local shift = mine and most - entry[2] or 0
                for _, spot in ipairs(entry[1]) do
                    spot[1].Frame.Position = UDim2.fromOffset(shift + spot[2] + spot[1].Wide / 2, (number - 1) * 29 + 5)
                end
            end
            chipHolder.Size = UDim2.fromOffset(most, #lines * 29 - 10)
        end

        local retry, rim
        function handle:SetState(state, problem)
            if not row.Parent then return end
            self.State = state
            if self.Text and self.Text.Parent then tween(self.Text, Theme.tweenFast, { TextTransparency = state and 0.45 or 0 }) end
            if retry then
                retry:Destroy()
                retry = nil
            end
            if rim then
                rim:Destroy()
                rim = nil
            end
            if state ~= "failed" then return end
            if bubble then rim = stroke(bubble, "danger", 1.5, 0.2) end
            retry = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, FontFace = Fonts.SemiBold, TextSize = 12,
                TextColor3 = Role.danger, TextXAlignment = mine and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left, TextWrapped = true, Text = tostring(problem or "Not sent") .. "  ·  Tap to send it again", LayoutOrder = 5, ZIndex = 8,
            }, body)
            retry.Activated:Connect(function() safeCall(props.OnRetry, message, handle) end)
        end
        function handle:SetId(id)
            if self.Id and control.ById[self.Id] == self then control.ById[self.Id] = nil end
            self.Id, message.Id = id, id
            if id ~= nil then control.ById[id] = self end
        end
        function handle:Flash()
            if not row.Parent then return end
            local glow = stroke(bubble or media or row, "accentText", 2, 0)
            tween(glow, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Transparency = 1 })
            task.delay(1.55, function() glow:Destroy() end)
        end
        function handle:Remove()
            local at = table.find(control.Rows, self)
            if at then
                table.remove(control.Rows, at)
                local after = control.Rows[at]
                if self.First and after and after.Dress and after.Writer == self.Writer then after.Dress() end
                local above = control.Rows[at - 1]
                if above and above.Divider and (not after or after.Divider) then above:Remove() end
                if not after then
                    lastDay = nil
                    for index = #control.Rows, 1, -1 do
                        if control.Rows[index].Seconds then
                            lastDay = chatDay(control.Rows[index].Seconds)
                            break
                        end
                    end
                end
            end
            if self.Id and control.ById[self.Id] == self then control.ById[self.Id] = nil end
            if toolsFor == self then hideTools() end
            if quickFor == self then hideQuick() end
            if row.Parent then row:Destroy() end
            empty.Visible = #control.Rows == 0
        end
        if message.Id ~= nil then self.ById[message.Id] = handle end
        empty.Visible = false
        keep(handle)
        if type(message.Reactions) == "table" and #message.Reactions > 0 then handle:SetReactions(message.Reactions) end
        local live = message.Quiet ~= true
        if live and Motion.On and not system then
            local place = body.Position
            body.Position = place + UDim2.fromOffset(mine and 26 or -16, 0)
            tween(body, Theme.tweenSlide, { Position = place })
            if bubble then
                bubble.BackgroundTransparency = 1
                tween(bubble, Theme.tweenMed, { BackgroundTransparency = rest })
            end
            if handle.Text then
                handle.Text.TextTransparency = 1
                tween(handle.Text, Theme.tweenMed, { TextTransparency = 0 })
            end
        end
        if stick or mine and live then
            stick = true
            if live then self.Fresh = true end
            task.defer(function()
                if not live then toBottom() elseif not gliding then glideToBottom() end
            end)
        elseif live then
            self.Missed = self.Missed + 1
            paintLatest()
        end
        return handle
    end
    function control:Jump(id)
        local handle = id ~= nil and self.ById[id] or nil
        if not handle or not handle.Frame.Parent then return false end
        stopGlide()
        local offset = handle.Frame.AbsolutePosition.Y - scroll.AbsolutePosition.Y + scroll.CanvasPosition.Y
        tween(scroll, Theme.tweenMed, { CanvasPosition = Vector2.new(0, math.clamp(offset - scroll.AbsoluteWindowSize.Y * 0.3, 0, maxScroll())) })
        handle:Flash()
        return true
    end
    function control:SetReactions(id, list)
        local handle = id ~= nil and self.ById[id] or nil
        if handle and handle.SetReactions then handle:SetReactions(list) end
        return handle
    end
    function control:Clear()
        hideTools()
        hideQuick()
        closePicker()
        stopGlide()
        for _, handle in ipairs(self.Rows) do
            if handle.Frame.Parent then handle.Frame:Destroy() end
        end
        self.Rows, self.ById, self.Animations, self.Missed, self.Fresh = {}, {}, {}, 0, false
        for _, key in ipairs((function()
            local keys = {}
            for key in pairs(avatarLabels) do table.insert(keys, key) end
            return keys
        end)()) do forgetImages(key) end
        lastDay = nil
        empty.Visible = self.Ghosts == nil
        stick = true
        paintLatest()
    end
    function control:SetAvatar(key, asset)
        if key == nil or type(asset) ~= "string" or asset == "" then return end
        key = tostring(key)
        avatarAssets[key] = asset
        forgetImages(key)
        for _, image in ipairs(avatarLabels[key] or {}) do showFace(image, asset) end
        if self.Suggest then self.Suggest.Paint() end
        if self.OnFace then self.OnFace(key, asset) end
    end
    local chips, moreChip, greeted = {}, nil, false
    local function newChip(person)
        local chip = { Person = person }
        chip.Frame = create("TextButton", {
            Size = UDim2.fromOffset(54, 47), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ClipsDescendants = true, ZIndex = 7,
        }, peopleList)
        chip.Face = avatarCircle(chip.Frame, person.Key, person.Name, 28, {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), ZIndex = 8,
        })
        local dot = create("Frame", {
            AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 1, 1, 1), Size = UDim2.fromOffset(9, 9),
            BackgroundColor3 = Role.success, BorderSizePixel = 0, ZIndex = 12,
        }, chip.Face)
        corner(dot, UDim.new(1, 0))
        stroke(dot, "surface", 2)
        chip.Label = label(chip.Frame, "", {
            Position = UDim2.new(0, 1, 0, 32), Size = UDim2.new(1, -2, 0, 14), TextSize = 11, FontFace = Fonts.Medium,
            TextColor3 = person.Mine and Role.accentText or Role.textSoft, TextXAlignment = Enum.TextXAlignment.Center,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 8,
        })
        if props.OnName and not person.Mine then
            chip.Frame.Activated:Connect(function() safeCall(props.OnName, chip.Person) end)
        end
        return chip
    end
    local function dropChip(chip)
        local frame = chip.Frame
        if not Motion.On or not frame.Parent then return frame:Destroy() end
        tween(frame, Theme.tweenMed, { Size = UDim2.fromOffset(0, 47) })
        task.delay(Theme.tweenMed.Time, function() frame:Destroy() end)
    end
    function control:SetPeople(list)
        if not peopleList then return end
        list = type(list) == "table" and list or {}
        local most = props.OnMore and (props.PeopleShown or 14) or math.huge
        local count, others, alive = 0, 0, {}
        for _, person in ipairs(list) do
            if type(person) == "table" then
                count = count + 1
                if not person.Mine then others = others + 1 end
                if count <= most then
                    local key = tostring(person.Key or person.Name)
                    local chip = chips[key]
                    if chip and (chip.Person.Mine == true) ~= (person.Mine == true) then
                        chip.Frame:Destroy()
                        chip = nil
                    end
                    if not chip then
                        chip = newChip(person)
                        chips[key] = chip
                        if greeted and Motion.On then
                            chip.Frame.Size = UDim2.fromOffset(0, 47)
                            tween(chip.Frame, Theme.tweenMed, { Size = UDim2.fromOffset(54, 47) })
                        end
                    end
                    alive[key] = true
                    chip.Person = person
                    if chip.Frame.LayoutOrder ~= count then chip.Frame.LayoutOrder = count end
                    local name = person.Mine and "You" or tostring(person.Name or "User")
                    if chip.Label.Text ~= name then chip.Label.Text = name end
                    if type(person.Avatar) == "string" and person.Avatar ~= "" and (avatarAssets[key] ~= person.Avatar) then self:SetAvatar(key, person.Avatar) end
                end
            end
        end
        for key, chip in pairs(chips) do
            if not alive[key] then
                dropChip(chip)
                chips[key] = nil
                forgetImages(key)
            end
        end
        greeted = count > 0
        local more = count - most
        if more > 0 and not moreChip then
            moreChip = create("TextButton", {
                Size = UDim2.fromOffset(54, 47), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", LayoutOrder = 99999, ZIndex = 7,
            }, peopleList)
            local ring = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = Role.accent, BackgroundTransparency = 0.84,
                BorderSizePixel = 0, ZIndex = 8,
            }, moreChip)
            corner(ring, UDim.new(1, 0))
            control.MoreText = label(ring, "", {
                Size = UDim2.fromScale(1, 1), Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role.accentText, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
            })
            label(moreChip, "See all", {
                Position = UDim2.new(0, 1, 0, 32), Size = UDim2.new(1, -2, 0, 14), TextSize = 11, FontFace = Fonts.Medium, TextColor3 = Role.accentText,
                TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8,
            })
            moreChip.Activated:Connect(function() safeCall(props.OnMore) end)
        end
        if moreChip then
            moreChip.Visible = more > 0
            if more > 0 then control.MoreText.Text = "+" .. more end
        end
        local title = count > 0 and ("ONLINE NOW  ·  " .. count) or "ONLINE NOW"
        if peopleTitle.Text ~= title then peopleTitle.Text = title end
        peopleEmpty.Text = count > 0 and "Only you right now" or tostring(self.PeopleNote or "Nobody is online right now")
        peopleEmpty.Visible = others == 0
    end

    local function mentionStart(text)
        local start, query = string.match(text, "()@([^@\n]*)$")
        if not start or #query > 24 or (start > 1 and not string.find(string.sub(text, start - 1, start - 1), "%s")) then return nil end
        return start, query
    end
    local function buildSuggest()
        local suggest = { Slots = {}, List = {} }
        suggest.Frame = create("Frame", {
            AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 6), Size = UDim2.fromOffset(216, 40), BackgroundColor3 = Role.surfaceHover,
            BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 28,
        }, host)
        corner(suggest.Frame, UDim.new(0, 12))
        edge(suggest.Frame, "strokeStrong", "stroke")
        shadow(suggest.Frame, { Blur = 22, Y = 8, Spread = -4, Transparency = 0.45 })
        function suggest.Paint()
            for index = 1, math.max(#suggest.List, #suggest.Slots) do
                local person, slot = suggest.List[index], suggest.Slots[index]
                if person and not slot then
                    slot = {}
                    slot.Button = create("TextButton", {
                        Position = UDim2.fromOffset(4, 4 + (index - 1) * 32), Size = UDim2.new(1, -8, 0, 32), BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0,
                        AutoButtonColor = false, Text = "", ZIndex = 29,
                    }, suggest.Frame)
                    corner(slot.Button, UDim.new(0, 9))
                    slot.Holder, slot.Image = avatarCircle(slot.Button, nil, "", 22, { Position = UDim2.fromOffset(7, 5), ZIndex = 30 })
                    slot.Label = label(slot.Button, "", {
                        Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -46, 1, 0), FontFace = Fonts.SemiBold, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 30,
                    })
                    link(slot.Button.MouseEnter, function() slot.Button.BackgroundTransparency = 0 end)
                    link(slot.Button.MouseLeave, function() slot.Button.BackgroundTransparency = 1 end)
                    link(slot.Button.Activated, function()
                        local chosen, start = suggest.List[index], mentionStart(box.Text)
                        if not chosen or not start then return end
                        box.Text = string.sub(box.Text, 1, start - 1) .. "@" .. tostring(chosen.Name) .. " "
                        box:CaptureFocus()
                        pcall(function() box.CursorPosition = #box.Text + 1 end)
                    end)
                    suggest.Slots[index] = slot
                end
                if slot then
                    slot.Button.Visible = person ~= nil
                    if person then
                        slot.Label.Text = tostring(person.Name)
                        slot.Holder.Text = string.upper(string.match(tostring(person.Name), "%w") or "?")
                        slot.Image.Image = person.Avatar or avatarAssets[tostring(person.Key)] or ""
                    end
                end
            end
        end
        function suggest.Show(list)
            suggest.List = list
            if (#list > 0) ~= suggest.Shown then
                suggest.Shown = #list > 0
                pop(suggest.Frame, suggest.Shown, 0.88)
            end
            if #list == 0 then return end
            suggest.Frame.Size = UDim2.fromOffset(216, #list * 32 + 8)
            suggest.Paint()
        end
        return suggest
    end
    link(box:GetPropertyChangedSignal("Text"), function()
        local size = utf8.len(box.Text) or #box.Text
        local close = size > limit * 0.8
        if left.Visible ~= close then
            left.Visible = close
            box.Size = UDim2.new(1, close and -80 or -52, 1, 0)
        end
        if close then
            left.Text = tostring(limit - size)
            setRole(left, "TextColor3", size > limit and "danger" or "muted", true)
        end
        if not props.Suggest then return end
        local start, query = mentionStart(box.Text)
        local list = start and safeCall(props.Suggest, string.lower(query)) or nil
        list = type(list) == "table" and list or {}
        while #list > 4 do table.remove(list) end
        if not control.Suggest and #list > 0 then control.Suggest = buildSuggest() end
        if control.Suggest then control.Suggest.Show(list) end
    end)

    function control:SetLocked(text)
        self.Locked = type(text) == "string" and text ~= ""
        lock.Visible = self.Locked
        lockText.Text = self.Locked and text or ""
        if peopleFrame then peopleFrame.Visible = not self.Locked end
        scroll.Visible = not self.Locked
        field.Visible = not self.Locked
        emojiButton.Visible = not self.Locked
        sendButton.Visible = not self.Locked
        if self.Locked then
            self:SetLoading(false)
            hideTools()
            hideQuick()
            closePicker()
            if self.Suggest then self.Suggest.Show({}) end
            self:SetReply(nil)
            box:ReleaseFocus()
        end
        paintLatest()
    end
    function control:Count()
        local count = 0
        for _, handle in ipairs(self.Rows) do
            if not handle.Divider then count = count + 1 end
        end
        return count
    end
    function control:Find(id) return id ~= nil and self.ById[id] or nil end
    function control:SetHeight(value)
        height = value
        layout()
    end
    function control:ScrollToBottom(smooth)
        stick = true
        if smooth then glideToBottom() else toBottom() end
        paintLatest()
    end
    function control:AtBottom() return stick end
    function control:Disconnect()
        for _, connection in ipairs(connections) do connection:Disconnect() end
        table.clear(connections)
        self.Animations = {}
    end
    local function submit()
        if control.Locked then return end
        local text = box.Text
        if not text:match("%S") then return end
        local accepted = safeCall(props.OnSend, text, control.Reply)
        if accepted ~= false then
            box.Text = ""
            if not pickerFor then closePicker() end
            if control.Reply then control:SetReply(nil) end
            stick = true
            paintLatest()
            if Motion.On then
                sendIcon.Position = UDim2.new(0.5, -7, 0.5, 7)
                tween(sendIcon, Theme.tweenPop, { Position = UDim2.fromScale(0.5, 0.5) })
            end
        end
    end
    link(box.FocusLost, function(enterPressed)
        if not enterPressed then return end
        submit()
        if not M.Compact and not Library.IsTouch and props.KeepFocus and box.Text == "" then
            task.defer(function()
                if box.Parent and not control.Locked then box:CaptureFocus() end
            end)
        end
    end)
    link(sendButton.Activated, submit)
    link(emojiButton.Activated, function()
        if not control.Locked then openPicker(nil) end
    end)
    link(sendButton.MouseEnter, function() tween(sendButton, Theme.tweenFast, { BackgroundTransparency = 0.12 }) end)
    link(sendButton.MouseLeave, function() tween(sendButton, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
    link(emojiButton.MouseEnter, function()
        tween(emojiButton, Theme.tweenFast, { BackgroundTransparency = 0 })
        setRole(emojiIcon, iconColorProperty(emojiIcon), "text")
    end)
    link(emojiButton.MouseLeave, function()
        tween(emojiButton, Theme.tweenFast, { BackgroundTransparency = 1 })
        setRole(emojiIcon, iconColorProperty(emojiIcon), "muted")
    end)
    return control
end

local function roomAbove(window, section, card)
    local page = section.Tab.Page
    return (card.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y) / math.max(window.View.Scale.Scale, 0.01) - 4
end

function Section:Chat(options)
    options = options or {}
    local window = self.Window
    local M = window.M
    local fills = options.Height == "fill"
    local height = fills and (options.MinHeight or 200) or options.Height or 220
    local bare = options.Bare == true
    local headTop = bare and 4 or 39
    local chrome = headTop + M.Field + 12 + (options.People and 76 or 0)
    local card = self:_card(height + chrome)
    if options.Alone then self.Tab.NoFade = true end
    if not bare then sectionLabel(card, options.Title or "Chat", { Position = UDim2.new(0, 16, 0, 2), Size = UDim2.new(1, -180, 0, 36), TextSize = 12 }) end
    local status = label(card, "", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 2), Size = UDim2.new(0, 170, 0, 36),
        TextSize = 12, FontFace = Fonts.Medium, TextColor3 = Role.dim, TextXAlignment = Enum.TextXAlignment.Right,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
    })
    if bare then
        status.Position, status.Size, status.ZIndex, status.Visible = UDim2.new(1, -8, 0, 8), UDim2.new(1, -16, 0, 26), 24, false
        status.TextXAlignment = Enum.TextXAlignment.Center
        status.BackgroundTransparency = 0
        setRole(status, "BackgroundColor3", "surfaceHover", true)
        corner(status, UDim.new(0, 9))
    else
        create("Frame", {
            Position = UDim2.new(0, 14, 0, 38), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 5,
        }, card)
    end
    local chat = buildChat(window, card, {
        Top = headTop, Height = height, Width = M.Width - M.Pad * 2, Empty = options.Empty, Placeholder = options.Placeholder, Max = options.Max, OnReact = options.OnReact,
        MaxLength = options.MaxLength, OnSend = options.OnSend, OnName = options.OnName, People = options.People,
        Avatars = options.Avatars, OnMore = options.OnMore, PeopleShown = options.PeopleShown,
        Menu = options.Menu, Can = options.Can, OnAction = options.OnAction, OnRetry = options.OnRetry, Suggest = options.Suggest, KeepFocus = options.KeepFocus, OnMedia = options.OnMedia,
    })
    if fills then
        table.insert(window.Fitters, function()
            local measured = card.AbsoluteSize.Y
            if measured <= 0 or not self.Frame.Visible or self.Collapsed or window.ActiveTab ~= self.Tab then return end
            local others = options.Alone and roomAbove(window, self, card) or (self.Tab.Layout.AbsoluteContentSize.Y - measured) / math.max(window.View.Scale.Scale, 0.01)
            local fit = math.max((options.MinHeight or 200) + chrome, math.floor(window:GetContentHeight() - others + 0.02))
            if math.abs(fit - card.Size.Y.Offset) < 1 then return end
            card.Size = UDim2.new(1, 0, 0, fit)
            chat:SetHeight(fit - chrome)
        end)
    end
    local entry = window:_register(self, card, tostring(options.Title or "Chat"))
    local base = elementBase(entry, card)
    for key, value in pairs(base) do
        if chat[key] == nil then chat[key] = value end
    end
    local statusToken = 0
    function chat:SetStatus(text, tone)
        statusToken = statusToken + 1
        local token = statusToken
        status.Text = tostring(text or "")
        if bare then status.Visible = status.Text ~= "" end
        applyTone(status, "TextColor3", tone, "dim", true)
        if text and text ~= "" and tone then
            task.delay(4, function()
                if statusToken ~= token or not status.Parent then return end
                status.Text = ""
                if bare then status.Visible = false end
            end)
        end
    end
    return chat
end

function Window:OpenViewer(options)
    options = type(options) == "table" and options or {}
    if self.Viewer then self.Viewer:Close(true) end
    local window, connections = self, {}
    local gui = self.View.Gui
    local back = create("TextButton", {
        Name = "Viewer", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", Active = true, ZIndex = 900,
    }, gui)
    local stage = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, -8), Size = UDim2.fromOffset(200, 150), BackgroundColor3 = Role.surface, BorderSizePixel = 0, Active = true, ZIndex = 901,
    }, back)
    corner(stage, UDim.new(0, 14))
    stroke(stage, "strokeStrong", 1, 0.2)
    shadow(stage, { Blur = 70, Y = 20, Spread = -10, Transparency = 0.3, ZIndex = -2 })
    local scale = create("UIScale", { Scale = 0.94 }, stage)
    local picture = create("ImageLabel", {
        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Fit, ZIndex = 902,
    }, stage)
    corner(picture, UDim.new(0, 14))
    local bar = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 10), Size = UDim2.new(0, 0, 0, 34), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.bgTop, BorderSizePixel = 0, ZIndex = 903,
    }, stage)
    corner(bar, UDim.new(1, 0))
    stroke(bar, "strokeStrong")
    padding(bar, 14, 5, 0, 0)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center,
    }, bar)
    local function barText(text, order, role, font)
        return label(bar, tostring(text or ""), {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = font, TextSize = 13, TextColor3 = Role[role], LayoutOrder = order, ZIndex = 904,
        })
    end
    local title = barText(options.Title, 1, "text", Fonts.SemiBold)
    local status = barText(options.Status, 2, "muted", Fonts.Medium)
    title.Visible, status.Visible = title.Text ~= "", status.Text ~= ""
    local viewer = { Frame = back, Stage = stage, Closed = false, Picture = picture }
    local width, height, player, moves = 200, 150, nil, false
    local function fit()
        local screen = viewportSize()
        local room = Vector2.new(math.max(120, screen.X * 0.86), math.max(120, screen.Y * 0.8 - 40))
        local times = math.min(room.X / width, room.Y / height, moves and 2.4 or 4)
        stage.Size = UDim2.fromOffset(math.floor(width * times), math.floor(height * times))
    end
    local function clear()
        if player then
            for _, layer in ipairs(player.Layers) do layer:Destroy() end
            player = nil
        end
        for _, child in ipairs(stage:GetChildren()) do
            if child.Name == "ViewerFrame" then child:Destroy() end
        end
    end
    local frames, delays, index, elapsed = {}, {}, 1, 0
    function viewer:SetImage(asset, wide, tall)
        if self.Closed or type(asset) ~= "string" or asset == "" then return end
        width, height = tonumber(wide) or width, tonumber(tall) or height
        clear()
        frames, moves = {}, false
        picture.Image = asset
        fit()
    end
    function viewer:SetFrames(list, times, wide, tall)
        if self.Closed or type(list) ~= "table" or #list == 0 then return end
        width, height = tonumber(wide) or width, tonumber(tall) or height
        clear()
        picture.Image = ""
        frames, delays, index, elapsed, moves = {}, times or {}, 1, 0, true
        for number, asset in ipairs(list) do
            frames[number] = create("ImageLabel", {
                Name = "ViewerFrame", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = asset, ScaleType = Enum.ScaleType.Fit, Visible = number == 1, ZIndex = 902,
            }, stage)
            corner(frames[number], UDim.new(0, 14))
        end
        fit()
    end
    function viewer:SetSheets(sheets)
        if self.Closed or type(sheets) ~= "table" then return end
        width, height = sheets.Width, sheets.Height
        clear()
        frames, moves = {}, true
        picture.Image = ""
        player = sheetPlayer(stage, sheets, { ZIndex = 902, Corner = UDim.new(0, 14) })
        fit()
    end
    function viewer:SetStatus(text)
        if self.Closed then return end
        status.Text = tostring(text or "")
        status.Visible = status.Text ~= ""
    end
    function viewer:Close(instant)
        if self.Closed then return end
        self.Closed = true
        for _, connection in ipairs(connections) do connection:Disconnect() end
        if window.Viewer == self then window.Viewer = nil end
        if instant then
            back:Destroy()
        else
            bar.Visible = false
            back.Active = false
            tween(back, Theme.tweenFast, { BackgroundTransparency = 1 })
            tween(scale, Theme.tweenFast, { Scale = 0.9 })
            tween(stage, Theme.tweenFast, { BackgroundTransparency = 1 })
            for _, child in ipairs(stage:GetChildren()) do
                if child:IsA("ImageLabel") then tween(child, Theme.tweenFast, { ImageTransparency = 1 }) end
            end
            task.delay(Theme.tweenFast.Time, function() back:Destroy() end)
        end
        safeCall(options.OnClose, self)
    end
    local function barButton(icon, order, callback)
        local button = create("TextButton", {
            Size = UDim2.fromOffset(26, 26), BackgroundColor3 = Role.raised, BorderSizePixel = 0, AutoButtonColor = false, Text = "", LayoutOrder = order, ZIndex = 904,
        }, bar)
        corner(button, UDim.new(1, 0))
        iconObject(button, icon, {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(13, 13), Color = Role.textSoft, ZIndex = 905,
        })
        button.Activated:Connect(function() safeCall(callback, viewer) end)
        return button
    end
    for order, item in ipairs(type(options.Actions) == "table" and options.Actions or {}) do barButton(item.Icon, 2 + order, item.Callback) end
    viewer.CloseButton = barButton("x", 50, function() viewer:Close() end)
    back.Activated:Connect(function() viewer:Close() end)
    table.insert(connections, connect(self, gui:GetPropertyChangedSignal("AbsoluteSize"), fit))
    table.insert(connections, connect(self, RunService.RenderStepped, function(delta)
        if player then
            player:Step(delta)
        elseif #frames > 1 then
            elapsed = elapsed + delta
            local wait = math.max(0.02, tonumber(delays[index]) or 0.1)
            if elapsed >= wait then
                elapsed = math.min(elapsed - wait, 0.5)
                frames[index].Visible = false
                index = index % #frames + 1
                frames[index].Visible = true
            end
        end
    end))
    self.Viewer = viewer
    fit()
    tween(back, Theme.tweenMed, { BackgroundTransparency = 0.22 })
    tween(scale, Theme.tweenMed, { Scale = 1 })
    return viewer
end

function Window:GetChat(key)
    local panel = self.ChatPanels and self.ChatPanels[tostring(key)]
    if panel and not panel.Closed and panel.Frame.Parent then return panel end
    return nil
end

local ViewportStrip = {
    "LuaSourceContainer", "Sound", "ParticleEmitter", "Beam", "Trail", "Light", "Fire", "Smoke", "Sparkles",
    "BillboardGui", "ProximityPrompt", "ClickDetector", "ForceField",
}
local ViewportCorners = {}
for _, x in ipairs({ -1, 1 }) do
    for _, y in ipairs({ -1, 1 }) do
        for _, z in ipairs({ -1, 1 }) do table.insert(ViewportCorners, Vector3.new(x, y, z)) end
    end
end

local function modelBox(model, pivot)
    local body, low, high = nil, nil, nil
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") then
            if part.Name == "VfxInstance" then
                body = part
            elseif part.Transparency < 0.95 then
                local at, half = pivot:ToObjectSpace(part.CFrame), part.Size / 2
                local reach = Vector3.new(
                    math.abs(at.RightVector.X) * half.X + math.abs(at.UpVector.X) * half.Y + math.abs(at.LookVector.X) * half.Z,
                    math.abs(at.RightVector.Y) * half.X + math.abs(at.UpVector.Y) * half.Y + math.abs(at.LookVector.Y) * half.Z,
                    math.abs(at.RightVector.Z) * half.X + math.abs(at.UpVector.Z) * half.Y + math.abs(at.LookVector.Z) * half.Z)
                low, high = low and low:Min(at.Position - reach) or at.Position - reach, high and high:Max(at.Position + reach) or at.Position + reach
            end
        end
    end
    if not low then return nil end
    local center, size = (low + high) / 2, high - low
    if body then
        local at, inner = pivot:PointToObjectSpace(body.Position), body.Size
        local apart = center - at
        local scattered = math.abs(apart.X) > size.X * 0.12 + 0.3 or math.abs(apart.Z) > size.Z * 0.2 + 0.6
        local most = scattered and 1.25 or 1.75
        size = Vector3.new(math.clamp(size.X, inner.X, inner.X * most), math.clamp(size.Y, inner.Y, inner.Y * most), math.clamp(size.Z, inner.Z, inner.Z * most))
        center = at
    end
    return center, size
end

local function fitViewportCamera(model, camera, yaw, pitch, fit)
    local pivot = model:GetPivot()
    local center, size = modelBox(model, pivot)
    if not center then return false end
    local back = (CFrame.Angles(0, math.rad(yaw), 0) * CFrame.Angles(math.rad(pitch), 0, 0)) * Vector3.new(0, 0, -1)
    local view = CFrame.lookAt(back, Vector3.zero)
    local spread = math.tan(math.rad(camera.FieldOfView) / 2)
    local square, round = 0, 0
    for _, sign in ipairs(ViewportCorners) do
        local offset = size / 2 * sign
        local x, y, depth = offset:Dot(view.RightVector), offset:Dot(view.UpVector), offset:Dot(view.LookVector)
        square = math.max(square, math.max(math.abs(x), math.abs(y)) / spread - depth)
        round = math.max(round, math.sqrt(x * x + y * y) / spread - depth)
    end
    local distance = (square + (round - square) * fit) * 1.03
    camera.CFrame = pivot * CFrame.lookAt(center + back * distance, center)
    return true
end

local function modelViewport(parent, source, options)
    options = type(options) == "table" and options or {}
    if typeof(source) ~= "Instance" or not (source:IsA("Model") or source:IsA("BasePart")) then return nil end
    local copy = source:Clone()
    if not copy then return nil end
    for _, item in ipairs(copy:GetDescendants()) do
        local strip = false
        for _, className in ipairs(ViewportStrip) do
            if item:IsA(className) then
                strip = true
                break
            end
        end
        if strip then
            item:Destroy()
        elseif item:IsA("BasePart") then
            item.Anchored = true
        end
    end
    if copy:IsA("BasePart") then
        local holder = Instance.new("Model")
        copy.Parent = holder
        copy = holder
    end
    local viewport = create("ViewportFrame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = options.ZIndex or 9,
        Ambient = options.Ambient or Color3.fromRGB(170, 170, 170), LightColor = options.LightColor or Color3.fromRGB(255, 255, 255),
    }, parent)
    if options.Round ~= false then corner(viewport, UDim.new(1, 0)) end
    local camera = create("Camera", { FieldOfView = options.FieldOfView or 30 }, viewport)
    viewport.CurrentCamera = camera
    copy.Parent = viewport
    if not fitViewportCamera(copy, camera, options.Yaw or 25, options.Pitch or 10, options.Fit or 0.15) then
        viewport:Destroy()
        return nil
    end
    viewport.LightDirection = camera.CFrame.LookVector + camera.CFrame.RightVector * 0.4 - Vector3.new(0, 0.7, 0)
    return viewport
end
Library.ModelViewport = modelViewport

function Section:Gallery(options)
    options = options or {}
    local window = self.Window
    local M = window.M
    local height = options.Height or 220
    local rowHeight = options.RowHeight or 48
    local card = self:_card(height + 44)
    sectionLabel(card, options.Title or "Gallery", { Position = UDim2.new(0, 16, 0, 2), Size = UDim2.new(1, -120, 0, 36), TextSize = 12 })
    local count = makePill(card, "0", "accentText", { Position = UDim2.new(1, -13, 0, 20), Height = 20, ZIndex = 6 })
    local scroll = scrollPanel(window, card, 39, height)
    create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
    padding(scroll, 6, 6, 6, 6)
    local empty = label(scroll, tostring(options.Empty or "Nothing here yet"), {
        Size = UDim2.new(1, 0, 0, 44), Position = UDim2.new(), TextSize = 14, TextColor3 = Role.dim,
        TextXAlignment = Enum.TextXAlignment.Center, LayoutOrder = 1, ZIndex = 6,
    })
    local entry = window:_register(self, card, tostring(options.Title or "Gallery"))
    local control = elementBase(entry, card)
    control.Rows, control.Max = {}, options.Max or 30
    local order = 0
    local function refresh()
        count.Label.Text = tostring(#control.Rows)
        empty.Visible = #control.Rows == 0
    end
    function control:Add(item)
        if type(item) ~= "table" then item = { Title = tostring(item or "") } end
        order = order - 1
        local titleText = tostring(item.Title or "")
        local subtitleText = item.Subtitle ~= nil and tostring(item.Subtitle) or nil
        local row = create("Frame", {
            Size = UDim2.new(1, 0, 0, rowHeight), BackgroundColor3 = Role.light, BackgroundTransparency = 1, BorderSizePixel = 0,
            LayoutOrder = order, Active = true, ZIndex = 6,
        }, scroll)
        corner(row, UDim.new(0, 10))
        row.MouseEnter:Connect(function() tween(row, Theme.tweenFast, { BackgroundTransparency = 0.965 }) end)
        row.MouseLeave:Connect(function() tween(row, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
        local size = rowHeight - 10
        local circle = create("Frame", {
            Position = UDim2.new(0, 7, 0.5, -size / 2), Size = UDim2.fromOffset(size, size),
            BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 7,
        }, row)
        corner(circle, UDim.new(1, 0))
        stroke(circle, "accent", 1.5, 0.5)
        local initial = label(circle, string.upper(string.sub(titleText, 1, 1)), {
            Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = 16,
            TextColor3 = Role.accentText, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8,
        })
        local image = create("ImageLabel", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop,
            Image = "", Visible = false, ZIndex = 9,
        }, circle)
        corner(image, UDim.new(1, 0))
        local textX = size + 19
        local side = type(item.Callback) == "function" and 32 or 10
        local title = label(row, titleText, {
            Position = UDim2.new(0, textX, 0, subtitleText and 6 or 0), Size = UDim2.new(1, -(textX + side), 0, subtitleText and 19 or rowHeight),
            FontFace = Fonts.SemiBold, TextSize = M.Text, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
        })
        local subtitle = label(row, subtitleText or "", {
            Position = UDim2.new(0, textX, 0, 26), Size = UDim2.new(1, -(textX + side), 0, 15),
            TextSize = 12, TextColor3 = Role.muted, TextTruncate = Enum.TextTruncate.AtEnd, Visible = subtitleText ~= nil, ZIndex = 7,
        })
        local handle = { Frame = row }
        if side > 10 then
            local arrow = iconObject(row, "chevron-right", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(15, 15), Color = Role.dim, ZIndex = 8,
            })
            row.MouseEnter:Connect(function() setRole(arrow, iconColorProperty(arrow), "accentText") end)
            row.MouseLeave:Connect(function() setRole(arrow, iconColorProperty(arrow), "dim") end)
            local hit = create("TextButton", {
                Name = "Open", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 10,
            }, row)
            hit.Activated:Connect(function() safeCall(item.Callback, handle) end)
        end
        local imageAsset, viewport = "", nil
        local function showVisual()
            local hasModel = viewport ~= nil and viewport.Parent ~= nil
            image.Visible = not hasModel and imageAsset ~= ""
            initial.Visible = not hasModel and imageAsset == ""
        end
        function handle:SetImage(asset)
            imageAsset = (type(asset) == "string" and asset) or ""
            image.Image = imageAsset
            showVisual()
        end
        function handle:SetModel(model, settings)
            if viewport then
                viewport:Destroy()
                viewport = nil
            end
            if typeof(model) == "Instance" then
                local ok, result = pcall(modelViewport, circle, model, settings)
                if ok and result then viewport = result end
            end
            showVisual()
            return viewport ~= nil
        end
        function handle:HasModel()
            return viewport ~= nil and viewport.Parent ~= nil
        end
        function handle:SetTitle(value)
            title.Text = tostring(value or "")
            initial.Text = string.upper(string.sub(title.Text, 1, 1))
        end
        function handle:SetSubtitle(value)
            local has = value ~= nil and tostring(value) ~= ""
            subtitle.Text = has and tostring(value) or ""
            subtitle.Visible = has
            title.Position = UDim2.new(0, textX, 0, has and 6 or 0)
            title.Size = UDim2.new(1, -(textX + side), 0, has and 19 or rowHeight)
        end
        function handle:MoveToTop()
            order = order - 1
            row.LayoutOrder = order
            for index, other in ipairs(control.Rows) do
                if other == handle then
                    table.remove(control.Rows, index)
                    break
                end
            end
            table.insert(control.Rows, 1, handle)
            scroll.CanvasPosition = Vector2.new(0, 0)
        end
        function handle:Remove()
            for index, other in ipairs(control.Rows) do
                if other == handle then
                    table.remove(control.Rows, index)
                    break
                end
            end
            if row.Parent then row:Destroy() end
            refresh()
        end
        handle:SetImage(item.Image)
        if item.Model then handle:SetModel(item.Model, item.ModelOptions) end
        table.insert(self.Rows, 1, handle)
        while #self.Rows > self.Max do
            local oldest = table.remove(self.Rows)
            if oldest and oldest.Frame.Parent then oldest.Frame:Destroy() end
        end
        refresh()
        scroll.CanvasPosition = Vector2.new(0, 0)
        return handle
    end
    function control:Clear()
        for _, handle in ipairs(self.Rows) do
            if handle.Frame.Parent then handle.Frame:Destroy() end
        end
        self.Rows = {}
        refresh()
    end
    function control:Count() return #self.Rows end
    refresh()
    return control
end

do
    local ActionIcons = { Send = "send", Duel = "swords", Blacklist = "ban" }
    local ActionStates = { { "^Sending", "loading" }, { "^Sent", "success" }, { "^Failed", "danger" }, { "^Confirm", "danger" } }
    local ChipIcons = { Global = "globe", Server = "map-pin" }
    local StateIcons = { loading = "loader-circle", success = "check", danger = "x" }
    local spinInfo = TweenInfo.new(0.9, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1)

    local function ownerScope(window)
        return setmetatable({ Connections = {} }, { __index = window })
    end

    local function closeScope(scope)
        for index = #scope.Connections, 1, -1 do
            local connection = scope.Connections[index]
            if connection then connection:Disconnect() end
            scope.Connections[index] = nil
        end
    end

    local function readable(color)
        local hue, saturation, value = color:ToHSV()
        return Color3.fromHSV(hue, math.min(saturation, 0.72), math.max(value, 0.96))
    end

    local function toneOf(data)
        if type(data) ~= "table" then return nil, nil end
        if typeof(data.Color) == "Color3" then return nil, readable(data.Color) end
        return toneRole(data.Tone)
    end

    local function paint(object, property, role, color, fallback, instant)
        if color then
            setColor(object, property, color, instant ~= false)
        else
            setRole(object, property, role or fallback, instant ~= false)
        end
    end

    local function onScreen(window, section)
        return not window.Destroyed and window.Visible and not window.Minimized and window.ActiveTab == section.Tab
            and not section.Collapsed and window.View.Gui.Enabled
    end

    local function emptyState(window, section, card, top, icon, scanning)
        local holder = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, math.floor(top / 2) - 2), Size = UDim2.new(1, -56, 0, 184),
            BackgroundTransparency = 1, Visible = false, ZIndex = 8,
        }, card)
        local disc = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(104, 104),
            BackgroundTransparency = 1, ZIndex = 8,
        }, holder)
        local function ring(size, transparency)
            local frame = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(size, size),
                BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8,
            }, disc)
            corner(frame, UDim.new(1, 0))
            return frame, stroke(frame, "accent", 1, transparency)
        end
        if scanning then
            local sweep = create("Frame", {
                Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.accent, BorderSizePixel = 0, ZIndex = 8,
            }, disc)
            corner(sweep, UDim.new(1, 0))
            local beam = create("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 1), NumberSequenceKeypoint.new(0.75, 0.9),
                    NumberSequenceKeypoint.new(1, 0.62),
                }),
            }, sweep)
            ring(104, 0.76)
            ring(72, 0.68)
            local ping, pingStroke = ring(40, 0.4)
            table.insert(window.Tickers, function(now)
                if not holder.Visible or not onScreen(window, section) then return end
                beam.Rotation = now * 120 % 360
                local wave = now % 2.4 / 2.4
                ping.Size = UDim2.fromOffset(40 + 64 * wave, 40 + 64 * wave)
                pingStroke.Transparency = 0.35 + 0.65 * wave
            end)
        else
            light(disc, { Role = "accent", Corner = 52, Strength = 0.2, Scale = 1, ZIndex = 8 })
            ring(72, 0.74)
        end
        local core = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(42, 42),
            BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 9,
        }, disc)
        corner(core, UDim.new(1, 0))
        stroke(core, "strokeStrong")
        iconObject(core, icon, {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(19, 19),
            Color = Role.accentText, ZIndex = 10,
        })
        local title = label(holder, "", {
            Position = UDim2.new(0, 0, 0, 118), Size = UDim2.new(1, 0, 0, 20), FontFace = Fonts.SemiBold, TextSize = 15,
            TextColor3 = Role.text, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8,
        })
        local hint = label(holder, "", {
            Position = UDim2.new(0, 0, 0, 141), Size = UDim2.new(1, 0, 0, 40), FontFace = Fonts.Regular, TextSize = 13,
            TextColor3 = Role.muted, TextXAlignment = Enum.TextXAlignment.Center, TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true, ZIndex = 8,
        })
        return function(visible, newTitle, newHint)
            holder.Visible = visible == true
            if newTitle ~= nil then title.Text = tostring(newTitle) end
            if newHint ~= nil then hint.Text = tostring(newHint) end
        end
    end

    local function segmentBar(window, parent, options, position, size, zIndex)
        local items = options.Options
        local bar = create("Frame", { Position = position, Size = size, BackgroundColor3 = Role.field, BorderSizePixel = 0, ZIndex = zIndex }, parent)
        corner(bar, UDim.new(0, 11))
        stroke(bar, "stroke")
        padding(bar, 3, 3, 3, 3)
        local highlight = create("Frame", {
            Size = UDim2.new(1 / #items, 0, 1, 0), BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = zIndex + 1,
        }, bar)
        corner(highlight, UDim.new(0, 9))
        edge(highlight, "strokeStrong", "stroke")
        shadow(highlight, { Blur = 6, Y = 2, Transparency = 0.6 })
        local control, buttons = { Frame = bar }, {}
        function control:Set(value, fire, instant)
            local index = table.find(items, value) or 1
            self.Value = items[index]
            for current, button in ipairs(buttons) do
                setRole(button, "TextColor3", current == index and "accentText" or "muted", instant)
            end
            local place = UDim2.new((index - 1) / #items, 0, 0, 0)
            if instant then highlight.Position = place else tween(highlight, Theme.tweenSlide, { Position = place }) end
            if fire then safeCall(options.Callback, self.Value) end
        end
        function control:Get() return self.Value end
        function control:SetCounts(counts)
            for index, name in ipairs(items) do
                local count = type(counts) == "table" and counts[name] or nil
                buttons[index].Text = escapeRichText(name) .. (count ~= nil and string.format('  <font size="11" transparency="0.4">%s</font>', escapeRichText(count)) or "")
            end
        end
        for index, name in ipairs(items) do
            local button = create("TextButton", {
                Size = UDim2.new(1 / #items, 0, 1, 0), Position = UDim2.new((index - 1) / #items, 0, 0, 0), BackgroundTransparency = 1,
                AutoButtonColor = false, FontFace = Fonts.SemiBold, TextSize = 13, RichText = true, Text = escapeRichText(name), ZIndex = zIndex + 2,
            }, bar)
            buttons[index] = button
            connect(window, button.MouseEnter, function()
                if control.Value ~= name then setRole(button, "TextColor3", "text") end
            end)
            connect(window, button.MouseLeave, function()
                if control.Value ~= name then setRole(button, "TextColor3", "muted") end
            end)
            connect(window, button.Activated, function()
                if control.Value ~= name then control:Set(name, true) end
            end)
        end
        control:Set(options.Value or items[1], false, true)
        return control
    end

    local function searchBar(window, card, options, y)
        local room = 0
        if type(options.Button) == "table" then
            room = math.ceil(measureText(window, tostring(options.Button.Title or ""), Fonts.SemiBold, 12)) + 28
            buttonCard(window, card, {
                Title = options.Button.Title, Variant = options.Button.Variant, TextSize = 12, ZIndex = 5, Callback = options.Button.Callback,
                Size = UDim2.fromOffset(room, 34), Position = UDim2.new(1, -10 - room, 0, y),
            })
            room = room + 7
        end
        local field, box = inputField(window, card, { Placeholder = options.Placeholder or "Search", TextSize = 13 }, UDim2.new(0, 10, 0, y), UDim2.new(1, -20 - room, 0, 34))
        box.Position, box.Size = UDim2.new(0, 35, 0, 0), UDim2.new(1, -66, 1, 0)
        iconObject(field, "search", {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(14, 14), Color = Role.dim, ZIndex = 7,
        })
        local clear = create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -5, 0.5, 0), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = Role.raised, BackgroundTransparency = 1,
            BorderSizePixel = 0, AutoButtonColor = false, Text = "", Visible = false, ZIndex = 8,
        }, field)
        corner(clear, UDim.new(1, 0))
        iconObject(clear, "x", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), Color = Role.muted, ZIndex = 9,
        })
        local control = { Box = box, Query = "" }
        connect(window, box:GetPropertyChangedSignal("Text"), function()
            clear.Visible = box.Text ~= ""
            local query = string.lower((string.gsub(string.gsub(box.Text, "^%s+", ""), "%s+$", "")))
            if query == control.Query then return end
            control.Query = query
            safeCall(options.OnChanged, query)
        end)
        connect(window, clear.Activated, function() box.Text = "" end)
        connect(window, clear.MouseEnter, function() tween(clear, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
        connect(window, clear.MouseLeave, function() tween(clear, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
        return control
    end

    local function listCard(section, options)
        local window = section.Window
        local filter = type(options.Filter) == "table" and type(options.Filter.Options) == "table" and options.Filter or nil
        local search = type(options.Search) == "table" and options.Search or nil
        local top = (filter and 51 or 39) + (search and 42 or 0)
        local fills = options.Height == "fill"
        local height = fills and math.max(160, window:GetContentHeight() - top - 5) or options.Height
        local card = section:_card(height + top + 5)
        local base = { Card = card }
        if filter then
            base.Filter = segmentBar(window, card, filter, UDim2.new(0, 10, 0, 9), UDim2.new(1, -20, 0, 32), 5)
        else
            local title = sectionLabel(card, options.Title or "", {
                Position = UDim2.new(0, 16, 0, 2), Size = UDim2.new(0, 0, 0, 36), AutomaticSize = Enum.AutomaticSize.X,
                TextTruncate = Enum.TextTruncate.None, TextSize = 12,
            })
            if type(options.Buttons) == "table" and #options.Buttons > 0 then
                base.Text = label(card, "", {
                    Position = UDim2.new(0, 16 + math.ceil(measureText(window, title.Text, Fonts.Bold, 12)) + 9, 0, 2), Size = UDim2.new(0, 130, 0, 36),
                    FontFace = Fonts.Medium, TextSize = 13, TextColor3 = Role.muted, ZIndex = 5,
                })
                local x = -11
                for index = #options.Buttons, 1, -1 do
                    local item = options.Buttons[index]
                    local width = math.ceil(measureText(window, tostring(item.Title or ""), Fonts.SemiBold, 12)) + 24
                    x = x - width
                    buttonCard(window, card, {
                        Title = item.Title, Variant = item.Variant, TextSize = 12, Radius = UDim.new(1, 0), ZIndex = 5, Callback = item.Callback,
                        Size = UDim2.fromOffset(width, 25), Position = UDim2.new(1, x, 0, 7),
                    })
                    x = x - 6
                end
            else
                base.Count = makePill(card, "0", "muted", { Position = UDim2.new(1, -13, 0, 20), Height = 20, ZIndex = 6 })
            end
        end
        base.Scroll = scrollPanel(window, card, top, height)
        if search then base.Search = searchBar(window, card, search, top - 43) end
        base.SetEmpty = emptyState(window, section, card, top, options.Icon, options.Scanning)
        if fills then
            table.insert(window.Fitters, function()
                local measured = card.AbsoluteSize.Y
                if measured <= 0 or not section.Frame.Visible then return end
                local others = (section.Tab.Layout.AbsoluteContentSize.Y - measured) / math.max(window.View.Scale.Scale, 0.01)
                local fit = math.max(top + 165, math.floor(window:GetContentHeight() - others - 0.5))
                if math.abs(fit - card.Size.Y.Offset) < 2 then return end
                card.Size = UDim2.new(1, 0, 0, fit)
                base.Scroll.Size = UDim2.new(1, -8, 0, fit - top - 5)
            end)
        end
        function base:SetCount(text, tone)
            if self.Text then self.Text.Text = text end
            if self.Count then setPill(self.Count, text, tone) end
        end
        return base
    end

    local function watchItems(window, section, scroll, pending, burst)
        local elapsed = 0
        connect(window, RunService.Heartbeat, function(delta)
            if #pending == 0 then return end
            elapsed = elapsed + delta
            if elapsed < 0.1 then return end
            elapsed = 0
            if not onScreen(window, section) then return end
            local top = scroll.AbsolutePosition.Y
            local bottom = top + scroll.AbsoluteSize.Y
            if bottom <= top then return end
            local built, fired, index = 0, 0, 1
            repeat
                local item = pending[index]
                local frame = item.Frame
                local done = item.Destroyed
                if not done and item.Shown and frame.Visible then
                    local y = frame.AbsolutePosition.Y
                    local low = y + frame.AbsoluteSize.Y
                    if not item.Built and built < 8 and low > top - 260 and y < bottom + 260 then
                        built = built + 1
                        item:Build()
                    end
                    if item.Built and fired < burst and low > top - 40 and y < bottom + 40 then
                        fired = fired + 1
                        done = true
                        task.spawn(safeCall, item.OnVisible, item)
                    end
                end
                if done then table.remove(pending, index) else index = index + 1 end
            until index > #pending
        end)
    end

    local function frameModel(viewport, fill, lift)
        local camera = viewport.CurrentCamera
        if not camera then return false end
        local view = camera.CFrame
        local right, up, look = view.RightVector, view.UpVector, view.LookVector
        local boxLow, boxHigh = Vector3.one * math.huge, Vector3.one * -math.huge
        local boneLow, boneHigh, bones, parts = boxLow, boxHigh, 0, 0
        for _, item in ipairs(viewport:GetDescendants()) do
            if item:IsA("Bone") then
                local point = item.TransformedWorldCFrame.Position
                local seen = Vector3.new(point:Dot(right), point:Dot(up), point:Dot(look))
                boneLow, boneHigh, bones = boneLow:Min(seen), boneHigh:Max(seen), bones + 1
            elseif item:IsA("BasePart") and item.Transparency < 0.95 then
                local half, place = item.Size / 2, item.CFrame
                parts = parts + 1
                for _, sign in ipairs(ViewportCorners) do
                    local point = place:PointToWorldSpace(half * sign)
                    local seen = Vector3.new(point:Dot(right), point:Dot(up), point:Dot(look))
                    boxLow, boxHigh = boxLow:Min(seen), boxHigh:Max(seen)
                end
            end
        end
        if parts == 0 then return false end
        local low, high = boxLow, boxHigh
        if bones >= 6 then low, high = boxLow:Lerp(boneLow, 0.5), boxHigh:Lerp(boneHigh, 0.5) end
        local center, half = (low + high) / 2, (high - low) / 2
        local size = viewport.AbsoluteSize
        local tall = math.tan(math.rad(camera.FieldOfView) / 2) * fill
        local wide = tall * (size.Y > 0 and size.X / size.Y or 1)
        local distance = math.max(half.X / wide, half.Y / tall) + half.Z * 0.6
        if distance <= 0 or distance ~= distance or distance > 1e5 then return false end
        local rise = (lift or 0) * 2 * distance * math.tan(math.rad(camera.FieldOfView) / 2)
        camera.CFrame = CFrame.fromMatrix(right * center.X + up * (center.Y - rise) + look * (center.Z - distance), right, up, -look)
        return true
    end

    local function overlay(parent, value, properties)
        local text = label(parent, tostring(value), {
            Size = UDim2.new(0, 0, 0, 18), AutomaticSize = Enum.AutomaticSize.X, AnchorPoint = properties.Anchor, Position = properties.Position,
            BackgroundColor3 = Role.bg, BackgroundTransparency = 0.16, FontFace = Fonts.Bold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = properties.ZIndex,
        })
        corner(text, UDim.new(1, 0))
        padding(text, properties.Inset or 7, properties.Inset or 7, 0, 0)
        return text
    end

    local function cardSwitch(scope, parent, text, right, y, zIndex, callback)
        local width = math.ceil(measureText(scope, text, Fonts.SemiBold, 12)) + 2
        local button = create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -right, 0, y), Size = UDim2.fromOffset(width + 37, 27), BackgroundTransparency = 1,
            AutoButtonColor = false, Text = "", ZIndex = zIndex,
        }, parent)
        local caption = label(button, text, {
            Position = UDim2.new(), Size = UDim2.new(0, width, 1, 0), FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.muted, ZIndex = zIndex,
        })
        local track = create("Frame", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(30, 17), BackgroundColor3 = Role.toggleOff,
            BorderSizePixel = 0, ZIndex = zIndex,
        }, button)
        corner(track, UDim.new(1, 0))
        local control = { Button = button, Width = width + 37, KnobSize = 11, Value = false, TrackStroke = stroke(track, "strokeStrong") }
        control.Glow = shadow(track, { Role = "fillBottom", Blur = 10, Y = 2, Spread = -1, Transparency = 1 })
        control.Lit = create("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.light, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = zIndex,
        }, track)
        corner(control.Lit, UDim.new(1, 0))
        themedGradient(control.Lit, { "fillTop", "fillBottom" }, { Rotation = 90 })
        control.Knob = create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(11, 11), BackgroundColor3 = Role.knobOff,
            BorderSizePixel = 0, ZIndex = zIndex + 1,
        }, track)
        corner(control.Knob, UDim.new(1, 0))
        function control:Set(value, instant)
            button.Visible = value ~= nil
            setToggleVisual(self, value == true, instant)
            setRole(caption, "TextColor3", value == true and "accentText" or "muted", instant)
        end
        connect(scope, button.MouseEnter, function()
            if not control.Value then setRole(caption, "TextColor3", "text") end
        end)
        connect(scope, button.MouseLeave, function()
            if not control.Value then setRole(caption, "TextColor3", "muted") end
        end)
        connect(scope, button.Activated, function() safeCall(callback, not control.Value) end)
        return control
    end

    local function stage(parent, properties, radius, role, color, fill, lift)
        local zIndex = properties.ZIndex or 7
        properties.BorderSizePixel, properties.ClipsDescendants = 0, true
        local holder = create("Frame", properties, parent)
        setRole(holder, "BackgroundColor3", "field", true)
        corner(holder, UDim.new(0, radius))
        local glow = light(holder, {
            Corner = radius, Strength = (role or color) and 0.5 or 0.2, Offset = Vector2.new(0, 0.34), Scale = 1.05, ZIndex = zIndex + 1,
        })
        paint(glow, "BackgroundColor3", role, color, "muted")
        stroke(holder, "stroke")
        local floor, _, round = light(holder, {
            Role = "shadow", Strength = 0.6, Scale = 1, ZIndex = zIndex + 1,
            Position = UDim2.new(0.14, 0, 1, -21), Size = UDim2.new(0.72, 0, 0, 15),
        })
        local viewport = create("ViewportFrame", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Ambient = Color3.fromRGB(206, 210, 220),
            LightColor = Color3.new(1, 1, 1), LightDirection = Vector3.new(-0.6, -1, -0.8), ImageTransparency = 1, ZIndex = zIndex + 2,
        }, holder)
        corner(viewport, UDim.new(0, radius))
        local mark = iconObject(holder, "loader-circle", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(18, 18),
            Color = Role.dim, ZIndex = zIndex + 3,
        })
        mark.Visible, floor.Visible = false, false
        local spin, current
        local function setState(state)
            if current == state then return end
            current = state
            if spin then
                spin:Cancel()
                spin = nil
            end
            mark.Rotation = 0
            mark.Visible = state == "loading" or state == "unavailable"
            if state == "loading" then
                setIcon(mark, "loader-circle")
                spin = tween(mark, spinInfo, { Rotation = 360 })
            elseif state == "unavailable" then
                setIcon(mark, "package")
            elseif state == "ready" then
                task.spawn(function()
                    task.wait(0.06)
                    if not viewport.Parent then return end
                    pcall(frameModel, viewport, fill, lift)
                    floor.Visible = round == true
                    tween(viewport, Theme.tweenMed, { ImageTransparency = 0 })
                end)
            end
        end
        return holder, viewport, setState
    end

    local function chip(parent, data, order, zIndex, bare)
        local role, color = toneOf(data)
        local frame = create("Frame", {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0.86, BorderSizePixel = 0,
            LayoutOrder = order, ZIndex = zIndex,
        }, parent)
        corner(frame, UDim.new(0, 7))
        paint(frame, "BackgroundColor3", role, color, "muted")
        local icon = type(data.Icon) == "string" and data.Icon ~= "" and data.Icon or bare and ChipIcons[data.Text] or nil
        padding(frame, icon and 5 or 8, bare and icon and 5 or 8, 0, 0)
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }, frame)
        if icon then
            local drawn = string.find(icon, "^rbxasset") == nil
            local picture = iconObject(frame, icon, { Size = UDim2.fromOffset(drawn and 12 or 14, drawn and 12 or 14), Tint = false, LayoutOrder = 1, ZIndex = zIndex + 1 })
            if drawn then paint(picture, iconColorProperty(picture), role, color, "muted") end
            if bare then return frame end
        end
        local text = label(frame, tostring(data.Text or ""), {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.SemiBold,
            TextSize = 11, LayoutOrder = 2, ZIndex = zIndex + 1,
        })
        if typeof(data.Gradient) == "ColorSequence" then
            setColor(text, "TextColor3", Color3.new(1, 1, 1), true)
            create("UIGradient", { Color = data.Gradient }, text)
        else
            paint(text, "TextColor3", role, color, "muted")
        end
        return frame
    end

    local function chipRow(window, parent, chips, width, zIndex)
        local widths, total = {}, -5
        for index, item in ipairs(chips) do
            widths[index] = math.ceil(measureText(window, tostring(item.Text or ""), Fonts.SemiBold, 11)) + (item.Icon and 31 or 16)
            total = total + widths[index] + 5
        end
        local bare = {}
        for index = #chips, 1, -1 do
            if total <= width then break end
            if chips[index].Shrink or ChipIcons[chips[index].Text] then
                bare[index] = true
                total = total - widths[index] + 22
            end
        end
        for index, item in ipairs(chips) do chip(parent, item, index, zIndex, bare[index]) end
    end

    local function actionRow(scope, parent, actions, callbacks, card, width, zIndex)
        local gap, compactWidth = 6, 34
        local buttons, order = {}, {}
        local function arrange(instant)
            local free, weights = width - gap * (#order - 1), 0
            for _, button in ipairs(order) do
                button.Wide = nil
                if button.Compact then
                    button.Wide = button.Text ~= "" and math.ceil(measureText(scope, button.Text, button.Control.Button.FontFace, 12)) + 26 or compactWidth
                    free = free - button.Wide
                else
                    weights = weights + button.Weight
                end
            end
            local x = 0
            for _, button in ipairs(order) do
                local size = button.Wide or math.floor(free * button.Weight / weights)
                local goal = { Position = UDim2.new(0, x, 0, 0), Size = UDim2.new(0, size, 1, 0) }
                if instant then
                    button.Control.Frame.Position, button.Control.Frame.Size = goal.Position, goal.Size
                else
                    tween(button.Control.Frame, Theme.tweenSlide, goal)
                end
                local textWidth = button.Text ~= "" and measureText(scope, button.Text, button.Control.Button.FontFace, 12) or 0
                local fits = textWidth == 0 or textWidth + 31 <= size
                local alone = textWidth == 0 or not fits and button.State == "loading"
                button.Glyph.Visible = fits or alone
                button.Control.Button.TextTransparency = alone and 1 or 0
                button.Inset.PaddingLeft = UDim.new(0, fits and not alone and 23 or 4)
                button.Inset.PaddingRight = UDim.new(0, 4)
                button.Glyph.Position = UDim2.new(0.5, alone and 0 or -math.floor(textWidth / 2 + 1), 0.5, 0)
                x = x + size + gap
            end
        end
        for index, action in ipairs(actions) do
            local name = tostring(action.Name or action.Text or index)
            local callback = callbacks[name]
            local compact = action.Compact
            if compact == nil then compact = name == "Blacklist" end
            local rest = compact and "" or tostring(action.Text or name)
            local primary = action.Variant == "primary"
            local control = buttonCard(scope, parent, {
                Title = rest, Variant = action.Variant, TextColor = action.TextColor, TextSize = 12, ZIndex = zIndex, Radius = UDim.new(0, 10),
                Size = UDim2.new(0, compactWidth, 1, 0),
                Callback = type(callback) == "function" and function() callback(card) end or nil,
            })
            local role = primary and "onAccent" or toneRole(action.TextColor) or ({ info = "info", danger = "danger", success = "success", warning = "warning" })[action.Variant] or "textSoft"
            local wash = create("Frame", {
                Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.success, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5,
            }, control.Frame)
            corner(wash, UDim.new(0, 10))
            local button = {
                Name = name, Control = control, Compact = compact == true, Weight = tonumber(action.Weight) or (primary and 1.25 or 1),
                Rest = rest, Text = rest, Icon = action.Icon or ActionIcons[name], Role = role, Wash = wash,
                Inset = control.Button:FindFirstChildOfClass("UIPadding"),
            }
            button.Glyph = iconObject(control.Frame, button.Icon or "circle-dot", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15),
                Color = Role[role], ZIndex = zIndex + 3,
            })
            if not button.Icon then button.Glyph.ImageTransparency = 1 end
            button.Halo = primary and control.Frame:FindFirstChildOfClass("UIShadow") or nil
            if compact then
                connect(scope, control.Button.MouseEnter, function()
                    if button.Text ~= "" then return end
                    setRole(button.Glyph, iconColorProperty(button.Glyph), "danger")
                    scope:_showTooltip(control.Frame, name)
                    card.Tipped = true
                end)
                connect(scope, control.Button.MouseLeave, function()
                    scope:_hideTooltip()
                    card.Tipped = false
                    if button.Text == "" then setRole(button.Glyph, iconColorProperty(button.Glyph), button.Role) end
                end)
            end
            function button:Set(text, state)
                local resting = text == nil
                self.Text = resting and self.Rest or tostring(text)
                if state == nil and not resting then
                    for _, rule in ipairs(ActionStates) do
                        if string.find(self.Text, rule[1]) then
                            state = rule[2]
                            break
                        end
                    end
                end
                self.State = state
                control.Button.Text = self.Text
                if self.Spin then
                    self.Spin:Cancel()
                    self.Spin = nil
                end
                self.Glyph.Rotation = 0
                setIcon(self.Glyph, StateIcons[state] and not (state == "danger" and string.find(self.Text, "^Confirm")) and StateIcons[state] or self.Icon or "circle-dot")
                if state == "loading" then self.Spin = tween(self.Glyph, spinInfo, { Rotation = 360 }) end
                local toned = state == "success" or state == "danger"
                if toned then setRole(wash, "BackgroundColor3", state, true) end
                tween(wash, Theme.tweenFast, { BackgroundTransparency = toned and (primary and 0 or 0.72) or 1 })
                if self.Halo then setRole(self.Halo, "Color", toned and state or "fillBottom") end
                if compact then scope:_hideTooltip() end
                local ink = toned and (primary and "bg" or state) or self.Role
                setRole(control.Button, "TextColor3", ink)
                setRole(self.Glyph, iconColorProperty(self.Glyph), ink)
                arrange(false)
            end
            buttons[name] = button
            order[index] = button
        end
        arrange(true)
        return buttons
    end

    function Section:Feed(options)
        options = type(options) == "table" and options or {}
        local window = self.Window
        local M = window.M
        local base = listCard(self, {
            Title = options.Title or "Feed", Height = options.Height or (M.Compact and 320 or 430), Icon = options.Icon or "radar", Scanning = true,
            Filter = options.Filter,
        })
        local scroll = base.Scroll
        create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
        padding(scroll, 6, 8, 8, 8)
        local entry = window:_register(self, base.Card, options.Title or "Feed")
        local control = elementBase(entry, base.Card)
        control.Cards, control.Total, control.Filter = {}, 0, base.Filter
        local actions = type(options.Actions) == "table" and options.Actions or {}
        local toggle = type(options.Toggle) == "table" and options.Toggle or nil
        local unit = tostring(options.Unit or "logged")
        local emptyTitle = tostring(options.EmptyTitle or "Nothing here yet")
        local emptyHint = tostring(options.EmptyHint or "")
        local filteredTitle = tostring(options.FilteredTitle or "Nothing matches this filter")
        local unclaimed = tostring(options.UnclaimedText or "Unclaimed")
        local pending, counter, refreshQueued, lastAdded, crowd = {}, 0, false, 0, 0
        local cardHeight, stageWidth = options.CardHeight or 134, M.Compact and 94 or 110
        local cardWidth = M.Width - M.Pad * 2 - 8 - 14
        local textX = stageWidth + 21
        local function refresh()
            refreshQueued = false
            if window.Destroyed then return end
            local shown, total = 0, control.Total
            for card in pairs(control.Cards) do
                if card.Shown then shown = shown + 1 end
            end
            base:SetCount(shown == total and (total .. " " .. unit) or (shown .. " of " .. total), total > 0 and "text" or "muted")
            base.SetEmpty(shown == 0, total == 0 and emptyTitle or filteredTitle,
                total == 0 and emptyHint or ("Change the filter to see the other " .. total .. (total == 1 and " entry" or " entries")))
        end
        local function queueRefresh()
            if refreshQueued then return end
            refreshQueued = true
            task.defer(refresh)
        end
        function control:Add(data, callbacks)
            if window.Destroyed then return nil end
            data = type(data) == "table" and data or {}
            callbacks = type(callbacks) == "table" and callbacks or {}
            counter = counter + 1
            local scope = ownerScope(window)
            local chips = type(data.Chips) == "table" and data.Chips or {}
            local role, color = toneOf({ Color = data.Tint, Tone = data.TintTone })
            if data.Tint == nil and data.TintTone == nil then
                for index, item in ipairs(chips) do
                    if item.Tone == "accent" then
                        role = "accentText"
                    elseif index == 1 and item.Tone == "warning" then
                        role = role or "warning"
                    end
                end
            end
            local card = { Buttons = {}, Built = false, Destroyed = false, Shown = true, OnVisible = options.OnVisible, Overrides = {} }
            local now = os.clock()
            crowd = now - lastAdded < 0.25 and crowd + 1 or 0
            lastAdded = now
            local fresh = crowd < 3 and onScreen(window, self.Section)
            local frame = create("Frame", {
                Size = UDim2.new(1, 0, 0, cardHeight), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0,
                LayoutOrder = -math.floor(tonumber(data.Order) or counter), ZIndex = 6,
            }, scroll)
            corner(frame, UDim.new(0, 13))
            edge(frame, "strokeStrong", "stroke")
            card.Frame = frame
            function card:Build()
                if self.Built or self.Destroyed then return end
                self.Built = true
                if role or color then
                    local rim = stroke(frame, "stroke", 1, 0)
                    paint(rim, "Color", role, color)
                    pcall(function() rim.ZIndex = 3 end)
                    create("UIGradient", {
                        Rotation = 25, Transparency = NumberSequence.new({
                            NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.45, 0.86), NumberSequenceKeypoint.new(1, 1),
                        }),
                    }, rim)
                end
                local holder, viewport, setModelState = stage(frame, {
                    Position = UDim2.new(0, 9, 0, 9), Size = UDim2.new(0, stageWidth, 1, -18), ZIndex = 7,
                }, 10, role, color, 0.88, data.Value ~= nil and 0.055 or 0)
                self.Viewport, self.PaintModel = viewport, setModelState
                if type(data.Image) == "string" and data.Image ~= "" then
                    create("ImageLabel", {
                        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.48), Size = UDim2.fromScale(0.68, 0.68), BackgroundTransparency = 1,
                        BorderSizePixel = 0, Image = data.Image, ScaleType = Enum.ScaleType.Fit, ZIndex = 9,
                    }, holder)
                end
                if data.Value ~= nil and tostring(data.Value) ~= "" then
                    local income = overlay(holder, data.Value, { Anchor = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -6), ZIndex = 12 })
                    setRole(income, "TextColor3", "success", true)
                end
                local side = M.Compact and 5 or 6
                if type(data.Badge) == "table" then
                    local mark = overlay(holder, data.Badge.Text or "", { Anchor = Vector2.zero, Position = UDim2.new(0, side, 0, 6), ZIndex = 12, Inset = side })
                    local markRole, markColor = toneOf(data.Badge)
                    paint(mark, "TextColor3", markRole, markColor, "textSoft")
                end
                label(frame, tostring(data.Title or "Unknown"), {
                    Position = UDim2.new(0, textX, 0, 11), Size = UDim2.new(1, -(textX + 10), 0, 20), FontFace = Fonts.Bold, TextSize = 16,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
                })
                local ownerRoom = 66
                if toggle then
                    self.Note = overlay(holder, "", { Anchor = Vector2.new(1, 0), Position = UDim2.new(1, -side, 0, 6), ZIndex = 12, Inset = side })
                    setRole(self.Note, "TextColor3", "muted", true)
                    self.Switch = cardSwitch(scope, frame, tostring(toggle.Text or toggle.Name or "Auto"), 11, 44, 9, function(enabled)
                        safeCall(callbacks[toggle.Name or "Toggle"], enabled, self)
                    end)
                    ownerRoom = self.Switch.Width + 18
                else
                    self.Note = label(frame, "", {
                        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -11, 0, 35), Size = UDim2.new(0, 54, 0, 18), FontFace = Fonts.Medium,
                        TextSize = 12, TextColor3 = Role.dim, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7,
                    })
                end
                local avatarHolder = create("Frame", {
                    Position = UDim2.new(0, textX, 0, 35), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 7,
                }, frame)
                corner(avatarHolder, UDim.new(1, 0))
                self.AvatarRing = stroke(avatarHolder, "success", 1, 0.35)
                self.Avatar = create("ImageLabel", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = 8,
                }, avatarHolder)
                corner(self.Avatar, UDim.new(1, 0))
                self.AvatarGlyph = iconObject(avatarHolder, "circle-help", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
                    Color = Role.danger, ZIndex = 8,
                })
                self.OwnerLabel = label(frame, unclaimed, {
                    Position = UDim2.new(0, textX + 25, 0, 35), Size = UDim2.new(1, -(textX + 25 + ownerRoom), 0, 18), FontFace = Fonts.Medium, TextSize = 13,
                    TextColor3 = Role.danger, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
                })
                local row = create("Frame", {
                    Position = UDim2.new(0, textX, 0, 60), Size = UDim2.new(1, -(textX + 10), 0, 20), BackgroundTransparency = 1,
                    ClipsDescendants = true, ZIndex = 7,
                }, frame)
                create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
                }, row)
                chipRow(window, row, chips, cardWidth - textX - 10, 8)
                local bar = create("Frame", {
                    Position = UDim2.new(0, textX, 1, -42), Size = UDim2.new(0, cardWidth - textX - 11, 0, 32), BackgroundTransparency = 1, ZIndex = 7,
                }, frame)
                self.Buttons = actionRow(scope, bar, actions, callbacks, self, cardWidth - textX - 11, 7)
                self:PaintOwner()
                self:SetNote(self.NoteText)
                if self.Switch then self.Switch:Set(self.ToggleValue, true) end
                self.PaintModel(self.ModelState or "idle")
                for name, override in pairs(self.Overrides) do
                    if self.Buttons[name] then self.Buttons[name]:Set(override.Text, override.State) end
                end
                if fresh then
                    local flash = create("Frame", {
                        Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.8, BorderSizePixel = 0, ZIndex = 13,
                    }, frame)
                    corner(flash, UDim.new(0, 13))
                    paint(flash, "BackgroundColor3", role, color, "accent")
                    tween(flash, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 1 })
                    task.delay(1.2, function() flash:Destroy() end)
                end
            end
            function card:PaintOwner()
                if self.Destroyed or not self.Built then return end
                local claimed = self.OwnerId ~= nil
                self.Avatar.Image = claimed and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100", math.floor(self.OwnerId)) or ""
                self.AvatarGlyph.Visible = not claimed
                self.OwnerLabel.Text = claimed and tostring(self.OwnerText or ("User " .. math.floor(self.OwnerId))) or unclaimed
                setRole(self.OwnerLabel, "TextColor3", claimed and "textSoft" or "danger", true)
                setRole(self.AvatarRing, "Color", claimed and "success" or "danger", true)
            end
            function card:SetOwner(userId, text)
                self.OwnerId, self.OwnerText = tonumber(userId), text
                self:PaintOwner()
            end
            function card:SetModelState(state)
                self.ModelState = state
                if self.Built and not self.Destroyed then self.PaintModel(state) end
            end
            function card:SetNote(text)
                self.NoteText = tostring(text or "")
                if self.Built and not self.Destroyed then
                    self.Note.Text = self.NoteText
                    if toggle then self.Note.Visible = self.NoteText ~= "" end
                end
            end
            function card:SetToggle(value)
                if value ~= nil then value = value == true end
                if self.Destroyed or self.ToggleValue == value then return end
                self.ToggleValue = value
                if self.Switch then self.Switch:Set(value, false) end
            end
            function card:SetShown(shown)
                shown = shown ~= false
                if self.Destroyed or self.Shown == shown then return end
                self.Shown = shown
                frame.Visible = shown
                queueRefresh()
            end
            function card:SetActionText(name, text, state)
                if self.Destroyed then return end
                local before = self.Overrides[name]
                if before and text ~= nil and before.Text == tostring(text) and before.State == state then return end
                self.Overrides[name] = text ~= nil and { Text = tostring(text), State = state } or nil
                local button = self.Buttons[name]
                if button then button:Set(text, state) end
            end
            function card:ResetActionText(name)
                self:SetActionText(name, nil)
            end
            function card:Destroy()
                if self.Destroyed then return end
                self.Destroyed = true
                closeScope(scope)
                if self.Tipped then window:_hideTooltip() end
                if frame.Parent then frame:Destroy() end
                if control.Cards[self] then
                    control.Cards[self] = nil
                    control.Total = control.Total - 1
                    queueRefresh()
                end
            end
            control.Cards[card] = true
            control.Total = control.Total + 1
            table.insert(pending, card)
            queueRefresh()
            if fresh then
                local pop = create("UIScale", { Scale = 0.95 }, frame)
                tween(pop, Theme.tweenSpring, { Scale = 1 })
            end
            return card
        end
        function control:Clear()
            local cards = {}
            for card in pairs(self.Cards) do cards[#cards + 1] = card end
            for _, card in ipairs(cards) do card:Destroy() end
        end
        function control:Count() return self.Total end
        function control:SetIdle(title, hint)
            emptyTitle = tostring(title or options.EmptyTitle or "")
            emptyHint = tostring(hint or options.EmptyHint or "")
            queueRefresh()
        end
        control.Section = self
        watchItems(window, self, scroll, pending, options.Burst or 3)
        refresh()
        return control
    end

    function Section:Tiles(options)
        options = type(options) == "table" and options or {}
        local window = self.Window
        local M = window.M
        local columns = math.max(1, math.floor(tonumber(options.Columns) or 3))
        local tileHeight = options.TileHeight or 136
        local control
        local hide = options.Hide == true
        local base = listCard(self, {
            Title = options.Title or "Items", Height = options.Height or (M.Compact and 300 or 372), Icon = options.Icon or "layout-grid",
            Buttons = options.Buttons, Filter = options.Filter, Search = type(options.Search) == "table" and {
                Placeholder = options.Search.Placeholder, Button = options.Search.Button, OnChanged = function(query) control:Find(query) end,
            } or nil,
        })
        local scroll = base.Scroll
        create("UIGridLayout", {
            CellSize = UDim2.new(1 / columns, -math.ceil(8 * (columns - 1) / columns), 0, tileHeight), CellPadding = UDim2.new(0, 8, 0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Left,
        }, scroll)
        padding(scroll, 6, 8, 8, 8)
        local entry = window:_register(self, base.Card, options.Title or "Items")
        control = elementBase(entry, base.Card)
        control.Tiles, control.Query, control.Filter, control.SearchBox = {}, "", base.Filter, base.Search and base.Search.Box or nil
        local emptyTitle = tostring(options.EmptyTitle or "Nothing to show")
        local emptyHint = tostring(options.EmptyHint or "")
        local pending, refreshQueued, summary = {}, false, nil
        local function refresh()
            refreshQueued = false
            if window.Destroyed then return end
            local shown = 0
            for tile in pairs(control.Tiles) do
                if tile.Frame.Visible then shown = shown + 1 end
            end
            base:SetCount(summary or (shown .. " shown"), shown > 0 and "text" or "muted")
            local missing = shown == 0 and control.Query ~= ""
            base.SetEmpty(shown == 0, missing and "Nothing matches that search" or emptyTitle, missing and "Try with fewer letters" or emptyHint)
        end
        local function queueRefresh()
            if refreshQueued then return end
            refreshQueued = true
            task.defer(refresh)
        end
        function control:Add(data)
            if window.Destroyed then return nil end
            data = type(data) == "table" and data or {}
            local scope = ownerScope(window)
            local role, color = toneOf({ Color = data.Tint, Tone = data.TagTone })
            local tile = {
                Key = data.Key, Built = false, Destroyed = false, Shown = true, Selected = false, OnVisible = options.OnVisible,
                SearchText = string.lower(tostring(data.Name or data.Key or "")),
            }
            local frame = create("TextButton", {
                BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, AutoButtonColor = false, Text = "",
                LayoutOrder = math.floor(tonumber(data.Order) or 0), ZIndex = 6,
            }, scroll)
            corner(frame, UDim.new(0, 12))
            tile.Frame = frame
            function tile:Build()
                if self.Built or self.Destroyed then return end
                self.Built = true
                self.Outline = stroke(frame, "stroke")
                self.Wash = create("Frame", {
                    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role[hide and "danger" or "accent"], BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6,
                }, frame)
                corner(self.Wash, UDim.new(0, 12))
                local holder, viewport, setModelState = stage(frame, {
                    Position = UDim2.new(0, 5, 0, 5), Size = UDim2.new(1, -10, 0, tileHeight - 60), ZIndex = 7,
                }, 9, role ~= "text" and role ~= "muted" and role or nil, color, 0.9)
                self.Viewport, self.PaintModel, self.Stage = viewport, setModelState, holder
                self.Veil = create("Frame", {
                    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.surfaceHover, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 11,
                }, holder)
                corner(self.Veil, UDim.new(0, 9))
                self.Check = create("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -15, 0, 15), Size = UDim2.fromOffset(19, 19),
                    BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Visible = false, ZIndex = 13,
                }, frame)
                corner(self.Check, UDim.new(1, 0))
                if hide then
                    setRole(self.Check, "BackgroundColor3", "danger", true)
                else
                    themedGradient(self.Check, { "fillTop", "fillBottom" }, { Rotation = 90 })
                end
                shadow(self.Check, { Role = hide and "danger" or "fillBottom", Blur = 8, Y = 2, Transparency = 0.5 })
                self.CheckScale = create("UIScale", { Scale = 1 }, self.Check)
                iconObject(self.Check, hide and "eye-off" or "check", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12),
                    Color = Role[hide and "light" or "onAccent"], ZIndex = 14,
                })
                self.NameLabel = label(frame, tostring(data.Name or data.Key or ""), {
                    Position = UDim2.new(0, 8, 0, tileHeight - 50), Size = UDim2.new(1, -14, 0, 27), FontFace = Fonts.SemiBold, TextSize = 12,
                    TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.AtEnd, LineHeight = 0.96, ZIndex = 7,
                })
                local tagLabel = label(frame, tostring(data.Tag or ""), {
                    Position = UDim2.new(0, 8, 0, tileHeight - 20), Size = UDim2.new(0.5, -8, 0, 13), FontFace = Fonts.SemiBold, TextSize = 11,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
                })
                paint(tagLabel, "TextColor3", role == "text" and "muted" or role, color, "muted")
                label(frame, tostring(data.Value or ""), {
                    Position = UDim2.new(0.4, 0, 0, tileHeight - 20), Size = UDim2.new(0.6, -8, 0, 13), FontFace = Fonts.SemiBold, TextSize = 11,
                    TextColor3 = Role.success, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7,
                })
                self.PaintModel(self.ModelState or "idle")
                self:Paint(true)
            end
            function tile:Paint(instant)
                if self.Destroyed or not self.Built then return end
                local on = self.Selected
                self.Outline.Thickness = on and 1.5 or 1
                setRole(self.Outline, "Color", on and (hide and "danger" or "accent") or "stroke", instant)
                setRole(self.NameLabel, "TextColor3", on ~= hide and "text" or "textSoft", instant)
                self.Check.Visible = on
                if on and not instant then
                    self.CheckScale.Scale = 0.4
                    tween(self.CheckScale, Theme.tweenSpring, { Scale = 1 })
                end
                local wash, veil = on and (hide and 0.93 or 0.9) or 1, on ~= hide and 1 or 0.52
                if instant then
                    self.Wash.BackgroundTransparency, self.Veil.BackgroundTransparency = wash, veil
                else
                    tween(self.Wash, Theme.tweenFast, { BackgroundTransparency = wash })
                    tween(self.Veil, Theme.tweenFast, { BackgroundTransparency = veil })
                end
            end
            connect(scope, frame.MouseEnter, function()
                setRole(frame, "BackgroundColor3", "raised")
                if tile.Built and tile.Selected == hide then tween(tile.Veil, Theme.tweenFast, { BackgroundTransparency = 0.8 }) end
            end)
            connect(scope, frame.MouseLeave, function()
                setRole(frame, "BackgroundColor3", "surfaceHover")
                if tile.Built and tile.Selected == hide then tween(tile.Veil, Theme.tweenFast, { BackgroundTransparency = 0.52 }) end
            end)
            connect(scope, frame.Activated, function() safeCall(options.OnPressed, tile) end)
            function tile:SetSelected(selected)
                selected = selected == true
                if self.Destroyed or self.Selected == selected then return end
                self.Selected = selected
                self:Paint(not onScreen(window, control.Section))
            end
            function tile:SetShown(shown)
                shown = shown ~= false
                if self.Destroyed or self.Shown == shown then return end
                self.Shown = shown
                self:Match()
            end
            function tile:Match()
                if self.Destroyed then return end
                frame.Visible = self.Shown and (control.Query == "" or string.find(self.SearchText, control.Query, 1, true) ~= nil)
                queueRefresh()
            end
            function tile:SetModelState(state)
                self.ModelState = state
                if self.Built and not self.Destroyed then self.PaintModel(state) end
            end
            function tile:Destroy()
                if self.Destroyed then return end
                self.Destroyed = true
                closeScope(scope)
                if frame.Parent then frame:Destroy() end
                control.Tiles[self] = nil
                queueRefresh()
            end
            control.Tiles[tile] = true
            table.insert(pending, tile)
            if control.Query ~= "" then tile:Match() end
            queueRefresh()
            return tile
        end
        function control:Find(query)
            self.Query = string.lower(tostring(query or ""))
            for tile in pairs(self.Tiles) do tile:Match() end
            scroll.CanvasPosition = Vector2.zero
        end
        function control:SetSummary(text)
            summary = text ~= nil and tostring(text) or nil
            queueRefresh()
        end
        control.Section = self
        watchItems(window, self, scroll, pending, options.Burst or 3)
        refresh()
        return control
    end

    function Section:People(options)
        options = type(options) == "table" and options or {}
        local window = self.Window
        local M = window.M
        local base = listCard(self, {
            Title = options.Title or "Players", Height = options.Height or (M.Compact and 300 or 400), Icon = options.Icon or "shield-check",
            Filter = options.Filter,
        })
        local scroll = base.Scroll
        create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
        padding(scroll, 6, 8, 5, 8)
        local entry = window:_register(self, base.Card, options.Title or "Players")
        local control = elementBase(entry, base.Card)
        control.Rows, control.Filter = {}, base.Filter
        local unit = tostring(options.Unit or "player")
        local buttonText = tostring(options.Button or "Remove")
        local scope = ownerScope(window)
        function control:Set(list)
            if window.Destroyed then return end
            closeScope(scope)
            for _, row in ipairs(self.Rows) do
                if row.Parent then row:Destroy() end
            end
            self.Rows = {}
            local people = {}
            for _, item in ipairs(type(list) == "table" and list or {}) do
                local userId = type(item) == "table" and tonumber(item.UserId) or nil
                if userId then
                    userId = math.floor(userId)
                    people[#people + 1] = { UserId = userId, Label = tostring(item.Label or ("User " .. userId)) }
                end
            end
            table.sort(people, function(left, right)
                local a, b = string.lower(left.Label), string.lower(right.Label)
                if a == b then return left.UserId < right.UserId end
                return a < b
            end)
            for index, person in ipairs(people) do
                local row = create("Frame", {
                    Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = index, Active = true, ZIndex = 6,
                }, scroll)
                local hover = create("Frame", {
                    Position = UDim2.new(0, 0, 0, 3), Size = UDim2.new(1, 0, 1, -6), BackgroundColor3 = Role.light, BackgroundTransparency = 1,
                    BorderSizePixel = 0, ZIndex = 6,
                }, row)
                corner(hover, UDim.new(0, 11))
                connect(scope, row.MouseEnter, function() tween(hover, Theme.tweenFast, { BackgroundTransparency = 0.96 }) end)
                connect(scope, row.MouseLeave, function() tween(hover, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
                if index > 1 then
                    create("Frame", {
                        Position = UDim2.new(0, 56, 0, 0), Size = UDim2.new(1, -66, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 6,
                    }, row)
                end
                local avatar = create("ImageLabel", {
                    Position = UDim2.new(0, 9, 0.5, -18), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = Role.raised, BorderSizePixel = 0,
                    Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100", person.UserId),
                    ScaleType = Enum.ScaleType.Crop, ZIndex = 7,
                }, row)
                corner(avatar, UDim.new(1, 0))
                stroke(avatar, "danger", 1.5, 0.45)
                label(row, person.Label, {
                    Position = UDim2.new(0, 56, 0, 11), Size = UDim2.new(1, -156, 0, 19), FontFace = Fonts.SemiBold, TextSize = 14,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
                })
                label(row, "ID " .. person.UserId, {
                    Position = UDim2.new(0, 56, 0, 31), Size = UDim2.new(1, -156, 0, 15), FontFace = Fonts.Medium, TextSize = 12,
                    TextColor3 = Role.dim, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
                })
                buttonCard(scope, row, {
                    Title = buttonText, TextSize = 12, TextColor = "text", Radius = UDim.new(1, 0),
                    Size = UDim2.fromOffset(84, 30), Position = UDim2.new(1, -92, 0.5, -15), ZIndex = 7,
                    Callback = function() safeCall(options.OnAction, person.UserId, person.Label) end,
                })
                self.Rows[index] = row
            end
            local count = #people
            base:SetCount(count .. " " .. unit .. (count == 1 and "" or "s"), count > 0 and "text" or "muted")
            base.SetEmpty(count == 0, tostring(options.EmptyTitle or "Nobody here"), tostring(options.EmptyHint or ""))
            return count
        end
        function control:Count() return #self.Rows end
        control:Set(options.Users)
        return control
    end

    local function itemSlot(parent, data, properties, radius, fill, lift)
        local role, color = toneOf({ Color = data.Tint, Tone = data.TintTone })
        local holder, viewport, setModelState = stage(parent, properties, radius, role, color, fill or 0.9, lift or 0)
        local slot = { Frame = holder, Viewport = viewport, Data = data, Key = data.Key, Built = true, Shown = true, Destroyed = false }
        if type(data.Image) == "string" and data.Image ~= "" then
            slot.ModelRequested = true
            create("ImageLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.74, 0.74), BackgroundTransparency = 1,
                BorderSizePixel = 0, Image = data.Image, ScaleType = Enum.ScaleType.Fit, ZIndex = (properties.ZIndex or 7) + 3,
            }, holder)
        end
        function slot:SetModelState(state)
            if not self.Destroyed then setModelState(state) end
        end
        function slot:Destroy()
            if self.Destroyed then return end
            self.Destroyed = true
            safeCall(self.OnClosed, self)
            if holder.Parent then holder:Destroy() end
        end
        return slot
    end

    local function facePicture(parent, position, size, zIndex)
        local holder = create("Frame", {
            Position = position, Size = UDim2.fromOffset(size, size), BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = zIndex,
        }, parent)
        corner(holder, UDim.new(1, 0))
        local face = { Holder = holder, Ring = stroke(holder, "strokeStrong", 1, 0) }
        face.Glyph = iconObject(holder, "user", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(math.floor(size * 0.56), math.floor(size * 0.56)),
            Color = Role.muted, ZIndex = zIndex + 1,
        })
        face.Image = create("ImageLabel", {
            Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = zIndex + 2,
        }, holder)
        corner(face.Image, UDim.new(1, 0))
        function face:Set(userId, hidden)
            userId = tonumber(userId)
            self.Image.Image = userId and string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100", math.floor(userId)) or ""
            self.Glyph.Visible = userId == nil
            setIcon(self.Glyph, hidden and "ghost" or "user")
        end
        return face
    end

    local function sideState(side)
        if side.Confirmed then return "Confirmed", "success" end
        if side.Ready then return "Ready", "success" end
        return "Choosing", "muted"
    end

    local function livePill(parent, position, zIndex)
        local pill = create("Frame", {
            Position = position, Size = UDim2.new(0, 0, 0, 20), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.danger, BackgroundTransparency = 0.86,
            BorderSizePixel = 0, ZIndex = zIndex,
        }, parent)
        corner(pill, UDim.new(1, 0))
        padding(pill, 8, 9, 0, 0)
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center,
        }, pill)
        local dot = create("Frame", { Size = UDim2.fromOffset(6, 6), BackgroundColor3 = Role.danger, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = zIndex + 1 }, pill)
        corner(dot, UDim.new(1, 0))
        local text = label(pill, "LIVE", {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role.danger,
            LayoutOrder = 2, ZIndex = zIndex + 1,
        })
        return {
            Frame = pill, Dot = dot,
            Set = function(_, live)
                local role = live and "danger" or "success"
                text.Text = live and "LIVE" or "DONE"
                setRole(pill, "BackgroundColor3", role, true)
                setRole(dot, "BackgroundColor3", role, true)
                setRole(text, "TextColor3", role, true)
                dot.BackgroundTransparency = 0
            end,
        }
    end

    local function tradeSide(card, x, width, options)
        local box = create("Frame", {
            Position = UDim2.new(0, x, 0, 9), Size = UDim2.fromOffset(width, 86), BackgroundColor3 = Role.field, BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 7,
        }, card.Frame)
        corner(box, UDim.new(0, 10))
        local side = { Box = box, Outline = stroke(box, "stroke") }
        side.Face = facePicture(box, UDim2.fromOffset(8, 7), 18, 8)
        side.Name = label(box, "", {
            Position = UDim2.fromOffset(32, 7), Size = UDim2.new(1, -54, 0, 18), FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.textSoft,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 8,
        })
        side.Check = iconObject(box, "circle-check", {
            AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -7, 0, 9), Size = UDim2.fromOffset(14, 14), Color = Role.success, ZIndex = 8,
        })
        side.Item = label(box, "", {
            Position = UDim2.fromOffset(63, 32), Size = UDim2.new(1, -69, 0, 28), FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.text, TextWrapped = true,
            TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.AtEnd, LineHeight = 0.98, ZIndex = 8,
        })
        side.Total = label(box, "", {
            Position = UDim2.fromOffset(63, 62), Size = UDim2.new(1, -69, 0, 16), FontFace = Fonts.Bold, TextSize = 12, TextColor3 = Role.success,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 8,
        })
        side.Empty = label(box, "Nothing added yet", {
            Position = UDim2.fromOffset(8, 32), Size = UDim2.new(1, -16, 0, 44), FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.dim,
            TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8,
        })
        function side:Paint(data)
            data = type(data) == "table" and data or {}
            local item = type(data.Item) == "table" and data.Item or nil
            self.Face:Set(data.UserId, data.Hidden)
            self.Name.Text = tostring(data.Name or "Player")
            self.Check.Visible = data.Ready == true or data.Confirmed == true
            setRole(self.Outline, "Color", (data.Ready or data.Confirmed) and "success" or "stroke", true)
            self.Outline.Transparency = (data.Ready or data.Confirmed) and 0.55 or 0
            self.Empty.Visible = item == nil
            self.Empty.Text = data.Done and "Nothing" or "Nothing added yet"
            self.Item.Visible, self.Total.Visible = item ~= nil, item ~= nil
            local mark = item and table.concat({ tostring(item.Key), tostring(item.Mutation), tostring(item.Image) }, "|") or nil
            if self.Mark ~= mark then
                self.Mark = mark
                if self.Slot then self.Slot:Destroy() end
                self.Slot, self.More = nil, nil
                if item then
                    self.Slot = itemSlot(box, item, { Position = UDim2.fromOffset(7, 31), Size = UDim2.fromOffset(49, 48), ZIndex = 8 }, 8, 0.92)
                    self.Slot.OnClosed, self.Slot.OnVisible = options.OnItemClosed, options.OnItemVisible
                    self.Slot.Shown = card.Shown
                    card:Watch(self.Slot)
                end
            end
            if not item then return end
            self.Item.Text = tostring(item.Name or item.Key or "")
            self.Total.Text = tostring(data.Total or "")
            local more = (tonumber(data.Count) or 1) - 1
            if more > 0 and not self.More then
                self.More = overlay(self.Slot.Frame, "", { Anchor = Vector2.new(1, 1), Position = UDim2.new(1, -3, 1, -3), ZIndex = 13, Inset = 5 })
                self.More.Size = UDim2.fromOffset(0, 15)
                self.More.TextSize = 10
            end
            if self.More then
                self.More.Text = "+" .. more
                self.More.Visible = more > 0
            end
        end
        return side
    end

    function Section:Trades(options)
        options = type(options) == "table" and options or {}
        local window = self.Window
        local M = window.M
        local base = listCard(self, {
            Title = options.Title or "Trades", Height = options.Height or (M.Compact and 320 or 430), Icon = options.Icon or "eye", Scanning = true,
            Filter = options.Filter,
        })
        local scroll = base.Scroll
        create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
        padding(scroll, 6, 8, 8, 8)
        local entry = window:_register(self, base.Card, options.Title or "Trades")
        local control = elementBase(entry, base.Card)
        control.Cards, control.Total, control.Filter = {}, 0, base.Filter
        local emptyTitle, emptyHint = tostring(options.EmptyTitle or "Nothing here yet"), tostring(options.EmptyHint or "")
        local filteredTitle = tostring(options.FilteredTitle or "Nothing matches this filter")
        local pending, refreshQueued = {}, false
        local cardWidth = M.Width - M.Pad * 2 - 8 - 14
        local sideWidth = math.floor((cardWidth - 18 - 8) / 2)
        local function refresh()
            refreshQueued = false
            if window.Destroyed then return end
            local shown = 0
            for card in pairs(control.Cards) do
                if card.Shown then shown = shown + 1 end
            end
            base:SetCount(tostring(shown), shown > 0 and "text" or "muted")
            base.SetEmpty(shown == 0, control.Total == 0 and emptyTitle or filteredTitle, control.Total == 0 and emptyHint or "")
        end
        local function queueRefresh()
            if refreshQueued then return end
            refreshQueued = true
            task.defer(refresh)
        end
        function control:Add(data)
            if window.Destroyed then return nil end
            local scope = ownerScope(window)
            local card = { Built = false, Destroyed = false, Shown = true, Data = data, Time = "" }
            local frame = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 138), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, AutoButtonColor = false, Text = "", LayoutOrder = math.floor(tonumber(data.Order) or 0),
                ZIndex = 6,
            }, scroll)
            corner(frame, UDim.new(0, 13))
            card.Frame = frame
            card.Outline = edge(frame, "strokeStrong", "stroke")
            local function open()
                if not card.Destroyed then safeCall(options.OnOpen, card) end
            end
            function card:Watch(slot)
                table.insert(pending, slot)
            end
            function card:Build()
                if self.Built or self.Destroyed then return end
                self.Built = true
                self.Left = tradeSide(self, 9, sideWidth, options)
                self.Right = tradeSide(self, cardWidth - 9 - sideWidth, sideWidth, options)
                local swap = create("Frame", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, math.floor(cardWidth / 2), 0, 52), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = Role.raised,
                    BorderSizePixel = 0, ZIndex = 16,
                }, frame)
                corner(swap, UDim.new(1, 0))
                stroke(swap, "surfaceHover", 3)
                iconObject(swap, "repeat", {
                    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), Color = Role.accentText, ZIndex = 17,
                })
                self.Pill = livePill(frame, UDim2.fromOffset(10, 107), 8)
                self.TimeLabel = label(frame, "", {
                    Position = UDim2.fromOffset(74, 107), Size = UDim2.fromOffset(62, 20), FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.muted, ZIndex = 8,
                })
                self.Eye = iconObject(frame, "eye", { Position = UDim2.fromOffset(140, 110), Size = UDim2.fromOffset(14, 14), Color = Role.muted, ZIndex = 8 })
                self.CountLabel = label(frame, "", {
                    Position = UDim2.fromOffset(158, 107), Size = UDim2.fromOffset(34, 20), FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.textSoft, ZIndex = 8,
                })
                self.Shield = iconObject(frame, "shield-check", { Position = UDim2.fromOffset(200, 110), Size = UDim2.fromOffset(15, 15), Color = Role.success, ZIndex = 8 })
                self.Button = buttonCard(scope, frame, {
                    Title = "Watch", Variant = "primary", TextSize = 12, Radius = UDim.new(0, 10), ZIndex = 8, Callback = open,
                    Size = UDim2.fromOffset(92, 28), Position = UDim2.new(1, -101, 0, 103),
                })
                self.Quiet = buttonCard(scope, frame, {
                    Title = "View", TextSize = 12, Radius = UDim.new(0, 10), ZIndex = 8, Callback = open,
                    Size = UDim2.fromOffset(92, 28), Position = UDim2.new(1, -101, 0, 103),
                })
                self:Paint()
            end
            function card:Paint()
                if not self.Built or self.Destroyed then return end
                local now = self.Data
                local live = now.Live == true
                self.Left:Paint(now.Left)
                self.Right:Paint(now.Right)
                self.Pill:Set(live)
                self.TimeLabel.Text = self.Time
                local watching = live and (tonumber(now.Watching) or 0) or 0
                self.Eye.Visible, self.CountLabel.Visible = watching > 0, watching > 0
                self.CountLabel.Text = tostring(watching)
                self.Shield.Visible = now.Verified == true
                self.Shield.Position = UDim2.fromOffset(watching > 0 and 162 + math.ceil(measureText(window, tostring(watching), Fonts.SemiBold, 12)) + 8 or 140, 110)
                self.Button.Frame.Visible, self.Quiet.Frame.Visible = live, not live
            end
            function card:Update(fresh)
                if self.Destroyed then return end
                self.Data = fresh
                frame.LayoutOrder = math.floor(tonumber(fresh.Order) or 0)
                self:Paint()
            end
            function card:SetTime(text)
                self.Time = tostring(text or "")
                if self.Built and not self.Destroyed then self.TimeLabel.Text = self.Time end
            end
            function card:SetShown(shown)
                shown = shown ~= false
                if self.Destroyed or self.Shown == shown then return end
                self.Shown = shown
                frame.Visible = shown
                for _, side in ipairs({ self.Left, self.Right }) do
                    if side.Slot then side.Slot.Shown = shown end
                end
                queueRefresh()
            end
            function card:Destroy()
                if self.Destroyed then return end
                self.Destroyed = true
                closeScope(scope)
                for _, side in ipairs({ self.Left, self.Right }) do
                    if side.Slot then side.Slot:Destroy() end
                end
                if frame.Parent then frame:Destroy() end
                if control.Cards[self] then
                    control.Cards[self] = nil
                    control.Total = control.Total - 1
                    queueRefresh()
                end
            end
            connect(scope, frame.Activated, open)
            connect(scope, frame.MouseEnter, function() setRole(frame, "BackgroundColor3", "raised") end)
            connect(scope, frame.MouseLeave, function() setRole(frame, "BackgroundColor3", "surfaceHover") end)
            control.Cards[card] = true
            control.Total = control.Total + 1
            table.insert(pending, card)
            queueRefresh()
            if onScreen(window, self.Section) then
                local pop = create("UIScale", { Scale = 0.96 }, frame)
                tween(pop, Theme.tweenSpring, { Scale = 1 })
            end
            return card
        end
        function control:Clear()
            local cards = {}
            for card in pairs(self.Cards) do cards[#cards + 1] = card end
            for _, card in ipairs(cards) do card:Destroy() end
        end
        function control:Count() return self.Total end
        function control:SetIdle(title, hint)
            emptyTitle = tostring(title or options.EmptyTitle or "")
            emptyHint = tostring(hint or options.EmptyHint or "")
            queueRefresh()
        end
        control.Section = self
        table.insert(window.Tickers, function(now)
            if not onScreen(window, self) then return end
            local fade = 0.35 + 0.35 * math.sin(now * 5)
            for card in pairs(control.Cards) do
                if card.Built and card.Shown and card.Data.Live then card.Pill.Dot.BackgroundTransparency = fade end
            end
        end)
        watchItems(window, self, scroll, pending, options.Burst or 4)
        refresh()
        return control
    end

    local function viewSide(panel, parent, x, width)
        local box = create("Frame", {
            Position = UDim2.fromOffset(x, 0), Size = UDim2.new(0, width, 1, 0), BackgroundColor3 = Role.field, BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 4,
        }, parent)
        corner(box, UDim.new(0, 13))
        local side = { Box = box, Tiles = {}, Outline = stroke(box, "stroke") }
        side.Glow = light(box, { Role = "success", Corner = 13, Strength = 0.22, Offset = Vector2.new(0, -0.55), Scale = 1.1, ZIndex = 4 })
        side.Glow.Visible = false
        side.Face = facePicture(box, UDim2.fromOffset(12, 9), 28, 5)
        side.Name = label(box, "", {
            Position = UDim2.fromOffset(48, 7), Size = UDim2.new(1, -62, 0, 17), FontFace = Fonts.SemiBold, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
        })
        side.State = label(box, "", {
            Position = UDim2.fromOffset(48, 24), Size = UDim2.new(1, -62, 0, 14), FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.muted, ZIndex = 5,
        })
        create("Frame", {
            Position = UDim2.fromOffset(9, 45), Size = UDim2.new(1, -18, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 5,
        }, box)
        side.Scroll = create("ScrollingFrame", {
            Position = UDim2.fromOffset(2, 46), Size = UDim2.new(1, -4, 1, -74), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
            ScrollBarImageColor3 = Role.strokeStrong, ScrollBarImageTransparency = 0.1, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
            ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, ZIndex = 5,
        }, box)
        create("UIGridLayout", {
            CellSize = UDim2.new(0.5, -3, 0, 102), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder,
        }, side.Scroll)
        padding(side.Scroll, 6, 7, 7, 7)
        side.Empty = label(box, "Nothing added yet", {
            Position = UDim2.fromOffset(8, 46), Size = UDim2.new(1, -16, 1, -74), FontFace = Fonts.Medium, TextSize = 13, TextColor3 = Role.dim,
            TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true, ZIndex = 6,
        })
        side.Count = label(box, "", {
            Position = UDim2.new(0, 11, 1, -25), Size = UDim2.new(0.5, -11, 0, 18), FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.muted, ZIndex = 5,
        })
        side.Total = label(box, "", {
            Position = UDim2.new(0.4, 0, 1, -25), Size = UDim2.new(0.6, -11, 0, 18), FontFace = Fonts.Bold, TextSize = 13, TextColor3 = Role.success,
            TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 5,
        })
        local function buildTile(item)
            local role, color = toneOf({ Color = item.Tint, Tone = item.TintTone })
            local frame = create("Frame", { BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, ZIndex = 6 }, side.Scroll)
            corner(frame, UDim.new(0, 10))
            local rim = stroke(frame, "stroke")
            if role or color then
                paint(rim, "Color", role, color)
                rim.Transparency = 0.45
            end
            local slot = itemSlot(frame, item, { Position = UDim2.fromOffset(4, 4), Size = UDim2.new(1, -8, 0, 56), ZIndex = 7 }, 8, 0.92)
            slot.OnClosed = panel.Options.OnItemClosed
            if type(item.Icon) == "string" and item.Icon ~= "" then
                iconObject(slot.Frame, item.Icon, { Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(15, 15), Tint = false, ZIndex = 13 })
            end
            local traits = type(item.Traits) == "table" and item.Traits or {}
            for index = 1, math.min(#traits, #traits > 3 and 2 or 3) do
                iconObject(slot.Frame, traits[index], {
                    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 4 + (index - 1) * 14), Size = UDim2.fromOffset(13, 13), Tint = false, ZIndex = 13,
                })
            end
            if #traits > 3 then
                local rest = overlay(slot.Frame, "+" .. (#traits - 2), { Anchor = Vector2.new(1, 0), Position = UDim2.new(1, -3, 0, 33), ZIndex = 13, Inset = 4 })
                rest.Size, rest.TextSize = UDim2.fromOffset(0, 13), 9
            end
            local mark = item.One and "1/1" or item.Serial and ("#" .. item.Serial) or nil
            if mark then
                local tag = overlay(slot.Frame, mark, { Anchor = Vector2.new(0, 1), Position = UDim2.new(0, 3, 1, -3), ZIndex = 13, Inset = 5 })
                tag.Size, tag.TextSize = UDim2.fromOffset(0, 15), 10
                setRole(tag, "TextColor3", item.One and "danger" or "warning", true)
            end
            label(frame, tostring(item.Name or item.Key or ""), {
                Position = UDim2.fromOffset(6, 62), Size = UDim2.new(1, -10, 0, 23), FontFace = Fonts.SemiBold, TextSize = 11, TextWrapped = true, LineHeight = 0.96,
                TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
            })
            label(frame, tostring(item.Value or ""), {
                Position = UDim2.fromOffset(6, 86), Size = UDim2.new(1, -10, 0, 12), FontFace = Fonts.SemiBold, TextSize = 11,
                TextColor3 = item.Plain and Role.muted or Role.success, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
            })
            local tile = { Frame = frame, Slot = slot, Mark = item.Mark }
            if panel.Settled then
                local pop = create("UIScale", { Scale = 0.8 }, frame)
                tween(pop, Theme.tweenSpring, { Scale = 1 })
            end
            table.insert(panel.Pending, { Slot = slot, Frame = frame, Scroll = side.Scroll })
            return tile
        end
        function side:Paint(data)
            local items = type(data.Items) == "table" and data.Items or {}
            local text, role = sideState(data)
            self.Face:Set(data.UserId, data.Hidden)
            self.Name.Text = tostring(data.Name or "Player")
            self.State.Text = data.Failed and "Not traded" or data.Done and "Gave" or text
            setRole(self.State, "TextColor3", data.Failed and "muted" or data.Done and "success" or role, true)
            local ready = not data.Failed and (data.Ready == true or data.Confirmed == true or data.Done == true)
            setRole(self.Outline, "Color", ready and "success" or "stroke", true)
            self.Outline.Transparency = ready and 0.5 or 0
            self.Glow.Visible = ready
            local kept, spare = {}, self.Tiles
            for index, item in ipairs(items) do
                local found
                for place, tile in ipairs(spare) do
                    if tile.Mark == item.Mark then
                        found = table.remove(spare, place)
                        break
                    end
                end
                kept[index] = found or buildTile(item)
                kept[index].Frame.LayoutOrder = index
            end
            for _, tile in ipairs(spare) do
                tile.Slot:Destroy()
                tile.Frame:Destroy()
            end
            self.Tiles = kept
            self.Empty.Visible = #items == 0
            self.Empty.Text = data.Done and "Nothing" or "Nothing added yet"
            self.Count.Text = #items == 1 and "1 item" or #items .. " items"
            self.Total.Text = tostring(data.Total or "")
        end
        function side:Clear()
            for _, tile in ipairs(self.Tiles) do tile.Slot:Destroy() end
            self.Tiles = {}
        end
        return side
    end

    function Window:OpenTrade(options)
        options = type(options) == "table" and options or {}
        if self.Destroyed then return nil end
        if self.TradePanel then self.TradePanel:Close(true) end
        local window = self
        local M = self.M
        local own = options.Own == true
        local width, height = own and 300 or M.Compact and 356 or 400, own and 326 or M.Compact and 512 or 640
        local link = ownerScope(window)
        local panel = { Options = options, Closed = false, Own = own, Lines = {}, Settled = false, Live = true, Open = true, Watching = 0, ReactUntil = 0, SayUntil = 0, Pending = {}, Mini = own and options.Mini == true }
        local name = self.View.Gui.Name .. "Trade"
        local parent = self.View.Gui.Parent
        local old = parent and parent:FindFirstChild(name)
        if old then old:Destroy() end
        local gui = create("ScreenGui", {
            Name = name, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true, DisplayOrder = self.View.Gui.DisplayOrder + 1,
            Enabled = self.Visible ~= false,
        }, parent)
        local scale = math.max(self.View.Scale.Scale, 0.01)
        local screen = viewportSize()
        local base, size = self.View.Window.AbsolutePosition, self.View.Window.AbsoluteSize
        local x = base.X + size.X + 12
        if x + width * scale > screen.X - 8 then x = base.X - width * scale - 12 end
        if x < 8 then x = math.max(8, (screen.X - width * scale) / 2) end
        local y = base.Y + topInset()
        if typeof(options.Position) == "Vector2" then x, y = options.Position.X, options.Position.Y end
        x = math.clamp(x, 8, math.max(8, screen.X - width * scale - 8))
        y = math.clamp(y, 8, math.max(8, screen.Y - height * scale - 8))
        local frame = create("Frame", {
            Name = "TradePanel", Position = UDim2.fromOffset(math.floor(x), math.floor(y)), Size = UDim2.fromOffset(width, panel.Mini and 54 or height), BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0, Active = true, ClipsDescendants = true, ZIndex = 1,
        }, gui)
        local panelScale = create("UIScale", { Scale = scale * 0.96 }, frame)
        tween(panelScale, Theme.tweenSpring, { Scale = scale })
        corner(frame, UDim.new(0, 18))
        themedGradient(frame, { "bgTop", "bg", "bg" }, { Rotation = 90 })
        edge(frame, "strokeStrong", "stroke")
        shadow(frame, { Blur = 50, Y = 18, Spread = -8, Transparency = 0.38, ZIndex = -2 })
        shadow(frame, { Blur = 12, Y = 3, Transparency = 0.58 })
        light(frame, { Role = "accent", Size = UDim2.new(1, 0, 0, 190), Corner = 18, Strength = 0.16, Offset = Vector2.new(-0.45, -0.5), Scale = 1.5, ZIndex = 1 })
        panel.Gui, panel.Frame = gui, frame

        local header = create("Frame", { Size = UDim2.new(1, 0, 0, 54), BackgroundTransparency = 1, Active = true, ZIndex = 2 }, frame)
        local mark = create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(32, 32), BackgroundColor3 = Role.danger, BackgroundTransparency = 0.86,
            BorderSizePixel = 0, ZIndex = 3,
        }, header)
        corner(mark, UDim.new(0, 10))
        local markStroke = stroke(mark, "danger", 1, 0.7)
        local markIcon = iconObject(mark, "eye", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), Color = Role.danger, ZIndex = 4,
        })
        local pulse = create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -2, 0, 2), Size = UDim2.fromOffset(9, 9), BackgroundColor3 = Role.danger, BorderSizePixel = 0, ZIndex = 5,
        }, mark)
        corner(pulse, UDim.new(1, 0))
        stroke(pulse, "bgTop", 2)
        local title = label(header, tostring(options.Title or "Live View"), {
            Position = UDim2.fromOffset(54, 9), Size = UDim2.new(1, own and -190 or -164, 0, 19), FontFace = Fonts.Bold, TextSize = own and 15 or 16, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
        })
        local subtitle = label(header, tostring(options.Subtitle or ""), {
            Position = UDim2.fromOffset(54, 28), Size = UDim2.new(1, own and -190 or -164, 0, 15), FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.muted,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3,
        })
        local closeButton = create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = Role.raised, BackgroundTransparency = 0.4,
            BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 3,
        }, header)
        corner(closeButton, UDim.new(1, 0))
        iconObject(closeButton, "x", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(13, 13), Color = Role.muted, ZIndex = 4,
        })
        local foldButton, foldIcon
        if own then
            foldButton = create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -45, 0.5, 0), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = Role.raised, BackgroundTransparency = 0.4,
                BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 3,
            }, header)
            corner(foldButton, UDim.new(1, 0))
            foldIcon = iconObject(foldButton, panel.Mini and "plus" or "minus", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(13, 13), Color = Role.muted, ZIndex = 4,
            })
        end
        local whoButton = create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, own and -78 or -47, 0.5, 0), Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.raised,
            BackgroundTransparency = 0.4, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 3,
        }, header)
        corner(whoButton, UDim.new(1, 0))
        padding(whoButton, 10, 11, 0, 0)
        create("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center,
        }, whoButton)
        local whoIcon = iconObject(whoButton, "eye", { Size = UDim2.fromOffset(14, 14), Color = Role.muted, LayoutOrder = 1, ZIndex = 4 })
        local whoCount = label(whoButton, "0", {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = 13, TextColor3 = Role.text, LayoutOrder = 2, ZIndex = 4,
        })

        local sides, strip, stripText, stripIcon, stripRight, stripFill, stripShield
        if not own then
            sides = create("Frame", { Position = UDim2.fromOffset(12, 58), Size = UDim2.new(1, -24, 0, 200), BackgroundTransparency = 1, ZIndex = 3 }, frame)
            local half = math.floor((width - 24 - 8) / 2)
            panel.Left = viewSide(panel, sides, 0, half)
            panel.Right = viewSide(panel, sides, width - 24 - half, half)
            local swap = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, 23), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 9,
            }, sides)
            corner(swap, UDim.new(1, 0))
            stroke(swap, "bg", 3)
            iconObject(swap, "repeat", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), Color = Role.accentText, ZIndex = 10,
            })
            strip = create("Frame", {
                Position = UDim2.fromOffset(12, 266), Size = UDim2.new(1, -24, 0, 34), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 3,
            }, frame)
            corner(strip, UDim.new(0, 10))
            stroke(strip, "stroke")
            stripIcon = iconObject(strip, "hourglass", {
                AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 11, 0.5, 0), Size = UDim2.fromOffset(15, 15), Color = Role.muted, ZIndex = 5,
            })
            stripText = label(strip, "", {
                Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -120, 1, 0), FontFace = Fonts.SemiBold, TextSize = 13, TextColor3 = Role.textSoft,
                TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
            })
            stripRight = label(strip, "", {
                AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -11, 0, 0), Size = UDim2.new(0, 70, 1, 0), FontFace = Fonts.Bold, TextSize = 13, TextColor3 = Role.accentText,
                TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 5,
            })
            stripShield = iconObject(strip, "shield-check", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -11, 0.5, 0), Size = UDim2.fromOffset(16, 16), Color = Role.success, ZIndex = 5,
            })
            stripFill = create("Frame", {
                AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(0, 0, 0, 2), BackgroundColor3 = Role.light, BorderSizePixel = 0, ZIndex = 5,
            }, strip)
            themedGradient(stripFill, { "fillBottom", "accent" }, {})
        end

        local talk = create("Frame", { BackgroundColor3 = Role.field, BackgroundTransparency = 0.15, BorderSizePixel = 0, ZIndex = 3 }, frame)
        corner(talk, UDim.new(0, 12))
        stroke(talk, "stroke")
        local scroll = create("ScrollingFrame", {
            Position = UDim2.fromOffset(2, 2), Size = UDim2.new(1, -4, 1, -4), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
            ScrollBarImageColor3 = Role.strokeStrong, ScrollBarImageTransparency = 0.1, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(),
            ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, ZIndex = 4,
        }, talk)
        create("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
        padding(scroll, 10, 10, 9, 9)
        local talkEmpty = label(talk, "", {
            Size = UDim2.new(1, -24, 1, 0), FontFace = Fonts.Medium, TextSize = 13, TextColor3 = Role.dim, TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true, ZIndex = 5,
        })
        local notice = label(frame, "", {
            AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.raised, BackgroundTransparency = 0,
            FontFace = Fonts.SemiBold, TextSize = 12, TextColor3 = Role.warning, TextXAlignment = Enum.TextXAlignment.Center, Visible = false, ZIndex = 20,
        })
        corner(notice, UDim.new(1, 0))
        padding(notice, 12, 12, 0, 0)
        stroke(notice, "strokeStrong")

        local reactions = type(options.Reactions) == "table" and options.Reactions or {}
        local reactRow = create("Frame", { Size = UDim2.new(1, -24, 0, 34), BackgroundTransparency = 1, ZIndex = 3 }, frame)
        local reactButtons, gap = {}, own and 3 or 5
        for index, reaction in ipairs(reactions) do
            local button = create("TextButton", {
                Position = UDim2.new((index - 1) / #reactions, math.floor((index - 1) * gap / #reactions), 0, 0), Size = UDim2.new(1 / #reactions, -math.ceil(gap * (#reactions - 1) / #reactions), 1, 0),
                BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, AutoButtonColor = false, FontFace = reaction.Tone and Fonts.Bold or Fonts.Regular, TextSize = reaction.Tone and 16 or 18,
                Text = tostring(reaction.Text or "?"), TextColor3 = Role.text, ZIndex = 4,
            }, reactRow)
            corner(button, UDim.new(0, 10))
            stroke(button, "stroke")
            if reaction.Tone then applyTone(button, "TextColor3", reaction.Tone, "text", true) end
            local bounce = create("UIScale", { Scale = 1 }, button)
            connect(link, button.MouseEnter, function() setRole(button, "BackgroundColor3", "raised") end)
            connect(link, button.MouseLeave, function() setRole(button, "BackgroundColor3", "surfaceHover") end)
            connect(link, button.Activated, function()
                if panel.Closed or not panel.Open or os.clock() < panel.ReactUntil then return end
                bounce.Scale = 0.8
                tween(bounce, Theme.tweenSpring, { Scale = 1 })
                safeCall(options.OnReact, index)
            end)
            reactButtons[index] = button
        end
        local composer = create("Frame", { Size = UDim2.new(1, -24, 0, 38), BackgroundTransparency = 1, ZIndex = 3 }, frame)
        local field, box = inputField(link, composer, { Placeholder = options.Placeholder or "Say something...", TextSize = 14 }, UDim2.new(), UDim2.new(1, -46, 1, 0))
        local sendButton = create("TextButton", {
            AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(38, 38), BackgroundColor3 = Role.light, BorderSizePixel = 0, AutoButtonColor = false,
            FontFace = Fonts.Bold, TextSize = 13, TextColor3 = Role.onAccent, Text = "", ZIndex = 4,
        }, composer)
        corner(sendButton, UDim.new(0, 10))
        themedGradient(sendButton, { "fillTop", "fillBottom" }, { Rotation = 90 })
        local sendIcon = iconObject(sendButton, "send", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), Color = Role.onAccent, ZIndex = 5,
        })
        local off = create("Frame", { Size = UDim2.new(1, -24, 0, 38), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, Visible = false, ZIndex = 3 }, frame)
        corner(off, UDim.new(0, 10))
        iconObject(off, "bell-off", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(15, 15), Color = Role.dim, ZIndex = 4 })
        label(off, "Reactions and messages are off here", {
            Position = UDim2.fromOffset(35, 0), Size = UDim2.new(1, -45, 1, 0), FontFace = Fonts.Medium, TextSize = 13, TextColor3 = Role.muted, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4,
        })

        local floats = create("Frame", { Name = "Floats", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 30 }, frame)
        local sheet = create("TextButton", {
            Position = UDim2.fromOffset(0, 54), Size = UDim2.new(1, 0, 1, -54), BackgroundColor3 = Role.bg, BorderSizePixel = 0, AutoButtonColor = false, Text = "",
            Visible = false, ZIndex = 40,
        }, frame)
        corner(sheet, UDim.new(0, 18))
        local sheetTitle = sectionLabel(sheet, "Watching now", { Position = UDim2.fromOffset(18, 8), Size = UDim2.new(1, -36, 0, 22), TextSize = 12, ZIndex = 41 })
        local sheetScroll = create("ScrollingFrame", {
            Position = UDim2.fromOffset(6, 34), Size = UDim2.new(1, -10, 1, -44), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
            ScrollBarImageColor3 = Role.strokeStrong, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 41,
        }, sheet)
        create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, sheetScroll)
        padding(sheetScroll, 8, 10, 2, 8)

        local function arrange(instant)
            local bottom = height - 12
            local open = panel.Live and panel.Open
            local function put(object, goal)
                if instant then
                    for property, value in pairs(goal) do object[property] = value end
                else
                    tween(object, Theme.tweenMed, goal)
                end
            end
            composer.Visible, reactRow.Visible = open, open and #reactions > 0
            off.Visible = panel.Live and not panel.Open
            if open then
                bottom = bottom - 38
                composer.Position = UDim2.fromOffset(12, bottom)
                bottom = bottom - 8
                if #reactions > 0 then
                    bottom = bottom - 34
                    reactRow.Position = UDim2.fromOffset(12, bottom)
                    bottom = bottom - 8
                end
            elseif panel.Live then
                bottom = bottom - 38
                off.Position = UDim2.fromOffset(12, bottom)
                bottom = bottom - 8
            end
            local talking = open or #panel.Lines > 0
            talk.Visible = talking
            if own then
                put(talk, { Position = UDim2.fromOffset(12, 58), Size = UDim2.new(1, -24, 0, math.max(40, bottom - 58)) })
            else
                if talking then
                    local room = M.Compact and 84 or 108
                    bottom = bottom - room
                    put(talk, { Position = UDim2.fromOffset(12, bottom), Size = UDim2.new(1, -24, 0, room) })
                    bottom = bottom - 8
                end
                bottom = bottom - 34
                put(strip, { Position = UDim2.fromOffset(12, bottom) })
                bottom = bottom - 8
                put(sides, { Size = UDim2.new(1, -24, 0, math.max(120, bottom - 58)) })
            end
            notice.Position = UDim2.new(0.5, 0, 0, height - (open and (#reactions > 0 and 102 or 60) or 60))
            talkEmpty.Visible = #panel.Lines == 0
            talkEmpty.Text = own and "Messages from the people watching show up here" or "Nobody has said anything yet"
        end

        local function toBottom()
            if scroll.Parent then scroll.CanvasPosition = Vector2.new(0, math.max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y)) end
        end
        connect(link, scroll:GetPropertyChangedSignal("AbsoluteCanvasSize"), toBottom)

        function panel:SetTitle(text, detail)
            title.Text = tostring(text or "")
            if detail ~= nil then subtitle.Text = tostring(detail) end
        end
        function panel:Set(data)
            if self.Closed then return end
            local live = data.Live == true
            local open = data.Open == true
            local moved = self.Live ~= live or self.Open ~= open or not self.Settled
            self.Live, self.Open, self.Data = live, open, data
            local role = (live or data.Failed) and "danger" or "success"
            setRole(mark, "BackgroundColor3", role)
            setRole(markStroke, "Color", role)
            setRole(markIcon, iconColorProperty(markIcon), role)
            setIcon(markIcon, live and "eye" or data.Failed and "circle-x" or "circle-check")
            pulse.Visible = live
            whoButton.Visible = live
            if self.Left then
                self.Left:Paint(data.Left or {})
                self.Right:Paint(data.Right or {})
                stripShield.Visible = data.Verified == true
                stripRight.Position = UDim2.new(1, data.Verified and -34 or -11, 0, 0)
            end
            if not live then sheet.Visible = false end
            if moved then arrange(not self.Settled) end
            self.Settled = true
        end
        function panel:SetStatus(text, tone, icon, share, detail)
            if self.Closed or not strip then return end
            text, detail = tostring(text or ""), tostring(detail or "")
            if stripText.Text ~= text then stripText.Text = text end
            if stripRight.Text ~= detail then stripRight.Text = detail end
            if self.StatusTone ~= tone or self.StatusIcon ~= icon then
                self.StatusTone, self.StatusIcon = tone, icon
                applyTone(stripText, "TextColor3", tone, "textSoft", true)
                applyTone(stripIcon, iconColorProperty(stripIcon), tone, "muted", true)
                setIcon(stripIcon, icon or "hourglass")
            end
            self.Spinning = icon == "loader-circle"
            if not self.Spinning then stripIcon.Rotation = 0 end
            stripFill.Size = UDim2.new(math.clamp(tonumber(share) or 0, 0, 1), 0, 0, 2)
        end
        function panel:SetWatching(count)
            if self.Closed then return end
            count = math.max(0, math.floor(tonumber(count) or 0))
            local changed = self.Watching ~= count
            self.Watching = count
            whoCount.Text = tostring(count)
            setRole(whoIcon, iconColorProperty(whoIcon), count > 0 and "accentText" or "muted", true)
            self:Whisper()
            if changed and sheet.Visible then safeCall(options.OnWho) end
        end
        function panel:Whisper(text)
            if not own then return end
            self.WhisperToken = (self.WhisperToken or 0) + 1
            local token, count = self.WhisperToken, self.Watching
            local resting = count == 0 and "Nobody is watching" or count == 1 and "1 person is watching" or count .. " people are watching"
            subtitle.Text = text or resting
            setRole(subtitle, "TextColor3", text and "accentText" or "muted", true)
            if not text then return end
            task.delay(5, function()
                if self.WhisperToken == token and not self.Closed then self:Whisper() end
            end)
        end
        function panel:SetMini(mini)
            if not own or self.Mini == mini or self.Closed then return end
            self.Mini = mini
            sheet.Visible = false
            setIcon(foldIcon, mini and "plus" or "minus")
            tween(frame, Theme.tweenMed, { Size = UDim2.fromOffset(width, mini and 54 or height) })
        end
        function panel:SetPeople(people, hidden, total)
            if self.Closed then return end
            for _, child in ipairs(sheetScroll:GetChildren()) do
                if child:IsA("GuiObject") then child:Destroy() end
            end
            people, hidden = type(people) == "table" and people or {}, math.max(0, math.floor(tonumber(hidden) or 0))
            total = math.max(#people + hidden, math.floor(tonumber(total) or 0))
            sheetTitle.Text = total > 0 and "WATCHING NOW  ·  " .. total or "WATCHING NOW"
            local function row(order, text, userId, ghost, dim)
                local line = create("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 42 }, sheetScroll)
                local face = facePicture(line, UDim2.new(0, 2, 0.5, -14), 28, 43)
                face:Set(userId, ghost)
                label(line, text, {
                    Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -46, 1, 0), FontFace = Fonts.SemiBold, TextSize = 14, TextColor3 = dim and Role.muted or Role.text,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 43,
                })
            end
            for index, person in ipairs(people) do row(index, tostring(person.Name or "Player"), person.UserId, false, false) end
            if hidden > 0 then row(100000, hidden == 1 and "1 anonymous person" or hidden .. " anonymous people", nil, true, true) end
            local rest = total - #people - hidden
            if rest > 0 then row(100001, "and " .. rest .. " more", nil, false, true) end
            if total == 0 then row(1, "Nobody is watching right now", nil, true, true) end
        end
        function panel:Problem(text)
            if self.Closed then return end
            self.NoticeToken = (self.NoticeToken or 0) + 1
            local token = self.NoticeToken
            notice.Text = tostring(text or "")
            notice.Visible = notice.Text ~= ""
            task.delay(2.6, function()
                if self.NoticeToken == token and notice.Parent then notice.Visible = false end
            end)
        end
        function panel:SetDraft(text)
            if not self.Closed and box.Text == "" then box.Text = tostring(text or "") end
        end
        function panel:SetCooldown(kind, seconds)
            local untilAt = os.clock() + math.max(0, tonumber(seconds) or 0)
            if kind == "react" then self.ReactUntil = untilAt else self.SayUntil = untilAt end
        end
        function panel:AddMessage(message)
            if self.Closed or type(message) ~= "table" then return end
            self.LineOrder = (self.LineOrder or 0) + 1
            local role = message.Host and "warning" or message.Mine and "accentText" or "textSoft"
            local row = create("Frame", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = self.LineOrder, ZIndex = 5,
            }, scroll)
            local text = label(row, string.format('<font color="#%s"><b>%s</b></font>  %s', colorHex(Theme[role]), escapeRichText(message.Name or "Player"), escapeRichText(message.Text or "")), {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), FontFace = Fonts.Medium, TextSize = 13, TextColor3 = Role.text,
                TextWrapped = true, RichText = true, TextYAlignment = Enum.TextYAlignment.Top, LineHeight = 1.05, ZIndex = 6,
            })
            local line = { Frame = row, Key = message.Key }
            if type(options.OnMute) == "function" and not message.Mine and not message.Host then
                local hit = create("TextButton", {
                    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.danger, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 7,
                }, row)
                corner(hit, UDim.new(0, 6))
                local ask = overlay(hit, "Mute?", { Anchor = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), ZIndex = 8, Inset = 8 })
                setRole(ask, "TextColor3", "danger", true)
                ask.BackgroundTransparency, ask.Visible = 0, false
                local token = 0
                hit.Activated:Connect(function()
                    if ask.Visible then
                        ask.Visible = false
                        safeCall(options.OnMute, message.Key, message.Name)
                        return
                    end
                    token = token + 1
                    local current = token
                    ask.Visible = true
                    task.delay(3, function()
                        if token == current and ask.Parent then ask.Visible = false end
                    end)
                end)
            end
            if self.Mini and message.Fresh then self:Whisper(tostring(message.Name or "Player") .. ": " .. tostring(message.Text or "")) end
            table.insert(self.Lines, line)
            if #self.Lines > 40 then table.remove(self.Lines, 1).Frame:Destroy() end
            if #self.Lines == 1 then arrange(true) end
            return text
        end
        function panel:SetMessages(messages)
            for _, line in ipairs(self.Lines) do line.Frame:Destroy() end
            self.Lines = {}
            for _, message in ipairs(type(messages) == "table" and messages or {}) do self:AddMessage(message) end
            arrange(true)
        end
        function panel:RemoveMessages(key)
            for index = #self.Lines, 1, -1 do
                if self.Lines[index].Key == key then table.remove(self.Lines, index).Frame:Destroy() end
            end
            arrange(true)
        end
        function panel:React(index, from)
            local reaction = reactions[index]
            if self.Closed or not reaction then return end
            if self.Mini then
                self:Whisper(tostring(from or "") .. " " .. tostring(reaction.Text or ""))
                return
            end
            if #floats:GetChildren() >= 14 then return end
            local place = math.clamp((index - 0.5) / #reactions + (math.random() - 0.5) * 0.1, 0.1, 0.9)
            local start = own and 0.62 or 0.5
            local holder = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(place, start), Size = UDim2.fromOffset(92, 54), BackgroundTransparency = 1, ZIndex = 30,
            }, floats)
            local sign = label(holder, tostring(reaction.Text or ""), {
                AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromOffset(40, 36), FontFace = reaction.Tone and Fonts.Bold or Fonts.Regular, TextSize = 30,
                TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 31,
            })
            if reaction.Tone then applyTone(sign, "TextColor3", reaction.Tone, "text", true) end
            local by = overlay(holder, tostring(from or ""), { Anchor = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 37), ZIndex = 31, Inset = 6 })
            by.Size, by.TextSize, by.Visible = UDim2.fromOffset(0, 15), 10, tostring(from or "") ~= ""
            local pop = create("UIScale", { Scale = 0.3 }, holder)
            tween(pop, Theme.tweenSpring, { Scale = 1 })
            tween(holder, TweenInfo.new(2.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(place, math.random(-16, 16), start, -150) })
            task.delay(1.5, function()
                if not holder.Parent then return end
                tween(sign, TweenInfo.new(0.85), { TextTransparency = 1 })
                tween(by, TweenInfo.new(0.85), { TextTransparency = 1, BackgroundTransparency = 1 })
            end)
            task.delay(2.45, function() holder:Destroy() end)
        end
        function panel:Close(silent)
            if self.Closed then return end
            self.Closed = true
            closeScope(link)
            if self.Left then
                self.Left:Clear()
                self.Right:Clear()
            end
            if window.TradePanel == self then window.TradePanel = nil end
            if gui.Parent then gui:Destroy() end
            if silent ~= true then safeCall(options.OnClose, self) end
        end

        local function submit()
            if panel.Closed or not panel.Open or os.clock() < panel.SayUntil then return end
            local text = box.Text
            if not text:match("%S") then return end
            if safeCall(options.OnSay, text) ~= false then box.Text = "" end
        end
        connect(link, box.FocusLost, function(enterPressed)
            if enterPressed then submit() end
        end)
        connect(link, box:GetPropertyChangedSignal("Text"), function()
            local limit = tonumber(options.MaxLength) or 90
            local length = utf8.len(box.Text)
            if length and length > limit then box.Text = string.sub(box.Text, 1, utf8.offset(box.Text, limit + 1) - 1) end
        end)
        connect(link, sendButton.Activated, submit)
        connect(link, closeButton.Activated, function() panel:Close() end)
        for _, button in ipairs({ closeButton, whoButton, foldButton }) do
            connect(link, button.MouseEnter, function() tween(button, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
            connect(link, button.MouseLeave, function() tween(button, Theme.tweenFast, { BackgroundTransparency = 0.4 }) end)
        end
        if foldButton then
            connect(link, foldButton.Activated, function()
                panel:SetMini(not panel.Mini)
                safeCall(options.OnMini, panel.Mini)
            end)
        end
        connect(link, whoButton.Activated, function()
            if panel.Mini then panel:SetMini(false) end
            sheet.Visible = not sheet.Visible
            if sheet.Visible then
                panel:SetPeople(nil, 0, panel.Watching)
                safeCall(options.OnWho)
            end
        end)
        connect(link, sheet.Activated, function() sheet.Visible = false end)
        connect(link, self.View.Scale:GetPropertyChangedSignal("Scale"), function()
            panelScale.Scale = math.max(self.View.Scale.Scale, 0.01)
        end)
        local dragging, dragInput, dragStart, startPosition = false, nil, nil, nil
        connect(link, header.InputBegan, function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            dragging, dragInput, dragStart, startPosition = true, input, input.Position, frame.Position
        end)
        connect(link, UserInputService.InputChanged, function(input)
            if not dragging or not frame.Parent then return end
            if input.UserInputType == Enum.UserInputType.Touch then
                if dragInput and dragInput.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end
            local delta = input.Position - dragStart
            local now = viewportSize()
            frame.Position = UDim2.fromOffset(
                math.clamp(startPosition.X.Offset + delta.X, 0, math.max(0, now.X - frame.AbsoluteSize.X)),
                math.clamp(startPosition.Y.Offset + delta.Y, 0, math.max(0, now.Y - frame.AbsoluteSize.Y)))
        end)
        connect(link, UserInputService.InputEnded, function(input)
            if not dragging or input ~= dragInput and input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            dragging = false
            safeCall(options.OnMoved, Vector2.new(frame.Position.X.Offset, frame.Position.Y.Offset))
        end)
        local elapsed, lookedAt = 0, 0
        local function loadModels()
            local loaded, index = 0, 1
            repeat
                local item = panel.Pending[index]
                local done = item == nil or item.Slot.Destroyed
                if item and not done and loaded < 3 then
                    local y, top = item.Frame.AbsolutePosition.Y, item.Scroll.AbsolutePosition.Y
                    if y + item.Frame.AbsoluteSize.Y > top - 60 and y < top + item.Scroll.AbsoluteSize.Y + 60 then
                        loaded, done = loaded + 1, true
                        task.spawn(safeCall, options.OnItemVisible, item.Slot)
                    end
                end
                if done and item then table.remove(panel.Pending, index) else index = index + 1 end
            until index > #panel.Pending
        end
        connect(link, RunService.Heartbeat, function(delta)
            elapsed = elapsed + delta
            if elapsed < 1 / 30 then return end
            local step = elapsed
            elapsed = 0
            local now = os.clock()
            if #panel.Pending > 0 and now - lookedAt >= 0.08 then
                lookedAt = now
                loadModels()
            end
            pulse.BackgroundTransparency = 0.3 + 0.3 * math.sin(now * 5)
            if panel.Spinning then stripIcon.Rotation = (stripIcon.Rotation + step * 360) % 360 end
            local left = panel.SayUntil - now
            sendButton.Text = left > 0 and tostring(math.ceil(left)) or ""
            sendIcon.Visible = left <= 0
            sendButton.BackgroundTransparency = left > 0 and 0.45 or 0
            local faded = now < panel.ReactUntil and 0.6 or 0
            for _, button in ipairs(reactButtons) do button.TextTransparency = faded end
        end)
        self.TradePanel = panel
        panel:SetWatching(0)
        arrange(true)
        return panel
    end

    local function openPanels(window)
        local list = {}
        for _, panel in pairs(window.ChatPanels or {}) do
            if not panel.Closed and panel.Frame and panel.Frame.Parent then table.insert(list, panel) end
        end
        if window.ListPanel and not window.ListPanel.Closed then table.insert(list, window.ListPanel) end
        return list
    end

    local function enterPanel(panel)
        if not Motion.On then return end
        local frame, scale = panel.Frame, panel.Scale
        local goal, place = scale.Scale, frame.Position
        local gap = goal * 0.1 / 2
        scale.Scale = goal * 0.9
        frame.Position = place + UDim2.fromOffset(frame.Size.X.Offset * gap, frame.Size.Y.Offset * gap + 14)
        panel.Entering = true
        tween(scale, Theme.tweenSpring, { Scale = goal })
        tween(frame, Theme.tweenSpring, { Position = place })
        task.delay(Theme.tweenSpring.Time, function() panel.Entering = false end)
    end

    local function leavePanel(panel)
        local frame, scale = panel.Frame, panel.Scale
        if not frame.Parent then return end
        if not Motion.On or not frame.Visible then return frame:Destroy() end
        frame.Name = "Leaving"
        local cover = create("TextButton", {
            Name = "Cover", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.bg, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", Active = true, ZIndex = 500,
        }, frame)
        corner(cover, UDim.new(0, 18))
        tween(cover, Theme.tweenSnap, { BackgroundTransparency = 0 })
        local gap = scale.Scale * 0.12 / 2
        tween(frame, Theme.tweenLeave, { Position = frame.Position + UDim2.fromOffset(frame.Size.X.Offset * gap, frame.Size.Y.Offset * gap + 8) })
        tween(scale, Theme.tweenLeave, { Scale = scale.Scale * 0.88 })
        task.delay(Theme.tweenLeave.Time, function() frame:Destroy() end)
    end

    local function floatingPanel(window, options)
        local scope = ownerScope(window)
        local width, height = options.Width or 310, options.Height or 410
        local scale = math.max(window.ScaleValue or window.View.Scale.Scale, 0.01)
        local screen = viewportSize()
        local inset = topInset()
        local base = window.View.Window.AbsolutePosition
        local size = window.View.Window.AbsoluteSize
        local step = options.Step or 0
        local x = base.X + size.X + 12
        local left = base.X - width * scale - 12
        if not window.Visible or x + width * scale > screen.X - 8 then
            x = left
        elseif options.Front and step > 0 and left >= 8 then
            x, step = left, 0
        end
        if x < 8 then x = screen.X / 2 - width * scale / 2 end
        x = math.clamp(x + step * 24, 8, math.max(8, screen.X - width * scale - 8))
        local y = math.clamp(base.Y + inset + step * 24, 8, math.max(8, screen.Y - height * scale - 8))
        local front = 70
        if options.Front then
            for _, panel in ipairs(openPanels(window)) do front = math.max(front, panel.Frame.ZIndex + 1) end
        end
        local frame = create("Frame", {
            Name = options.Name or "ChatPanel", Position = UDim2.fromOffset(math.floor(x), math.floor(y)), Size = UDim2.fromOffset(width, height),
            BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true, ClipsDescendants = true, ZIndex = front,
        }, window.View.Gui)
        local panelScale = create("UIScale", { Scale = scale }, frame)
        corner(frame, UDim.new(0, 18))
        themedGradient(frame, { "bgTop", "bg", "bg" }, { Rotation = 90 })
        edge(frame, "strokeStrong", "stroke")
        shadow(frame, { Blur = 50, Y = 18, Spread = -8, Transparency = 0.38, ZIndex = -2 })
        shadow(frame, { Blur = 12, Y = 3, Transparency = 0.58 })
        light(frame, { Role = "accent", Size = UDim2.new(1, 0, 0, 180), Corner = 18, Strength = 0.16, Offset = Vector2.new(-0.45, -0.5), Scale = 1.5, ZIndex = 1 })
        local header = create("Frame", { Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Active = true, ZIndex = 71 }, frame)
        create("Frame", {
            Position = UDim2.new(0, 14, 1, -1), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 71,
        }, header)
        local mark = create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 11, 0.5, 0), Size = UDim2.fromOffset(31, 31),
            BackgroundColor3 = Role.accent, BackgroundTransparency = 0.86, BorderSizePixel = 0, ZIndex = 72,
        }, header)
        corner(mark, UDim.new(0, 10))
        stroke(mark, "accent", 1, 0.72)
        local glyph = iconObject(mark, options.Icon or "lock", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), Color = Role.accent, ZIndex = 73,
        })
        local actions = type(options.Actions) == "table" and options.Actions or {}
        local room = 96 + #actions * 32
        local title = label(header, tostring(options.Title or "Chat"), {
            Position = UDim2.new(0, 50, 0, 9), Size = UDim2.new(1, -room, 0, 18), FontFace = Fonts.Bold, TextSize = 15,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 72,
        })
        local subtitle = label(header, tostring(options.Subtitle or ""), {
            Position = UDim2.new(0, 50, 0, 27), Size = UDim2.new(1, -room, 0, 15), FontFace = Fonts.Medium, TextSize = 12,
            TextColor3 = Role.muted, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 72,
        })
        local function headerButton(icon, right)
            local button = create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -right, 0.5, 0), Size = UDim2.fromOffset(28, 28),
                BackgroundColor3 = Role.raised, BackgroundTransparency = 0.4, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 72,
            }, header)
            corner(button, UDim.new(1, 0))
            local symbol = iconObject(button, icon, {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(icon == "x" and 13 or 14, icon == "x" and 13 or 14),
                Color = Role.muted, ZIndex = 73,
            })
            connect(scope, button.MouseEnter, function() tween(button, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
            connect(scope, button.MouseLeave, function() tween(button, Theme.tweenFast, { BackgroundTransparency = 0.4 }) end)
            return button, symbol
        end
        local panel = { Frame = frame, Closed = false, Scope = scope, Actions = {}, Mark = mark, Glyph = glyph, Scale = panelScale }
        function panel:SetFace(asset, online)
            if type(asset) == "string" and asset ~= "" then
                if not self.Face then
                    self.Face = create("ImageLabel", {
                        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.raised, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = 74,
                    }, mark)
                    corner(self.Face, UDim.new(0, 10))
                end
                self.Face.Image = asset
            end
            if online ~= nil and not self.Dot then
                self.Dot = create("Frame", {
                    AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 3, 1, 3), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = Role.success, BorderSizePixel = 0, ZIndex = 76,
                }, mark)
                corner(self.Dot, UDim.new(1, 0))
                stroke(self.Dot, "bgTop", 2)
            end
            if online ~= nil then self.Dot.Visible = online == true end
        end
        local closeButton = headerButton("x", 11)
        connect(scope, closeButton.Activated, function() panel:Close() end)
        for index, action in ipairs(actions) do
            local button, symbol = headerButton(action.Icon or "ellipsis", 11 + (#actions - index + 1) * 32)
            panel.Actions[action.Id or index] = { Button = button, Glyph = symbol }
            connect(scope, button.Activated, function()
                window:_hideTooltip()
                safeCall(action.Callback, panel)
            end)
            connect(scope, button.MouseEnter, function()
                setRole(symbol, iconColorProperty(symbol), "text")
                if action.Tip then window:_showTooltip(button, tostring(action.Tip)) end
            end)
            connect(scope, button.MouseLeave, function()
                setRole(symbol, iconColorProperty(symbol), "muted")
                window:_hideTooltip()
            end)
        end
        local subtitleToken = 0
        function panel:SetStatus(text, tone, duration)
            subtitleToken = subtitleToken + 1
            local token = subtitleToken
            subtitle.Text = tostring(text or options.Subtitle or "")
            applyTone(subtitle, "TextColor3", tone, "muted", true)
            if duration then
                task.delay(duration, function()
                    if subtitleToken == token and subtitle.Parent then
                        subtitle.Text = tostring(options.Subtitle or "")
                        setRole(subtitle, "TextColor3", "muted", true)
                    end
                end)
            end
        end
        function panel:SetTitle(text)
            title.Text = tostring(text or "")
        end
        function panel:SetSubtitle(text)
            local resting = subtitle.Text == tostring(options.Subtitle or "")
            options.Subtitle = tostring(text or "")
            if resting then subtitle.Text = options.Subtitle end
        end
        function panel:SetAction(id, icon)
            local action = panel.Actions[id]
            if action then setIcon(action.Glyph, icon) end
        end
        connect(scope, window.View.Scale:GetPropertyChangedSignal("Scale"), function()
            if window.Moving or panel.Entering then return end
            panelScale.Scale = math.max(window.ScaleValue or window.View.Scale.Scale, 0.01)
        end)
        local dragging, dragInput, dragStart, startPosition = false, nil, nil, nil
        connect(scope, header.InputBegan, function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            dragging, dragInput, dragStart, startPosition = true, input, input.Position, frame.Position
            local highest = 70
            for _, other in ipairs(openPanels(window)) do
                if other.Frame ~= frame then highest = math.max(highest, other.Frame.ZIndex) end
            end
            if frame.ZIndex <= highest then frame.ZIndex = highest + 1 end
        end)
        connect(scope, UserInputService.InputChanged, function(input)
            if not dragging or not frame.Parent then return end
            if input.UserInputType == Enum.UserInputType.Touch then
                if dragInput and dragInput.UserInputType == Enum.UserInputType.Touch and input ~= dragInput then return end
            elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
                return
            end
            local delta = input.Position - dragStart
            local now = viewportSize()
            frame.Position = UDim2.fromOffset(
                math.clamp(startPosition.X.Offset + delta.X, 0, math.max(0, now.X - frame.AbsoluteSize.X)),
                math.clamp(startPosition.Y.Offset + delta.Y, 0, math.max(0, now.Y - frame.AbsoluteSize.Y)))
        end)
        connect(scope, UserInputService.InputEnded, function(input)
            if input == dragInput or input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
        end)
        return panel
    end

    function Window:OpenChat(options)
        options = type(options) == "table" and options or {}
        local window = self
        self.ChatPanels = self.ChatPanels or {}
        local key = tostring(options.Key or options.Title or "chat")
        local existing = self:GetChat(key)
        if existing then
            existing.Frame.Visible = true
            local front = existing.Frame.ZIndex
            for _, panel in ipairs(openPanels(self)) do
                if panel ~= existing then front = math.max(front, panel.Frame.ZIndex + 1) end
            end
            existing.Frame.ZIndex = front
            return existing, false
        end
        local open = {}
        for panelKey, panel in pairs(self.ChatPanels) do
            if not panel.Closed and panel.Frame.Parent then table.insert(open, panel) else self.ChatPanels[panelKey] = nil end
        end
        if #open >= (options.Limit or 3) then
            table.sort(open, function(a, b) return a.OpenedAt < b.OpenedAt end)
            open[1]:Close()
            table.remove(open, 1)
        end
        local M = self.M
        options.Width, options.Height, options.Step = options.Width or 310, options.Height or 410, #open
        local panel = floatingPanel(self, options)
        local chat = buildChat(panel.Scope, panel.Frame, {
            Top = 52, Height = options.Height - 52 - (2 + M.Field + 11), Width = options.Width, Direct = options.Direct, OnReact = options.OnReact, Empty = options.Empty or "No messages yet.", Placeholder = options.Placeholder,
            Max = options.Max or 120, MaxLength = options.MaxLength, OnSend = options.OnSend, OnName = options.OnName, MediaWidth = 200,
            Menu = options.Menu, Can = options.Can, OnAction = options.OnAction, OnRetry = options.OnRetry, Suggest = options.Suggest, KeepFocus = options.KeepFocus, OnMedia = options.OnMedia,
        })
        chat.Frame, chat.Key, chat.OpenedAt, chat.Closed, chat.Actions = panel.Frame, key, os.clock(), false, panel.Actions
        chat.SetStatus, chat.SetTitle, chat.SetSubtitle, chat.SetAction = panel.SetStatus, panel.SetTitle, panel.SetSubtitle, panel.SetAction
        function chat:SetFace(asset, online) panel:SetFace(asset, online) end
        if options.AvatarKey ~= nil then
            local face = tostring(options.AvatarKey)
            chat.OnFace = function(faceKey, asset)
                if faceKey == face then panel:SetFace(asset) end
            end
            panel:SetFace(options.Avatar, options.Online)
        end
        function chat:Close()
            if self.Closed then return end
            self.Closed, panel.Closed = true, true
            self:Disconnect()
            closeScope(panel.Scope)
            window:_hideTooltip()
            if window.ChatPanels and window.ChatPanels[key] == self then window.ChatPanels[key] = nil end
            leavePanel(panel)
            safeCall(options.OnClose, self)
        end
        function panel:Close() chat:Close() end
        self.ChatPanels[key] = chat
        enterPanel(panel)
        return chat, true
    end

    local function rowList(scope, window, host, options)
        local rowHeight, inset = options.RowHeight or 48, 6
        local face = rowHeight - 14
        local textX = face + 21
        local scroll = create("ScrollingFrame", {
            Position = UDim2.new(0, 4, 0, options.Top or 0), Size = UDim2.new(1, -8, 0, options.Height or 200), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 3, ScrollBarImageColor3 = Role.strokeStrong, ScrollBarImageTransparency = 0.1, CanvasSize = UDim2.new(),
            ScrollingDirection = Enum.ScrollingDirection.Y, ClipsDescendants = true, ZIndex = 5,
        }, host)
        local canvas = create("Frame", { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5 }, scroll)
        local empty = label(host, tostring(options.Empty or "Nobody here"), {
            Position = UDim2.new(0, 24, 0, options.Top or 0), Size = UDim2.new(1, -48, 0, options.Height or 200), TextSize = 13, TextColor3 = Role.dim, TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 6,
        })
        local view = { Scroll = scroll, Empty = empty, Rows = {}, Shown = {}, Slots = {}, Avatars = {}, Query = "", Known = {} }
        local queued = false
        local function pick(row)
            if row.Disabled or not options.OnRow then return end
            safeCall(options.OnRow, row)
        end
        local function newSlot()
            local slot = { Buttons = {} }
            local frame = create("TextButton", {
                Size = UDim2.new(1, 0, 0, rowHeight), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 6,
            }, canvas)
            slot.Frame = frame
            local hover = create("Frame", {
                Position = UDim2.new(0, 6, 0, 1), Size = UDim2.new(1, -12, 1, -2), BackgroundColor3 = Role.light, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6,
            }, frame)
            corner(hover, UDim.new(0, 11))
            connect(scope, frame.MouseEnter, function()
                if slot.Row and not slot.Row.Disabled then tween(hover, Theme.tweenFast, { BackgroundTransparency = 0.962 }) end
            end)
            connect(scope, frame.MouseLeave, function() tween(hover, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
            connect(scope, frame.Activated, function()
                if slot.Row then pick(slot.Row) end
            end)
            local holder = create("Frame", {
                Position = UDim2.new(0, 11, 0.5, -face / 2), Size = UDim2.fromOffset(face, face), BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 7,
            }, frame)
            corner(holder, UDim.new(1, 0))
            slot.Holder, slot.Rim = holder, stroke(holder, "strokeStrong", 1, 0.4)
            slot.Letter = label(holder, "", {
                Size = UDim2.fromScale(1, 1), Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = math.floor(face * 0.42), TextColor3 = Role.textSoft,
                TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8,
            })
            slot.Glyph = iconObject(holder, "user", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(math.floor(face * 0.5), math.floor(face * 0.5)),
                Color = Role.muted, ZIndex = 8,
            })
            slot.Image = create("ImageLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = 9,
            }, holder)
            corner(slot.Image, UDim.new(1, 0))
            slot.Dot = create("Frame", {
                AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 1, 1, 1), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = Role.success, BorderSizePixel = 0,
                Visible = false, ZIndex = 11,
            }, holder)
            corner(slot.Dot, UDim.new(1, 0))
            stroke(slot.Dot, "surface", 2)
            slot.Title = label(frame, "", { FontFace = Fonts.SemiBold, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7 })
            slot.Subtitle = label(frame, "", { FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.muted, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7 })
            slot.Value = label(frame, "", {
                AnchorPoint = Vector2.new(1, 0.5), FontFace = Fonts.Bold, TextSize = 14, TextColor3 = Role.accentText, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 7,
            })
            slot.Badge = create("Frame", {
                AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.new(0, 0, 0, 20), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.light, BorderSizePixel = 0, ZIndex = 7,
            }, frame)
            corner(slot.Badge, UDim.new(1, 0))
            themedGradient(slot.Badge, { "fillTop", "fillBottom" }, { Rotation = 90 })
            padding(slot.Badge, 7, 7, 0, 0)
            slot.BadgeText = label(slot.Badge, "", {
                Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role.onAccent, ZIndex = 8,
            })
            slot.Check = create("Frame", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -15, 0.5, 0), Size = UDim2.fromOffset(21, 21), BackgroundColor3 = Role.accent, BorderSizePixel = 0, ZIndex = 7,
            }, frame)
            corner(slot.Check, UDim.new(1, 0))
            slot.CheckRim = stroke(slot.Check, "strokeStrong", 1.5)
            slot.CheckGlyph = iconObject(slot.Check, "check", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(13, 13), Color = Role.onAccent, ZIndex = 8,
            })
            slot.Arrow = iconObject(frame, "chevron-right", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -13, 0.5, 0), Size = UDim2.fromOffset(15, 15), Color = Role.dim, ZIndex = 7,
            })
            return slot
        end
        local function paintButtons(slot, row, right)
            local list = type(row.Buttons) == "table" and row.Buttons or {}
            local mark = {}
            for _, item in ipairs(list) do table.insert(mark, tostring(item.Title or item.Icon) .. "\1" .. tostring(item.Variant)) end
            local signature = table.concat(mark, "\2")
            if slot.Signature ~= signature then
                slot.Signature = signature
                if slot.ButtonScope then closeScope(slot.ButtonScope) end
                for _, control in ipairs(slot.Buttons) do control.Frame:Destroy() end
                slot.Buttons, slot.ButtonScope = {}, ownerScope(window)
                for index, item in ipairs(list) do
                    local wide = item.Title and math.ceil(measureText(window, tostring(item.Title), Fonts.SemiBold, 12)) + 26 or 28
                    local control = buttonCard(slot.ButtonScope, slot.Frame, {
                        Title = item.Title or "", Variant = item.Variant, TextSize = 12, Radius = UDim.new(1, 0), ZIndex = 9, Size = UDim2.fromOffset(wide, 28),
                        Callback = function()
                            local current = slot.Row and slot.Row.Buttons and slot.Row.Buttons[index]
                            if current then safeCall(options.OnButton, slot.Row, current.Id or index) end
                        end,
                    })
                    control.Wide = wide
                    if item.Icon then
                        control.Symbol = iconObject(control.Frame, item.Icon, {
                            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(13, 13),
                            Color = Role[item.Variant == "danger" and "danger" or "muted"], ZIndex = 12,
                        })
                    end
                    slot.Buttons[index] = control
                end
            end
            for index = #slot.Buttons, 1, -1 do
                local control = slot.Buttons[index]
                control.Frame.Position = UDim2.new(1, -right - control.Wide, 0.5, -14)
                control:SetEnabled(not row.Busy)
                right = right + control.Wide + 6
            end
            return right
        end
        local function paint(slot, row)
            slot.Row = row
            local titleText, subtitleText = tostring(row.Title or ""), row.Subtitle ~= nil and tostring(row.Subtitle) or ""
            slot.Title.Text, slot.Subtitle.Text = titleText, subtitleText
            applyTone(slot.Title, "TextColor3", row.Tone, row.Disabled and "muted" or "text", true)
            local asset = row.Avatar or row.AvatarKey ~= nil and view.Avatars[tostring(row.AvatarKey)] or ""
            slot.Image.Image = asset
            slot.Letter.Text = string.upper(string.match(titleText, "%w") or "?")
            slot.Letter.Visible, slot.Glyph.Visible = asset == "" and not row.Icon, asset == "" and row.Icon ~= nil
            if row.Icon then setIcon(slot.Glyph, row.Icon) end
            setRole(slot.Holder, "BackgroundColor3", row.Tint and "accent" or "raised", true)
            slot.Holder.BackgroundTransparency = row.Tint and 0.84 or 0
            setRole(slot.Letter, "TextColor3", row.Tint and "accentText" or "textSoft", true)
            setRole(slot.Glyph, iconColorProperty(slot.Glyph), row.Tint and "accentText" or "muted", true)
            setRole(slot.Rim, "Color", row.Tint and "accent" or "strokeStrong", true)
            slot.Image.ImageTransparency = row.Disabled and 0.45 or 0
            slot.Dot.Visible = row.Online == true
            slot.Check.Visible, slot.Arrow.Visible = row.Selected ~= nil, row.Arrow == true
            local right = 14
            if row.Selected ~= nil then
                slot.Check.BackgroundTransparency = row.Selected and 0 or 1
                slot.CheckRim.Enabled = not row.Selected
                slot.CheckGlyph.Visible = row.Selected == true
                right = right + 28
            end
            if row.Arrow then right = right + 18 end
            local badge = row.Badge ~= nil and tostring(row.Badge) or ""
            slot.Badge.Visible, slot.BadgeText.Text = badge ~= "", badge
            if badge ~= "" then
                slot.Badge.Position = UDim2.new(1, -right, 0.5, 0)
                right = right + math.ceil(measureText(window, badge, Fonts.Bold, 11)) + 22
            end
            right = paintButtons(slot, row, right)
            local value = row.Value ~= nil and tostring(row.Value) or row.Note ~= nil and tostring(row.Note) or ""
            slot.Value.Visible, slot.Value.Text = value ~= "", value
            if value ~= "" then
                local strong = row.Value ~= nil
                slot.Value.FontFace, slot.Value.TextSize = strong and Fonts.Bold or Fonts.Medium, strong and 14 or 12
                setRole(slot.Value, "TextColor3", strong and (row.Quiet and "muted" or "accentText") or "dim", true)
                local wide = math.ceil(measureText(window, value, slot.Value.FontFace, slot.Value.TextSize)) + 2
                slot.Value.Position, slot.Value.Size = UDim2.new(1, -right, 0.5, 0), UDim2.fromOffset(wide, 20)
                right = right + wide + 8
            end
            local second = subtitleText ~= ""
            slot.Subtitle.Visible = second
            slot.Title.Position = UDim2.new(0, textX, 0.5, second and -18 or -10)
            slot.Title.Size = UDim2.new(1, -(textX + right), 0, 20)
            slot.Subtitle.Position = UDim2.new(0, textX, 0.5, 2)
            slot.Subtitle.Size = UDim2.new(1, -(textX + right), 0, 15)
            if row.AvatarKey ~= nil and not view.Known[row.AvatarKey] then
                view.Known[row.AvatarKey] = true
                if options.OnVisible then task.spawn(safeCall, options.OnVisible, row) end
            end
        end
        function view:Refresh(repaint)
            queued = false
            if not scroll.Parent then return end
            local shown = self.Shown
            local scale = host.AbsoluteSize.X / options.HostWidth
            if scale <= 0 then scale = 1 end
            local first = math.max(1, math.floor((scroll.AbsolutePosition.Y - canvas.AbsolutePosition.Y) / scale / rowHeight - 0.2) + 1)
            local count = math.ceil(scroll.Size.Y.Offset / rowHeight) + 2
            local used = {}
            for index = first, math.min(#shown, first + count - 1) do
                local slot = self.Slots[(index - 1) % count + 1]
                if not slot then
                    slot = newSlot()
                    self.Slots[(index - 1) % count + 1] = slot
                end
                used[slot] = true
                if repaint or slot.Row ~= shown[index] or slot.Index ~= index then
                    slot.Index = index
                    slot.Frame.Position = UDim2.new(0, 0, 0, inset + (index - 1) * rowHeight)
                    paint(slot, shown[index])
                end
                slot.Frame.Visible = true
            end
            for _, slot in pairs(self.Slots) do
                if not used[slot] then
                    slot.Frame.Visible, slot.Row, slot.Index = false, nil, nil
                end
            end
        end
        local function queue()
            if queued then return end
            queued = true
            task.defer(function() view:Refresh(false) end)
        end
        function view:Filter()
            local shown = {}
            for _, row in ipairs(self.Rows) do
                if self.Query == "" or string.find(string.lower(tostring(row.Title or "")), self.Query, 1, true) then table.insert(shown, row) end
            end
            self.Shown = shown
            canvas.Size = UDim2.new(1, 0, 0, #shown * rowHeight + inset * 2)
            scroll.CanvasSize = UDim2.new(0, 0, 0, #shown * rowHeight + inset * 2)
            empty.Visible = #shown == 0
            empty.Text = #self.Rows > 0 and tostring(options.NoMatch or "Nobody with that name") or tostring(options.Empty or "Nobody here")
            self:Refresh(true)
        end
        function view:Set(rows)
            self.Rows = {}
            for _, row in ipairs(type(rows) == "table" and rows or {}) do
                if type(row) == "table" then table.insert(self.Rows, row) end
            end
            self:Filter()
        end
        function view:SetHeight(height)
            scroll.Size = UDim2.new(1, -8, 0, height)
            empty.Size = UDim2.new(1, -48, 0, height)
            queue()
        end
        function view:SetAvatar(key, asset)
            if key == nil or type(asset) ~= "string" or asset == "" then return end
            key = tostring(key)
            self.Avatars[key] = asset
            for _, slot in pairs(self.Slots) do
                if slot.Row and tostring(slot.Row.AvatarKey) == key then paint(slot, slot.Row) end
            end
        end
        function view:Destroy()
            for _, slot in pairs(self.Slots) do
                if slot.ButtonScope then closeScope(slot.ButtonScope) end
            end
        end
        for _, property in ipairs({ "CanvasPosition", "AbsoluteSize", "AbsolutePosition" }) do
            connect(scope, scroll:GetPropertyChangedSignal(property), queue)
        end
        return view
    end

    function Window:OpenList(options)
        options = type(options) == "table" and options or {}
        local window = self
        if self.ListPanel then self.ListPanel:Close() end
        local M = self.M
        local rowHeight, most = options.RowHeight or 48, options.MaxRows or 7
        local top = 52
        local width = options.Width or 310
        options.Width, options.Height = width, 52 + rowHeight * 3
        options.Name, options.Front, options.Step = "ListPanel", true, #openPanels(self)
        options.Icon = options.Icon or "users"
        local panel = floatingPanel(self, options)
        local frame, scope = panel.Frame, panel.Scope
        if type(options.Field) == "table" then
            local field, box = inputField(scope, frame, {
                Placeholder = options.Field.Placeholder or "Name", Value = options.Field.Value, TextSize = 14,
            }, UDim2.new(0, 10, 0, top + 10), UDim2.new(1, -20, 0, M.Field))
            panel.FieldBox, panel.FieldFrame = box, field
            local limit = options.Field.MaxLength or 30
            connect(scope, box:GetPropertyChangedSignal("Text"), function()
                local size = utf8.len(box.Text)
                if size and size > limit then box.Text = string.sub(box.Text, 1, utf8.offset(box.Text, limit + 1) - 1) end
            end)
            if options.Field.OnEnter then
                connect(scope, box.FocusLost, function(enter)
                    if enter then safeCall(options.Field.OnEnter, box.Text) end
                end)
            end
            top = top + 10 + M.Field
        end
        local rows
        if type(options.Search) == "table" then
            panel.Search = searchBar(scope, frame, {
                Placeholder = options.Search.Placeholder or "Search", OnChanged = function(query)
                    rows.Query = query
                    rows.Scroll.CanvasPosition = Vector2.new(0, 0)
                    rows:Filter()
                end,
            }, top + 10)
            top = top + 10 + 34
        end
        rows = rowList(scope, self, frame, {
            Top = top + 2, Height = rowHeight, RowHeight = rowHeight, HostWidth = width, Empty = options.Empty, NoMatch = options.NoMatch,
            OnRow = options.OnRow, OnButton = options.OnButton, OnVisible = options.OnVisible,
        })
        panel.List = rows
        local footer, footerScope, buttons = nil, nil, {}
        local footerRoom = type(options.Footer) == "table" and #options.Footer > 0 and M.Field + 22 or 4
        if footerRoom > 4 then
            footer = create("Frame", {
                AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 1, -10), Size = UDim2.new(1, -20, 0, M.Field), BackgroundTransparency = 1, ZIndex = 6,
            }, frame)
        end
        function panel:SetFooter(list)
            if not footer then return end
            if footerScope then closeScope(footerScope) end
            for _, control in ipairs(buttons) do control.Frame:Destroy() end
            buttons, footerScope, self.Buttons = {}, ownerScope(window), {}
            for index, item in ipairs(list) do
                local gap = 8
                local control = buttonCard(footerScope, footer, {
                    Title = item.Title, Variant = item.Variant, TextSize = 14, ZIndex = 6,
                    Size = UDim2.new(1 / #list, -gap * (#list - 1) / #list, 1, 0), Position = UDim2.new((index - 1) / #list, (index - 1) * gap / #list, 0, 0),
                    Callback = function() safeCall(item.Callback, self) end,
                })
                buttons[index] = control
                self.Buttons[item.Id or index] = control
            end
        end
        if footer then panel:SetFooter(options.Footer) end
        local function fit(instant)
            local scale = math.max(self.View.Scale.Scale, 0.01)
            local others = top + 2 + footerRoom
            local room = math.min(math.clamp(#rows.Rows, 1, most) * rowHeight + 12, math.max(rowHeight + 12, math.floor((viewportSize().Y - 16) / scale) - others))
            local tall = others + room
            rows:SetHeight(room)
            local goal = UDim2.fromOffset(width, tall)
            if frame.Size == goal then return end
            local y = math.max(8, math.min(frame.Position.Y.Offset, viewportSize().Y - tall * scale - 8))
            local place = UDim2.fromOffset(frame.Position.X.Offset, y)
            if instant then
                frame.Size, frame.Position = goal, place
            else
                tween(frame, Theme.tweenMed, { Size = goal, Position = place })
            end
        end
        local painted = false
        function panel:SetRows(list)
            if self.Closed then return end
            rows:Set(list)
            fit(not painted)
            painted = true
        end
        function panel:SetEmpty(text)
            options.Empty = tostring(text or "")
            rows.Empty.Text = options.Empty
        end
        function panel:SetAvatar(key, asset) rows:SetAvatar(key, asset) end
        function panel:GetText() return self.FieldBox and self.FieldBox.Text or "" end
        function panel:Close()
            if self.Closed then return end
            self.Closed = true
            rows:Destroy()
            if footerScope then closeScope(footerScope) end
            closeScope(scope)
            window:_hideTooltip()
            if window.ListPanel == self then window.ListPanel = nil end
            leavePanel(self)
            safeCall(options.OnClose, self)
        end
        panel.Key = tostring(options.Key or "list")
        self.ListPanel = panel
        if typeof(options.Model) == "Instance" then
            local ok, viewport = pcall(modelViewport, panel.Mark, options.Model, { Round = false, ZIndex = 74 })
            panel.Glyph.Visible = not (ok and viewport)
        elseif type(options.Image) == "string" and options.Image ~= "" then
            panel.Glyph.Visible = false
            local picture = create("ImageLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Image = options.Image, ScaleType = Enum.ScaleType.Crop, ZIndex = 74,
            }, panel.Mark)
            corner(picture, UDim.new(0, 10))
        end
        panel:SetRows(options.Rows)
        enterPanel(panel)
        return panel
    end

    function Section:Tabs(options)
        options = type(options) == "table" and options or {}
        local window = self.Window
        self.Group = nil
        local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = self:_nextOrder(), ZIndex = 4 }, self.Content)
        local names = options.Options
        local bar = segmentBar(window, holder, { Options = names, Value = options.Value, Callback = options.Callback }, UDim2.new(), UDim2.fromScale(1, 1), 5)
        local entry = window:_register(self, holder, table.concat(names, " "))
        local control = elementBase(entry, holder)
        local badges, counts = {}, {}
        local function room(name)
            local count = counts[name]
            return measureText(window, name, Fonts.SemiBold, 13) + (count ~= nil and measureText(window, "  " .. tostring(count), Fonts.SemiBold, 11) or 0)
        end
        function control:SetCount(name, value)
            if counts[name] == value then return end
            counts[name] = value
            bar:SetCounts(counts)
            local index = table.find(names, name)
            if index and badges[index] then badges[index].Frame.Position = UDim2.new((index - 0.5) / #names, math.ceil(room(name) / 2) + 7, 0.5, 0) end
        end
        function control:Get() return bar:Get() end
        function control:Set(value, fire, instant) bar:Set(value, fire, instant) end
        function control:SetBadge(name, value)
            local index = table.find(names, name)
            if not index then return end
            value = value ~= nil and tostring(value) or ""
            local badge = badges[index]
            if not badge then
                if value == "" then return end
                badge = { Frame = create("Frame", { AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Role.light, BorderSizePixel = 0, ZIndex = 8 }, holder) }
                corner(badge.Frame, UDim.new(1, 0))
                themedGradient(badge.Frame, { "fillTop", "fillBottom" }, { Rotation = 90 })
                badge.Label = label(badge.Frame, "", {
                    Position = UDim2.new(), Size = UDim2.fromScale(1, 1), FontFace = Fonts.Bold, TextSize = 11, TextColor3 = Role.onAccent, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 9,
                })
                badges[index] = badge
            end
            if value ~= "" and (badge.Label.Text ~= value or not badge.Frame.Visible) then bump(badge.Frame, badge.Frame.Visible and 1.35 or 0.3) end
            badge.Frame.Visible, badge.Label.Text = value ~= "", value
            badge.Frame.Size = UDim2.fromOffset(math.max(18, math.ceil(measureText(window, value, Fonts.Bold, 11)) + 11), 18)
            badge.Frame.Position = UDim2.new((index - 0.5) / #names, math.ceil(room(name) / 2) + 7, 0.5, 0)
        end
        return control
    end

    function Section:List(options)
        options = type(options) == "table" and options or {}
        local window = self.Window
        local M = window.M
        local rowHeight, most = options.RowHeight or 52, options.MaxRows or 4
        local filled = 0
        local card = self:_card(39 + 64)
        local title = sectionLabel(card, options.Title or "", { Position = UDim2.new(0, 16, 0, 2), Size = UDim2.new(1, -150, 0, 36), TextSize = 12 })
        create("Frame", {
            Position = UDim2.new(0, 14, 0, 38), Size = UDim2.new(1, -28, 0, 1), BackgroundColor3 = Role.stroke, BorderSizePixel = 0, ZIndex = 5,
        }, card)
        local entry = window:_register(self, card, tostring(options.Title or "List"))
        local control = elementBase(entry, card)
        if type(options.Button) == "table" then
            local wide = math.ceil(measureText(window, tostring(options.Button.Title or ""), Fonts.Bold, 12)) + 28
            control.Button = buttonCard(window, card, {
                Title = options.Button.Title, Variant = options.Button.Variant or "primary", TextSize = 12, Radius = UDim.new(1, 0), ZIndex = 5,
                Size = UDim2.fromOffset(wide, 26), Position = UDim2.new(1, -11 - wide, 0, 6), Callback = options.Button.Callback,
            })
            if type(options.Button2) == "table" then
                local other = math.ceil(measureText(window, tostring(options.Button2.Title or ""), Fonts.SemiBold, 12)) + 28
                control.Button2 = buttonCard(window, card, {
                    Title = options.Button2.Title, TextSize = 12, Radius = UDim.new(1, 0), ZIndex = 5,
                    Size = UDim2.fromOffset(other, 26), Position = UDim2.new(1, -18 - wide - other, 0, 6), Callback = options.Button2.Callback,
                })
            end
        end
        local rows = rowList(window, window, card, {
            Top = 39, Height = rowHeight, RowHeight = rowHeight, HostWidth = M.Width - M.Pad * 2, Empty = "",
            OnRow = options.OnRow, OnButton = options.OnButton, OnVisible = options.OnVisible,
        })
        rows.Empty.Visible = false
        local emptyTitle = label(card, tostring(options.EmptyTitle or "Nothing here yet"), {
            Position = UDim2.new(0, 16, 0, 50), Size = UDim2.new(1, -32, 0, 18), FontFace = Fonts.SemiBold, TextSize = 14, TextColor3 = Role.textSoft,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6,
        })
        local emptyHint = label(card, tostring(options.EmptyHint or ""), {
            Position = UDim2.new(0, 16, 0, 69), Size = UDim2.new(1, -32, 0, 34), FontFace = Fonts.Medium, TextSize = 12, TextColor3 = Role.muted, TextWrapped = true,
            TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 6,
        })
        control.List, control.Rows = rows, rows.Rows
        local function fit()
            local count = #rows.Rows
            emptyTitle.Visible, emptyHint.Visible, rows.Scroll.Visible, rows.Empty.Visible = count == 0, count == 0, count > 0, false
            local room = math.max(filled, count == 0 and 70 or math.min(count, most) * rowHeight + 12)
            rows.Scroll.ScrollingEnabled = count * rowHeight + 12 > room
            rows:SetHeight(room)
            card.Size = UDim2.new(1, 0, 0, 39 + room)
            title.Text = string.upper(tostring(options.Title or "")) .. (count > 0 and options.Count ~= false and ("  ·  " .. count) or "")
            window:_queueResize()
        end
        function control:SetRows(list)
            rows:Set(list)
            self.Rows = rows.Rows
            fit()
        end
        function control:SetEmpty(newTitle, newHint)
            if newTitle ~= nil then emptyTitle.Text = tostring(newTitle) end
            if newHint ~= nil then emptyHint.Text = tostring(newHint) end
        end
        function control:SetAvatar(key, asset) rows:SetAvatar(key, asset) end
        function control:Count() return #rows.Rows end
        if options.Fill then
            table.insert(window.Fitters, function()
                local measured = card.AbsoluteSize.Y
                if measured <= 0 or not self.Frame.Visible or self.Collapsed or window.ActiveTab ~= self.Tab then return end
                local others = options.Alone and roomAbove(window, self, card) or (self.Tab.Layout.AbsoluteContentSize.Y - measured) / math.max(window.View.Scale.Scale, 0.01)
                local room = math.floor(window:GetContentHeight() - others + 0.02) - 39
                if math.abs(room - filled) < 1 then return end
                filled = room
                fit()
            end)
        end
        fit()
        return control
    end
end

function Window:_layoutTabs(instant)
    local view, M = self.View, self.M
    local count = #self.Tabs
    if count == 0 then return end
    local pad, gap = 4, 2
    local inner = M.Width - M.Pad * 2 - pad * 2 - gap * (count - 1)
    local active = self.ActiveTab
    local even = inner / count
    local wide = even
    if count > 1 and active and active.WideWidth then
        local smallest = M.Compact and 30 or 34
        wide = math.clamp(active.WideWidth, even, math.max(even, inner - smallest * (count - 1)))
    end
    local rest = count > 1 and (inner - wide) / (count - 1) or inner
    local function place(object, goal)
        if instant then
            for property, value in pairs(goal) do object[property] = value end
        else
            tween(object, Theme.tweenSlide, goal)
        end
    end
    local x = pad
    for _, tab in ipairs(self.Tabs) do
        local width = tab == active and wide or rest
        local goal = { Position = UDim2.new(0, x, 0, pad), Size = UDim2.new(0, width, 1, -pad * 2) }
        place(tab.Button, goal)
        if tab.CaptionHolder then
            local room = tab == active and math.max(0, math.min(tab.CaptionWidth + 8, width - 26)) or 0
            place(tab.CaptionHolder, { Size = UDim2.new(0, room, 1, 0) })
        end
        if tab == active then place(view.TabHighlight, goal) end
        x = x + width + gap
    end
end

function Window:Tab(options)
    options = type(options) == "table" and options or { Title = tostring(options or "") }
    local M = self.M
    local index = #self.Tabs + 1
    local tab = setmetatable({
        Window = self, Index = index, Title = tostring(options.Title or ("Tab " .. index)), Sections = {},
        Subtitle = tostring(options.Subtitle or options.Title or ""), SubtitleIsDefault = options.Subtitle == nil,
    }, Tab)
    local button = create("TextButton", {
        Size = UDim2.new(0, 40, 1, -8), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
        Text = "", ClipsDescendants = true, ZIndex = 7,
    }, self.View.Dock)
    tab.Button = button
    tab.Hover = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.light, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 6,
    }, button)
    corner(tab.Hover, UDim.new(0, 11))
    local holder = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 7 }, button)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center,
    }, holder)
    if options.Icon then
        local caption = tostring(M.Compact and options.Short or tab.Title)
        tab.Icon = iconObject(holder, options.Icon, { Size = UDim2.fromOffset(18, 18), Color = Role.muted, LayoutOrder = 1, ZIndex = 8 })
        tab.CaptionHolder = create("Frame", {
            Size = UDim2.new(0, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = 2, ZIndex = 8,
        }, holder)
        tab.Caption = label(tab.CaptionHolder, caption, {
            Position = UDim2.new(0, 8, 0, 0), Size = UDim2.new(0, 160, 1, 0), FontFace = Fonts.SemiBold, TextSize = 14,
            TextColor3 = Role.text, TextTransparency = 1, ZIndex = 8,
        })
        local function measureCaption()
            tab.CaptionWidth = math.ceil(measureText(self, caption, Fonts.SemiBold, 14)) + 2
            tab.WideWidth = tab.CaptionWidth + 18 + 8 + 28
        end
        measureCaption()
        task.delay(0.6, function()
            local before = tab.CaptionWidth
            if self.Destroyed then return end
            measureCaption()
            if tab.CaptionWidth ~= before then self:_layoutTabs(true) end
        end)
    else
        tab.Icon = label(holder, tostring(options.Short or tab.Title), {
            Size = UDim2.new(1, -6, 1, 0), Position = UDim2.new(), FontFace = Fonts.Bold, TextScaled = true,
            TextColor3 = Role.muted, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 8,
        })
        create("UITextSizeConstraint", { MinTextSize = 8, MaxTextSize = 14 }, tab.Icon)
    end
    tab.Page = create("ScrollingFrame", {
        Size = UDim2.new(1, -5, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
        ScrollBarThickness = 3, ScrollBarImageColor3 = Role.strokeStrong, ScrollBarImageTransparency = 0.2,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, ZIndex = 3,
    }, self.View.Content)
    tab.Layout = create("UIListLayout", {
        Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }, tab.Page)
    padding(tab.Page, M.Pad, M.Pad - 5, 4, M.Pad + 4)
    connect(self, tab.Layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
        if self.ActiveTab == tab then self:_queueResize() end
    end)
    for _, property in ipairs({ "CanvasPosition", "AbsoluteCanvasSize", "AbsoluteWindowSize" }) do
        connect(self, tab.Page:GetPropertyChangedSignal(property), function()
            if self.ActiveTab == tab then self:_refreshFades(false) end
        end)
    end
    connect(self, button.Activated, function()
        if self.ActiveTab == tab then return end
        self:SelectTab(tab)
        self:_hideTooltip()
        safeCall(self.Options.OnTabChanged, tab.Index, tab.Title)
    end)
    connect(self, button.MouseEnter, function()
        tab.Hovered = true
        self:_paintTab(tab)
        if self.ActiveTab ~= tab or not tab.Caption then self:_showTooltip(button, tab.Title) end
    end)
    connect(self, button.MouseLeave, function()
        tab.Hovered = false
        self:_paintTab(tab)
        self:_hideTooltip()
    end)
    table.insert(self.Tabs, tab)
    self:SelectTab(index == 1 and tab or self.ActiveTab, true)
    return tab
end

local function roundButton(window, parent, icon, order, size)
    local button = create("TextButton", {
        Size = UDim2.fromOffset(size, size), BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0,
        AutoButtonColor = false, Text = "", LayoutOrder = order or 0, ZIndex = 6,
    }, parent)
    corner(button, UDim.new(1, 0))
    local glyph = iconObject(button, icon, {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15),
        Color = Role.muted, ZIndex = 7,
    })
    connect(window, button.MouseEnter, function()
        if button:GetAttribute("Armed") then return end
        tween(button, Theme.tweenFast, { BackgroundTransparency = 0 })
        setRole(glyph, iconColorProperty(glyph), "text")
        if icon == "x" and Motion.On then tween(glyph, Theme.tweenSpring, { Rotation = 90 }) end
    end)
    connect(window, button.MouseLeave, function()
        if icon == "x" then tween(glyph, Theme.tweenFast, { Rotation = 0 }) end
        if button:GetAttribute("Armed") then return end
        tween(button, Theme.tweenFast, { BackgroundTransparency = 1 })
        setRole(glyph, iconColorProperty(glyph), "muted")
    end)
    return button, glyph
end

local function buildDotMatrix(window)
    local view, M = window.View, window.M
    local height = M.Header + M.Nav + 56
    view.DotHeight = height
    view.DotMatrix, view.DotGroups = dotField(view.Window, {
        Name = "DotMatrix", Size = UDim2.new(1, 0, 0, height), Width = M.Width, Height = height,
        Spacing = M.Compact and 16 or 14, InsetX = 4, InsetY = 8, DotSize = 3, Groups = M.Compact and 4 or 7, Seed = 73, Role = "accent", Rotation = 90,
        Visible = window.Options.DotMatrix ~= false, ZIndex = 2, Radial = { Offset = Vector2.new(0.34, -0.62), Scale = 1.75 },
        Mask = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.4, 0.42), NumberSequenceKeypoint.new(0.75, 0.88),
            NumberSequenceKeypoint.new(1, 1),
        }),
    })
end

function Window:SetDotMatrix(enabled)
    if self.View.DotMatrix then self.View.DotMatrix.Visible = enabled ~= false end
end

local function buildResizeGrip(window)
    local view, M = window.View, window.M
    local hit = M.Compact and 38 or 26
    local step = M.Compact and 6 or 5
    local size = M.Compact and 4 or 3
    local grip = create("TextButton", {
        Name = "ResizeGrip", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), Size = UDim2.fromOffset(hit, hit),
        BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 55,
    }, view.Window)
    view.GripDots = {}
    for across = 0, 2 do
        for up = 0, 2 - across do
            local dot = create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -8 - across * step, 1, -8 - up * step),
                Size = UDim2.fromOffset(size, size), BackgroundColor3 = Role.text, BackgroundTransparency = 0.5,
                BorderSizePixel = 0, ZIndex = 56,
            }, grip)
            corner(dot, UDim.new(1, 0))
            table.insert(view.GripDots, dot)
        end
    end
    view.ResizeGrip = grip
end

local function buildWindow(window)
    local view, options, M = window.View, window.Options, window.M
    local hidden = guiParent()
    local parent = hidden
    local guiName = tostring(options.GuiName or "ZelqynHubWindow")
    local player = Players.LocalPlayer
    local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
    if typeof(options.Parent) == "Instance" then
        parent = options.Parent
    elseif options.Parent == "PlayerGui" and playerGui then
        parent = playerGui
    end
    for _, container in ipairs({ parent, hidden, playerGui }) do
        local old = container and container:FindFirstChild(guiName)
        if old then pcall(function() old:Destroy() end) end
    end
    view.Gui = create("ScreenGui", {
        Name = guiName, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, IgnoreGuiInset = true,
        DisplayOrder = tonumber(options.DisplayOrder) or 50,
    })
    local parented = pcall(function() view.Gui.Parent = parent end)
    if not parented or view.Gui.Parent == nil then
        playerGui = playerGui or (player and player:WaitForChild("PlayerGui", 10))
        if playerGui then view.Gui.Parent = playerGui end
    end
    local startHeight = math.floor((M.MinHeight + M.MaxHeight) / 2)
    window.CurrentHeight = startHeight
    view.Window = create("Frame", {
        Name = "Window", Size = UDim2.new(0, M.Width, 0, startHeight),
        Position = options.Position or UDim2.new(0.5, -M.Width / 2, 0.5, -startHeight / 2),
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Active = true, ClipsDescendants = true, ZIndex = 1,
    }, view.Gui)
    view.Ruler = create("TextLabel", {
        Name = "Ruler", Position = UDim2.fromOffset(-4000, -4000), Size = UDim2.fromOffset(1000, 40), BackgroundTransparency = 1,
        TextTransparency = 1, Text = "", TextSize = 14, FontFace = Fonts.SemiBold,
    }, view.Gui)
    corner(view.Window, UDim.new(0, WindowRadius))
    view.Scale = create("UIScale", { Scale = 0.92 }, view.Window)
    themedGradient(view.Window, { "bgTop", "bg", "bg" }, { Rotation = 90 })
    local depth = shadow(view.Window, { Blur = 64, Y = 24, Spread = -8, Transparency = 0.34, ZIndex = -3 })
    if depth then
        shadow(view.Window, { Blur = 14, Y = 4, Transparency = 0.52, ZIndex = -2 })
        shadow(view.Window, { Role = "fillBottom", Blur = 80, Y = 6, Spread = -26, Transparency = 0.74, ZIndex = -4 })
    else
        view.Shadow = create("ImageLabel", {
            Name = "Shadow", BackgroundTransparency = 1, BorderSizePixel = 0, Image = "rbxassetid://6014261993",
            ImageColor3 = Role.shadow, ImageTransparency = 0.45, ScaleType = Enum.ScaleType.Slice,
            SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0,
        }, view.Gui)
        local function syncShadow()
            local position, size = view.Window.Position, view.Window.Size
            local scale = view.Scale.Scale
            view.Shadow.Position = UDim2.new(position.X.Scale, position.X.Offset - 23, position.Y.Scale, position.Y.Offset - 19)
            view.Shadow.Size = UDim2.new(0, size.X.Offset * scale + 46, 0, size.Y.Offset * scale + 46)
        end
        connect(window, view.Window:GetPropertyChangedSignal("Position"), syncShadow)
        connect(window, view.Window:GetPropertyChangedSignal("Size"), syncShadow)
        connect(window, view.Scale:GetPropertyChangedSignal("Scale"), syncShadow)
        syncShadow()
    end

    view.Background = create("ImageLabel", {
        Name = "Background", Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
        Image = "", ImageTransparency = 1, ScaleType = Enum.ScaleType.Crop, ZIndex = 1,
    }, view.Window)
    corner(view.Background, UDim.new(0, WindowRadius))
    view.Scrim = create("Frame", {
        Name = "Scrim", Size = UDim2.new(1, 0, 0, M.Header + 34), BackgroundColor3 = Role.bg, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2,
    }, view.Window)
    corner(view.Scrim, UDim.new(0, WindowRadius))
    create("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.12), NumberSequenceKeypoint.new(0.6, 0.3), NumberSequenceKeypoint.new(1, 1),
        }),
    }, view.Scrim)
    view.Lights = {}
    for index, spec in ipairs({
        { Role = "accent", Strength = 0.26, Offset = Vector2.new(-0.42, -0.62), Scale = 1.25 },
        { Role = "fillBottom", Strength = 0.2, Offset = Vector2.new(0.5, -0.55), Scale = 1.1 },
    }) do
        local frame, gradient, radial = light(view.Window, {
            Name = "Light" .. index, Role = spec.Role, Corner = WindowRadius, Strength = spec.Strength,
            Offset = spec.Offset, Scale = spec.Scale, ZIndex = 1,
        })
        create("UISizeConstraint", { MaxSize = Vector2.new(math.huge, 330) }, frame)
        if radial then table.insert(view.Lights, { Gradient = gradient, Base = spec.Offset, Phase = index * 2.1 }) end
    end
    if not pcall(buildDotMatrix, window) and view.DotMatrix then
        pcall(function() view.DotMatrix:Destroy() end)
        view.DotMatrix, view.DotGroups = nil, nil
    end
    local border = stroke(view.Window, "strokeStrong")
    create("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.3), NumberSequenceKeypoint.new(1, 0.5),
        }),
    }, border)
    shadow(view.Window, { Role = "light", Blur = 1, Y = 1, Transparency = 0.86, Inset = true, ZIndex = -1 })

    view.Header = create("Frame", {
        Size = UDim2.new(1, 0, 0, M.Header), BackgroundTransparency = 1, BorderSizePixel = 0, Active = true, ZIndex = 4,
    }, view.Window)
    local left = M.Pad + 2
    if type(options.Logo) == "string" and options.Logo ~= "" then
        local mark = create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, left, 0.5, 0), Size = UDim2.fromOffset(M.Avatar - 2, M.Avatar - 2),
            BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5,
        }, view.Header)
        corner(mark, UDim.new(0, 12))
        themedGradient(mark, { "fillTop", "fillBottom" }, { Rotation = 90 })
        shadow(mark, { Role = "fillBottom", Blur = 16, Y = 4, Spread = -2, Transparency = 0.55 })
        iconObject(mark, options.Logo, {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(20, 20),
            Color = Role.onAccent, Tint = options.LogoTint ~= false, ZIndex = 6,
        })
        left = left + M.Avatar + 8
    end
    view.UserChip = create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, left, 0.5, 0), Size = UDim2.fromOffset(M.Avatar, M.Avatar),
        BackgroundColor3 = Role.raised, BorderSizePixel = 0, ZIndex = 5,
    }, view.Header)
    corner(view.UserChip, UDim.new(1, 0))
    local ring = create("UIStroke", { Color = Color3.new(1, 1, 1), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, view.UserChip)
    themedGradient(ring, { "fillTop", "fillBottom" }, { Rotation = 60 })
    shadow(view.UserChip, { Role = "fillBottom", Blur = 18, Y = 3, Transparency = 0.55 })
    view.AvatarLetter = label(view.UserChip, "Z", {
        Size = UDim2.fromScale(1, 1), Position = UDim2.new(), FontFace = Fonts.Bold, TextSize = math.floor(M.Avatar * 0.42),
        TextColor3 = Role.accentText, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 5,
    })
    view.Avatar = create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, -4, 1, -4), BackgroundTransparency = 1,
        BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Crop, ZIndex = 6,
    }, view.UserChip)
    corner(view.Avatar, UDim.new(1, 0))
    local presence = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -5, 1, -5), Size = UDim2.fromOffset(11, 11),
        BackgroundTransparency = 1, ZIndex = 8,
    }, view.UserChip)
    view.StatusPing = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Role.success, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 8,
    }, presence)
    corner(view.StatusPing, UDim.new(1, 0))
    view.StatusDot = create("Frame", {
        Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.success, BorderSizePixel = 0, ZIndex = 9,
    }, presence)
    corner(view.StatusDot, UDim.new(1, 0))
    stroke(view.StatusDot, "bgTop", 2.5)

    view.TitleLeft = left + M.Avatar + 12
    view.ControlsWidth = M.HeaderButton * 3 + 8 + M.Pad
    view.TitleBlock = create("Frame", {
        Position = UDim2.new(0, view.TitleLeft, 0, 0), Size = UDim2.new(1, -(view.TitleLeft + view.ControlsWidth + 10), 1, 0),
        BackgroundTransparency = 1, ZIndex = 5,
    }, view.Header)
    view.Title = label(view.TitleBlock, "", {
        Position = UDim2.new(0, 0, 0, M.Header / 2 - 21), Size = UDim2.new(1, 0, 0, 23), FontFace = Fonts.Bold,
        TextSize = M.Title, RichText = true, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 5,
    })
    local caption = create("Frame", {
        Position = UDim2.new(0, 0, 0, M.Header / 2 + 3), Size = UDim2.new(1, 0, 0, 17), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 5,
    }, view.TitleBlock)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center,
    }, caption)
    view.UserName = label(caption, "", {
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Medium,
        TextSize = 13, TextColor3 = Role.textSoft, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1, ZIndex = 5,
    })
    create("UISizeConstraint", { MaxSize = Vector2.new(M.Compact and 78 or 108, 20) }, view.UserName)
    view.Mode = label(caption, "", {
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Medium,
        TextSize = 13, TextColor3 = Role.muted, RichText = true, LayoutOrder = 2, ZIndex = 5,
    })

    local controls = create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -M.Pad, 0.5, 0), Size = UDim2.fromOffset(M.HeaderButton * 3 + 8, M.HeaderButton + 6),
        BackgroundColor3 = Role.field, BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 5,
    }, view.Header)
    corner(controls, UDim.new(1, 0))
    stroke(controls, "stroke")
    padding(controls, 3, 3, 0, 0)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center, HorizontalAlignment = Enum.HorizontalAlignment.Center,
    }, controls)
    view.Controls = controls
    view.HideButton = roundButton(window, controls, "minimize-2", 1, M.HeaderButton)
    view.MinimizeButton, view.MinimizeIcon = roundButton(window, controls, "minus", 2, M.HeaderButton)
    view.CloseButton, view.CloseIcon = roundButton(window, controls, "x", 3, M.HeaderButton)

    view.Nav = create("Frame", {
        Position = UDim2.new(0, 0, 0, M.Header), Size = UDim2.new(1, 0, 0, M.Nav), BackgroundTransparency = 1,
        BorderSizePixel = 0, ZIndex = 4,
    }, view.Window)
    view.Dock = create("Frame", {
        Position = UDim2.new(0, M.Pad, 0, 0), Size = UDim2.new(1, -M.Pad * 2, 0, M.Nav - 12), BackgroundColor3 = Role.field,
        BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 4,
    }, view.Nav)
    corner(view.Dock, UDim.new(0, 15))
    stroke(view.Dock, "stroke")
    view.TabRow = view.Dock
    view.TabHighlight = create("Frame", {
        Position = UDim2.new(0, 4, 0, 4), Size = UDim2.new(0, 40, 1, -8), BackgroundColor3 = Role.light, BackgroundTransparency = 0.66,
        BorderSizePixel = 0, ZIndex = 5,
    }, view.Dock)
    corner(view.TabHighlight, UDim.new(0, 11))
    themedGradient(view.TabHighlight, { "fillTop", "fillBottom" }, { Rotation = 90 })
    stroke(view.TabHighlight, "accent", 1, 0.55)
    shadow(view.TabHighlight, { Role = "fillBottom", Blur = 16, Y = 3, Spread = -2, Transparency = 0.6 })

    view.Content = create("Frame", {
        Position = UDim2.new(0, 0, 0, M.Header + M.Nav), Size = UDim2.new(1, 0, 1, -(M.Header + M.Nav)),
        BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3,
    }, view.Window)
    view.PageCover = create("Frame", {
        Name = "PageCover", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Role.bg, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 20,
    }, view.Content)
    view.FadeTop = create("Frame", {
        Name = "FadeTop", Size = UDim2.new(1, -8, 0, 20), BackgroundColor3 = Role.bg, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 21,
    }, view.Content)
    create("UIGradient", { Rotation = 90, Transparency = NumberSequence.new(0.1, 1) }, view.FadeTop)
    view.FadeBottom = create("Frame", {
        Name = "FadeBottom", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 58),
        BackgroundColor3 = Role.bg, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 21,
    }, view.Window)
    corner(view.FadeBottom, UDim.new(0, WindowRadius))
    create("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.55), NumberSequenceKeypoint.new(1, 0.02),
        }),
    }, view.FadeBottom)

    view.Tooltip = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.new(0, 0, 0, 26), AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Role.raised, BorderSizePixel = 0, Visible = false, ZIndex = 200,
    }, view.Gui)
    view.TooltipScale = create("UIScale", { Scale = 1 }, view.Tooltip)
    corner(view.Tooltip, UDim.new(0, 8))
    stroke(view.Tooltip, "strokeStrong")
    shadow(view.Tooltip, { Blur = 14, Y = 5, Transparency = 0.5 })
    padding(view.Tooltip, 10, 10, 0, 0)
    view.TooltipText = label(view.Tooltip, "", {
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.SemiBold,
        TextSize = 13, TextColor3 = Role.text, ZIndex = 61,
    })

    if window.CanScale then buildResizeGrip(window) end

    view.Reopen = create("TextButton", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0, math.max(26, math.floor(topInset() / 2))), Size = UDim2.new(0, 0, 0, 40),
        AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = Role.surface, BorderSizePixel = 0, AutoButtonColor = false,
        Text = "", Visible = false, ZIndex = 20,
    }, view.Gui)
    corner(view.Reopen, UDim.new(1, 0))
    edge(view.Reopen, "strokeStrong", "stroke")
    shadow(view.Reopen, { Blur = 24, Y = 8, Transparency = 0.45, ZIndex = -2 })
    shadow(view.Reopen, { Role = "fillBottom", Blur = 22, Y = 2, Spread = -4, Transparency = 0.6, ZIndex = -3 })
    padding(view.Reopen, 7, 17, 0, 0)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 9), SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }, view.Reopen)
    local badge = create("Frame", {
        Size = UDim2.fromOffset(26, 26), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 21,
    }, view.Reopen)
    corner(badge, UDim.new(1, 0))
    themedGradient(badge, { "fillTop", "fillBottom" }, { Rotation = 90 })
    iconObject(badge, options.ReopenIcon or "layout-grid", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 14), Color = Role.onAccent, ZIndex = 22,
    })
    label(view.Reopen, tostring(options.ReopenText or options.Title or Library.Name), {
        Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Bold,
        TextSize = 14, LayoutOrder = 2, ZIndex = 21,
    })

    local player = Players.LocalPlayer
    window:SetUser({
        Name = player and player.DisplayName or "",
        Avatar = player and ("rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150") or "",
        Visible = options.ShowUser ~= false,
    })
    window:_refreshTitle()
    window:_refreshCaption()
    window:_onTheme(function()
        window:_refreshTitle()
        window:_refreshCaption()
    end)
end

local function wireWindow(window)
    local view, options = window.View, window.Options
    connect(window, view.MinimizeButton.Activated, function() window:SetMinimized(not window.Minimized) end)
    connect(window, view.HideButton.Activated, function() window:SetVisible(false) end)
    local toggleName = typeof(options.ToggleKey) == "EnumItem" and options.ToggleKey.Name or nil
    for _, hint in ipairs({ { view.HideButton, toggleName and ("Hide · " .. toggleName) or "Hide" }, { view.MinimizeButton, "Minimize" } }) do
        connect(window, hint[1].MouseEnter, function() window:_showTooltip(hint[1], hint[2]) end)
        connect(window, hint[1].MouseLeave, function() window:_hideTooltip() end)
    end
    local closeArmed, armToken = false, 0
    local function disarm()
        closeArmed = false
        view.CloseButton:SetAttribute("Armed", false)
        setRole(view.CloseIcon, iconColorProperty(view.CloseIcon), "muted")
        setRole(view.CloseButton, "BackgroundColor3", "raised")
        tween(view.CloseButton, Theme.tweenFast, { BackgroundTransparency = 1 })
    end
    connect(window, view.CloseButton.Activated, function()
        if not closeArmed then
            closeArmed = true
            armToken = armToken + 1
            local token = armToken
            view.CloseButton:SetAttribute("Armed", true)
            setRole(view.CloseIcon, iconColorProperty(view.CloseIcon), "danger")
            setRole(view.CloseButton, "BackgroundColor3", "danger", true)
            tween(view.CloseButton, Theme.tweenFast, { BackgroundTransparency = 0.8 })
            window:_showTooltip(view.CloseButton, "Click again to close")
            task.delay(2.5, function()
                if not window.Destroyed and closeArmed and armToken == token then
                    disarm()
                    window:_hideTooltip()
                end
            end)
            return
        end
        disarm()
        window:_hideTooltip()
        if options.OnClose then safeCall(options.OnClose) else window:Destroy() end
    end)
    connect(window, view.CloseButton.MouseLeave, function()
        if not closeArmed then window:_hideTooltip() end
    end)
    connect(window, view.Reopen.Activated, function() window:SetVisible(true) end)
    connect(window, view.Reopen.MouseEnter, function() setRole(view.Reopen, "BackgroundColor3", "surfaceHover") end)
    connect(window, view.Reopen.MouseLeave, function() setRole(view.Reopen, "BackgroundColor3", "surface") end)
    local dragging, dragStart, startPosition = false, nil, nil
    connect(window, view.Header.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        if window.Moving then return end
        dragging, dragStart, startPosition = true, input.Position, view.Window.Position
    end)
    connect(window, UserInputService.InputChanged, function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = input.Position - dragStart
        view.Window.Position = window:Clamp(UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y))
    end)
    connect(window, UserInputService.InputEnded, function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        dragging = false
        safeCall(options.OnPositionChanged, view.Window.Position)
    end)
    if view.ResizeGrip then
        local resizing, resizeStart, scaleStart, sizeStart = false, nil, nil, nil
        local function gripGlow(active)
            for _, dot in ipairs(view.GripDots) do tween(dot, Theme.tweenFast, { BackgroundTransparency = active and 0.08 or 0.5 }) end
        end
        connect(window, view.ResizeGrip.MouseEnter, function() gripGlow(true) end)
        connect(window, view.ResizeGrip.MouseLeave, function()
            if not resizing then gripGlow(false) end
        end)
        connect(window, view.ResizeGrip.InputBegan, function(input)
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            resizing, resizeStart, scaleStart, sizeStart = true, input.Position, view.Scale.Scale, view.Window.AbsoluteSize
            gripGlow(true)
        end)
        connect(window, UserInputService.InputChanged, function(input)
            if not resizing then return end
            if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then return end
            local delta = input.Position - resizeStart
            local ratio = ((sizeStart.X + delta.X) / math.max(sizeStart.X, 1) + (sizeStart.Y + delta.Y) / math.max(sizeStart.Y, 1)) / 2
            window:SetUserScale(scaleStart * ratio, true)
        end)
        connect(window, UserInputService.InputEnded, function(input)
            if not resizing then return end
            if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
            resizing = false
            gripGlow(false)
            safeCall(options.OnScaleChanged, window.UserScale)
        end)
    end
    local toggleKey = options.ToggleKey
    if typeof(toggleKey) == "EnumItem" then
        connect(window, UserInputService.InputBegan, function(input, processed)
            if processed or UserInputService:GetFocusedTextBox() then return end
            if input.KeyCode == toggleKey then window:Toggle() end
        end)
    end
    if Workspace.CurrentCamera then
        connect(window, Workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), function()
            if view.Window.Parent then
                window:UpdateScale(true)
                window:Resize(true)
            end
        end)
    end
    local dotElapsed = 0
    connect(window, RunService.Heartbeat, function(delta)
        if not view.Gui.Enabled or not view.Window.Visible then return end
        dotElapsed = dotElapsed + delta
        if dotElapsed < 1 / 30 then return end
        dotElapsed = 0
        local now = os.clock()
        local beat = (now % 2.4) / 2.4
        local spread = math.min(1, beat / 0.55)
        view.StatusPing.Size = UDim2.fromScale(1 + spread * 1.1, 1 + spread * 1.1)
        view.StatusPing.BackgroundTransparency = 0.45 + 0.55 * spread
        for _, spot in ipairs(view.Lights) do
            spot.Gradient.Offset = spot.Base + Vector2.new(math.sin(now * 0.32 + spot.Phase) * 0.1, math.cos(now * 0.27 + spot.Phase) * 0.06)
        end
        if view.DotMatrix and view.DotMatrix.Visible then animateDots(view.DotGroups, now) end
        for _, tick in ipairs(window.Tickers) do safeCall(tick, now) end
    end)
end

function Library.SetTheme(name, instant)
    local source = Themes[name]
    if not source then return false end
    Library.ThemeName = name
    loadThemeValues(source)
    sweepBindings()
    for object, map in pairs(Bindings) do
        for property, role in pairs(map) do
            local value = Theme[role]
            if value ~= nil then
                if instant then
                    pcall(function() object[property] = value end)
                else
                    pcall(tween, object, Theme.tweenMed, { [property] = value })
                end
            end
        end
    end
    for gradient, roles in pairs(GradientBindings) do
        pcall(function() gradient.Color = gradientSequence(roles) end)
    end
    local window = Library.Active
    if window and not window.Destroyed then
        for _, hook in ipairs(window.ThemeHooks) do safeCall(hook) end
    end
    return true
end

function Library.CreateWindow(options)
    if Library.Active then Library.Active:Destroy() end
    options = type(options) == "table" and options or {}
    if type(options.Theme) == "string" and Themes[options.Theme] then Library.SetTheme(options.Theme, true) end
    local screen = viewportSize()
    local compact = options.Compact == true or (options.Compact ~= false and (Library.IsTouch or math.min(screen.X, screen.Y) < 560))
    local window = setmetatable({
        Options = options, Connections = {}, Tabs = {}, Dropdowns = {}, Searchable = {}, Cards = {}, ThemeHooks = {},
        Notifications = {}, NotificationKeys = {}, NotificationOrder = 0, Tickers = {}, Fitters = {}, CardTransparency = Theme.cardTransparency,
        View = {}, Minimized = false, Visible = true, Destroyed = false, SearchQuery = "", StatusText = "Online",
        M = compact and Library.Profiles.Touch or Library.Profiles.Desktop, CanScale = not compact,
    }, Window)
    Library.Active = window
    local fontReady = false
    task.spawn(function()
        prepareFont()
        fontReady = true
    end)
    loadIconSheet()
    local fontLimit = os.clock() + 2.5
    while not fontReady and os.clock() < fontLimit do task.wait(0.03) end
    buildWindow(window)
    wireWindow(window)
    if window.CanScale and tonumber(options.Scale) then
        local low, high = window:_scaleLimits()
        window.UserScale = math.clamp(tonumber(options.Scale), low, high)
    end
    local target = window:UpdateScale(true)
    window.View.Scale.Scale = target * 0.94
    window.View.Window.Position = window:Clamp(window.View.Window.Position)
    tween(window.View.Scale, Theme.tweenSpring, { Scale = target })
    window.Gui = window.View.Gui
    window.Frame = window.View.Window
    return window
end

function Window:Ready(options)
    options = type(options) == "table" and options or {}
    if options.ActiveTab then self:SelectTab(options.ActiveTab, true) end
    if options.Minimized then self:SetMinimized(true, true) elseif self.ActiveTab then self:_enter(self.ActiveTab, 1) end
    task.defer(function()
        if self.Destroyed then return end
        self:UpdateScale(false)
        self:Resize(true)
        self.View.Window.Position = self:Clamp(self.View.Window.Position)
    end)
    return self
end

function Library.destroy()
    if Library.Active then Library.Active:Destroy() end
end

lucideSheetData = function()
    return [[
iVBORw0KGgoAAAANSUhEUgAAA0AAAAI8CAMAAADvKjt+AAAAwFBMVEX/////////////////////////////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////+Kz6mvAAAA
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
]]
end

return Library
