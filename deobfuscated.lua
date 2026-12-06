-- [ LeakD ] Dеоbfuѕсаtеԁ Ԝіtһ LеaκD
-- [ Source ] https://leakd.fr

local coreGui = game:GetService("CoreGui")
local players = game:GetService("Players")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local lighting = game:GetService("Lighting")
local workspaceService = game:GetService("Workspace")
local httpService = game:GetService("HttpService")
local tweenService = game:GetService("TweenService")
getgenv = getgenv or function() return _G end

gethui = gethui or function()
  local ok, result = pcall(function() return coreGui end)

  if ok and result then
    return result
  end

  return players.LocalPlayer:WaitForChild("PlayerGui")
end

getcustomasset = getcustomasset or getsynasset
local localPlayer = players.LocalPlayer

while not localPlayer do
  task.wait()
  localPlayer = players.LocalPlayer
end

local zynPB = getgenv().ZynPB
local v1 = tick() + math.random()
game:SetAttribute("ZynPBGen", v1)

pcall(function()
  local v2 = queueonteleport or queue_on_teleport

  if v2 and readfile and loadstring then
    v2('if isfile and isfile("ZynPB_boot.luau") and game.GameId == 7529591378 then loadstring(readfile("ZynPB_boot.luau"))() end')
  end
end)

local v3 = { alive = true, connections = {} }

local function getConnect(connect)
  table.insert(v3.connections, connect)
  return connect
end

