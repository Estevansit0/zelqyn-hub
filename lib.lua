--XD123123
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
local LucideIndex = {["search"]=0,["minus"]=1,["plus"]=2,["x"]=3,["check"]=4,["chevron-down"]=5,["chevron-up"]=6,["chevron-left"]=7,["chevron-right"]=8,["info"]=9,["circle-check"]=10,["circle-x"]=11,["triangle-alert"]=12,["circle-alert"]=13,["circle-help"]=14,["ban"]=15,["loader-circle"]=16,["rotate-ccw"]=17,["refresh-cw"]=18,["copy"]=19,["clipboard"]=20,["external-link"]=21,["link"]=22,["user"]=23,["users"]=24,["circle-user"]=25,["keyboard"]=26,["command"]=27,["settings"]=28,["sliders-horizontal"]=29,["log-out"]=30,["power"]=31,["eye"]=32,["eye-off"]=33,["lock"]=34,["lock-open"]=35,["key-round"]=36,["bell"]=37,["bell-off"]=38,["volume-2"]=39,["volume-x"]=40,["music"]=41,["image"]=42,["film"]=43,["palette"]=44,["paintbrush"]=45,["sparkles"]=46,["star"]=47,["heart"]=48,["crown"]=49,["trophy"]=50,["medal"]=51,["award"]=52,["gift"]=53,["coins"]=54,["wallet"]=55,["banknote"]=56,["gem"]=57,["shopping-cart"]=58,["shopping-bag"]=59,["store"]=60,["tag"]=61,["ticket"]=62,["package"]=63,["flag"]=64,["target"]=65,["crosshair"]=66,["sword"]=67,["swords"]=68,["shield"]=69,["shield-check"]=70,["zap"]=71,["flame"]=72,["rocket"]=73,["timer"]=74,["clock"]=75,["hourglass"]=76,["calendar"]=77,["activity"]=78,["chart-line"]=79,["chart-column"]=80,["gauge"]=81,["cpu"]=82,["server"]=83,["wifi"]=84,["globe"]=85,["house"]=86,["layout-grid"]=87,["layout-dashboard"]=88,["list"]=89,["scroll-text"]=90,["file-text"]=91,["terminal"]=92,["code"]=93,["bot"]=94,["brain"]=95,["message-circle"]=96,["message-square"]=97,["megaphone"]=98,["send"]=99,["mail"]=100,["map"]=101,["map-pin"]=102,["compass"]=103,["mouse-pointer-click"]=104,["hand"]=105,["fish"]=106,["egg"]=107,["leaf"]=108,["sprout"]=109,["tree-pine"]=110,["snowflake"]=111,["recycle"]=112,["repeat"]=113,["shuffle"]=114,["play"]=115,["pause"]=116,["square"]=117,["skip-forward"]=118,["download"]=119,["upload"]=120,["trash-2"]=121,["pencil"]=122,["save"]=123,["filter"]=124,["wand-sparkles"]=125,["moon"]=126,["sun"]=127,["ghost"]=128,["skull"]=129,["dices"]=130,["puzzle"]=131,["briefcase"]=132,["hammer"]=133,["wrench"]=134,["pickaxe"]=135,["axe"]=136,["anchor"]=137,["ship"]=138,["plane"]=139,["car"]=140,["footprints"]=141,["mountain"]=142,["gamepad-2"]=143,["menu"]=144,["ellipsis"]=145,["maximize-2"]=146,["minimize-2"]=147,["pin"]=148,["bookmark"]=149,["history"]=150,["magnet"]=151,["bug"]=152,["party-popper"]=153,["candy"]=154,["cake"]=155,["pizza"]=156,["flask-conical"]=157,["lightbulb"]=158,["folder"]=159,["monitor"]=160,["radio-tower"]=161,["battery-full"]=162,["move"]=163,["grip-vertical"]=164,["circle-dot"]=165,["radar"]=166,["scan"]=167}
local LucideSheetVersion = "d3f2d0e183"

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
    Version = "56",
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
    ["circle-alert"] = "!", ["rotate-ccw"] = "↺", ["refresh-cw"] = "↻", ["layout-grid"] = "▦", ["minimize-2"] = "↙",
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
            if not self.Destroyed then self.View.Window.Position = self:Clamp(self.View.Window.Position) end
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
        if not self.Destroyed then self.View.Window.Position = self:Clamp(self.View.Window.Position) end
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
    self.Minimized = value == true
    local view = self.View
    view.Nav.Visible = not self.Minimized
    view.Content.Visible = not self.Minimized
    if view.ResizeGrip then view.ResizeGrip.Visible = not self.Minimized end
    if view.FadeBottom then view.FadeBottom.Visible = not self.Minimized end
    if view.DotMatrix then
        local dots = UDim2.new(1, 0, 0, self.Minimized and self.M.Header or view.DotHeight)
        if instant then view.DotMatrix.Size = dots else tween(view.DotMatrix, Theme.tweenMed, { Size = dots }) end
    end
    setIcon(view.MinimizeIcon, self.Minimized and "plus" or "minus")
    self:_hideTooltip()
    self:Resize(instant)
    if not instant then safeCall(self.Options.OnMinimizedChanged, self.Minimized) end