local v4 = 0
local v5 = loadstring('--[[\n    LoraUI :: "Slate" — tall modern menu, top tab bar.\n\n    Layout:\n        +------------------------------------------------------+\n        |  * Title                                     _   x   |\n        |  [ Assist ] [ Visuals ] [ Movement ] [ Skins ] ...   |\n        |------------------------------------------------------|\n        |  CATEGORY                                            |\n        |   row                                                |\n        |   row                                                |\n        |  CATEGORY                                            |\n        |   ...                                                |\n        +------------------------------------------------------+\n\n    Single scrolling page per tab; categories are full-width sections.\n    Thin rows, hairline borders, one accent colour.\n\n    Public API:\n        local ui = LoraUI.new({ name, toggleKey, scale, accent })\n        local tab = ui:Tab({ id, title })            -- icon accepted, unused\n        local cat = tab:Category({ id, label })\n        cat:Toggle / Slider / Dropdown / Keybind / Button / Input /\n            ColorPicker / Section / Divider / Card\n        ui:Notify({ title, text, duration })\n        ui:Destroy()\n]]\n\nlocal Players = game:GetService("Players")\nlocal UserInputService = game:GetService("UserInputService")\nlocal TweenService = game:GetService("TweenService")\nlocal RunService = game:GetService("RunService")\n\nlocal LoraUI = {}\n\n--==============================================================================\n-- Theme\n--==============================================================================\n\nlocal Theme = {\n    Bg        = Color3.fromRGB(16, 16, 18),\n    Panel     = Color3.fromRGB(22, 22, 25),\n    Row       = Color3.fromRGB(26, 26, 30),\n    RowHover  = Color3.fromRGB(34, 34, 39),\n    Field     = Color3.fromRGB(12, 12, 14),\n    Border    = Color3.fromRGB(46, 46, 52),\n    Header    = Color3.fromRGB(150, 150, 158),\n    Text      = Color3.fromRGB(214, 214, 220),\n    Dim       = Color3.fromRGB(105, 105, 112),\n    Accent    = Color3.fromRGB(235, 235, 240),\n    AccentDim = Color3.fromRGB(110, 110, 118),\n    Danger    = Color3.fromRGB(200, 200, 205),\n    White     = Color3.fromRGB(245, 245, 248),\n\n    Font      = Enum.Font.Gotham,\n    FontMed   = Enum.Font.GothamMedium,\n    FontBold  = Enum.Font.GothamBold,\n}\n\nlocal Metrics = {\n    WindowW   = 620,\n    WindowH   = 560,\n    TitleH    = 40,\n    TabH      = 36,\n    CatHead   = 26,\n    RowH      = 32,\n    SliderH   = 46,\n    FieldH    = 28,\n    Pad       = 10,\n    Gap       = 8,\n    Corner    = 8,\n}\n\n--==============================================================================\n-- Util\n--==============================================================================\n\nlocal Util = {}\n\nfunction Util.create(className, props, children)\n    local inst = Instance.new(className)\n    for key, value in pairs(props or {}) do\n        if key ~= "Parent" then\n            pcall(function() inst[key] = value end)\n        end\n    end\n    for _, child in ipairs(children or {}) do\n        child.Parent = inst\n    end\n    if props and props.Parent then\n        inst.Parent = props.Parent\n    end\n    return inst\nend\n\nfunction Util.corner(inst, radius)\n    return Util.create("UICorner", { CornerRadius = UDim.new(0, radius or 6), Parent = inst })\nend\n\nfunction Util.stroke(inst, color, thickness, transparency)\n    return Util.create("UIStroke", {\n        Color = color or Theme.Border,\n        Thickness = thickness or 1,\n        Transparency = transparency or 0,\n        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,\n        Parent = inst,\n    })\nend\n\nfunction Util.pad(inst, l, t, r, b)\n    return Util.create("UIPadding", {\n        PaddingLeft = UDim.new(0, l or 0),\n        PaddingTop = UDim.new(0, t or 0),\n        PaddingRight = UDim.new(0, r or 0),\n        PaddingBottom = UDim.new(0, b or 0),\n        Parent = inst,\n    })\nend\n\nfunction Util.label(props)\n    return Util.create("TextLabel", {\n        BackgroundTransparency = 1,\n        Font = props.Font or Theme.Font,\n        Text = props.Text or "",\n        TextColor3 = props.TextColor3 or Theme.Text,\n        TextSize = props.TextSize or 12,\n        TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left,\n        TextYAlignment = props.TextYAlignment or Enum.TextYAlignment.Center,\n        TextTruncate = Enum.TextTruncate.AtEnd,\n        Size = props.Size,\n        Position = props.Position,\n        AnchorPoint = props.AnchorPoint,\n        LayoutOrder = props.LayoutOrder,\n        Parent = props.Parent,\n        RichText = props.RichText,\n        TextWrapped = props.TextWrapped,\n        AutomaticSize = props.AutomaticSize,\n    })\nend\n\nfunction Util.tween(inst, props, time, style)\n    local tw = TweenService:Create(inst, TweenInfo.new(time or 0.16, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)\n    tw:Play()\n    return tw\nend\n\nlocal function round(value, places)\n    local mult = 10 ^ (places or 0)\n    return math.floor(value * mult + 0.5) / mult\nend\nUtil.round = round\n\n--==============================================================================\n-- Glass skin — translucency per surface, sheen, soft accent outline\n--==============================================================================\n\nlocal GlassMap = {\n    [Theme.Bg]       = 0.16,\n    [Theme.Panel]    = 0.24,\n    [Theme.Row]      = 0.32,\n    [Theme.RowHover] = 0.26,\n    [Theme.Field]    = 0.20,\n}\n\nlocal function sameColor(a, b)\n    return math.abs(a.R - b.R) < 0.02 and math.abs(a.G - b.G) < 0.02 and math.abs(a.B - b.B) < 0.02\nend\n\nlocal function glassify(root)\n    for _, d in ipairs(root:GetDescendants()) do\n        if d:IsA("GuiObject") and d.BackgroundTransparency < 0.5 then\n            for c, t in pairs(GlassMap) do\n                if sameColor(d.BackgroundColor3, c) then\n                    d.BackgroundTransparency = t\n                    break\n                end\n            end\n        end\n    end\n    -- vertical sheen: brighter at the top, melting into the base colour\n    Util.create("UIGradient", {\n        Rotation = 90,\n        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 202, 216)),\n        Parent = root,\n    })\n    -- glossy highlight strip across the title area\n    local sheen = Util.create("Frame", {\n        BackgroundColor3 = Theme.White,\n        BackgroundTransparency = 0.92,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, 44),\n        ZIndex = 2,\n        Parent = root,\n    })\n    Util.corner(sheen, 8)\n    Util.create("UIGradient", {\n        Rotation = 90,\n        Transparency = NumberSequence.new({\n            NumberSequenceKeypoint.new(0, 0.35),\n            NumberSequenceKeypoint.new(1, 1),\n        }),\n        Parent = sheen,\n    })\nend\n\n--==============================================================================\n-- Window\n--==============================================================================\n\nlocal Window = {}\nWindow.__index = Window\n\nlocal Tab = {}\nTab.__index = Tab\n\nlocal Category = {}\nCategory.__index = Category\n\nlocal Controls = {}\n\n-- shared row scaffold: full-width row with label (+ optional description)\nlocal function buildRow(category, props, height)\n    local row = Util.create("Frame", {\n        BackgroundColor3 = Theme.Row,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, height),\n        LayoutOrder = #category.content:GetChildren(),\n        Parent = category.content,\n    })\n    Util.corner(row, 6)\n\n    local hasDesc = props.description ~= nil and props.description ~= ""\n    Util.label({\n        Text = props.label or "",\n        Font = Theme.FontMed,\n        TextSize = 12,\n        TextColor3 = Theme.Text,\n        Size = hasDesc and UDim2.new(1, -90, 0, 16) or UDim2.new(1, -90, 1, 0),\n        Position = hasDesc and UDim2.new(0, 10, 0, 5) or UDim2.new(0, 10, 0, 0),\n        Parent = row,\n    })\n    if hasDesc then\n        Util.label({\n            Text = props.description,\n            TextSize = 10,\n            TextColor3 = Theme.Dim,\n            Size = UDim2.new(1, -90, 0, 12),\n            Position = UDim2.new(0, 10, 0, 17),\n            Parent = row,\n        })\n    end\n    return row\nend\n\nlocal function bindHover(frame, base, hover)\n    frame.MouseEnter:Connect(function()\n        Util.tween(frame, { BackgroundColor3 = hover }, 0.08)\n    end)\n    frame.MouseLeave:Connect(function()\n        Util.tween(frame, { BackgroundColor3 = base }, 0.1)\n    end)\nend\n\n--==============================================================================\n-- Toggle\n--==============================================================================\n\nfunction Controls.Toggle(category, props)\n    local row = buildRow(category, props, Metrics.RowH)\n    local value = props.default == true\n\n    local switch = Util.create("Frame", {\n        AnchorPoint = Vector2.new(1, 0.5),\n        Position = UDim2.new(1, -10, 0.5, 0),\n        Size = UDim2.new(0, 30, 0, 16),\n        BackgroundColor3 = Theme.Field,\n        BorderSizePixel = 0,\n        Parent = row,\n    })\n    Util.corner(switch, 8)\n    Util.stroke(switch, Theme.Border, 1, 0.3)\n    local glow = Util.stroke(switch, Theme.Accent, 1.5, 1)\n\n    local knob = Util.create("Frame", {\n        AnchorPoint = Vector2.new(0, 0.5),\n        Position = UDim2.new(0, 2, 0.5, 0),\n        Size = UDim2.new(0, 12, 0, 12),\n        BackgroundColor3 = Theme.Dim,\n        BorderSizePixel = 0,\n        Parent = switch,\n    })\n    Util.corner(knob, 6)\n\n    local hit = Util.create("TextButton", {\n        BackgroundTransparency = 1,\n        Size = UDim2.new(1, 0, 1, 0),\n        Text = "",\n        Parent = row,\n    })\n\n    local control = {}\n\n    local function apply(animate)\n        local function go()\n            if value then\n                Util.tween(switch, { BackgroundColor3 = Theme.Accent }, 0.14)\n                Util.tween(knob, { Position = UDim2.new(1, -14, 0.5, 0), BackgroundColor3 = Theme.White }, 0.14)\n                Util.tween(glow, { Transparency = 0.15 }, 0.18)\n            else\n                Util.tween(switch, { BackgroundColor3 = Theme.Field }, 0.14)\n                Util.tween(knob, { Position = UDim2.new(0, 2, 0.5, 0), BackgroundColor3 = Theme.Dim }, 0.14)\n                Util.tween(glow, { Transparency = 1 }, 0.18)\n            end\n        end\n        go()\n    end\n\n    hit.MouseButton1Click:Connect(function()\n        value = not value\n        apply(true)\n        if props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, value)\n        end\n    end)\n\n    function control:Get() return value end\n    function control:Set(v, fire)\n        value = v == true\n        apply(false)\n        if fire ~= false and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, value)\n        end\n    end\n\n    apply(false)\n    return control\nend\n\n--==============================================================================\n-- Slider\n--==============================================================================\n\nfunction Controls.Slider(category, props)\n    local row = Util.create("Frame", {\n        BackgroundColor3 = Theme.Row,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, Metrics.SliderH),\n        LayoutOrder = #category.content:GetChildren(),\n        Parent = category.content,\n    })\n    Util.corner(row, 6)\n\n    Util.label({\n        Text = props.label or "",\n        Font = Theme.FontMed,\n        TextSize = 12,\n        Size = UDim2.new(1, -80, 0, 16),\n        Position = UDim2.new(0, 10, 0, 6),\n        Parent = row,\n    })\n\n    local min = props.min or 0\n    local max = props.max or 100\n    local step = props.step or 1\n    local value = props.default or min\n    local fmt = props.format or function(v) return tostring(round(v, 2)) end\n\n    local valueLabel = Util.label({\n        Text = fmt(value),\n        TextSize = 11,\n        TextColor3 = Theme.Accent,\n        Font = Theme.FontMed,\n        TextXAlignment = Enum.TextXAlignment.Right,\n        Size = UDim2.new(0, 76, 0, 16),\n        Position = UDim2.new(1, -86, 0, 6),\n        Parent = row,\n    })\n\n    local track = Util.create("Frame", {\n        BackgroundColor3 = Theme.Field,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 10, 0, 30),\n        Size = UDim2.new(1, -20, 0, 4),\n        Parent = row,\n    })\n    Util.corner(track, 2)\n\n    local fill = Util.create("Frame", {\n        BackgroundColor3 = Theme.Accent,\n        BorderSizePixel = 0,\n        Size = UDim2.new(0, 0, 1, 0),\n        Parent = track,\n    })\n    Util.corner(fill, 2)\n    Util.create("UIGradient", {\n        Color = ColorSequence.new(Theme.AccentDim, Theme.Accent),\n        Parent = fill,\n    })\n\n    local knob = Util.create("Frame", {\n        AnchorPoint = Vector2.new(0.5, 0.5),\n        Position = UDim2.new(0, 0, 0.5, 0),\n        Size = UDim2.new(0, 10, 0, 10),\n        BackgroundColor3 = Theme.White,\n        BorderSizePixel = 0,\n        Parent = track,\n    })\n    Util.corner(knob, 5)\n\n    local hit = Util.create("TextButton", {\n        BackgroundTransparency = 1,\n        Position = UDim2.new(0, 0, 0, -6),\n        Size = UDim2.new(1, 0, 1, 12),\n        Text = "",\n        Parent = track,\n    })\n\n    local control = {}\n    local dragging = false\n\n    local function apply()\n        local alpha = (value - min) / math.max(max - min, 1e-9)\n        fill.Size = UDim2.new(alpha, 0, 1, 0)\n        knob.Position = UDim2.new(alpha, 0, 0.5, 0)\n        valueLabel.Text = fmt(value)\n    end\n\n    local function setFromX(x)\n        local abs = track.AbsolutePosition.X\n        local width = math.max(track.AbsoluteSize.X, 1)\n        local alpha = math.clamp((x - abs) / width, 0, 1)\n        local raw = min + alpha * (max - min)\n        value = math.floor(raw / step + 0.5) * step\n        value = math.clamp(value, min, max)\n        apply()\n        if props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, value)\n        end\n    end\n\n    hit.MouseButton1Down:Connect(function()\n        dragging = true\n    end)\n    UserInputService.InputEnded:Connect(function(input)\n        if input.UserInputType == Enum.UserInputType.MouseButton1 then\n            dragging = false\n        end\n    end)\n    UserInputService.InputChanged:Connect(function(input)\n        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then\n            setFromX(input.Position.X)\n        end\n    end)\n\n    function control:Get() return value end\n    function control:Set(v, fire)\n        value = math.clamp(v, min, max)\n        apply()\n        if fire ~= false and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, value)\n        end\n    end\n\n    apply()\n    return control\nend\n\n--==============================================================================\n-- Keybind\n--==============================================================================\n\nfunction Controls.Keybind(category, props)\n    local row = buildRow(category, props, Metrics.RowH)\n    local current = props.default or "None"\n\n    local chip = Util.create("TextButton", {\n        AnchorPoint = Vector2.new(1, 0.5),\n        Position = UDim2.new(1, -10, 0.5, 0),\n        Size = UDim2.new(0, 0, 0, 20),\n        AutomaticSize = Enum.AutomaticSize.X,\n        BackgroundColor3 = Theme.Field,\n        Text = "",\n        BorderSizePixel = 0,\n        Parent = row,\n    })\n    Util.corner(chip, 5)\n    Util.stroke(chip, Theme.Border, 1)\n    Util.pad(chip, 8, 0, 8, 0)\n\n    local chipText = Util.create("TextLabel", {\n        BackgroundTransparency = 1,\n        Text = current,\n        Font = Theme.FontMed,\n        TextSize = 11,\n        TextColor3 = Theme.Header,\n        Size = UDim2.new(0, 0, 1, 0),\n        AutomaticSize = Enum.AutomaticSize.X,\n        Parent = chip,\n    })\n\n    local control = {}\n    local listening = false\n\n    local function commit(name, enum)\n        listening = false\n        current = name\n        chipText.Text = name\n        chipText.TextColor3 = Theme.Header\n        if props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, name, enum)\n        end\n    end\n\n    chip.MouseButton1Click:Connect(function()\n        listening = true\n        chipText.Text = "..."\n        chipText.TextColor3 = Theme.Accent\n    end)\n\n    UserInputService.InputBegan:Connect(function(input, gameProcessed)\n        if not listening then return end\n        if input.UserInputType == Enum.UserInputType.Keyboard then\n            if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then\n                -- cancel / clear\n                listening = false\n                chipText.Text = current\n                chipText.TextColor3 = Theme.Header\n                return\n            end\n            commit(input.KeyCode.Name, input.KeyCode)\n        elseif input.UserInputType == Enum.UserInputType.MouseButton1 then\n            -- plain left click cancels the listen (don\'t bind LMB by accident)\n            listening = false\n            chipText.Text = current\n            chipText.TextColor3 = Theme.Header\n        elseif input.UserInputType == Enum.UserInputType.MouseButton2 then\n            commit("MouseButton2", Enum.UserInputType.MouseButton2)\n        elseif input.UserInputType == Enum.UserInputType.MouseButton3 then\n            commit("MouseButton3", Enum.UserInputType.MouseButton3)\n        end\n    end)\n\n    function control:Get() return current end\n    function control:Set(name, fire)\n        current = name\n        chipText.Text = name\n        if fire ~= false and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, name)\n        end\n    end\n\n    return control\nend\n\n--==============================================================================\n-- Dropdown\n--==============================================================================\n\nfunction Controls.Dropdown(category, props)\n    local row = Util.create("Frame", {\n        BackgroundColor3 = Theme.Row,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, Metrics.RowH + Metrics.FieldH + 6),\n        LayoutOrder = #category.content:GetChildren(),\n        Parent = category.content,\n    })\n    Util.corner(row, 6)\n\n    Util.label({\n        Text = props.label or "",\n        Font = Theme.FontMed,\n        TextSize = 12,\n        Size = UDim2.new(1, -20, 0, 16),\n        Position = UDim2.new(0, 10, 0, 6),\n        Parent = row,\n    })\n\n    local value = props.default or (props.options and props.options[1]) or ""\n\n    local field = Util.create("TextButton", {\n        BackgroundColor3 = Theme.Field,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 10, 0, 26),\n        Size = UDim2.new(1, -20, 0, Metrics.FieldH),\n        Text = "",\n        Parent = row,\n    })\n    Util.corner(field, 6)\n    Util.stroke(field, Theme.Border, 1)\n\n    local fieldText = Util.label({\n        Text = tostring(value),\n        TextSize = 11,\n        TextColor3 = Theme.Text,\n        Size = UDim2.new(1, -28, 1, 0),\n        Position = UDim2.new(0, 10, 0, 0),\n        Parent = field,\n    })\n\n    Util.label({\n        Text = "v",\n        Font = Theme.FontBold,\n        TextSize = 11,\n        TextColor3 = Theme.Dim,\n        TextXAlignment = Enum.TextXAlignment.Center,\n        Size = UDim2.new(0, 16, 1, 0),\n        Position = UDim2.new(1, -22, 0, 0),\n        Parent = field,\n    })\n\n    local control = {}\n    local openList\n\n    local function close()\n        if openList and openList.Parent then\n            openList:Destroy()\n        end\n        openList = nil\n    end\n\n    local function show()\n        close()\n        local window = category.tab.window\n        local options = props.options or {}\n        local itemH = 24\n        local maxVisible = 8\n        local visible = math.min(#options, maxVisible)\n        if visible == 0 then return end\n\n        local pos = field.AbsolutePosition\n        local size = field.AbsoluteSize\n\n        local list = Util.create("Frame", {\n            BackgroundColor3 = Theme.Panel,\n            BorderSizePixel = 0,\n            Position = UDim2.new(0, pos.X, 0, pos.Y + size.Y + 2),\n            Size = UDim2.new(0, size.X, 0, visible * itemH + 8),\n            ZIndex = 50,\n            Parent = window.overlay,\n        })\n        Util.corner(list, 6)\n        Util.stroke(list, Theme.Border, 1)\n        Util.pad(list, 4, 4, 4, 4)\n\n        local scroll = Util.create("ScrollingFrame", {\n            BackgroundTransparency = 1,\n            BorderSizePixel = 0,\n            Size = UDim2.new(1, 0, 1, 0),\n            CanvasSize = UDim2.new(0, 0, 0, #options * itemH),\n            ScrollBarThickness = 2,\n            ScrollBarImageColor3 = Theme.AccentDim,\n            ZIndex = 51,\n            Parent = list,\n        })\n        Util.create("UIListLayout", { Padding = UDim.new(0, 1), Parent = scroll })\n\n        for _, option in ipairs(options) do\n            local item = Util.create("TextButton", {\n                BackgroundColor3 = Theme.Row,\n                BackgroundTransparency = 1,\n                BorderSizePixel = 0,\n                Size = UDim2.new(1, 0, 0, itemH),\n                Text = tostring(option),\n                Font = Theme.Font,\n                TextSize = 11,\n                TextColor3 = tostring(option) == tostring(value) and Theme.Accent or Theme.Text,\n                TextXAlignment = Enum.TextXAlignment.Left,\n                ZIndex = 52,\n                Parent = scroll,\n            })\n            Util.pad(item, 8, 0, 8, 0)\n            Util.corner(item, 4)\n            item.MouseEnter:Connect(function()\n                item.BackgroundTransparency = 0\n            end)\n            item.MouseLeave:Connect(function()\n                item.BackgroundTransparency = 1\n            end)\n            item.MouseButton1Click:Connect(function()\n                value = option\n                fieldText.Text = tostring(option)\n                close()\n                if props.changed then\n                    task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, option)\n                end\n            end)\n        end\n\n        -- click-away dismiss\n        local dismiss = Util.create("TextButton", {\n            BackgroundTransparency = 1,\n            Size = UDim2.new(1, 0, 1, 0),\n            Text = "",\n            ZIndex = 49,\n            Parent = window.overlay,\n        })\n        dismiss.MouseButton1Click:Connect(close)\n        openList = list\n        list.Destroying:Connect(function()\n            if dismiss.Parent then dismiss:Destroy() end\n        end)\n    end\n\n    field.MouseButton1Click:Connect(function()\n        if openList then close() else show() end\n    end)\n\n    function control:Get() return value end\n    function control:Set(v, fire)\n        value = v\n        fieldText.Text = tostring(v)\n        if fire ~= false and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, v)\n        end\n    end\n\n    return control\nend\n\n--==============================================================================\n-- Button\n--==============================================================================\n\nfunction Controls.Button(category, props)\n    local danger = props.variant == "danger"\n    local button = Util.create("TextButton", {\n        BackgroundColor3 = danger and Color3.fromRGB(46, 22, 26) or Theme.Row,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, 30),\n        Text = props.text or props.label or "Run",\n        Font = Theme.FontMed,\n        TextSize = 12,\n        TextColor3 = danger and Theme.Danger or Theme.Text,\n        LayoutOrder = #category.content:GetChildren(),\n        Parent = category.content,\n    })\n    Util.corner(button, 6)\n    Util.stroke(button, danger and Color3.fromRGB(80, 34, 40) or Theme.Border, 1)\n    bindHover(button, danger and Color3.fromRGB(46, 22, 26) or Theme.Row,\n        danger and Color3.fromRGB(58, 26, 32) or Theme.RowHover)\n\n    button.MouseButton1Click:Connect(function()\n        if props.onClick then\n            task.spawn(props.onClick)\n        end\n    end)\n\n    local control = {}\n    function control:Get() return true end\n    function control:Set() end\n    return control\nend\n\n--==============================================================================\n-- Input\n--==============================================================================\n\nfunction Controls.Input(category, props)\n    local row = Util.create("Frame", {\n        BackgroundColor3 = Theme.Row,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, Metrics.RowH + Metrics.FieldH + 6),\n        LayoutOrder = #category.content:GetChildren(),\n        Parent = category.content,\n    })\n    Util.corner(row, 6)\n\n    Util.label({\n        Text = props.label or "",\n        Font = Theme.FontMed,\n        TextSize = 12,\n        Size = UDim2.new(1, -20, 0, 16),\n        Position = UDim2.new(0, 10, 0, 6),\n        Parent = row,\n    })\n\n    local box = Util.create("TextBox", {\n        BackgroundColor3 = Theme.Field,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 10, 0, 26),\n        Size = UDim2.new(1, -20, 0, Metrics.FieldH),\n        Text = props.default or "",\n        PlaceholderText = props.placeholder or "",\n        PlaceholderColor3 = Theme.Dim,\n        TextColor3 = Theme.Text,\n        Font = Theme.Font,\n        TextSize = 11,\n        TextXAlignment = Enum.TextXAlignment.Left,\n        ClearTextOnFocus = false,\n        Parent = row,\n    })\n    Util.corner(box, 6)\n    Util.stroke(box, Theme.Border, 1)\n    Util.pad(box, 10, 0, 10, 0)\n\n    local control = {}\n    box.FocusLost:Connect(function(enter)\n        if enter and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, box.Text)\n        end\n    end)\n\n    function control:Get() return box.Text end\n    function control:Set(v, fire)\n        box.Text = tostring(v)\n        if fire ~= false and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, box.Text)\n        end\n    end\n    return control\nend\n\n--==============================================================================\n-- ColorPicker\n--==============================================================================\n\nlocal SWATCHES = {\n    Color3.fromRGB(255, 255, 255), Color3.fromRGB(235, 235, 240), Color3.fromRGB(200, 200, 208),\n    Color3.fromRGB(160, 160, 170), Color3.fromRGB(120, 120, 130), Color3.fromRGB(80, 80, 88),\n    Color3.fromRGB(45, 45, 50),   Color3.fromRGB(20, 20, 22),   Color3.fromRGB(0, 0, 0),\n    Color3.fromRGB(255, 90, 90),  Color3.fromRGB(255, 160, 80), Color3.fromRGB(255, 230, 90),\n    Color3.fromRGB(120, 255, 140), Color3.fromRGB(90, 220, 255), Color3.fromRGB(120, 150, 255),\n    Color3.fromRGB(190, 130, 255), Color3.fromRGB(255, 130, 200), Color3.fromRGB(180, 180, 190),\n}\n\nfunction Controls.ColorPicker(category, props)\n    local row = buildRow(category, props, Metrics.RowH)\n    local value = props.default or Color3.fromRGB(255, 255, 255)\n\n    local preview = Util.create("TextButton", {\n        AnchorPoint = Vector2.new(1, 0.5),\n        Position = UDim2.new(1, -10, 0.5, 0),\n        Size = UDim2.new(0, 34, 0, 16),\n        BackgroundColor3 = value,\n        Text = "",\n        BorderSizePixel = 0,\n        Parent = row,\n    })\n    Util.corner(preview, 4)\n    Util.stroke(preview, Theme.Border, 1)\n\n    local control = {}\n    local popup\n\n    local function close()\n        if popup and popup.Parent then popup:Destroy() end\n        popup = nil\n    end\n\n    local function show()\n        close()\n        local window = category.tab.window\n        local cols = 6\n        local cell = 22\n        local rowsN = math.ceil(#SWATCHES / cols)\n        local pos = preview.AbsolutePosition\n\n        local box = Util.create("Frame", {\n            BackgroundColor3 = Theme.Panel,\n            BorderSizePixel = 0,\n            Position = UDim2.new(0, pos.X - cols * (cell + 4) - 12 + 34, 0, pos.Y + 20),\n            Size = UDim2.new(0, cols * (cell + 4) + 4, 0, rowsN * (cell + 4) + 4),\n            ZIndex = 50,\n            Parent = window.overlay,\n        })\n        Util.corner(box, 6)\n        Util.stroke(box, Theme.Border, 1)\n\n        for index, color in ipairs(SWATCHES) do\n            local col = (index - 1) % cols\n            local rowN = math.floor((index - 1) / cols)\n            local swatch = Util.create("TextButton", {\n                BackgroundColor3 = color,\n                BorderSizePixel = 0,\n                Position = UDim2.new(0, 4 + col * (cell + 4), 0, 4 + rowN * (cell + 4)),\n                Size = UDim2.new(0, cell, 0, cell),\n                Text = "",\n                ZIndex = 51,\n                Parent = box,\n            })\n            Util.corner(swatch, 4)\n            swatch.MouseButton1Click:Connect(function()\n                value = color\n                preview.BackgroundColor3 = color\n                close()\n                if props.changed then\n                    task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, color)\n                end\n            end)\n        end\n\n        local dismiss = Util.create("TextButton", {\n            BackgroundTransparency = 1,\n            Size = UDim2.new(1, 0, 1, 0),\n            Text = "",\n            ZIndex = 49,\n            Parent = window.overlay,\n        })\n        dismiss.MouseButton1Click:Connect(close)\n        popup = box\n        box.Destroying:Connect(function()\n            if dismiss.Parent then dismiss:Destroy() end\n        end)\n    end\n\n    preview.MouseButton1Click:Connect(function()\n        if popup then close() else show() end\n    end)\n\n    function control:Get() return value end\n    function control:Set(v, fire)\n        value = v\n        preview.BackgroundColor3 = v\n        if fire ~= false and props.changed then\n            task.spawn(function(...)\n                local ok, err = pcall(props.changed, ...)\n                if not ok then warn("[Zyn] control \'" .. tostring(props.id) .. "\' changed error: " .. tostring(err)) end\n            end, v)\n        end\n    end\n\n    return control\nend\n\n--==============================================================================\n-- Category\n--==============================================================================\n\nfunction Category.new(tab, props)\n    local self = setmetatable({}, Category)\n    self.tab = tab\n    self.controls = {}\n\n    -- the whole category is one glass card; name sits top right\n    local card = Util.create("Frame", {\n        BackgroundColor3 = Theme.Panel,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, 0),\n        AutomaticSize = Enum.AutomaticSize.Y,\n        LayoutOrder = #tab.page:GetChildren(),\n        Parent = tab.page,\n    })\n    Util.corner(card, 8)\n    Util.stroke(card, Theme.Border, 1)\n\n    Util.label({\n        Text = string.upper(props.label or ""),\n        Font = Theme.FontBold,\n        TextSize = 11,\n        TextColor3 = Theme.Header,\n        TextXAlignment = Enum.TextXAlignment.Left,\n        Size = UDim2.new(1, -20, 0, Metrics.CatHead),\n        Position = UDim2.new(0, 10, 0, 0),\n        Parent = card,\n    })\n\n    local content = Util.create("Frame", {\n        BackgroundTransparency = 1,\n        Position = UDim2.new(0, 0, 0, Metrics.CatHead),\n        Size = UDim2.new(1, 0, 0, 0),\n        AutomaticSize = Enum.AutomaticSize.Y,\n        Parent = card,\n    })\n    Util.create("UIListLayout", {\n        Padding = UDim.new(0, Metrics.Gap),\n        SortOrder = Enum.SortOrder.LayoutOrder,\n        Parent = content,\n    })\n    Util.pad(content, 8, 2, 8, 8)\n\n    self.holder = card\n    self.content = content\n    tab.categories[props.id or (#tab.categories + 1)] = self\n    return self\nend\n\nlocal function factory(name)\n    return function(self, props)\n        local control = Controls[name](self, props or {})\n        if props and props.id then\n            self.tab.window.registry[props.id] = control\n            self.controls[props.id] = control\n        end\n        return control\n    end\nend\n\nCategory.Toggle = factory("Toggle")\nCategory.Slider = factory("Slider")\nCategory.Dropdown = factory("Dropdown")\nCategory.Keybind = factory("Keybind")\nCategory.Button = factory("Button")\nCategory.Input = factory("Input")\nCategory.ColorPicker = factory("ColorPicker")\n\nfunction Category:Section(props)\n    Util.label({\n        Text = string.upper(props.title or ""),\n        Font = Theme.FontBold,\n        TextSize = 10,\n        TextColor3 = Theme.Dim,\n        Size = UDim2.new(1, 0, 0, 18),\n        LayoutOrder = #self.content:GetChildren(),\n        Parent = self.content,\n    })\nend\n\nfunction Category:Divider()\n    Util.create("Frame", {\n        BackgroundColor3 = Theme.Border,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, 1),\n        LayoutOrder = #self.content:GetChildren(),\n        Parent = self.content,\n    })\nend\n\nfunction Category:Card(props)\n    local card = Util.create("Frame", {\n        BackgroundColor3 = Theme.Row,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, 0),\n        AutomaticSize = Enum.AutomaticSize.Y,\n        LayoutOrder = #self.content:GetChildren(),\n        Parent = self.content,\n    })\n    Util.corner(card, 6)\n    Util.stroke(card, Theme.Border, 1)\n    Util.pad(card, 10, 8, 10, 10)\n\n    Util.label({\n        Text = props.title or "",\n        Font = Theme.FontMed,\n        TextSize = 12,\n        Size = UDim2.new(1, 0, 0, 16),\n        Parent = card,\n    })\n    Util.label({\n        Text = props.description or "",\n        TextSize = 10,\n        TextColor3 = Theme.Dim,\n        TextWrapped = true,\n        TextYAlignment = Enum.TextYAlignment.Top,\n        AutomaticSize = Enum.AutomaticSize.Y,\n        Size = UDim2.new(1, 0, 0, 0),\n        Position = UDim2.new(0, 0, 0, 18),\n        Parent = card,\n    })\nend\n\n--==============================================================================\n-- Tab (top strip entry)\n--==============================================================================\n\nfunction Tab.new(window, props)\n    local self = setmetatable({}, Tab)\n    self.window = window\n    self.id = props.id\n    self.categories = {}\n\n    local button = Util.create("TextButton", {\n        BackgroundTransparency = 1,\n        BorderSizePixel = 0,\n        Size = UDim2.new(0, 0, 1, 0),\n        AutomaticSize = Enum.AutomaticSize.X,\n        Text = "",\n        LayoutOrder = #window.tabStrip:GetChildren(),\n        Parent = window.tabStrip,\n    })\n    Util.pad(button, 12, 0, 12, 0)\n\n    local text = Util.label({\n        Text = props.title or props.id,\n        Font = Theme.FontMed,\n        TextSize = 12,\n        TextColor3 = Theme.Dim,\n        Size = UDim2.new(0, 0, 1, 0),\n        AutomaticSize = Enum.AutomaticSize.X,\n        TextXAlignment = Enum.TextXAlignment.Center,\n        Parent = button,\n    })\n\n    local underline = Util.create("Frame", {\n        BackgroundColor3 = Theme.Accent,\n        BorderSizePixel = 0,\n        AnchorPoint = Vector2.new(0.5, 1),\n        Position = UDim2.new(0.5, 0, 1, 0),\n        Size = UDim2.new(1, -16, 0, 2),\n        Visible = false,\n        Parent = button,\n    })\n    Util.corner(underline, 1)\n\n    local page = Util.create("ScrollingFrame", {\n        BackgroundTransparency = 1,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 1, 0),\n        CanvasSize = UDim2.new(0, 0, 0, 0),\n        AutomaticCanvasSize = Enum.AutomaticSize.Y,\n        ScrollBarThickness = 3,\n        ScrollBarImageColor3 = Theme.AccentDim,\n        Visible = false,\n        Parent = window.contentArea,\n    })\n    Util.pad(page, Metrics.Pad, 8, Metrics.Pad, Metrics.Pad)\n    Util.create("UIListLayout", {\n        Padding = UDim.new(0, Metrics.Gap),\n        SortOrder = Enum.SortOrder.LayoutOrder,\n        Parent = page,\n    })\n\n    self.button = button\n    self.text = text\n    self.underline = underline\n    self.page = page\n\n    button.MouseButton1Click:Connect(function()\n        window:SelectTab(props.id)\n    end)\n\n    return self\nend\n\nfunction Tab:Category(props)\n    return Category.new(self, props)\nend\n\n--==============================================================================\n-- Window implementation\n--==============================================================================\n\nfunction Window.new(options)\n    local self = setmetatable({}, Window)\n    self.tabs = {}\n    self.registry = {}\n    self.activeTab = nil\n\n    local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")\n\n    local gui = Util.create("ScreenGui", {\n        Name = options.name or "LoraUI",\n        ResetOnSpawn = false,\n        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,\n        DisplayOrder = 2147483000,\n        IgnoreGuiInset = false,\n        Parent = playerGui,\n    })\n\n    local root = Util.create("Frame", {\n        Name = "Frame",\n        AnchorPoint = Vector2.new(0.5, 0.5),\n        Position = UDim2.new(0.5, 0, 0.5, 0),\n        Size = UDim2.new(0, Metrics.WindowW, 0, Metrics.WindowH),\n        BackgroundColor3 = Theme.Bg,\n        BackgroundTransparency = 0.08,\n        BorderSizePixel = 0,\n        ClipsDescendants = true,\n        Parent = gui,\n    })\n    Util.corner(root, Metrics.Corner)\n    Util.stroke(root, Theme.Border, 1, 0.35)\n\n    if options.scale and options.scale ~= 1 then\n        Util.create("UIScale", { Scale = options.scale, Parent = root })\n    end\n\n    -- title bar\n    local titleBar = Util.create("Frame", {\n        BackgroundColor3 = Theme.Panel,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, Metrics.TitleH),\n        Parent = root,\n    })\n    Util.corner(titleBar, Metrics.Corner)\n    -- square off the bottom of the title bar\n    Util.create("Frame", {\n        BackgroundColor3 = Theme.Panel,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 0, 1, -Metrics.Corner),\n        Size = UDim2.new(1, 0, 0, Metrics.Corner),\n        Parent = titleBar,\n    })\n    Util.create("Frame", {\n        BackgroundColor3 = Theme.Border,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 0, 1, -1),\n        Size = UDim2.new(1, 0, 0, 1),\n        Parent = titleBar,\n    })\n\n    -- title (no icon)\n    Util.label({\n        Text = options.name or "LoraUI",\n        Font = Theme.FontBold,\n        TextSize = 13,\n        TextColor3 = Theme.White,\n        Size = UDim2.new(0, 200, 1, 0),\n        Position = UDim2.new(0, 14, 0, 0),\n        Parent = titleBar,\n    })\n\n    -- hide chip: shows the toggle key\n    local hideBtn = Util.create("TextButton", {\n        AnchorPoint = Vector2.new(1, 0.5),\n        Position = UDim2.new(1, -10, 0.5, 0),\n        Size = UDim2.new(0, 0, 0, 20),\n        AutomaticSize = Enum.AutomaticSize.X,\n        BackgroundColor3 = Theme.Field,\n        BorderSizePixel = 0,\n        Text = "",\n        Parent = titleBar,\n    })\n    Util.corner(hideBtn, 5)\n    Util.stroke(hideBtn, Theme.Border, 1)\n    Util.pad(hideBtn, 8, 0, 8, 0)\n    local hideText = Util.create("TextLabel", {\n        BackgroundTransparency = 1,\n        Text = "RightShift",\n        Font = Theme.FontMed,\n        TextSize = 11,\n        TextColor3 = Theme.Dim,\n        Size = UDim2.new(0, 0, 1, 0),\n        AutomaticSize = Enum.AutomaticSize.X,\n        Parent = hideBtn,\n    })\n    hideBtn.MouseButton1Click:Connect(function()\n        root.Visible = false\n    end)\n\n    -- drag\n    do\n        local dragging = false\n        local dragStart, startPos\n        titleBar.InputBegan:Connect(function(input)\n            if input.UserInputType == Enum.UserInputType.MouseButton1 then\n                dragging = true\n                dragStart = input.Position\n                startPos = root.Position\n            end\n        end)\n        UserInputService.InputEnded:Connect(function(input)\n            if input.UserInputType == Enum.UserInputType.MouseButton1 then\n                dragging = false\n            end\n        end)\n        UserInputService.InputChanged:Connect(function(input)\n            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then\n                local delta = input.Position - dragStart\n                root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,\n                    startPos.Y.Scale, startPos.Y.Offset + delta.Y)\n            end\n        end)\n    end\n\n    -- tab strip\n    local stripHolder = Util.create("Frame", {\n        BackgroundColor3 = Theme.Panel,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 0, 0, Metrics.TitleH),\n        Size = UDim2.new(1, 0, 0, Metrics.TabH),\n        Parent = root,\n    })\n    Util.create("Frame", {\n        BackgroundColor3 = Theme.Border,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 0, 1, -1),\n        Size = UDim2.new(1, 0, 0, 1),\n        Parent = stripHolder,\n    })\n\n    local tabStrip = Util.create("Frame", {\n        BackgroundTransparency = 1,\n        Size = UDim2.new(1, 0, 1, 0),\n        Parent = stripHolder,\n    })\n    Util.create("UIListLayout", {\n        FillDirection = Enum.FillDirection.Horizontal,\n        Padding = UDim.new(0, 2),\n        SortOrder = Enum.SortOrder.LayoutOrder,\n        Parent = tabStrip,\n    })\n    Util.pad(tabStrip, 8, 0, 8, 0)\n\n    -- content\n    local contentArea = Util.create("Frame", {\n        BackgroundTransparency = 1,\n        Position = UDim2.new(0, 0, 0, Metrics.TitleH + Metrics.TabH),\n        Size = UDim2.new(1, 0, 1, -(Metrics.TitleH + Metrics.TabH)),\n        Parent = root,\n    })\n\n    -- overlay for popups (dropdowns, color pickers)\n    local overlay = Util.create("Frame", {\n        BackgroundTransparency = 1,\n        Size = UDim2.new(1, 0, 1, 0),\n        ZIndex = 40,\n        Visible = true,\n        Parent = gui,\n    })\n    overlay.Name = "Overlay"\n\n    -- notifications\n    local notifyHolder = Util.create("Frame", {\n        BackgroundTransparency = 1,\n        AnchorPoint = Vector2.new(1, 1),\n        Position = UDim2.new(1, -12, 1, -12),\n        Size = UDim2.new(0, 260, 1, -24),\n        Parent = gui,\n    })\n    Util.create("UIListLayout", {\n        Padding = UDim.new(0, 6),\n        VerticalAlignment = Enum.VerticalAlignment.Bottom,\n        SortOrder = Enum.SortOrder.LayoutOrder,\n        Parent = notifyHolder,\n    })\n\n    self.gui = gui\n    self.root = root\n    self.tabStrip = tabStrip\n    self.contentArea = contentArea\n    self.overlay = overlay\n    self.notifyHolder = notifyHolder\n    self.notifyCount = 0\n\n    -- toggle key (ignored while typing in any textbox)\n    local toggleKey = options.toggleKey or Enum.KeyCode.RightShift\n    self.toggleKey = toggleKey\n    hideText.Text = tostring(toggleKey.Name):gsub("Button", " Button")\n    UserInputService.InputBegan:Connect(function(input, gameProcessed)\n        if gameProcessed then return end\n        local focused = UserInputService:GetFocusedTextBox()\n        if focused then return end\n        if input.KeyCode == self.toggleKey then\n            root.Visible = not root.Visible\n        end\n        hideText.Text = tostring(self.toggleKey.Name)\n    end)\n\n    -- watermark: top-left glass pill, "<name> | FPS: n"\n    local wmBg = Util.create("Frame", {\n        Name = "Watermark",\n        BackgroundColor3 = Theme.Panel,\n        BackgroundTransparency = 0.25,\n        BorderSizePixel = 0,\n        Position = UDim2.new(0, 10, 0, 8),\n        Size = UDim2.new(0, 0, 0, 22),\n        AutomaticSize = Enum.AutomaticSize.X,\n        Parent = gui,\n    })\n    Util.corner(wmBg, 6)\n    Util.stroke(wmBg, Theme.Border, 1, 0.4)\n    Util.pad(wmBg, 10, 0, 10, 0)\n    local wm = Util.create("TextLabel", {\n        BackgroundTransparency = 1,\n        Size = UDim2.new(0, 0, 1, 0),\n        AutomaticSize = Enum.AutomaticSize.X,\n        Font = Theme.FontBold,\n        TextSize = 12,\n        TextColor3 = Theme.White,\n        TextTransparency = 0.05,\n        TextXAlignment = Enum.TextXAlignment.Left,\n        Text = (options.watermark or options.name or "LoraUI") .. " | FPS: --",\n        Parent = wmBg,\n    })\n    task.spawn(function()\n        local frames, last = 0, tick()\n        while gui.Parent do\n            frames += 1\n            local now = tick()\n            if now - last >= 0.5 then\n                local fps = math.floor(frames / (now - last) + 0.5)\n                frames, last = 0, now\n                wm.Text = string.format("%s | FPS: %d", options.watermark or options.name or "LoraUI", fps)\n            end\n            RunService.Heartbeat:Wait()\n        end\n    end)\n\n    -- apply the glass skin once the caller has built its tabs and rows\n    task.defer(function()\n        task.wait(0.3)\n        if root.Parent then\n            glassify(root)\n        end\n    end)\n\n    return self\nend\n\nfunction Window:Tab(props)\n    local tab = Tab.new(self, props)\n    self.tabs[props.id] = tab\n    if not self.activeTab then\n        self:SelectTab(props.id)\n    end\n    return tab\nend\n\nfunction Window:SelectTab(id)\n    for tabId, tab in pairs(self.tabs) do\n        local active = tabId == id\n        tab.page.Visible = active\n        tab.underline.Visible = active\n        tab.text.TextColor3 = active and Theme.White or Theme.Dim\n        tab.text.Font = active and Theme.FontBold or Theme.FontMed\n    end\n    self.activeTab = id\nend\n\nfunction Window:Notify(props)\n    self.notifyCount += 1\n    local toast = Util.create("Frame", {\n        BackgroundColor3 = Theme.Panel,\n        BorderSizePixel = 0,\n        Size = UDim2.new(1, 0, 0, 0),\n        AutomaticSize = Enum.AutomaticSize.Y,\n        LayoutOrder = self.notifyCount,\n        Parent = self.notifyHolder,\n    })\n    Util.corner(toast, 6)\n    Util.stroke(toast, Theme.Border, 1)\n\n    Util.label({\n        Text = props.title or "",\n        Font = Theme.FontBold,\n        TextSize = 11,\n        TextColor3 = Theme.White,\n        Size = UDim2.new(1, -22, 0, 14),\n        Position = UDim2.new(0, 12, 0, 8),\n        Parent = toast,\n    })\n    Util.label({\n        Text = props.text or "",\n        TextSize = 11,\n        TextColor3 = Theme.Dim,\n        TextWrapped = true,\n        TextYAlignment = Enum.TextYAlignment.Top,\n        AutomaticSize = Enum.AutomaticSize.Y,\n        Size = UDim2.new(1, -22, 0, 0),\n        Position = UDim2.new(0, 12, 0, 24),\n        Parent = toast,\n    })\n    Util.pad(toast, 0, 0, 0, 10)\n\n    task.delay(props.duration or 4, function()\n        if toast.Parent then\n            Util.tween(toast, { BackgroundTransparency = 1 }, 0.25)\n            task.wait(0.25)\n            toast:Destroy()\n        end\n    end)\nend\n\nfunction Window:GetAll()\n    local out = {}\n    for id, control in pairs(self.registry) do\n        out[id] = control:Get()\n    end\n    return out\nend\n\nfunction Window:Destroy()\n    if self.gui and self.gui.Parent then\n        self.gui:Destroy()\n    end\nend\n\n--==============================================================================\n-- Entry\n--==============================================================================\n\nfunction LoraUI.new(options)\n    return Window.new(options or {})\nend\n\nreturn LoraUI\n\n')()
local flag = false

local state = {
  green = {
    enabled = false,
    target = 1.05,
    pingComp = 0,
    autoCal = true,
    notify = false,
    minHold = 0.15,
    tapKey = Enum.KeyCode.G,
  },
  shoot = { auto = false, interval = 0.6 },
  play = { returnToSpot = false, spot = nil, spotRange = 1.6 },
  autoplay = { enabled = false, shootRange = 17, dodgeRange = 5 },
  defense = {
    autoSteal = false,
    stealRange = 7,
    autoBlock = false,
    blockRange = 9,
    blockDelay = 0.15,
    guard = false,
    guardRange = 20,
  },
  move = { autoSprint = false },
  misc = {
    fullbright = false,
    fovEnabled = false,
    fov = 70,
    thirdPerson = false,
    tpZ = 13,
    antiAfk = false,
    infStamina = false,
  },
}

local function getFindFirstChild()
  local characters = workspaceService:FindFirstChild("Characters")

  if characters then
    return characters:FindFirstChild(localPlayer.Name)
  end

  return nil
end

local v6 = {
  Vertical = 1.05,
  Arrow = 0.88,
  Diamond = 0.88,
  Funnel = 0.94,
  Funnel2 = 0.94,
  Pill = 0.92,
  Hoop = 0.27,
  Bat = 0.27,
  Roblox = 0.27,
}