end

function Window:SetVisible(visible)
    local shown = self.Visible
    self.Visible = visible ~= false
    self.View.Window.Visible = self.Visible
    if self.View.Shadow then self.View.Shadow.Visible = self.Visible end
    self.View.Reopen.Visible = not self.Visible
    if self.TradePanel then self.TradePanel.Gui.Enabled = self.Visible end
    if self.ListPanel then self.ListPanel.Frame.Visible = self.Visible end
    self:_hideTooltip()
    if self.Visible and shown == false and self.ScaleValue then
        self.View.Scale.Scale = self.ScaleValue * 0.95
        tween(self.View.Scale, Theme.tweenSpring, { Scale = self.ScaleValue })
    end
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
    tab.Page.Position = UDim2.fromOffset(previous and previous.Index > tab.Index and -16 or 16, 0)
    tween(tab.Page, Theme.tweenSlide, { Position = UDim2.new() })
    if self.View.PageCover and not self.Glass then
        self.View.PageCover.BackgroundTransparency = 0.3
        tween(self.View.PageCover, Theme.tweenMed, { BackgroundTransparency = 1 })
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
    section.Frame, section.Content, section.Chevron, section.Header, section.TitleLabel = frame, content, chevron, header, titleLabel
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
    self.Frame.Visible = visible ~= false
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
    "😀", "😂", "🤣", "😍", "😎", "😭", "😡", "🤔", "😴", "🥶", "🤑", "💀",
    "👍", "👎", "🙏", "👏", "🔥", "💯", "🎉", "❤️", "👀", "✅", "❌", "⚡",
}
Library.ChatEmojis = ChatEmojis