local function getHumanoidRootPart()
  local findFirstChild = getFindFirstChild()
  return findFirstChild and findFirstChild:FindFirstChild("HumanoidRootPart")
end

local v7 = {
  shooting = false,
  released = false,
  lastF = 0,
  peakF = 0,
  fellFrames = 0,
  meterActive = false,
}

local instance, aeroRemoteServices, inputService, meterService, interfaceService,
  gameplayService

local function f1()
  task.spawn(function()
    if not pcall(function()
      aeroRemoteServices = replicatedStorage:WaitForChild("Aero"):WaitForChild("AeroRemoteServices")
      inputService = aeroRemoteServices:WaitForChild("InputService")
      meterService = aeroRemoteServices:WaitForChild("MeterService")
      interfaceService = aeroRemoteServices:WaitForChild("InterfaceService")
      gameplayService = aeroRemoteServices:WaitForChild("GameplayService")
    end) then
      return
    end

    getConnect(gameplayService.Meter.OnClientEvent:Connect(function(p1, p2)
      local findFirstChild2 = getFindFirstChild()

      if findFirstChild2 and p2 == findFirstChild2 then
        v7.meterActive = p1 == true
      end
    end))

    getConnect(interfaceService.ShowFeedback.OnClientEvent:Connect(function(p3, _, p4)
      local findFirstChild3 = getFindFirstChild()

      if not findFirstChild3 or p3 ~= findFirstChild3 then
        return
      end

      local v8 = tonumber(p4)

      if not v8 then
        return
      end

      if state.green.autoCal then
        if v8 <= 4 then
          state.green.target = math.clamp(state.green.target + 0.015, 0.6, 1.45)
        elseif v8 >= 6 then
          state.green.target = math.clamp(state.green.target - 0.015, 0.6, 1.45)
        end
      end

      if state.green.notify then
        local v9 = {
          "Very Early", "Early", "Slightly Early", "Good", "Perfect", "Slightly Late", "Late",
          "Very Late",
        }

        if instance then
          instance:Notify({
            title = v8 == 5 and "Green!" or "Shot",
            text = string.format(
              "%s release  ·  target %.3f", v9[v8] or "?", state.green.target
            ),
            duration = 2,
          })
        end
      end
    end))

    getConnect(meterService.RegisterPacket.OnClientEvent:Connect(function(p5, key, p6)
      local findFirstChild4 = getFindFirstChild()

      if not findFirstChild4 or p5 ~= findFirstChild4 then
        return
      end

      if not state.green.autoCal then
        return
      end

      local target = v6[key]

      if target and not v7.touched then
        state.green.target = target
      end
    end))

    flag = true
  end)
end

f1()

task.spawn(function()
  while v3.alive do
    task.wait(0.1)

    if state.shoot.auto then
      if flag then
        if game:GetAttribute("ZynPBGen") ~= v1 then
          return
        end

        local findFirstChild5 = getFindFirstChild()

        if findFirstChild5 then
          if not v7.meterActive then
            if findFirstChild5:GetAttribute("Action") == "" then
              if not findFirstChild5:GetAttribute("Debounce") then
                if findFirstChild5:GetAttribute("ReleasedShot") ~= false then
                  inputService.Shoot:FireServer({ Shoot = true, Input = "E" })
                  local now = os.clock()
                  local flag2 = false

                  while v3.alive and state.shoot.auto do
                    if v7.meterActive then
                      flag2 = true
                    end

                    if flag2 and not v7.meterActive then
                      break
                    end

                    if not flag2 and os.clock() - now > 2 then
                      break
                    end

                    if os.clock() - now > 8 then
                      break
                    end

                    task.wait(0.05)
                  end

                  local v10 = os.clock() + state.shoot.interval

                  while v3.alive and state.shoot.auto and os.clock() < v10 do
                    task.wait(0.05)
                  end
                end
              end
            end
          end
        end
      end
    end
  end
end)

local v11 = {
  lastDir = Vector3.zero,
  dodgeUntil = 0,
  dodgeDir = Vector3.zero,
  lastDribble = 0,
  lastShoot = 0,
  lastSteal = 0,
  blockAt = nil,
  sprinting = false,
  seed = math.random() * 100,
}