local function chatDay(seconds)
    local day = os.date("%Y-%m-%d", seconds)
    if day == os.date("%Y-%m-%d") then return day, "Today" end
    if day == os.date("%Y-%m-%d", os.time() - 86400) then return day, "Yesterday" end
    return day, os.date("%B %d", seconds)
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
    local avatarsOn = props.Avatars ~= false
    local menu = type(props.Menu) == "table" and props.Menu or {}
    local avatarAssets, avatarLabels = {}, {}
    local function forgetImages(key)
        local alive = {}
        for _, image in ipairs(avatarLabels[key] or {}) do
            if image.Parent then table.insert(alive, image) end
        end
        avatarLabels[key] = #alive > 0 and alive or nil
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
    create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, scroll)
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
        BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "😀", TextSize = 16,
        FontFace = Fonts.Regular, ZIndex = 8,
    }, field)
    corner(emojiButton, UDim.new(0, 8))
    local sendButton = create("TextButton", {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(M.Field, M.Field),
        BackgroundColor3 = Role.light, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 6,
    }, composer)
    corner(sendButton, UDim.new(0, 10))
    themedGradient(sendButton, { "fillTop", "fillBottom" }, { Rotation = 90 })
    shadow(sendButton, { Role = "fillBottom", Blur = 14, Y = 4, Spread = -3, Transparency = 0.62 })
    iconObject(sendButton, "send", {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(17, 17), Color = Role.onAccent, ZIndex = 7,
    })
    local pickerColumns, picker = 6, nil
    local function openPicker()
        if not picker then
            picker = create("Frame", {
                AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 8),
                Size = UDim2.fromOffset(pickerColumns * 34 + 12, math.ceil(#ChatEmojis / pickerColumns) * 34 + 12),
                BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, Active = true, Visible = false, ZIndex = 30,
            }, host)
            corner(picker, UDim.new(0, 14))
            edge(picker, "strokeStrong", "stroke")
            shadow(picker, { Blur = 26, Y = 10, Spread = -4, Transparency = 0.45 })
            padding(picker, 7, 7, 7, 7)
            create("UIGridLayout", { CellSize = UDim2.fromOffset(32, 32), CellPadding = UDim2.fromOffset(2, 2), SortOrder = Enum.SortOrder.LayoutOrder }, picker)
            for index, emoji in ipairs(ChatEmojis) do
                local pick = create("TextButton", {
                    BackgroundColor3 = Role.raised, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false,
                    Text = emoji, TextSize = 18, FontFace = Fonts.Regular, LayoutOrder = index, ZIndex = 31,
                }, picker)
                corner(pick, UDim.new(0, 9))
                pick.MouseEnter:Connect(function() tween(pick, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
                pick.MouseLeave:Connect(function() tween(pick, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
                pick.Activated:Connect(function()
                    if #box.Text + #emoji <= limit then box.Text = box.Text .. emoji end
                end)
            end
        end
        picker.Visible = not picker.Visible
    end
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
    local order, stick, lastDay = 0, true, nil
    local function maxScroll()
        return math.max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y)
    end
    local function toBottom()
        if scroll.Parent then scroll.CanvasPosition = Vector2.new(0, maxScroll()) end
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
                BackgroundColor3 = Role.light, BorderSizePixel = 0, Active = true, ZIndex = 22,
            }, host)
            corner(latest, UDim.new(1, 0))
            themedGradient(latest, { "fillTop", "fillBottom" }, { Rotation = 90 })
            shadow(latest, { Blur = 16, Y = 5, Spread = -3, Transparency = 0.5 })
            latestText = create("TextButton", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, FontFace = Fonts.Bold, TextSize = 12, TextColor3 = Role.onAccent,
                Text = "", ZIndex = 23,
            }, latest)
            link(latestText.Activated, function() control:ScrollToBottom() end)
        end
        latest.Visible = shown
        if not shown then return end
        local text = control.Missed > 0 and (control.Missed == 1 and "1 new message" or control.Missed .. " new messages") or "Go to the latest"
        if latestText.Text ~= text then
            latestText.Text = text
            latest.Size = UDim2.fromOffset(math.ceil(measureText(window, text, Fonts.Bold, 12)) + 28, 27)
        end
    end

    local tools, toolButtons, toolsFor, toolsOver, toolsArmed, hovered = nil, {}, nil, false, nil, nil
    local function hideTools()
        toolsFor, toolsArmed = nil, nil
        if tools then tools.Visible = false end
    end
    local function paintTools()
        for _, item in ipairs(menu) do
            local button, armed = toolButtons[item.Id], toolsArmed == item.Id
            local allowed = true
            if props.Can and toolsFor then allowed = safeCall(props.Can, toolsFor.Message, item.Id) ~= false end
            button.Frame.Visible = allowed
            button.Frame.Text = armed and tostring(item.Confirm) or item.Title and tostring(item.Title) or ""
            local wide = armed or item.Title ~= nil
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
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(14, 14), Color = Role[item.Danger and "danger" or "textSoft"], ZIndex = 27,
            }) or nil
            toolButtons[item.Id] = { Frame = button, Icon = symbol }
            link(button.Activated, function() useTool(item) end)
            link(button.MouseEnter, function()
                if toolsArmed ~= item.Id then tween(button, Theme.tweenFast, { BackgroundTransparency = 0 }) end
            end)
            link(button.MouseLeave, function()
                if toolsArmed ~= item.Id then tween(button, Theme.tweenFast, { BackgroundTransparency = 1 }) end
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
        toolsFor, toolsArmed = handle, nil
        paintTools()
        local any = false
        for _, button in pairs(toolButtons) do any = any or button.Frame.Visible end
        if not any then
            hideTools()
            return
        end
        local y = (handle.Frame.AbsolutePosition.Y - host.AbsolutePosition.Y) / effectiveScale() + (handle.First and 6 or -16)
        tools.Position = UDim2.new(1, -16, 0, math.clamp(y, listTop + 3, math.max(listTop + 3, listTop + height - replyRoom - 34)))
        tools.Visible = true
    end

    local replyBar, replyText
    local function layout()
        inputTop = listTop + height + 2
        scroll.Size = UDim2.new(1, -8, 0, math.max(40, height - replyRoom))
        composer.Position = UDim2.new(0, 10, 0, inputTop)
        lock.Size = UDim2.new(1, -20, 0, peopleHeight + height - 4 + M.Field)
        if picker then picker.Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 8) end
        if latest then latest.Position = UDim2.new(0.5, 0, 0, inputTop - replyRoom - 8) end
        if replyBar then replyBar.Position = UDim2.new(0, 10, 0, inputTop - replyRoom) end
        if control.Suggest then control.Suggest.Frame.Position = UDim2.new(0, 10, 0, inputTop - replyRoom - 6) end
    end
    function control:SetReply(message)
        self.Reply = type(message) == "table" and message or nil
        if self.Reply and not replyBar then
            replyBar = create("Frame", { Size = UDim2.new(1, -20, 0, 30), BackgroundColor3 = Role.surfaceHover, BorderSizePixel = 0, ZIndex = 21 }, host)
            corner(replyBar, UDim.new(0, 9))
            create("Frame", { Position = UDim2.fromOffset(9, 7), Size = UDim2.new(0, 2, 1, -14), BackgroundColor3 = Role.accent, BorderSizePixel = 0, ZIndex = 22 }, replyBar)
            replyText = label(replyBar, "", {
                Position = UDim2.fromOffset(18, 0), Size = UDim2.new(1, -52, 1, 0), TextSize = 12, TextColor3 = Role.textSoft, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 22,
            })
            local stop = create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -3, 0.5, 0), Size = UDim2.fromOffset(28, 26), BackgroundTransparency = 1, BorderSizePixel = 0,
                AutoButtonColor = false, Text = "", ZIndex = 22,
            }, replyBar)
            iconObject(stop, "x", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), Color = Role.muted, ZIndex = 23,
            })
            link(stop.Activated, function() control:SetReply(nil) end)
        end
        replyRoom = self.Reply and 35 or 0
        if replyBar then
            replyBar.Visible = self.Reply ~= nil
            if self.Reply then replyText.Text = tostring(self.Reply.Name or "User") .. ":  " .. string.gsub(tostring(self.Reply.Text or ""), "%s+", " ") end
        end
        layout()
    end

    link(scroll:GetPropertyChangedSignal("CanvasPosition"), function()
        stick = scroll.CanvasPosition.Y >= maxScroll() - 24 * effectiveScale()
        if toolsFor then hideTools() end
        paintLatest()
    end)
    link(scroll:GetPropertyChangedSignal("AbsoluteCanvasSize"), function()
        if stick then toBottom() end
    end)
    link(scroll:GetPropertyChangedSignal("AbsoluteWindowSize"), function()
        if stick then toBottom() end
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
        local available = scroll.AbsoluteWindowSize.X / effectiveScale() - 30 - (avatarsOn and 40 or 0)
        local maxWidth = math.max(110, math.min(props.MediaWidth or 220, available))
        width, height = tonumber(width) or maxWidth, tonumber(height) or math.floor(maxWidth * 0.6)
        local fit = math.min(maxWidth / math.max(width, 1), 160 / math.max(height, 1), 1.5)
        return UDim2.fromOffset(math.max(24, math.floor(width * fit)), math.max(24, math.floor(height * fit)))
    end

    local function keep(handle)
        table.insert(control.Rows, handle)
        while #control.Rows > control.Max do
            local oldest = table.remove(control.Rows, 1)
            if oldest.Id and control.ById[oldest.Id] == oldest then control.ById[oldest.Id] = nil end
            if toolsFor == oldest then hideTools() end
            if oldest.Frame.Parent then oldest.Frame:Destroy() end
        end
        local first = control.Rows[1]
        if first and first.Dress then first.Dress() end
    end
    function control:Divider(text, tone)
        order = order + 1
        text = tostring(text or "")
        local color = tone or "dim"
        local wide = math.ceil(measureText(window, text, Fonts.SemiBold, 11)) + 20
        local row = create("Frame", { Size = UDim2.new(1, -4, 0, 26), BackgroundTransparency = 1, LayoutOrder = order, ZIndex = 6 }, scroll)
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

    local taps = M.Compact or Library.IsTouch
    function control:Add(message)
        if type(message) ~= "table" then message = { Text = tostring(message or "") } end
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
        local follows = before ~= nil and before.Message ~= nil and not before.Message.System and not message.System and not message.Reply and not message.Mention
            and not before.Message.Mention and before.Writer == writer and (before.Message.Mine == true) == (message.Mine == true) and seconds ~= nil and before.Seconds ~= nil
            and seconds - before.Seconds < 300
        local acts = #menu > 0 and not message.System
        local row = create(acts and "TextButton" or "Frame", {
            Size = UDim2.new(1, -4, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = Role.accent, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = order, ZIndex = 6,
        }, scroll)
        local handle = { Frame = row, Message = message, Id = message.Id, Writer = writer, Seconds = seconds, First = false }
        if acts then
            row.AutoButtonColor, row.Text = false, ""
            if taps then
                row.Activated:Connect(function()
                    if toolsFor == handle then hideTools() else showTools(handle) end
                end)
            else
                row.MouseEnter:Connect(function()
                    hovered = handle
                    if toolsFor ~= handle and not toolsOver then showTools(handle) end
                end)
                row.MouseLeave:Connect(function()
                    if hovered == handle then hovered = nil end
                    task.delay(0.15, function()
                        if toolsFor == handle and hovered ~= handle and not toolsOver then hideTools() end
                    end)
                end)
            end
        end
        local body = row
        local clickable = props.OnName ~= nil and not message.Mine and message.Clickable ~= false and not message.System
        local function openName() safeCall(props.OnName, message) end
        if avatarsOn and not message.System then
            body = create("Frame", {
                Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -40, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1, ZIndex = 6,
            }, row)
        end
        if message.Mention then
            row.BackgroundTransparency = 0.88
            corner(row, UDim.new(0, 10))
        end
        create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, body)
        local function dress()
            if handle.First or message.System then return end
            handle.First = true
            if body == row then
                create("UIPadding", { PaddingTop = UDim.new(0, 8) }, row)
            else
                padding(row, message.Mention and 8 or 0, message.Mention and 8 or 0, 8, message.Mention and 8 or 0)
                local key = message.AvatarKey or message.Handle
                local _, image = avatarCircle(row, key, message.Name, 30, { Position = UDim2.fromOffset(0, 1) }, clickable and openName or nil)
                if type(message.Avatar) == "string" and message.Avatar ~= "" then
                    image.Image = message.Avatar
                    if key ~= nil then avatarAssets[tostring(key)] = message.Avatar end
                end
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
                TextColor3 = message.Mine and Role.accentText or Role.textSoft, TextTruncate = Enum.TextTruncate.AtEnd,
                Active = clickable, LayoutOrder = 1, ZIndex = 8,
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
            if seconds then
                label(head, os.date("%H:%M", seconds), {
                    Size = UDim2.new(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, Position = UDim2.new(), FontFace = Fonts.Medium,
                    TextSize = 11, TextColor3 = Role.dim, LayoutOrder = 3, ZIndex = 8,
                })
            end
        end
        handle.Dress = dress
        local function textLabel(value)
            return label(body, value, {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), FontFace = Fonts.Medium,
                TextSize = 13, TextColor3 = Role.text, TextWrapped = true, RichText = false, LayoutOrder = 2, ZIndex = 7,
            })
        end
        if message.System then
            create("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 2) }, row)
            label(row, text, {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(), FontFace = Fonts.Medium,
                TextSize = 12, TextColor3 = Role.muted, TextWrapped = true, LayoutOrder = 1, ZIndex = 7,
            })
        else
            if not follows then dress() end
            if type(message.Reply) == "table" then
                local quote = create("TextButton", {
                    Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, FontFace = Fonts.Medium, TextSize = 12,
                    TextColor3 = Role.muted, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Text = tostring(message.Reply.Name or "User") .. ":  " .. string.gsub(tostring(message.Reply.Text or ""), "%s+", " "), LayoutOrder = 1, ZIndex = 8,
                }, body)
                padding(quote, 9, 0, 0, 0)
                create("Frame", { Position = UDim2.new(0, -9, 0, 2), Size = UDim2.new(0, 2, 1, -4), BackgroundColor3 = Role.accent, BorderSizePixel = 0, ZIndex = 8 }, quote)
                quote.Activated:Connect(function() control:Jump(message.Reply.Id) end)
            end
            if text ~= "" then handle.Text = textLabel(text) end
        end
        local media
        local function ensureMedia(width, height)
            if not media then
                media = create("ImageLabel", {
                    Size = mediaSize(width, height), BackgroundColor3 = Role.surface, BorderSizePixel = 0, ScaleType = Enum.ScaleType.Fit,
                    Image = "", LayoutOrder = 3, ZIndex = 7,
                }, body)
                corner(media, UDim.new(0, 8))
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
            if not row.Parent then return end
            if value == "" then
                if handle.Text and handle.Text.Parent then handle.Text:Destroy() end
                handle.Text = nil
            elseif handle.Text and handle.Text.Parent then
                handle.Text.Text = value
            else
                handle.Text = textLabel(value)
            end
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
                corner(layers[index], UDim.new(0, 8))
            end
            if #layers > 1 then
                table.insert(control.Animations, { Image = image, Layers = layers, Delays = delays or {}, Index = 1, Elapsed = 0 })
            end
            hasMedia()
        end
        local retry
        function handle:SetState(state, problem)
            if not row.Parent then return end
            self.State = state
            if self.Text and self.Text.Parent then self.Text.TextTransparency = state and 0.5 or 0 end
            if retry then
                retry:Destroy()
                retry = nil
            end
            if state ~= "failed" then return end
            retry = create("TextButton", {
                Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, FontFace = Fonts.SemiBold, TextSize = 12,
                TextColor3 = Role.danger, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, Text = tostring(problem or "Not sent") .. "  ·  Tap to send it again", LayoutOrder = 5, ZIndex = 8,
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
            row.BackgroundTransparency = 0.72
            tween(row, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = message.Mention and 0.88 or 1 })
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
            if row.Parent then row:Destroy() end
            empty.Visible = #control.Rows == 0
        end
        if message.Id ~= nil then self.ById[message.Id] = handle end
        empty.Visible = false
        keep(handle)
        if stick or message.Mine and not message.Quiet then
            stick = true
            task.defer(toBottom)
        elseif not message.Quiet then
            self.Missed = self.Missed + 1
            paintLatest()
        end
        return handle
    end
    function control:Jump(id)
        local handle = id ~= nil and self.ById[id] or nil
        if not handle or not handle.Frame.Parent then return false end
        local offset = handle.Frame.AbsolutePosition.Y - scroll.AbsolutePosition.Y + scroll.CanvasPosition.Y
        tween(scroll, Theme.tweenMed, { CanvasPosition = Vector2.new(0, math.clamp(offset - scroll.AbsoluteWindowSize.Y * 0.3, 0, maxScroll())) })
        handle:Flash()
        return true
    end
    function control:Clear()
        hideTools()
        for _, handle in ipairs(self.Rows) do
            if handle.Frame.Parent then handle.Frame:Destroy() end
        end
        self.Rows, self.ById, self.Animations, self.Missed = {}, {}, {}, 0
        for _, key in ipairs((function()
            local keys = {}
            for key in pairs(avatarLabels) do table.insert(keys, key) end
            return keys
        end)()) do forgetImages(key) end
        lastDay = nil
        empty.Visible = true
        stick = true
        paintLatest()
    end
    function control:SetAvatar(key, asset)
        if key == nil or type(asset) ~= "string" or asset == "" then return end
        key = tostring(key)
        avatarAssets[key] = asset
        forgetImages(key)
        for _, image in ipairs(avatarLabels[key] or {}) do image.Image = asset end
        if self.Suggest then self.Suggest.Paint() end
    end
    local chips, moreChip = {}, nil
    local function newChip(person)
        local chip = { Person = person }
        chip.Frame = create("TextButton", {
            Size = UDim2.fromOffset(54, 42), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = 7,
        }, peopleList)
        local holder = avatarCircle(chip.Frame, person.Key, person.Name, 28, {
            AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1), ZIndex = 8,
        })
        local dot = create("Frame", {
            AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 1, 1, 1), Size = UDim2.fromOffset(9, 9),
            BackgroundColor3 = Role.success, BorderSizePixel = 0, ZIndex = 12,
        }, holder)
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
                chip.Frame:Destroy()
                chips[key] = nil
                forgetImages(key)
            end
        end
        local more = count - most
        if more > 0 and not moreChip then
            moreChip = create("TextButton", {
                Size = UDim2.fromOffset(54, 42), BackgroundTransparency = 1, BorderSizePixel = 0, AutoButtonColor = false, Text = "", LayoutOrder = 99999, ZIndex = 7,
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
        peopleEmpty.Text = count > 0 and "Only you right now" or "Nobody is online right now"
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
            suggest.Frame.Visible = #list > 0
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
        if picker then picker.Visible = false end
        if self.Locked then
            hideTools()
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
    function control:ScrollToBottom()
        stick = true
        toBottom()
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
            if picker then picker.Visible = false end
            if control.Reply then control:SetReply(nil) end
            stick = true
            paintLatest()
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
        if not control.Locked then openPicker() end
    end)
    link(sendButton.MouseEnter, function() tween(sendButton, Theme.tweenFast, { BackgroundTransparency = 0.12 }) end)
    link(sendButton.MouseLeave, function() tween(sendButton, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
    link(emojiButton.MouseEnter, function() tween(emojiButton, Theme.tweenFast, { BackgroundTransparency = 0 }) end)
    link(emojiButton.MouseLeave, function() tween(emojiButton, Theme.tweenFast, { BackgroundTransparency = 1 }) end)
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
        Top = headTop, Height = height, Empty = options.Empty, Placeholder = options.Placeholder, Max = options.Max,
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
            tween(back, Theme.tweenFast, { BackgroundTransparency = 1 })
            tween(scale, Theme.tweenFast, { Scale = 0.9 })
            stage.Visible = false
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

    local function floatingPanel(window, options)
        local scope = ownerScope(window)
        local width, height = options.Width or 310, options.Height or 410
        local scale = math.max(window.View.Scale.Scale, 0.01)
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
        local panel = { Frame = frame, Closed = false, Scope = scope, Actions = {}, Mark = mark, Glyph = glyph }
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
            panelScale.Scale = math.max(window.View.Scale.Scale, 0.01)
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
            Top = 52, Height = options.Height - 52 - (2 + M.Field + 11), Empty = options.Empty or "No messages yet.", Placeholder = options.Placeholder,
            Max = options.Max or 120, MaxLength = options.MaxLength, OnSend = options.OnSend, OnName = options.OnName, MediaWidth = 200,
            Menu = options.Menu, Can = options.Can, OnAction = options.OnAction, OnRetry = options.OnRetry, Suggest = options.Suggest, KeepFocus = options.KeepFocus, OnMedia = options.OnMedia,
        })
        chat.Frame, chat.Key, chat.OpenedAt, chat.Closed, chat.Actions = panel.Frame, key, os.clock(), false, panel.Actions
        chat.SetStatus, chat.SetTitle, chat.SetSubtitle, chat.SetAction = panel.SetStatus, panel.SetTitle, panel.SetSubtitle, panel.SetAction
        function chat:Close()
            if self.Closed then return end
            self.Closed, panel.Closed = true, true
            self:Disconnect()
            closeScope(panel.Scope)
            window:_hideTooltip()
            if window.ChatPanels and window.ChatPanels[key] == self then window.ChatPanels[key] = nil end
            if panel.Frame.Parent then panel.Frame:Destroy() end
            safeCall(options.OnClose, self)
        end
        function panel:Close() chat:Close() end
        self.ChatPanels[key] = chat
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
            if frame.Parent then frame:Destroy() end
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
    end)
    connect(window, button.MouseLeave, function()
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
    if options.Minimized then self:SetMinimized(true, true) end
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