local v12 = {
  brightness = lighting.Brightness,
  ambient = lighting.Ambient,
  outdoor = lighting.OutdoorAmbient,
  clockTime = lighting.ClockTime,
}

local function f2(p7)
  if p7 then
    lighting.Brightness = 2
    lighting.Ambient = Color3.fromRGB(178, 178, 178)
    lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
    lighting.ClockTime = 14
  else
    lighting.Brightness = v12.brightness
    lighting.Ambient = v12.ambient
    lighting.OutdoorAmbient = v12.outdoor
    lighting.ClockTime = v12.clockTime
  end
end

getConnect(userInputService.InputBegan:Connect(function(input, p8)
  if p8 then
    return
  end

  if not state.green.enabled or not inputService then
    return
  end

  local tapKey = state.green.tapKey

  if not tapKey then
    return
  end

  local v13

  if typeof(tapKey) == "EnumItem" then
    if tapKey.EnumType == Enum.UserInputType then
      if input.UserInputType == tapKey then
        v13 = true
      end
    elseif input.KeyCode == tapKey then
      v13 = true
    end
  end

  if not v13 then
    return
  end

  if userInputService:GetFocusedTextBox() then
    return
  end

  local findFirstChild6 = getFindFirstChild()

  if not findFirstChild6 then
    return
  elseif v7.meterActive then
    return
  elseif findFirstChild6:GetAttribute("Action") ~= "" then
    return
  end

  if findFirstChild6:GetAttribute("Debounce") then
    return
  end

  inputService.Shoot:FireServer({ Shoot = true, Input = "E" })
end))

v4 = 0
local renderStepped = runService.RenderStepped

local connect2

connect2 = renderStepped:Connect(function()
  if not v3.alive then
    pcall(function() connect2:Disconnect() end)
    return
  end

  v4 = v4 + 1

  if v4 % 60 == 0 and game:GetAttribute("ZynPBGen") ~= v1 then
    v3.alive = false
    pcall(function() connect2:Disconnect() end)
    return
  end
end)

getConnect(connect2)

local function makeTextLabel()
  local v14 = gethui and gethui() or coreGui

  local ok2, result2 = pcall(function()
    local zynIntro = v14:FindFirstChild("ZynIntro")

    if zynIntro then
      zynIntro:Destroy()
    end

    local v15

    if type(getcustomasset) == "function" and type(readfile) == "function" then
      local ok3, customasset = pcall(getcustomasset, "zyn_logo.png")

      if not ok3 then
        pcall(function()
          if not isfile("zyn_logo.png") then
            writefile(
              "zyn_logo.png",
              readfile("C:\\Users\\Frlex\\Desktop\\Projects\\Rbx\\LoraLua\\Rivals\\build\\zyn_logo.png")
            )
          end
        end)

        ok3, customasset = pcall(getcustomasset, "zyn_logo.png")
      end

      if ok3 then
        v15 = customasset
      end
    end

    local zynIntro2 = Instance.new("ScreenGui")
    zynIntro2.Name = "ZynIntro"
    zynIntro2.IgnoreGuiInset = true
    zynIntro2.DisplayOrder = 10000
    zynIntro2.ResetOnSpawn = false

    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromScale(1, 1)
    frame.BackgroundColor3 = Color3.fromRGB(5, 5, 7)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Parent = zynIntro2

    local viewportSize = workspaceService.CurrentCamera
      and workspaceService.CurrentCamera.ViewportSize

    local vector = viewportSize
    vector = viewportSize or Vector2.new(1920, 1080)

    local rounded = math.floor(vector.Y * 0.56)
    local rounded2 = math.floor(rounded * 2.7627118644068)
    local label, label2, frame2

    if v15 then
      label = Instance.new("ImageLabel")
      label.Image = v15
      label.ImageColor3 = Color3.fromRGB(26, 26, 30)
      label.ScaleType = Enum.ScaleType.Fit

      frame2 = Instance.new("Frame")
      frame2.BackgroundTransparency = 1
      frame2.ClipsDescendants = true
      frame2.ZIndex = 3

      label2 = Instance.new("ImageLabel")
      label2.Image = v15
      label2.ImageColor3 = Color3.fromRGB(255, 255, 255)
      label2.ScaleType = Enum.ScaleType.Fit
    else
      label = Instance.new("TextLabel")
      label.Font = Enum.Font.GothamBlack
      label.TextSize = 100
      label.Text = "ZYN"
      label.TextColor3 = Color3.fromRGB(26, 26, 30)

      frame2 = Instance.new("Frame")
      frame2.BackgroundTransparency = 1
      frame2.ClipsDescendants = true
      frame2.ZIndex = 3

      label2 = Instance.new("TextLabel")
      label2.Font = Enum.Font.GothamBlack
      label2.TextSize = 100
      label2.Text = "ZYN"
      label2.TextColor3 = Color3.fromRGB(255, 255, 255)
    end

    label.AnchorPoint = Vector2.new(0.5, 0.5)
    label.Position = UDim2.new(0.5, 0, 0.47, 0)
    label.Size = UDim2.fromOffset(rounded2, rounded)
    label.BackgroundTransparency = 1
    label.ZIndex = 2
    label.Parent = frame

    if v15 then
      label.ImageTransparency = 1
    else
      label.TextTransparency = 1
    end

    frame2.AnchorPoint = Vector2.new(0.5, 1)
    frame2.Position = UDim2.new(0.5, 0, 0.47, rounded / 2)
    frame2.Size = UDim2.fromOffset(rounded2, 0)
    frame2.Parent = frame

    label2.AnchorPoint = Vector2.new(0, 1)
    label2.Position = UDim2.new(0, 0, 1, 0)
    label2.Size = UDim2.fromOffset(rounded2, rounded)
    label2.BackgroundTransparency = 1
    label2.ZIndex = 3
    label2.Parent = frame2

    zynIntro2.Parent = v14
    local v16 = tick()

    local connect3

    connect3 = runService.RenderStepped:Connect(function()
      local v17 = tick() - v16

      if v17 >= 3.95 or not zynIntro2.Parent then
        connect3:Disconnect()
        return
      end

      local clamped = math.clamp(v17 / 0.35, 0, 1)
      frame.BackgroundTransparency = 1 - clamped * 0.15

      if v15 then
        label.ImageTransparency = 1 - clamped
      else
        label.TextTransparency = 1 - clamped
      end

      local clamped2 = math.clamp((v17 - 0.35) / 2.6, 0, 1)
      local v18 = clamped2 * clamped2 * (3 - 2 * clamped2)
      frame2.Size = UDim2.fromOffset(rounded2, math.max(0, math.floor(rounded * v18 + 0.5)))
      local v19 = math.sin(v17 * 9)
      local v20 = math.sin(v17 * 5.3)
      label2.Position = UDim2.new(0, v19 * 8 * (1 - v18) + v20 * 2.5, 1, 0)

      if v17 > 3.4000000000000004 then
        local v21 = (v17 - 0.35 - 2.6 - 0.45) / 0.55
        frame.BackgroundTransparency = 0.85 + v21 * 0.15

        if v15 then
          label.ImageTransparency = v21
          label2.ImageTransparency = v21
        else
          label.TextTransparency = v21
          label2.TextTransparency = v21
        end
      end
    end)

    while zynIntro2.Parent and tick() - v16 < 4.05 do
      runService.RenderStepped:Wait()
    end
  end)

  if not ok2 then
    warn("[Zyn] intro skipped: " .. tostring(result2))
  end
end

makeTextLabel()

task.spawn(function()
  local text = "https://discord.gg/KTRX4dQFNM"

  local ok4, result3 = pcall(function()
    local v22 = gethui and gethui() or coreGui

    local zynDiscord = Instance.new("ScreenGui")
    zynDiscord.Name = "ZynDiscord"
    zynDiscord.IgnoreGuiInset = true
    zynDiscord.DisplayOrder = 9999
    zynDiscord.ResetOnSpawn = false

    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.fromScale(1, 1)
    textButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    textButton.BackgroundTransparency = 1
    textButton.Text = ""
    textButton.AutoButtonColor = false
    textButton.Parent = zynDiscord

    local frame3 = Instance.new("Frame")
    frame3.AnchorPoint = Vector2.new(0.5, 0.5)
    frame3.Position = UDim2.new(0.5, 0, 0.5, 30)
    frame3.Size = UDim2.fromOffset(340, 168)
    frame3.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    frame3.BackgroundTransparency = 0.05
    frame3.BorderSizePixel = 0
    frame3.Parent = zynDiscord

    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 12)
    uiCorner.Parent = frame3

    local uiStroke = Instance.new("UIStroke")
    uiStroke.Color = Color3.fromRGB(255, 255, 255)
    uiStroke.Transparency = 0.9
    uiStroke.Thickness = 1
    uiStroke.Parent = frame3

    local textLabel = Instance.new("TextLabel")
    textLabel.BackgroundTransparency = 1
    textLabel.Position = UDim2.fromOffset(0, 22)
    textLabel.Size = UDim2.new(1, 0, 0, 26)
    textLabel.Font = Enum.Font.GothamBlack
    textLabel.TextSize = 20
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.Text = "ZYN"
    textLabel.Parent = frame3

    local textLabel2 = Instance.new("TextLabel")
    textLabel2.BackgroundTransparency = 1
    textLabel2.Position = UDim2.fromOffset(0, 50)
    textLabel2.Size = UDim2.new(1, 0, 0, 16)
    textLabel2.Font = Enum.Font.Gotham
    textLabel2.TextSize = 12
    textLabel2.TextColor3 = Color3.fromRGB(170, 170, 178)
    textLabel2.Text = "Join the community - scripts, updates, support"
    textLabel2.Parent = frame3

    local frame4 = Instance.new("Frame")
    frame4.AnchorPoint = Vector2.new(0.5, 0)
    frame4.Position = UDim2.new(0.5, 0, 0, 80)
    frame4.Size = UDim2.fromOffset(300, 30)
    frame4.BackgroundColor3 = Color3.fromRGB(9, 9, 12)
    frame4.BackgroundTransparency = 0.2
    frame4.BorderSizePixel = 0
    frame4.Parent = frame3

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0, 7)
    uiCorner2.Parent = frame4

    local uiStroke2 = Instance.new("UIStroke")
    uiStroke2.Color = Color3.fromRGB(255, 255, 255)
    uiStroke2.Transparency = 0.92
    uiStroke2.Thickness = 1
    uiStroke2.Parent = frame4

    local textLabel3 = Instance.new("TextLabel")
    textLabel3.BackgroundTransparency = 1
    textLabel3.Position = UDim2.fromOffset(12, 0)
    textLabel3.Size = UDim2.new(1, -24, 1, 0)
    textLabel3.Font = Enum.Font.GothamMedium
    textLabel3.TextSize = 12
    textLabel3.TextColor3 = Color3.fromRGB(210, 210, 218)
    textLabel3.TextXAlignment = Enum.TextXAlignment.Left
    textLabel3.Text = text
    textLabel3.Parent = frame4

    local textButton2 = Instance.new("TextButton")
    textButton2.AnchorPoint = Vector2.new(0.5, 0)
    textButton2.Position = UDim2.new(0.5, 0, 0, 120)
    textButton2.Size = UDim2.fromOffset(300, 30)
    textButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textButton2.BackgroundTransparency = 0.06
    textButton2.BorderSizePixel = 0
    textButton2.Font = Enum.Font.GothamBold
    textButton2.TextSize = 13
    textButton2.TextColor3 = Color3.fromRGB(12, 12, 15)
    textButton2.Text = "Copy Discord Link"
    textButton2.AutoButtonColor = true
    textButton2.Parent = frame3

    local uiCorner3 = Instance.new("UICorner")
    uiCorner3.CornerRadius = UDim.new(0, 7)
    uiCorner3.Parent = textButton2

    local textButton3 = Instance.new("TextButton")
    textButton3.AnchorPoint = Vector2.new(1, 0)
    textButton3.Position = UDim2.new(1, -10, 0, 10)
    textButton3.Size = UDim2.fromOffset(22, 22)
    textButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textButton3.BackgroundTransparency = 0.92
    textButton3.BorderSizePixel = 0
    textButton3.Font = Enum.Font.GothamBold
    textButton3.TextSize = 13
    textButton3.TextColor3 = Color3.fromRGB(200, 200, 206)
    textButton3.Text = "X"
    textButton3.AutoButtonColor = true
    textButton3.Parent = frame3

    local uiCorner4 = Instance.new("UICorner")
    uiCorner4.CornerRadius = UDim.new(0, 6)
    uiCorner4.Parent = textButton3

    local flag3 = false

    local function f3()
      if flag3 then
        return
      end

      flag3 = true

      local create = tweenService:Create(textButton, TweenInfo.new(0.18), {
        BackgroundTransparency = 1,
      })

      local create2 = tweenService:Create(frame3, TweenInfo.new(
        0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In
      ), { Position = UDim2.new(0.5, 0, 0.5, 20) })

-- https://leakd.fr
      create:Play()

      create2:Play()
      create2.Completed:Wait()

      zynDiscord:Destroy()
    end

    textButton2.MouseButton1Click:Connect(function()
      pcall(function() (setclipboard or toclipboard or function() end)(text) end)
      textButton2.Text = "Copied!"

      task.delay(1.4, function()
        if textButton2.Parent then
          textButton2.Text = "Copy Discord Link"
        end
      end)
    end)

    textButton3.MouseButton1Click:Connect(f3)
    textButton.MouseButton1Click:Connect(f3)
    zynDiscord.Parent = v22

    tweenService:Create(textButton, TweenInfo.new(0.25), {
      BackgroundTransparency = 0.45,
    }):Play()

    tweenService:Create(frame3, TweenInfo.new(
      0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out
    ), { Position = UDim2.new(0.5, 0, 0.5, 0) }):Play()
  end)

  if not ok4 then
    warn("[Zyn] discord popup skipped: " .. tostring(result3))
  end
end)

instance = v5.new({
  name = "Zyn",
  watermark = "Zyn Scripts | Practice Basketball",
  toggleKey = Enum.KeyCode.RightShift,
  scale = 1,
})

local tab = instance:Tab({ id = "shooting", icon = "crosshair", title = "Shooting" })

local category = tab:Category({ id = "green", label = "Auto Green" })

category:Toggle({
  id = "green_enabled",
  label = "Auto Green",
  description = "Releases your shot at the perfect point of the meter - works on manual E shots and auto shoot",
  default = false,
  changed = function(enabled) state.green.enabled = enabled end,
})

category:Toggle({
  id = "green_autocal",
  label = "Auto Calibrate",
  description = "Learns the release point from each graded shot (handles ping and meter changes)",
  default = true,
  changed = function(autoCal) state.green.autoCal = autoCal end,
})

category:Slider({
  id = "green_target",
  label = "Release Point",
  min = 0.6,
  max = 1.45,
  step = 0.005,
  default = 1.05,
  format = function(p9) return string.format("%.3f", p9) end,
  changed = function(target2) state.green.target = target2 end,
})

category:Slider({
  id = "green_pingcomp",
  label = "Ping Compensation",
  min = 0,
  max = 0.3,
  step = 0.005,
  default = 0,
  format = function(p10) return string.format("%.3f fill", p10) end,
  changed = function(pingComp) state.green.pingComp = pingComp end,
})

category:Toggle({
  id = "green_notify",
  label = "Shot Feedback Toasts",
  default = false,
  changed = function(notify) state.green.notify = notify end,
})

category:Keybind({
  id = "green_tapkey",
  label = "One-Tap Shot Key",
  description = "Press once - the shot starts and auto green releases it. Use a key that is NOT your in-game shoot key",
  default = "G",
  changed = function(_, tapKey2) state.green.tapKey = tapKey2 end,
})

local category2 = tab:Category({ id = "autoshoot", label = "Auto Shoot" })

category2:Toggle({
  id = "shoot_auto",
  label = "Auto Shoot",
  description = "Shoots on a loop; auto green times every release",
  default = false,
  changed = function(auto) state.shoot.auto = auto end,
})

category2:Slider({
  id = "shoot_interval",
  label = "Shot Interval",
  min = 0.2,
  max = 5,
  step = 0.1,
  default = 0.6,
  format = function(p11) return string.format("%.1fs", p11) end,
  changed = function(interval) state.shoot.interval = interval end,
})

local tab2 = instance:Tab({ id = "play", icon = "player", title = "Play" })

local category3 = tab2:Category({ id = "spot", label = "Court Spot" })

category3:Button({
  id = "spot_set",
  label = "Set Spot Here",
  text = "Set Spot",
  onClick = function()
    local humanoidRootPart = getHumanoidRootPart()

    if humanoidRootPart then
      state.play.spot = humanoidRootPart.Position
      instance:Notify({ title = "Play", text = "Spot saved", duration = 2 })
    end
  end,
})

category3:Toggle({
  id = "spot_return",
  label = "Stay On Spot",
  description = "Walks back to your spot between shots; holds still while shooting",
  default = false,
  changed = function(returnToSpot) state.play.returnToSpot = returnToSpot end,
})

category3:Slider({
  id = "spot_range",
  label = "Spot Tolerance",
  min = 0.5,
  max = 5,
  step = 0.1,
  default = 1.6,
  format = function(p12) return string.format("%.1f studs", p12) end,
  changed = function(spotRange) state.play.spotRange = spotRange end,
})

tab2:Category({ id = "movement", label = "Movement" }):Toggle({
  id = "autosprint",
  label = "Auto Sprint",
  description = "Always sprinting",
  default = false,
  changed = function(autoSprint)
    state.move.autoSprint = autoSprint

    if not autoSprint then
      pcall(function() inputService.Sprint:FireServer(false) end)
    end
  end,
})

local category4 = tab2:Category({ id = "defense", label = "Defense Bot" })

category4:Toggle({
  id = "def_steal",
  label = "Auto Steal",
  description = "Pokes the ball when a ball handler is in range",
  default = false,
  changed = function(autoSteal) state.defense.autoSteal = autoSteal end,
})

category4:Slider({
  id = "def_stealrange",
  label = "Steal Range",
  min = 3,
  max = 12,
  step = 0.5,
  default = 7,
  format = function(p13) return string.format("%.1f studs", p13) end,
  changed = function(stealRange) state.defense.stealRange = stealRange end,
})

category4:Toggle({
  id = "def_block",
  label = "Auto Block",
  description = "Jumps to contest when a nearby opponent starts a shot",
  default = false,
  changed = function(autoBlock) state.defense.autoBlock = autoBlock end,
})

category4:Slider({
  id = "def_blockrange",
  label = "Block Range",
  min = 3,
  max = 15,
  step = 0.5,
  default = 9,
  format = function(p14) return string.format("%.1f studs", p14) end,
  changed = function(blockRange) state.defense.blockRange = blockRange end,
})

category4:Slider({
  id = "def_blockdelay",
  label = "Block Delay",
  min = 0,
  max = 0.4,
  step = 0.01,
  default = 0.15,
  format = function(p15) return string.format("%d ms", math.floor(p15 * 1000 + 0.5)) end,
  changed = function(blockDelay) state.defense.blockDelay = blockDelay end,
})

category4:Toggle({
  id = "def_guard",
  label = "Guard Nearest",
  description = "Sticks to the closest opponent",
  default = false,
  changed = function(guard) state.defense.guard = guard end,
})

category4:Slider({
  id = "def_guardrange",
  label = "Guard Range",
  min = 5,
  max = 40,
  step = 1,
  default = 20,
  format = function(p16) return string.format("%d studs", p16) end,
  changed = function(guardRange) state.defense.guardRange = guardRange end,
})

local category5 = tab2:Category({ id = "autoplay", label = "Auto Play" })

category5:Toggle({
  id = "ap_enabled",
  label = "Auto Play Bot",
  description = "Plays the game for you: drives to the rim, dodges defenders, greens the release, presses the ball handler and rebounds",
  default = false,
  changed = function(enabled2)
    state.autoplay.enabled = enabled2

    if not enabled2 then
      pcall(function()
        inputService.MoveDirection:FireServer(Vector3.zero)

        if v11.sprinting then
          v11.sprinting = false
          inputService.Sprint:FireServer(false)
        end
      end)
    end
  end,
})

category5:Slider({
  id = "ap_shootrange",
  label = "Shoot Range",
  min = 8,
  max = 30,
  step = 1,
  default = 17,
  format = function(p17) return string.format("%d studs", p17) end,
  changed = function(shootRange) state.autoplay.shootRange = shootRange end,
})

category5:Slider({
  id = "ap_dodgerange",
  label = "Dodge Trigger",
  min = 3,
  max = 8,
  step = 0.25,
  default = 5,
  format = function(p18) return string.format("%.2f studs", p18) end,
  changed = function(dodgeRange) state.autoplay.dodgeRange = dodgeRange end,
})

local tab3 = instance:Tab({ id = "misc", icon = "gear", title = "Misc" })

local category6 = tab3:Category({ id = "visual", label = "Visuals" })

category6:Toggle({
  id = "fullbright",
  label = "Fullbright",
  default = false,
  changed = function(fullbright)
    state.misc.fullbright = fullbright
    f2(fullbright)
  end,
})

category6:Toggle({
  id = "fov_enabled",
  label = "Custom FOV",
  default = false,
  changed = function(fovEnabled) state.misc.fovEnabled = fovEnabled end,
})

category6:Slider({
  id = "fov_value",
  label = "FOV",
  min = 30,
  max = 120,
  step = 1,
  default = 70,
  format = function(p19) return string.format("%d deg", p19) end,
  changed = function(fov) state.misc.fov = fov end,
})

local category7 = tab3:Category({ id = "camera", label = "Camera" })

category7:Toggle({
  id = "thirdperson",
  label = "Third Person Zoom",
  default = false,
  changed = function(thirdPerson) state.misc.thirdPerson = thirdPerson end,
})

category7:Slider({
  id = "tp_distance",
  label = "Zoom Distance",
  min = 4,
  max = 40,
  step = 0.5,
  default = 13,
  format = function(p20) return string.format("%.1f studs", p20) end,
  changed = function(tpZ) state.misc.tpZ = tpZ end,
})

local category8 = tab3:Category({ id = "player", label = "Player" })

category8:Toggle({
  id = "infstamina",
  label = "Infinite Stamina",
  description = "Stamina meter never drains",
  default = false,
  changed = function(infStamina) state.misc.infStamina = infStamina end,
})

category8:Toggle({
  id = "antiafk",
  label = "Anti-AFK",
  default = false,
  changed = function(antiAfk) state.misc.antiAfk = antiAfk end,
})

local tab4 = instance:Tab({ id = "settings", icon = "gear", title = "Settings" })
local options = { "default" }

local function f4()
  local seen = {}

  for i = #options, 1, -1 do
    options[i] = nil
  end

  if listfiles then
    for _, value in ipairs(listfiles("ZynPB")) do
      local json = tostring(value):match("([^/\\]+)%.json$")

      if json and not seen[json] then
        seen[json] = true
        options[#options + 1] = json
      end
    end
  end

  if #options == 0 then
    options[1] = "default"
  end

  table.sort(options)
end

local function f5(map)
  if typeof(map) == "Color3" then
    return {
      __color = true,
      r = map.R,
      g = map.G,
      b = map.B,
    }
  end

  if type(map) == "table" then
    local v23 = {}

    for key2, value2 in pairs(map) do
      v23[key2] = f5(value2)
    end

    return v23
  end

  if type(map) == "boolean" or type(map) == "number" or type(map) == "string" then
    return map
  end

  return nil
end

local function f6(configName, p21)
  if not writefile then
    if not p21 then
      instance:Notify({ title = "Settings", text = "writefile not available", duration = 4 })
    end

    return false
  end

  local v24 = {}

  for key3, value3 in pairs(instance.registry) do
    local ok5, result4 = pcall(function() return value3:Get() end)

    if ok5 then
      local v25 = f5(result4)

      if v25 ~= nil then
        v24[key3] = v25
      end
    end
  end

  local ok6 = pcall(function()
    writefile("ZynPB" .. "/" .. configName .. ".json", httpService:JSONEncode(v24))
  end)

  if not p21 then
    instance:Notify({
      title = "Settings",
      text = ok6 and "Saved '" .. configName .. "'" or "Save failed",
      duration = 3,
    })
  end

  if configName ~= "__auto" then
    f4()
  end

  return ok6
end

local f7

local function f8(selected, p22)
  if not (readfile and isfile) then
    if not p22 then
      instance:Notify({ title = "Settings", text = "readfile not available", duration = 4 })
    end

    return
  end

  local v26 = "ZynPB" .. "/" .. selected .. ".json"

  if not isfile(v26) then
    if not p22 then
      instance:Notify({
        title = "Settings",
        text = "No config named '" .. selected .. "'",
        duration = 4,
      })
    end

    return
  end

  local ok7, result5 = pcall(function() return httpService:JSONDecode(readfile(v26)) end)

  if not ok7 or type(result5) ~= "table" then
    if not p22 then
      instance:Notify({ title = "Settings", text = "Config is corrupted", duration = 4 })
    end

    return
  end

  for key4, value4 in pairs(result5) do
    local v27 = instance.registry[key4]

    if v27 and v27.Set then
      pcall(function() v27:Set(f7(value4)) end)
    end
  end

  if not p22 then
    instance:Notify({ title = "Settings", text = "Loaded '" .. selected .. "'", duration = 3 })
  end
end

function f7(map2)
  if type(map2) == "table" then
    if map2.__color then
      return Color3.new(map2.r, map2.g, map2.b)
    end

    local v28 = {}

    for key5, value5 in pairs(map2) do
      v28[key5] = f7(value5)
    end

    return v28
  end

  return map2
end

f4()
state.settings = { configName = "default", selected = options[1] }

local category9 = tab4:Category({ id = "configs", label = "Configs" })

category9:Input({
  id = "cfg_name",
  label = "Config Name",
  placeholder = "default",
  default = "default",
  changed = function(configName2) state.settings.configName = configName2 end,
})

category9:Button({
  id = "cfg_save",
  label = "Save Current",
  text = "Save",
  onClick = function()
    local configName3 = state.settings.configName

    if not configName3 or configName3 == "" then
      configName3 = "default"
    end

    f6(configName3)
  end,
})

category9:Dropdown({
  id = "cfg_list",
  label = "Saved Configs",
  options = options,
  default = options[1],
  changed = function(selected2) state.settings.selected = selected2 end,
})

category9:Button({
  id = "cfg_load",
  label = "Load Selected",
  text = "Load",
  onClick = function() f8(state.settings.selected or "default") end,
})

category9:Button({
  id = "cfg_delete",
  label = "Delete Selected",
  text = "Delete",
  variant = "danger",
  onClick = function()
    local selected3 = state.settings.selected

    if delfile and selected3 then
      pcall(function() delfile("ZynPB" .. "/" .. selected3 .. ".json") end)

      instance:Notify({
        title = "Settings",
        text = "Deleted '" .. tostring(selected3) .. "'",
        duration = 3,
      })

      f4()
    end
  end,
})

local category10 = tab4:Category({ id = "menu", label = "Menu" })

category10:Keybind({
  id = "menu_key",
  label = "Menu Toggle Key",
  default = "RightShift",
  changed = function(_, p23)
    if p23 and typeof(p23) == "EnumItem" then
      instance.toggleKey = p23
    end
  end,
})

category10:Button({
  id = "menu_unload",
  label = "Unload Zyn",
  text = "Unload",
  variant = "danger",
  onClick = function() local zynPB2 = getgenv().ZynPB end,
})

pcall(function()
  localPlayer.OnTeleport:Connect(function(p24)
    if p24 == Enum.TeleportState.InProgress then
      pcall(function() f6("__auto", true) end)
    end
  end)
end)

task.defer(function()
  task.wait(0.5)

  if isfile and isfile("ZynPB/__auto.json") then
    f8("__auto", true)
    instance:Notify({ title = "Zyn", text = "Restored your setup", duration = 3 })
  end
end)

local cameraMinZoomDistance, cameraMaxZoomDistance

getgenv().ZynPB = {
  cleanup = function()
    v3.alive = false

    for _, value6 in ipairs(v3.connections) do
      pcall(function() value6:Disconnect() end)
    end

    v3.connections = {}

    pcall(function() f2(false) end)

    pcall(function()
      state.misc.thirdPerson = false

      if cameraMinZoomDistance then
        localPlayer.CameraMinZoomDistance = cameraMinZoomDistance
      end

      if cameraMaxZoomDistance then
        localPlayer.CameraMaxZoomDistance = cameraMaxZoomDistance
      end
    end)

    pcall(function() inputService.MoveDirection:FireServer(Vector3.zero) end)
    pcall(function() inputService.Sprint:FireServer(false) end)

    pcall(function()
      local findFirstChild7 = getFindFirstChild()

      if findFirstChild7 and findFirstChild7:GetAttribute("Action") == "Shooting" then
        inputService.Shoot:FireServer({ Shoot = false, Input = "E" })
      end
    end)

    pcall(function() instance:Destroy() end)

    getgenv().ZynPB = nil
  end,
  state = state,
}

instance:Notify({
  title = "Zyn",
  text = "Practice Basketball loaded  ·  RightShift to toggle",
  duration = 5,
})

print("[Zyn] Practice Basketball loaded")
return true

-- https://leakd.fr
