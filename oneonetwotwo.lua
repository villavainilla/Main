local Library = (function()
local Library = {}

local IS_PREMIUM = true
local VERSION = "v1.26"

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")

local icons = {
    ["house"] = "132030716806449",
    ["settings"] = "120402004262947",
    ["shopping-cart"] = "121923563558649",
    ["shield-check"] = "94524025299930",
    ["backpack"] = "76035820375083",
    ["play"] = "91720920949056",
    ["calendar-clock"] = "139445965087934",
    ["list"] = "89290181854662",
    ["copy"] = "76562599788196",
    ["checkmark"] = "83978311341744",
    ["star"] = "99844976416330",
    ["star-plus"] = "135872833628774",
    ["star-minus"] = "96398357762818",
    ["users"] = "92484944050385",
}

local THEME = {
    Card = Color3.fromRGB(21, 21, 29),
    Element = Color3.fromRGB(29, 29, 40),
    ElementHover = Color3.fromRGB(38, 38, 52),
    Stroke = Color3.fromRGB(40, 40, 55),
    Text = Color3.fromRGB(242, 242, 249),
    SubText = Color3.fromRGB(176, 176, 192),
    Muted = Color3.fromRGB(116, 116, 136),
    Accent = Color3.fromRGB(143, 117, 255),
    AccentDark = Color3.fromRGB(88, 101, 242),
}
local ACCENT = THEME.Accent
local FAVORITE_COLOR = Color3.fromRGB(255, 200, 60) -- Favorites tab (when selected)
local STAR_ADD_COLOR = Color3.fromRGB(84, 220, 128) -- star-plus (green)
local STAR_REMOVE_COLOR = Color3.fromRGB(240, 82, 98) -- star-minus (red)
local UI_FONT_FAMILY = Font.fromEnum(Enum.Font.Ubuntu).Family
local function UIFont(weight)
    return Font.new(UI_FONT_FAMILY, weight or Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end

local function Tween(object, properties, duration, style, direction)
    local tween = TweenService:Create(
        object,
        TweenInfo.new(duration or 0.18, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out),
        properties
    )
    tween:Play()
    return tween
end

local function AddStroke(parent, color, thickness, transparency)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or THEME.Stroke
    stroke.Thickness = thickness or 1
    stroke.Transparency = transparency or 0
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = parent
    return stroke
end

-- Gradient fill: the object's BackgroundColor3 must be white for the colours to show as-is
local function AccentGradient(parent, rotation)
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(THEME.Accent, THEME.AccentDark)
    gradient.Rotation = rotation or 0
    gradient.Parent = parent
    return gradient
end

-- [ 1. DESTROY PREVIOUS INSTANCE ] --
local uiName = "AJHubPolaris"
if CoreGui:FindFirstChild(uiName) then
    CoreGui[uiName]:Destroy()
end

-- [ 2. DRAGGING UTILITY ] --
-- Returns the top-left position closest to `topLeft` that keeps the whole frame inside `bounds`
local function ClampTopLeft(frame, bounds, topLeft)
    local origin = bounds.AbsolutePosition
    local room = bounds.AbsoluteSize - frame.AbsoluteSize
    return Vector2.new(
        origin.X + math.clamp(topLeft.X - origin.X, 0, math.max(0, room.X)),
        origin.Y + math.clamp(topLeft.Y - origin.Y, 0, math.max(0, room.Y))
    )
end

-- isSmart() -> boolean. When true the drag is eased and the frame can never leave `bounds`.
local function MakeDraggable(dragPoint, mainFrame, bounds, isSmart)
    local dragState = { WasDragged = false }
    local activeDrag = false

    dragPoint.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if activeDrag then
                return
            end

            activeDrag = true
            dragState.WasDragged = false
            local dragStart = input.Position
            local startPos = mainFrame.Position
            local startTopLeft = mainFrame.AbsolutePosition
            local targetPos = startPos
            local inputChangedConnection
            local inputEndedConnection
            local renderConnection

            local function finishDrag()
                if not activeDrag then
                    return
                end
                activeDrag = false
                mainFrame.Position = targetPos
                inputChangedConnection:Disconnect()
                inputEndedConnection:Disconnect()
                renderConnection:Disconnect()
            end

            inputChangedConnection = UserInputService.InputChanged:Connect(function(changedInput)
                if changedInput.UserInputType == Enum.UserInputType.MouseMovement
                    or changedInput.UserInputType == Enum.UserInputType.Touch then
                    local delta = changedInput.Position - dragStart
                    if delta.Magnitude > 4 then
                        dragState.WasDragged = true
                    end
                    local shift = Vector2.new(delta.X, delta.Y)
                    if isSmart and isSmart() then
                        shift = ClampTopLeft(mainFrame, bounds, startTopLeft + shift) - startTopLeft
                    end
                    targetPos = UDim2.new(
                        startPos.X.Scale,
                        startPos.X.Offset + shift.X,
                        startPos.Y.Scale,
                        startPos.Y.Offset + shift.Y
                    )
                end
            end)

            inputEndedConnection = UserInputService.InputEnded:Connect(function(endedInput)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 and endedInput.UserInputType == Enum.UserInputType.MouseButton1)
                    or (input.UserInputType == Enum.UserInputType.Touch and endedInput == input) then
                    finishDrag()
                end
            end)

            renderConnection = RunService.RenderStepped:Connect(function(deltaTime)
                if isSmart and isSmart() then
                    local alpha = 1 - math.exp(-20 * deltaTime)
                    mainFrame.Position = mainFrame.Position:Lerp(targetPos, alpha)
                else
                    mainFrame.Position = targetPos
                end
            end)
        end
    end)

    return dragState
end

-- [ 3. MAIN WINDOW ] --
function Library:CreateWindow(hubName)
    local Window = {}
    Window.NoSaveControls = {}
    Window.SaveOnlyTabs = nil -- when set: {[tabName] = true}, controls of other tabs are not saved
    local firstTab = true
    local loadingItems = {}
    local loadingFinishing = false
    local Restoring = false -- true while saved settings are being re-applied (mutes notifications / saving)
    local ApplySavedConfig -- assigned in the SAVING section below

    local OnLoadingItem -- assigned once the loading card exists (live "Building ..." text)

    local function RegisterLoadingItem(itemType, itemName)
        local item = {Type = itemType, Name = tostring(itemName)}
        table.insert(loadingItems, item)
        if OnLoadingItem then
            OnLoadingItem(item)
        end
    end
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = uiName
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    -- invisible full-screen frame: the area Smart Dragging keeps the window inside
    local BoundsFrame = Instance.new("Frame")
    BoundsFrame.Name = "Bounds"
    BoundsFrame.Parent = ScreenGui
    BoundsFrame.BackgroundTransparency = 1
    BoundsFrame.BorderSizePixel = 0
    BoundsFrame.Active = false
    BoundsFrame.Size = UDim2.new(1, 0, 1, 0)

    local LoadingOverlay = Instance.new("Frame")
    LoadingOverlay.Name = "LoadingOverlay"
    LoadingOverlay.Parent = ScreenGui
    LoadingOverlay.Size = UDim2.new(1, 0, 1, 0)
    LoadingOverlay.BackgroundColor3 = Color3.fromRGB(4, 4, 8)
    LoadingOverlay.BackgroundTransparency = 1
    LoadingOverlay.BorderSizePixel = 0
    LoadingOverlay.Active = true -- blocks clicks while the UI is loading
    LoadingOverlay.ZIndex = 100
    TweenService:Create(LoadingOverlay, TweenInfo.new(0.35), {BackgroundTransparency = 0.4}):Play()

    local LoadingCard = Instance.new("CanvasGroup")
    LoadingCard.Name = "LoadingCard"
    LoadingCard.Parent = LoadingOverlay
    LoadingCard.AnchorPoint = Vector2.new(0.5, 0.5)
    LoadingCard.Position = UDim2.new(0.5, 0, 0.5, 0)
    LoadingCard.Size = UDim2.new(0, 420, 0, 176)
    LoadingCard.BackgroundColor3 = THEME.Card
    LoadingCard.BorderSizePixel = 0
    LoadingCard.GroupTransparency = 1
    LoadingCard.ZIndex = 101
    Instance.new("UICorner", LoadingCard).CornerRadius = UDim.new(0, 16)
    AddStroke(LoadingCard, THEME.Stroke, 1)
    local LoadingCardScale = Instance.new("UIScale")
    LoadingCardScale.Scale = 0.94
    LoadingCardScale.Parent = LoadingCard
    TweenService:Create(LoadingCard, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {GroupTransparency = 0}):Play()
    TweenService:Create(LoadingCardScale, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Scale = 1}):Play()

    -- accent line along the top edge
    local LoadingTopLine = Instance.new("Frame")
    LoadingTopLine.Name = "TopLine"
    LoadingTopLine.Parent = LoadingCard
    LoadingTopLine.Size = UDim2.new(1, 0, 0, 3)
    LoadingTopLine.BackgroundColor3 = Color3.new(1, 1, 1)
    LoadingTopLine.BorderSizePixel = 0
    LoadingTopLine.ZIndex = 102
    AccentGradient(LoadingTopLine, 0)

    -- spinner: a faint ring with a bright arc that keeps turning
    local SpinnerTrack = Instance.new("Frame")
    SpinnerTrack.Name = "SpinnerTrack"
    SpinnerTrack.Parent = LoadingCard
    SpinnerTrack.Position = UDim2.new(0, 22, 0, 26)
    SpinnerTrack.Size = UDim2.new(0, 36, 0, 36)
    SpinnerTrack.BackgroundTransparency = 1
    SpinnerTrack.ZIndex = 102
    Instance.new("UICorner", SpinnerTrack).CornerRadius = UDim.new(1, 0)
    AddStroke(SpinnerTrack, THEME.Accent, 3, 0.82)

    local Spinner = Instance.new("Frame")
    Spinner.Name = "Spinner"
    Spinner.Parent = LoadingCard
    Spinner.Position = UDim2.new(0, 22, 0, 26)
    Spinner.Size = UDim2.new(0, 36, 0, 36)
    Spinner.BackgroundTransparency = 1
    Spinner.ZIndex = 103
    Instance.new("UICorner", Spinner).CornerRadius = UDim.new(1, 0)
    local SpinnerStroke = AddStroke(Spinner, THEME.Accent, 3, 0)
    local SpinnerGradient = Instance.new("UIGradient")
    SpinnerGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0),
        NumberSequenceKeypoint.new(0.4, 0.1),
        NumberSequenceKeypoint.new(0.55, 1),
        NumberSequenceKeypoint.new(1, 1),
    })
    SpinnerGradient.Parent = SpinnerStroke
    TweenService:Create(
        SpinnerGradient,
        TweenInfo.new(0.9, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
        {Rotation = 360}
    ):Play()

    local LoadingTitle = Instance.new("TextLabel")
    LoadingTitle.Name = "LoadingTitle"
    LoadingTitle.Parent = LoadingCard
    LoadingTitle.BackgroundTransparency = 1
    LoadingTitle.Position = UDim2.new(0, 72, 0, 24)
    LoadingTitle.Size = UDim2.new(1, -94, 0, 22)
    LoadingTitle.FontFace = UIFont(Enum.FontWeight.Bold)
    LoadingTitle.Text = hubName or "Polaris"
    LoadingTitle.TextColor3 = Color3.fromRGB(245, 245, 250)
    LoadingTitle.TextSize = 18
    LoadingTitle.TextXAlignment = Enum.TextXAlignment.Left
    LoadingTitle.TextTruncate = Enum.TextTruncate.AtEnd
    LoadingTitle.ZIndex = 102

    local LoadingSub = Instance.new("TextLabel")
    LoadingSub.Name = "LoadingSub"
    LoadingSub.Parent = LoadingCard
    LoadingSub.BackgroundTransparency = 1
    LoadingSub.Position = UDim2.new(0, 72, 0, 46)
    LoadingSub.Size = UDim2.new(1, -94, 0, 16)
    LoadingSub.FontFace = UIFont(Enum.FontWeight.Regular)
    LoadingSub.Text = "Preparing interface..."
    LoadingSub.TextColor3 = THEME.SubText
    LoadingSub.TextSize = 11
    LoadingSub.TextXAlignment = Enum.TextXAlignment.Left
    LoadingSub.ZIndex = 102

    local LoadingStatus = Instance.new("TextLabel")
    LoadingStatus.Name = "LoadingStatus"
    LoadingStatus.Parent = LoadingCard
    LoadingStatus.BackgroundTransparency = 1
    LoadingStatus.Position = UDim2.new(0, 22, 0, 90)
    LoadingStatus.Size = UDim2.new(1, -92, 0, 16)
    LoadingStatus.FontFace = UIFont(Enum.FontWeight.Medium)
    LoadingStatus.Text = "Starting..."
    LoadingStatus.TextColor3 = THEME.Text
    LoadingStatus.TextSize = 12
    LoadingStatus.TextXAlignment = Enum.TextXAlignment.Left
    LoadingStatus.TextTruncate = Enum.TextTruncate.AtEnd
    LoadingStatus.ZIndex = 102

    local LoadingPercent = Instance.new("TextLabel")
    LoadingPercent.Name = "LoadingPercent"
    LoadingPercent.Parent = LoadingCard
    LoadingPercent.BackgroundTransparency = 1
    LoadingPercent.AnchorPoint = Vector2.new(1, 0)
    LoadingPercent.Position = UDim2.new(1, -22, 0, 90)
    LoadingPercent.Size = UDim2.new(0, 60, 0, 16)
    LoadingPercent.FontFace = UIFont(Enum.FontWeight.Bold)
    LoadingPercent.Text = ""
    LoadingPercent.TextColor3 = THEME.Accent
    LoadingPercent.TextSize = 12
    LoadingPercent.TextXAlignment = Enum.TextXAlignment.Right
    LoadingPercent.ZIndex = 102

    local LoadingTrack = Instance.new("Frame")
    LoadingTrack.Name = "LoadingTrack"
    LoadingTrack.Parent = LoadingCard
    LoadingTrack.Position = UDim2.new(0, 22, 0, 114)
    LoadingTrack.Size = UDim2.new(1, -44, 0, 8)
    LoadingTrack.BackgroundColor3 = THEME.Element
    LoadingTrack.BorderSizePixel = 0
    LoadingTrack.ClipsDescendants = true
    LoadingTrack.ZIndex = 102
    Instance.new("UICorner", LoadingTrack).CornerRadius = UDim.new(1, 0)

    local LoadingFill = Instance.new("Frame")
    LoadingFill.Name = "LoadingFill"
    LoadingFill.Parent = LoadingTrack
    LoadingFill.Size = UDim2.new(0, 0, 1, 0)
    LoadingFill.BackgroundColor3 = Color3.new(1, 1, 1)
    AccentGradient(LoadingFill, 0)
    LoadingFill.BorderSizePixel = 0
    LoadingFill.ZIndex = 103
    Instance.new("UICorner", LoadingFill).CornerRadius = UDim.new(1, 0)

    -- while the UI is still being built the total is unknown: a bar slides back and forth instead
    local LoadingRunner = Instance.new("Frame")
    LoadingRunner.Name = "LoadingRunner"
    LoadingRunner.Parent = LoadingTrack
    LoadingRunner.Size = UDim2.new(0.35, 0, 1, 0)
    LoadingRunner.Position = UDim2.new(-0.35, 0, 0, 0)
    LoadingRunner.BackgroundColor3 = Color3.new(1, 1, 1)
    LoadingRunner.BorderSizePixel = 0
    LoadingRunner.ZIndex = 103
    AccentGradient(LoadingRunner, 0)
    Instance.new("UICorner", LoadingRunner).CornerRadius = UDim.new(1, 0)
    TweenService:Create(
        LoadingRunner,
        TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1),
        {Position = UDim2.new(1, 0, 0, 0)}
    ):Play()

    local LoadingFooter = Instance.new("TextLabel")
    LoadingFooter.Name = "LoadingFooter"
    LoadingFooter.Parent = LoadingCard
    LoadingFooter.BackgroundTransparency = 1
    LoadingFooter.Position = UDim2.new(0, 22, 1, -30)
    LoadingFooter.Size = UDim2.new(1, -44, 0, 14)
    LoadingFooter.FontFace = UIFont(Enum.FontWeight.Regular)
    LoadingFooter.Text = "Polaris UI " .. tostring(VERSION)
    LoadingFooter.TextColor3 = THEME.Muted
    LoadingFooter.TextSize = 10
    LoadingFooter.TextXAlignment = Enum.TextXAlignment.Left
    LoadingFooter.ZIndex = 102

    local function LoadingLabel(item)
        return item.Type == "Tab" and (item.Name .. " Tab") or (item.Type .. ": " .. item.Name)
    end

    -- live update while the script is creating tabs / sections / controls
    OnLoadingItem = function(item)
        LoadingStatus.Text = "Building " .. LoadingLabel(item)
        LoadingSub.Text = string.format("Building interface  -  %d elements", #loadingItems)
    end

    local function FadeOutLoadingOverlay()
        local fadeInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        TweenService:Create(LoadingOverlay, fadeInfo, {BackgroundTransparency = 1}):Play()
        TweenService:Create(LoadingCard, fadeInfo, {GroupTransparency = 1}):Play()
        TweenService:Create(LoadingCardScale, fadeInfo, {Scale = 1.04}):Play()
        task.wait(0.3)
        if LoadingOverlay.Parent then
            LoadingOverlay:Destroy()
        end
    end

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = Color3.new(1, 1, 1)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.Size = UDim2.new(0, 760, 0, 480)
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    MainFrame.ClipsDescendants = false -- the glow rings below sit outside the window
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)
    AddStroke(MainFrame, THEME.Stroke, 1)
    local mainGradient = Instance.new("UIGradient")
    mainGradient.Color = ColorSequence.new(Color3.fromRGB(17, 17, 24), Color3.fromRGB(11, 11, 16))
    mainGradient.Rotation = 90
    mainGradient.Parent = MainFrame

    -- Glow: stacked, fading outline rings just outside the window (no image assets needed)
    local GLOW_RINGS = 10
    local GLOW_STEP = 3
    for i = 1, GLOW_RINGS do
        local expand = i * GLOW_STEP
        local ring = Instance.new("Frame")
        ring.Name = "GlowRing" .. i
        ring.Parent = MainFrame
        ring.BackgroundTransparency = 1
        ring.BorderSizePixel = 0
        ring.AnchorPoint = Vector2.new(0.5, 0.5)
        ring.Position = UDim2.new(0.5, 0, 0.5, 0)
        ring.Size = UDim2.new(1, expand * 2, 1, expand * 2)
        ring.ZIndex = 0
        Instance.new("UICorner", ring).CornerRadius = UDim.new(0, 14 + expand)

        local baseTransparency = 0.8 + (i - 1) * 0.02
        local ringStroke = AddStroke(ring, THEME.Accent, GLOW_STEP + 1, baseTransparency)
        -- slow "breathing" so the glow feels alive
        TweenService:Create(
            ringStroke,
            TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            {Transparency = math.min(1, baseTransparency + 0.05)}
        ):Play()
    end

    local MainScale = Instance.new("UIScale")
    MainScale.Parent = MainFrame

    -- Absolute* sizes are real screen pixels (already multiplied by the UIScale), but every Size / CanvasSize
    -- offset we assign is scaled again by it, so measured sizes must be divided back before being reused.
    local function Unscale(pixels)
        local scale = MainScale.Scale
        return scale > 0 and (pixels / scale) or pixels
    end

    -- GUI Scale: enlarges / shrinks what is inside the tab pages while the window itself keeps its size.
    -- Each page gets a UIScale and a counter-sized frame, so the page still fills exactly the same area.
    local contentScale = 1
    local contentScalers = {}

    local function UnscaleContent(pixels)
        return Unscale(pixels) / contentScale
    end

    local function ApplyContentScale()
        for _, entry in ipairs(contentScalers) do
            entry.Scale.Scale = contentScale
            entry.Page.Size = UDim2.new(1 / contentScale, 0, 1 / contentScale, 0)
        end
    end

    -- GUI scaling: "auto" follows the screen size (1.0 at 1080p, bigger on large screens, smaller when the
    -- window would not fit); the size slider is a multiplier on top. The window never exceeds 90% of the screen.
    local autoScale = true
    local scaleMultiplier = 1

    local viewportConnection
    local function UpdateMainScale()
        local camera = Workspace.CurrentCamera
        if not camera then
            MainScale.Scale = math.clamp(scaleMultiplier, 0.1, 3)
            return
        end

        local viewportSize = camera.ViewportSize
        local fitScale = math.min((viewportSize.X * 0.9) / 760, (viewportSize.Y * 0.9) / 480)
        local baseScale = 1
        if autoScale then
            baseScale = math.max(1, math.min(viewportSize.X / 1920, viewportSize.Y / 1080))
        end
        MainScale.Scale = math.clamp(math.min(baseScale * scaleMultiplier, fitScale), 0.1, 3)
    end

    local function BindCurrentCamera()
        if viewportConnection then
            viewportConnection:Disconnect()
            viewportConnection = nil
        end

        local camera = Workspace.CurrentCamera
        if camera then
            viewportConnection = camera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateMainScale)
        end
        UpdateMainScale()
    end

    local cameraConnection = Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(BindCurrentCamera)
    BindCurrentCamera()
    ScreenGui.Destroying:Connect(function()
        cameraConnection:Disconnect()
        if viewportConnection then
            viewportConnection:Disconnect()
        end
    end)

    -- Smart Dragging: eased dragging + the window can never leave the screen
    local smartDragging = true
    local function IsSmartDragging()
        return smartDragging
    end

    local function ClampIntoView(animate)
        if not smartDragging or not MainFrame.Visible then
            return
        end
        local current = MainFrame.AbsolutePosition
        local shift = ClampTopLeft(MainFrame, BoundsFrame, current) - current
        if shift.Magnitude < 0.5 then
            return
        end
        local position = MainFrame.Position
        local target = UDim2.new(
            position.X.Scale, position.X.Offset + shift.X,
            position.Y.Scale, position.Y.Offset + shift.Y
        )
        if animate then
            Tween(MainFrame, {Position = target}, 0.25)
        else
            MainFrame.Position = target
        end
    end

    ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        task.delay(0.1, ClampIntoView, false)
    end)

    local VisibilityButton = Instance.new("TextButton")
    VisibilityButton.Name = "VisibilityButton"
    VisibilityButton.Parent = ScreenGui
    VisibilityButton.AnchorPoint = Vector2.new(0.5, 0)
    VisibilityButton.Position = UDim2.new(0.5, 0, 0, 8)
    VisibilityButton.Size = UDim2.new(0, 160, 0, 32)
    VisibilityButton.BackgroundColor3 = THEME.Card
    VisibilityButton.BackgroundTransparency = 0.22
    VisibilityButton.BorderSizePixel = 0
    VisibilityButton.FontFace = UIFont(Enum.FontWeight.Bold)
    VisibilityButton.Text = "Show AJ Hub"
    VisibilityButton.TextColor3 = THEME.SubText
    VisibilityButton.TextSize = 14
    VisibilityButton.AutoButtonColor = false
    VisibilityButton.ZIndex = 10
    VisibilityButton.Visible = false
    Instance.new("UICorner", VisibilityButton).CornerRadius = UDim.new(0, 8)
    local visibilityStroke = AddStroke(VisibilityButton, THEME.Accent, 1, 0.55)

    VisibilityButton.MouseEnter:Connect(function()
        Tween(VisibilityButton, {TextColor3 = THEME.Text}, 0.15)
        Tween(VisibilityButton, {BackgroundTransparency = 0.08}, 0.15)
        Tween(visibilityStroke, {Transparency = 0.25}, 0.15)
    end)
    VisibilityButton.MouseLeave:Connect(function()
        Tween(VisibilityButton, {TextColor3 = THEME.SubText}, 0.15)
        Tween(VisibilityButton, {BackgroundTransparency = 0.22}, 0.15)
        Tween(visibilityStroke, {Transparency = 0.55}, 0.15)
    end)

    -- Bottom-centre status text shown whenever the UI is shown / hidden
    local StatusToast = Instance.new("TextLabel")
    StatusToast.Name = "VisibilityToast"
    StatusToast.Parent = ScreenGui
    StatusToast.AnchorPoint = Vector2.new(0.5, 1)
    StatusToast.Position = UDim2.new(0.5, 0, 1, -48)
    StatusToast.Size = UDim2.new(0, 300, 0, 32)
    StatusToast.BackgroundTransparency = 1
    StatusToast.FontFace = UIFont(Enum.FontWeight.Bold)
    StatusToast.Text = ""
    StatusToast.TextSize = 22
    StatusToast.TextTransparency = 1
    StatusToast.ZIndex = 30
    local statusStroke = Instance.new("UIStroke")
    statusStroke.Color = Color3.new(0, 0, 0)
    statusStroke.Thickness = 1.5
    statusStroke.Transparency = 1
    statusStroke.Parent = StatusToast
    local statusToastId = 0

    local function ShowStatusToast(visible)
        statusToastId = statusToastId + 1
        local id = statusToastId
        StatusToast.Text = visible and "UI Shown!" or "UI Hidden!"
        StatusToast.TextColor3 = visible and Color3.fromRGB(84, 220, 128) or Color3.fromRGB(240, 82, 98)
        StatusToast.Position = UDim2.new(0.5, 0, 1, -34)
        StatusToast.TextTransparency = 1
        statusStroke.Transparency = 1
        Tween(StatusToast, {TextTransparency = 0, Position = UDim2.new(0.5, 0, 1, -48)}, 0.2)
        Tween(statusStroke, {Transparency = 0.35}, 0.2)
        task.delay(1.4, function()
            if statusToastId ~= id or not StatusToast.Parent then
                return
            end
            Tween(StatusToast, {TextTransparency = 1}, 0.35)
            Tween(statusStroke, {Transparency = 1}, 0.35)
        end)
    end

    local function SetWindowVisible(visible)
        MainFrame.Visible = visible
        VisibilityButton.Visible = not visible
        if visible then
            task.delay(0.05, ClampIntoView, false)
        end
        ShowStatusToast(visible)
    end

    VisibilityButton.MouseButton1Click:Connect(function()
        SetWindowVisible(true)
    end)

    function Window:FinishLoading(startVisible)
        if loadingFinishing or not LoadingOverlay.Parent then
            return
        end
        loadingFinishing = true
        if ApplySavedConfig then
            ApplySavedConfig()
        end

        local totalSteps = #loadingItems
        if totalSteps == 0 then
            totalSteps = 1
            loadingItems[1] = {Type = "Preparing", Name = "UI"}
        end

        -- the real total is known now: swap the sliding bar for a progress bar
        LoadingRunner.Visible = false
        LoadingSub.Text = "Finishing up..."
        local chunk = math.max(1, math.ceil(totalSteps / 45)) -- ~45 visual updates, never one frame per item
        for step, item in ipairs(loadingItems) do
            if not LoadingOverlay.Parent then
                return
            end
            if step % chunk == 0 or step == totalSteps then
                local progress = step / totalSteps
                LoadingStatus.Text = LoadingLabel(item)
                LoadingPercent.Text = string.format("%d%%", math.floor(progress * 100 + 0.5))
                TweenService:Create(LoadingFill, TweenInfo.new(0.08), {Size = UDim2.new(progress, 0, 1, 0)}):Play()
                task.wait()
            end
        end
        LoadingStatus.Text = "Ready"
        LoadingSub.Text = "Welcome back"
        LoadingPercent.Text = "100%"
        task.wait(0.25)

        FadeOutLoadingOverlay()
        MainFrame.Visible = startVisible ~= false
        VisibilityButton.Visible = not MainFrame.Visible
    end

    local NotificationContainer = Instance.new("Frame")
    NotificationContainer.Name = "Notifications"
    NotificationContainer.Parent = ScreenGui
    NotificationContainer.AnchorPoint = Vector2.new(0.5, 0)
    NotificationContainer.Position = UDim2.new(0.5, 0, 0, 18)
    NotificationContainer.Size = UDim2.new(0, 340, 1, -36)
    NotificationContainer.BackgroundTransparency = 1
    NotificationContainer.ZIndex = 20

    local NotificationLayout = Instance.new("UIListLayout")
    NotificationLayout.Parent = NotificationContainer
    NotificationLayout.SortOrder = Enum.SortOrder.LayoutOrder
    NotificationLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    NotificationLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    NotificationLayout.Padding = UDim.new(0, 8)

    local NOTIFICATION_COLORS = {
        info = THEME.Accent,
        success = Color3.fromRGB(84, 200, 128),
        warning = Color3.fromRGB(242, 184, 72),
        error = Color3.fromRGB(240, 82, 98),
    }

    local notificationOrder = 0
    -- kind (optional): "info" (default), "success", "warning" or "error". Click a notification to dismiss it.
    function Window:Notify(title, message, duration, kind)
        if Restoring then
            return
        end
        title = tostring(title or "Notification")
        message = tostring(message or "")
        duration = duration or 4
        local color = NOTIFICATION_COLORS[kind or "info"] or THEME.Accent
        notificationOrder = notificationOrder + 1

        local CARD_WIDTH = 340
        local TEXT_LEFT = 20
        local TEXT_RIGHT = 16
        local textWidth = CARD_WIDTH - TEXT_LEFT - TEXT_RIGHT
        local messageHeight = 0
        if message ~= "" then
            messageHeight = math.max(14, math.ceil(TextService:GetTextSize(
                message,
                12,
                Enum.Font.Ubuntu,
                Vector2.new(textWidth, 100000)
            ).Y))
        end
        local textBlock = 16 + (messageHeight > 0 and (3 + messageHeight) or 0)
        local cardHeight = math.max(56, textBlock + 28)
        local textTop = math.floor((cardHeight - textBlock) / 2)

        local slot = Instance.new("Frame")
        slot.Name = "NotificationSlot"
        slot.Parent = NotificationContainer
        slot.LayoutOrder = notificationOrder
        slot.BackgroundTransparency = 1
        slot.Size = UDim2.new(0, CARD_WIDTH, 0, cardHeight)
        slot.ZIndex = 20

        local card = Instance.new("Frame")
        card.Name = "Notification"
        card.Parent = slot
        card.BackgroundColor3 = Color3.new(1, 1, 1)
        card.BackgroundTransparency = 1
        card.BorderSizePixel = 0
        card.Position = UDim2.new(0, 0, 0, -26)
        card.Size = UDim2.new(1, 0, 1, 0)
        card.ClipsDescendants = true
        card.ZIndex = 21
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
        local cardStroke = AddStroke(card, THEME.Stroke, 1, 1)

        -- faint glow of the notification colour on the left, fading into the dark card
        local cardGradient = Instance.new("UIGradient")
        cardGradient.Color = ColorSequence.new(
            Color3.fromRGB(21, 21, 29):Lerp(color, 0.2),
            Color3.fromRGB(21, 21, 29)
        )
        cardGradient.Rotation = 0
        cardGradient.Parent = card

        local strip = Instance.new("Frame")
        strip.Name = "Strip"
        strip.Parent = card
        strip.BackgroundColor3 = color
        strip.BackgroundTransparency = 1
        strip.BorderSizePixel = 0
        strip.Position = UDim2.new(0, 7, 0, 10)
        strip.Size = UDim2.new(0, 3, 1, -20)
        strip.ZIndex = 22
        Instance.new("UICorner", strip).CornerRadius = UDim.new(1, 0)

        local titleLabel = Instance.new("TextLabel")
        titleLabel.Parent = card
        titleLabel.BackgroundTransparency = 1
        titleLabel.Position = UDim2.new(0, TEXT_LEFT, 0, textTop)
        titleLabel.Size = UDim2.new(1, -(TEXT_LEFT + TEXT_RIGHT), 0, 16)
        titleLabel.FontFace = UIFont(Enum.FontWeight.Bold)
        titleLabel.Text = title
        titleLabel.TextColor3 = THEME.Text
        titleLabel.TextSize = 13
        titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.TextTransparency = 1
        titleLabel.ZIndex = 22

        local messageLabel = Instance.new("TextLabel")
        messageLabel.Parent = card
        messageLabel.BackgroundTransparency = 1
        messageLabel.Position = UDim2.new(0, TEXT_LEFT, 0, textTop + 19)
        messageLabel.Size = UDim2.new(1, -(TEXT_LEFT + TEXT_RIGHT), 0, messageHeight)
        messageLabel.FontFace = UIFont(Enum.FontWeight.Regular)
        messageLabel.Text = message
        messageLabel.TextColor3 = THEME.SubText
        messageLabel.TextSize = 12
        messageLabel.TextWrapped = true
        messageLabel.TextXAlignment = Enum.TextXAlignment.Left
        messageLabel.TextYAlignment = Enum.TextYAlignment.Top
        messageLabel.TextTransparency = 1
        messageLabel.ZIndex = 22

        local bar = Instance.new("Frame")
        bar.Name = "Timer"
        bar.Parent = card
        bar.BackgroundColor3 = color
        bar.BackgroundTransparency = 1
        bar.BorderSizePixel = 0
        bar.AnchorPoint = Vector2.new(0, 1)
        bar.Position = UDim2.new(0, 16, 1, -8)
        bar.Size = UDim2.new(1, -32, 0, 3)
        bar.ZIndex = 22
        Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0) -- rounded + inset so it never pokes past the card's corners

        -- {object, property, visible value}; hidden value is always 1 (fully transparent)
        local fadeTargets = {
            {card, "BackgroundTransparency", 0},
            {cardStroke, "Transparency", 0},
            {strip, "BackgroundTransparency", 0},
            {titleLabel, "TextTransparency", 0},
            {messageLabel, "TextTransparency", 0},
            {bar, "BackgroundTransparency", 0.1},
        }

        for _, target in ipairs(fadeTargets) do
            Tween(target[1], {[target[2]] = target[3]}, 0.25)
        end
        Tween(card, {Position = UDim2.new(0, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back)
        Tween(bar, {Size = UDim2.new(0, 0, 0, 3)}, math.max(0.1, duration), Enum.EasingStyle.Linear)

        local dismissed = false
        local function Dismiss()
            if dismissed then
                return
            end
            dismissed = true
            if not slot.Parent then
                return
            end

            for _, target in ipairs(fadeTargets) do
                Tween(target[1], {[target[2]] = 1}, 0.2)
            end
            Tween(card, {Position = UDim2.new(0, 0, 0, -16)}, 0.2)
            task.wait(0.2)
            if not slot.Parent then
                return
            end
            Tween(slot, {Size = UDim2.new(0, CARD_WIDTH, 0, 0)}, 0.15)
            task.wait(0.15)
            slot:Destroy()
        end

        card.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                task.spawn(Dismiss)
            end
        end)
        task.delay(math.max(0, duration), Dismiss)

        return card
    end

    local toggleKey = Enum.KeyCode.RightControl
    local isBinding = false

    -- Modal yes/no prompt. callback(true) on confirm, callback(false) on cancel / clicking outside.
    local activeConfirm
    -- note (optional): extra highlighted line under the message
    -- countdown (optional): seconds before the confirm button can be pressed, shown as "Continue (5)"
    function Window:Confirm(message, callback, confirmText, cancelText, note, countdown)
        if activeConfirm then
            activeConfirm:Destroy()
            activeConfirm = nil
        end
        message = tostring(message or "")
        local CARD_WIDTH = 380
        local textHeight = math.ceil(TextService:GetTextSize(
            message,
            13,
            Enum.Font.Ubuntu,
            Vector2.new(CARD_WIDTH - 40, 100000)
        ).Y)
        local noteHeight = 0
        if note then
            noteHeight = math.ceil(TextService:GetTextSize(
                tostring(note),
                12,
                Enum.Font.Ubuntu,
                Vector2.new(CARD_WIDTH - 40, 100000)
            ).Y)
        end
        local cardHeight = 48 + textHeight + (noteHeight > 0 and (12 + noteHeight) or 0) + 20 + 36 + 20

        local overlay = Instance.new("TextButton")
        overlay.Name = "ConfirmOverlay"
        overlay.Parent = ScreenGui
        overlay.AutoButtonColor = false
        overlay.Text = ""
        overlay.BackgroundColor3 = Color3.new(0, 0, 0)
        overlay.BackgroundTransparency = 1
        overlay.BorderSizePixel = 0
        overlay.Size = UDim2.new(1, 0, 1, 0)
        overlay.ZIndex = 60
        activeConfirm = overlay
        Tween(overlay, {BackgroundTransparency = 0.5}, 0.15)

        local card = Instance.new("Frame")
        card.Parent = overlay
        card.Active = true -- clicks on the card must not reach the overlay
        card.AnchorPoint = Vector2.new(0.5, 0.5)
        card.Position = UDim2.new(0.5, 0, 0.5, 0)
        card.Size = UDim2.new(0, CARD_WIDTH, 0, cardHeight)
        card.BackgroundColor3 = THEME.Card
        card.BorderSizePixel = 0
        card.ZIndex = 61
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 14)
        AddStroke(card, THEME.Accent, 1, 0.5)

        local title = Instance.new("TextLabel")
        title.Parent = card
        title.BackgroundTransparency = 1
        title.Position = UDim2.new(0, 20, 0, 16)
        title.Size = UDim2.new(1, -40, 0, 20)
        title.FontFace = UIFont(Enum.FontWeight.Bold)
        title.Text = "Confirm"
        title.TextColor3 = THEME.Text
        title.TextSize = 15
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.ZIndex = 62

        local body = Instance.new("TextLabel")
        body.Parent = card
        body.BackgroundTransparency = 1
        body.Position = UDim2.new(0, 20, 0, 48)
        body.Size = UDim2.new(1, -40, 0, textHeight)
        body.FontFace = UIFont(Enum.FontWeight.Regular)
        body.Text = message
        body.TextColor3 = THEME.SubText
        body.TextSize = 13
        body.TextWrapped = true
        body.TextXAlignment = Enum.TextXAlignment.Left
        body.TextYAlignment = Enum.TextYAlignment.Top
        body.ZIndex = 62

        if note then
            local noteLabel = Instance.new("TextLabel")
            noteLabel.Parent = card
            noteLabel.BackgroundTransparency = 1
            noteLabel.Position = UDim2.new(0, 20, 0, 48 + textHeight + 12)
            noteLabel.Size = UDim2.new(1, -40, 0, noteHeight)
            noteLabel.FontFace = UIFont(Enum.FontWeight.Medium)
            noteLabel.Text = tostring(note)
            noteLabel.TextColor3 = Color3.fromRGB(242, 184, 72)
            noteLabel.TextSize = 12
            noteLabel.TextWrapped = true
            noteLabel.TextXAlignment = Enum.TextXAlignment.Left
            noteLabel.TextYAlignment = Enum.TextYAlignment.Top
            noteLabel.ZIndex = 62
        end

        local closed = false
        local function Close(result)
            if closed then
                return
            end
            closed = true
            if activeConfirm == overlay then
                activeConfirm = nil
            end
            overlay:Destroy()
            if callback then
                task.spawn(callback, result)
            end
        end

        local row = Instance.new("Frame")
        row.Parent = card
        row.BackgroundTransparency = 1
        row.Position = UDim2.new(0, 20, 1, -56)
        row.Size = UDim2.new(1, -40, 0, 36)
        row.ZIndex = 62
        local rowLayout = Instance.new("UIListLayout")
        rowLayout.Parent = row
        rowLayout.FillDirection = Enum.FillDirection.Horizontal
        rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
        rowLayout.Padding = UDim.new(0, 10)

        local function MakeButton(label, order, primary)
            local button = Instance.new("TextButton")
            button.Parent = row
            button.LayoutOrder = order
            button.Size = UDim2.new(0.5, -5, 1, 0)
            button.BorderSizePixel = 0
            button.AutoButtonColor = false
            button.FontFace = UIFont(Enum.FontWeight.Bold)
            button.Text = label
            button.TextSize = 13
            button.ZIndex = 63
            Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
            if primary then
                -- solid fill: a UIGradient would also tint the text and make it vanish
                button.BackgroundColor3 = THEME.Accent
                button.TextColor3 = Color3.new(1, 1, 1)
                button.MouseEnter:Connect(function()
                    if button:GetAttribute("Locked") then
                        return
                    end
                    Tween(button, {BackgroundColor3 = THEME.Accent:Lerp(Color3.new(1, 1, 1), 0.15)}, 0.15)
                end)
                button.MouseLeave:Connect(function()
                    if button:GetAttribute("Locked") then
                        return
                    end
                    Tween(button, {BackgroundColor3 = THEME.Accent}, 0.15)
                end)
            else
                button.BackgroundColor3 = THEME.Element
                button.TextColor3 = THEME.SubText
                AddStroke(button, THEME.Stroke, 1)
                button.MouseEnter:Connect(function()
                    Tween(button, {BackgroundColor3 = THEME.ElementHover}, 0.15)
                end)
                button.MouseLeave:Connect(function()
                    Tween(button, {BackgroundColor3 = THEME.Element}, 0.15)
                end)
            end
            return button
        end

        MakeButton(cancelText or "Cancel", 1, false).Activated:Connect(function()
            Close(false)
        end)
        local confirmLabel = confirmText or "Continue"
        local confirmButton = MakeButton(confirmLabel, 2, true)
        confirmButton.Activated:Connect(function()
            if confirmButton:GetAttribute("Locked") then
                return
            end
            Close(true)
        end)
        if countdown and countdown > 0 then
            confirmButton:SetAttribute("Locked", true)
            confirmButton.BackgroundColor3 = THEME.Accent:Lerp(THEME.Card, 0.65)
            confirmButton.TextColor3 = THEME.SubText
            task.spawn(function()
                for remaining = math.floor(countdown), 1, -1 do
                    if closed then
                        return
                    end
                    confirmButton.Text = confirmLabel .. " (" .. remaining .. ")"
                    task.wait(1)
                end
                if closed then
                    return
                end
                confirmButton:SetAttribute("Locked", false)
                confirmButton.Text = confirmLabel
                Tween(confirmButton, {BackgroundColor3 = THEME.Accent, TextColor3 = Color3.new(1, 1, 1)}, 0.2)
            end)
        end
        overlay.Activated:Connect(function()
            Close(false)
        end)
    end

    -- small caption inside the tab list (e.g. "ANIME ADVENTURES"), sorted with the tabs by `order`
    function Window:CreateTabCategory(text, order)
        local Category = Instance.new("TextLabel")
        Category.Name = "TabCategory"
        Category.Parent = TabContainer
        Category.LayoutOrder = order or 0
        Category.BackgroundTransparency = 1
        Category.Size = UDim2.new(1, -24, 0, 28)
        Category.FontFace = UIFont(Enum.FontWeight.Bold)
        Category.Text = string.upper(tostring(text))
        Category.TextColor3 = THEME.Muted
        Category.TextSize = 10
        Category.TextXAlignment = Enum.TextXAlignment.Left
        Category.TextYAlignment = Enum.TextYAlignment.Bottom
        local CategoryPadding = Instance.new("UIPadding")
        CategoryPadding.Parent = Category
        CategoryPadding.PaddingLeft = UDim.new(0, 12)
        CategoryPadding.PaddingBottom = UDim.new(0, 4)
        return Category
    end

    function Window:GetScreenGui()
        return ScreenGui
    end

    function Window:SetVisible(visible)
        SetWindowVisible(visible and true or false)
    end

    function Window:IsVisible()
        return MainFrame.Visible
    end

    function Window:SetAutoScale(state)
        autoScale = state and true or false
        UpdateMainScale()
        task.delay(0.1, ClampIntoView, true)
    end

    function Window:GetAutoScale()
        return autoScale
    end

    -- percent: 100 = normal size
    function Window:SetScaleMultiplier(percent)
        scaleMultiplier = math.clamp((tonumber(percent) or 100) / 100, 0.25, 2)
        UpdateMainScale()
        task.delay(0.1, ClampIntoView, true)
    end

    function Window:GetScaleMultiplier()
        return scaleMultiplier * 100
    end

    -- percent: 100 = normal. Only the content of the tab pages changes, the window keeps its size.
    function Window:SetContentScale(percent)
        contentScale = math.clamp((tonumber(percent) or 100) / 100, 0.5, 1.5)
        ApplyContentScale()
    end

    function Window:GetContentScale()
        return contentScale * 100
    end

    function Window:SetSmartDragging(state)
        smartDragging = state and true or false
        if smartDragging then
            ClampIntoView(true)
        end
    end

    function Window:GetSmartDragging()
        return smartDragging
    end

    function Window:SetToggleKey(key)
        toggleKey = key
    end

    function Window:GetToggleKey()
        return toggleKey
    end

    function Window:IsBinding()
        return isBinding
    end

    function Window:Destroy()
        ScreenGui:Destroy()
    end

    local toggleConn = UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed or isBinding or UserInputService:GetFocusedTextBox() then
            return
        end

        if toggleKey and input.KeyCode == toggleKey then
            SetWindowVisible(not MainFrame.Visible)
        end
    end)
    ScreenGui.Destroying:Connect(function()
        toggleConn:Disconnect()
    end)

    -- Sidebar
    local Sidebar = Instance.new("Frame")
    Sidebar.Name = "Sidebar"
    Sidebar.Parent = MainFrame
    Sidebar.BackgroundColor3 = Color3.new(1, 1, 1)
    Sidebar.Size = UDim2.new(0, 200, 1, 0)
    Sidebar.BorderSizePixel = 0

    local sidebarGradient = Instance.new("UIGradient")
    sidebarGradient.Color = ColorSequence.new(Color3.fromRGB(22, 22, 31), Color3.fromRGB(15, 15, 21))
    sidebarGradient.Rotation = 90
    sidebarGradient.Parent = Sidebar
    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 14)

    -- squares off the sidebar's inner (right) corners so it meets the content area flush
    local SidebarFill = Instance.new("Frame")
    SidebarFill.Name = "SidebarFill"
    SidebarFill.Parent = Sidebar
    SidebarFill.BackgroundColor3 = Color3.new(1, 1, 1)
    SidebarFill.BorderSizePixel = 0
    SidebarFill.AnchorPoint = Vector2.new(1, 0)
    SidebarFill.Position = UDim2.new(1, 0, 0, 0)
    SidebarFill.Size = UDim2.new(0, 24, 1, 0)
    sidebarGradient:Clone().Parent = SidebarFill

    -- everything inside the sidebar lives in this container so GUI Scale can scale it too
    local SidebarContent = Instance.new("Frame")
    SidebarContent.Name = "SidebarContent"
    SidebarContent.Parent = Sidebar
    SidebarContent.BackgroundTransparency = 1
    SidebarContent.BorderSizePixel = 0
    SidebarContent.Size = UDim2.new(1, 0, 1, 0)
    local SidebarScale = Instance.new("UIScale")
    SidebarScale.Parent = SidebarContent
    table.insert(contentScalers, {Page = SidebarContent, Scale = SidebarScale})
    ApplyContentScale()

    local SidebarSeparator = Instance.new("Frame")
    SidebarSeparator.Name = "SidebarSeparator"
    SidebarSeparator.Parent = Sidebar
    SidebarSeparator.BackgroundColor3 = THEME.Stroke
    SidebarSeparator.BorderSizePixel = 0
    SidebarSeparator.AnchorPoint = Vector2.new(1, 0)
    SidebarSeparator.Position = UDim2.new(1, 0, 0, 0)
    SidebarSeparator.Size = UDim2.new(0, 1, 1, 0)

    local TitleRow = Instance.new("Frame")
    TitleRow.Name = "TitleRow"
    TitleRow.Parent = SidebarContent
    TitleRow.BackgroundTransparency = 1
    TitleRow.Position = UDim2.new(0, 20, 0, 20)
    TitleRow.Size = UDim2.new(1, -40, 0, 20)
    local titleLayout = Instance.new("UIListLayout")
    titleLayout.Parent = TitleRow
    titleLayout.FillDirection = Enum.FillDirection.Horizontal
    titleLayout.SortOrder = Enum.SortOrder.LayoutOrder
    titleLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    titleLayout.Padding = UDim.new(0, 8)

    local SidebarTitle = Instance.new("TextLabel")
    SidebarTitle.Name = "SidebarTitle"
    SidebarTitle.Parent = TitleRow
    SidebarTitle.LayoutOrder = 1
    SidebarTitle.BackgroundTransparency = 1
    SidebarTitle.AutomaticSize = Enum.AutomaticSize.X
    SidebarTitle.Size = UDim2.new(0, 0, 1, 0)
    SidebarTitle.FontFace = UIFont(Enum.FontWeight.Bold)
    SidebarTitle.Text = hubName or "Hub Name"
    SidebarTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    SidebarTitle.TextSize = 18
    SidebarTitle.TextXAlignment = Enum.TextXAlignment.Left

    -- version badge next to the hub name
    local VersionPill = Instance.new("Frame")
    VersionPill.Name = "VersionPill"
    VersionPill.Parent = TitleRow
    VersionPill.LayoutOrder = 2
    VersionPill.AutomaticSize = Enum.AutomaticSize.X
    VersionPill.Size = UDim2.new(0, 0, 0, 16)
    VersionPill.BackgroundColor3 = THEME.Accent
    VersionPill.BackgroundTransparency = 0.85
    VersionPill.BorderSizePixel = 0
    Instance.new("UICorner", VersionPill).CornerRadius = UDim.new(1, 0)
    AddStroke(VersionPill, THEME.Accent, 1, 0.6)

    local VersionLabel = Instance.new("TextLabel")
    VersionLabel.Name = "VersionLabel"
    VersionLabel.Parent = VersionPill
    VersionLabel.BackgroundTransparency = 1
    VersionLabel.AutomaticSize = Enum.AutomaticSize.X
    VersionLabel.Size = UDim2.new(0, 0, 1, 0)
    VersionLabel.FontFace = UIFont(Enum.FontWeight.Bold)
    VersionLabel.Text = VERSION
    VersionLabel.TextColor3 = THEME.Accent
    VersionLabel.TextSize = 10
    local versionPad = Instance.new("UIPadding")
    versionPad.PaddingLeft = UDim.new(0, 7)
    versionPad.PaddingRight = UDim.new(0, 7)
    versionPad.Parent = VersionLabel

    local MenuCaption = Instance.new("TextLabel")
    MenuCaption.Name = "MenuCaption"
    MenuCaption.Parent = SidebarContent
    MenuCaption.BackgroundTransparency = 1
    MenuCaption.Position = UDim2.new(0, 24, 0, 58)
    MenuCaption.Size = UDim2.new(1, -48, 0, 14)
    MenuCaption.FontFace = UIFont(Enum.FontWeight.Bold)
    MenuCaption.Text = "MENU"
    MenuCaption.TextColor3 = THEME.Muted
    MenuCaption.TextSize = 10
    MenuCaption.TextXAlignment = Enum.TextXAlignment.Left

    local TabContainer = Instance.new("ScrollingFrame")
    TabContainer.Parent = SidebarContent
    TabContainer.BackgroundTransparency = 1
    TabContainer.Position = UDim2.new(0, 0, 0, 78)
    TabContainer.Size = UDim2.new(1, 0, 1, -144)
    TabContainer.ScrollBarThickness = 0
    TabContainer.CanvasSize = UDim2.new(0, 0, 0, 0)

    local TabListLayout = Instance.new("UIListLayout")
    TabListLayout.Parent = TabContainer
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.Padding = UDim.new(0, 4)
    TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local function UpdateTabCanvas()
        local contentHeight = UnscaleContent(TabListLayout.AbsoluteContentSize.Y)
        TabContainer.CanvasSize = UDim2.new(0, 0, 0, contentHeight)

        local maxCanvasY = math.max(0, contentHeight - UnscaleContent(TabContainer.AbsoluteWindowSize.Y))
        if TabContainer.CanvasPosition.Y > maxCanvasY then
            TabContainer.CanvasPosition = Vector2.new(0, maxCanvasY)
        end
    end

    TabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateTabCanvas)
    TabContainer:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(UpdateTabCanvas)

    -- Footer: divider, avatar, display name and a small membership badge
    local ProfileDivider = Instance.new("Frame")
    ProfileDivider.Name = "ProfileDivider"
    ProfileDivider.Parent = SidebarContent
    ProfileDivider.BackgroundColor3 = THEME.Stroke
    ProfileDivider.BorderSizePixel = 0
    ProfileDivider.Position = UDim2.new(0, 20, 1, -64)
    ProfileDivider.Size = UDim2.new(1, -40, 0, 1)

    local ProfileCard = Instance.new("Frame")
    ProfileCard.Name = "ProfileCard"
    ProfileCard.Parent = SidebarContent
    ProfileCard.AnchorPoint = Vector2.new(0, 1)
    ProfileCard.Position = UDim2.new(0, 20, 1, -12)
    ProfileCard.Size = UDim2.new(1, -40, 0, 40)
    ProfileCard.BackgroundTransparency = 1

    local PlayerAvatar = Instance.new("ImageLabel")
    PlayerAvatar.Name = "PlayerAvatar"
    PlayerAvatar.Parent = ProfileCard
    PlayerAvatar.BackgroundColor3 = THEME.Element
    PlayerAvatar.AnchorPoint = Vector2.new(0, 0.5)
    PlayerAvatar.Position = UDim2.new(0, 0, 0.5, 0)
    PlayerAvatar.Size = UDim2.new(0, 36, 0, 36)
    PlayerAvatar.ScaleType = Enum.ScaleType.Crop
    Instance.new("UICorner", PlayerAvatar).CornerRadius = UDim.new(1, 0)
    AddStroke(PlayerAvatar, THEME.Accent, 1.5, 0.35)

    local ProfileName = Instance.new("TextLabel")
    ProfileName.Name = "ProfileName"
    ProfileName.Parent = ProfileCard
    ProfileName.BackgroundTransparency = 1
    ProfileName.Position = UDim2.new(0, 46, 0, 2)
    ProfileName.Size = UDim2.new(1, -46, 0, 17)
    ProfileName.FontFace = UIFont(Enum.FontWeight.Bold)
    ProfileName.Text = Players.LocalPlayer.DisplayName ~= "" and Players.LocalPlayer.DisplayName or Players.LocalPlayer.Name
    ProfileName.TextColor3 = THEME.Text
    ProfileName.TextSize = 13
    ProfileName.TextTruncate = Enum.TextTruncate.AtEnd
    ProfileName.TextXAlignment = Enum.TextXAlignment.Left

    local MembershipPill = Instance.new("Frame")
    MembershipPill.Name = "MembershipPill"
    MembershipPill.Parent = ProfileCard
    MembershipPill.AutomaticSize = Enum.AutomaticSize.X
    MembershipPill.Position = UDim2.new(0, 46, 0, 22)
    MembershipPill.Size = UDim2.new(0, 0, 0, 15)
    MembershipPill.BackgroundColor3 = IS_PREMIUM and Color3.fromRGB(44, 36, 16) or THEME.Element
    MembershipPill.BorderSizePixel = 0
    Instance.new("UICorner", MembershipPill).CornerRadius = UDim.new(1, 0)
    AddStroke(MembershipPill, IS_PREMIUM and Color3.fromRGB(190, 125, 25) or THEME.Stroke, 1, IS_PREMIUM and 0.45 or 0)

    local MembershipLabel = Instance.new("TextLabel")
    MembershipLabel.Name = "MembershipLabel"
    MembershipLabel.Parent = MembershipPill
    MembershipLabel.BackgroundTransparency = 1
    MembershipLabel.AutomaticSize = Enum.AutomaticSize.X
    MembershipLabel.Size = UDim2.new(0, 0, 1, 0)
    MembershipLabel.FontFace = UIFont(Enum.FontWeight.Bold)
    MembershipLabel.Text = IS_PREMIUM and "PREMIUM" or "FREE"
    MembershipLabel.TextColor3 = THEME.SubText
    MembershipLabel.TextSize = 9
    local membershipPad = Instance.new("UIPadding")
    membershipPad.PaddingLeft = UDim.new(0, 7)
    membershipPad.PaddingRight = UDim.new(0, 7)
    membershipPad.Parent = MembershipLabel

    if IS_PREMIUM then
        MembershipLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

        local premiumGradient = Instance.new("UIGradient")
        premiumGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 125, 25)),
            ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 205, 75)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 245, 180)),
            ColorSequenceKeypoint.new(0.65, Color3.fromRGB(255, 205, 75)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 125, 25)),
        })
        premiumGradient.Offset = Vector2.new(-1, 0)
        premiumGradient.Parent = MembershipLabel

        TweenService:Create(
            premiumGradient,
            TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
            {Offset = Vector2.new(1, 0)}
        ):Play()
    end

    task.spawn(function()
        local ok, image = pcall(function()
            return Players:GetUserThumbnailAsync(
                Players.LocalPlayer.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size100x100
            )
        end)
        if ok and PlayerAvatar.Parent then
            PlayerAvatar.Image = image
        end
    end)

    -- Top Header
    local TopHeader = Instance.new("Frame")
    TopHeader.Name = "TopHeader"
    TopHeader.Parent = MainFrame
    TopHeader.BackgroundTransparency = 1
    TopHeader.Position = UDim2.new(0, 200, 0, 0)
    TopHeader.Size = UDim2.new(1, -200, 0, 60)
    TopHeader.BorderSizePixel = 0
    MakeDraggable(TopHeader, MainFrame, BoundsFrame, IsSmartDragging)
    MakeDraggable(Sidebar, MainFrame, BoundsFrame, IsSmartDragging)

    local HeaderTitle = Instance.new("TextLabel")
    HeaderTitle.Parent = TopHeader
    HeaderTitle.BackgroundTransparency = 1
    HeaderTitle.Position = UDim2.new(0, 36, 0, 9)
    HeaderTitle.Size = UDim2.new(1, -56, 0, 26)
    HeaderTitle.FontFace = UIFont(Enum.FontWeight.Bold)
    HeaderTitle.Text = "Main"
    HeaderTitle.TextColor3 = THEME.Text
    HeaderTitle.TextSize = 22
    HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left

    local HeaderAccent = Instance.new("Frame")
    HeaderAccent.Name = "HeaderAccent"
    HeaderAccent.Parent = TopHeader
    HeaderAccent.BackgroundColor3 = Color3.new(1, 1, 1)
    HeaderAccent.BorderSizePixel = 0
    HeaderAccent.Position = UDim2.new(0, 20, 0, 11)
    HeaderAccent.Size = UDim2.new(0, 4, 0, 36)
    Instance.new("UICorner", HeaderAccent).CornerRadius = UDim.new(1, 0)
    AccentGradient(HeaderAccent, 90)

    local HeaderSub = Instance.new("TextLabel")
    HeaderSub.Name = "HeaderSub"
    HeaderSub.Parent = TopHeader
    HeaderSub.BackgroundTransparency = 1
    HeaderSub.Position = UDim2.new(0, 36, 0, 35)
    HeaderSub.Size = UDim2.new(1, -56, 0, 14)
    HeaderSub.FontFace = UIFont(Enum.FontWeight.Regular)
    HeaderSub.Text = ""
    HeaderSub.TextColor3 = THEME.Muted
    HeaderSub.TextSize = 12
    HeaderSub.TextXAlignment = Enum.TextXAlignment.Left
    HeaderSub.TextTruncate = Enum.TextTruncate.AtEnd

    local HeaderDivider = Instance.new("Frame")
    HeaderDivider.Name = "HeaderDivider"
    HeaderDivider.Parent = TopHeader
    HeaderDivider.BackgroundColor3 = THEME.Stroke
    HeaderDivider.BorderSizePixel = 0
    HeaderDivider.Position = UDim2.new(0, 20, 1, -1)
    HeaderDivider.Size = UDim2.new(1, -40, 0, 1)

    -- close button: a round button with a hand-drawn X (two rotated bars) that turns red on hover
    local CloseButton = Instance.new("TextButton")
    CloseButton.Name = "CloseButton"
    CloseButton.Parent = TopHeader
    CloseButton.BackgroundColor3 = THEME.Element
    CloseButton.BorderSizePixel = 0
    CloseButton.AnchorPoint = Vector2.new(1, 0)
    CloseButton.Position = UDim2.new(1, -20, 0, 16)
    CloseButton.Size = UDim2.new(0, 28, 0, 28)
    CloseButton.Text = ""
    CloseButton.AutoButtonColor = false
    Instance.new("UICorner", CloseButton).CornerRadius = UDim.new(1, 0)
    local CloseStroke = AddStroke(CloseButton, THEME.Stroke, 1)

    local CloseBars = {}
    for _, rotation in ipairs({45, -45}) do
        local bar = Instance.new("Frame")
        bar.Parent = CloseButton
        bar.AnchorPoint = Vector2.new(0.5, 0.5)
        bar.Position = UDim2.new(0.5, 0, 0.5, 0)
        bar.Size = UDim2.new(0, 12, 0, 2)
        bar.Rotation = rotation
        bar.BackgroundColor3 = THEME.Muted
        bar.BorderSizePixel = 0
        Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
        table.insert(CloseBars, bar)
    end

    local function TintClose(background, stroke, bars)
        Tween(CloseButton, {BackgroundColor3 = background}, 0.15)
        Tween(CloseStroke, {Color = stroke}, 0.15)
        for _, bar in ipairs(CloseBars) do
            Tween(bar, {BackgroundColor3 = bars}, 0.15)
        end
    end

    CloseButton.MouseEnter:Connect(function()
        TintClose(Color3.fromRGB(198, 64, 76), Color3.fromRGB(226, 96, 108), Color3.new(1, 1, 1))
    end)
    CloseButton.MouseLeave:Connect(function()
        TintClose(THEME.Element, THEME.Stroke, THEME.Muted)
    end)
    CloseButton.MouseButton1Down:Connect(function()
        Tween(CloseButton, {Size = UDim2.new(0, 24, 0, 24)}, 0.08)
    end)
    CloseButton.MouseButton1Up:Connect(function()
        Tween(CloseButton, {Size = UDim2.new(0, 28, 0, 28)}, 0.12)
    end)
    CloseButton.MouseButton1Click:Connect(function()
        SetWindowVisible(false)
    end)

    -- Main Content Container
    local ContentArea = Instance.new("Frame")
    ContentArea.Name = "ContentArea"
    ContentArea.Parent = MainFrame
    ContentArea.BackgroundTransparency = 1
    ContentArea.Position = UDim2.new(0, 200, 0, 60)
    ContentArea.Size = UDim2.new(1, -200, 1, -60)

    -- [ FAVORITES ] --
    -- Every section has a star. Starring a section puts a live copy of it (with all its options) in the
    -- Favorites tab: the copy's controls drive the original's callbacks and the original keeps copies in sync.
    local FavoritesTab
    local favoriteRecords = {}

    -- [ SAVING ] --
    -- Everything is stored in the executor's workspace: Polaris/<PlaceId>/<username>_<userid>_settings.json
    local CONFIG_ROOT = "Polaris"
    local ConfigRegistry = {} -- {Key, Kind, Object} for every saveable control
    local ConfigKeyCounts = {}
    local ConfigSections = {} -- "Tab/Section" -> section record (for favorites)
    local ConfigValues, ConfigFavorites = {}, {}

    local canSave = type(writefile) == "function" and type(readfile) == "function"
        and type(isfile) == "function" and type(isfolder) == "function" and type(makefolder) == "function"

    local function ConfigFolder()
        return CONFIG_ROOT .. "/" .. tostring(game.PlaceId)
    end

    local function ConfigPath()
        local player = Players.LocalPlayer
        local safeName = string.gsub(player.Name, "[^%w_%-]", "_")
        return ConfigFolder() .. "/" .. safeName .. "_" .. tostring(player.UserId) .. "_ajhub_settings.json"
    end

    local configLoadStatus = canSave and "no saved settings yet"
        or "this executor has no file functions, settings cannot be saved"
    if canSave then
        local loadOk, loadError = pcall(function()
            local path = ConfigPath()
            if isfile(path) then
                local decoded = HttpService:JSONDecode(readfile(path))
                if type(decoded) == "table" then
                    ConfigValues = type(decoded.Values) == "table" and decoded.Values or {}
                    ConfigFavorites = type(decoded.Favorites) == "table" and decoded.Favorites or {}
                    configLoadStatus = "loaded " .. path
                end
            else
                configLoadStatus = "no saved settings yet (" .. path .. ")"
            end
        end)
        if not loadOk then
            configLoadStatus = "could not read the settings file: " .. tostring(loadError)
        end
    end
    print("[Polaris] Settings: " .. configLoadStatus)

    local function EnsureFolder(path)
        local built = ""
        for part in string.gmatch(path, "[^/]+") do
            built = built == "" and part or (built .. "/" .. part)
            if not isfolder(built) then
                makefolder(built)
            end
        end
    end

    -- snapshot of every saveable control + favorites (used for the settings file and exported configs)
    -- saving is blocked until the saved settings have been restored (otherwise the defaults would overwrite them)
    local configReady = false

    local function BuildConfigData()
        local values = {}
        for _, entry in ipairs(ConfigRegistry) do
            local ok, value = pcall(function()
                local current = entry.Object:Get()
                if entry.Kind == "Keybind" then
                    return current and current.Name or "None"
                end
                return current
            end)
            if ok and value ~= nil then
                values[entry.Key] = value
            end
        end
        local favorites = {}
        for _, record in ipairs(favoriteRecords) do
            table.insert(favorites, record.Key)
        end
        return {Version = 1, ScriptVersion = VERSION, Values = values, Favorites = favorites}
    end

    local function SaveConfig()
        if not canSave or Restoring or not configReady then
            return
        end
        local ok, err = pcall(function()
            EnsureFolder(CONFIG_ROOT)
            EnsureFolder(ConfigFolder())
            writefile(ConfigPath(), HttpService:JSONEncode(BuildConfigData()))
        end)
        if not ok then
            warn("[Polaris] Could not save settings: " .. tostring(err))
        end
    end

    local saveQueued = false
    local function RequestSave()
        if not canSave or Restoring or not configReady or saveQueued then
            return
        end
        saveQueued = true
        task.delay(0.75, function()
            saveQueued = false
            SaveConfig()
        end)
    end

    local function RegisterConfig(keyBase, kind, object, default)
        ConfigKeyCounts[keyBase] = (ConfigKeyCounts[keyBase] or 0) + 1
        local key = ConfigKeyCounts[keyBase] > 1 and (keyBase .. " #" .. ConfigKeyCounts[keyBase]) or keyBase
        table.insert(ConfigRegistry, {Key = key, Kind = kind, Object = object, Default = default})
    end

    -- Builds a live copy of `element` inside `target` (a section of the Favorites tab).
    -- Returns a function that detaches the copy again (or nil).
    local function MirrorElement(target, element)
        local kind, args, source = element.Kind, element.Args, element.Object

        if kind == "Label" then
            local label = target:CreateLabel(source.Text, args[2])
            label.Visible = source.Visible
            label.RichText = source.RichText
            local richConn = source:GetPropertyChangedSignal("RichText"):Connect(function()
                label.RichText = source.RichText
            end)
            local textConn = source:GetPropertyChangedSignal("Text"):Connect(function()
                label.Text = source.Text
            end)
            local visibleConn = source:GetPropertyChangedSignal("Visible"):Connect(function()
                label.Visible = source.Visible
            end)
            return function()
                textConn:Disconnect()
                visibleConn:Disconnect()
                richConn:Disconnect()
            end
        elseif kind == "Button" then
            target:CreateButton(args[1], args[2])
        elseif kind == "Toggle" then
            local mirror
            mirror = target:CreateToggle(args[1], source:Get(), function(state)
                source:Set(state, false, mirror)
            end)
            mirror:SetVisible(source:IsVisible())
            return source:_AddMirror(mirror)
        elseif kind == "Slider" then
            local mirror
            mirror = target:CreateSlider(args[1], args[2], args[3], source:Get(), function(value)
                source:Set(value, false, mirror)
            end, args[6])
            mirror:SetVisible(source:IsVisible())
            return source:_AddMirror(mirror)
        elseif kind == "Keybind" then
            local mirror
            mirror = target:CreateKeybind(args[1], source:Get(), function(key)
                source:Set(key, false, mirror)
            end)
            mirror:SetVisible(source:IsVisible())
            return source:_AddMirror(mirror)
        elseif kind == "Dropdown" then
            local mirror
            mirror = target:CreateDropdown(args[1], source:GetOptions(), source:Get(), function(option)
                source:Set(option, false, mirror)
            end)
            mirror:SetVisible(source:IsVisible())
            return source:_AddMirror(mirror)
        elseif kind == "Subheader" then
            target:CreateSubheader(args[1], args[2])
        elseif kind == "ButtonRow" then
            target:CreateButtonRow(args[1])
        elseif kind == "TextBox" then
            local mirror
            mirror = target:CreateTextBox(args[1], args[2], function(value)
                source:Set(value, false, mirror)
            end)
            mirror:Set(source:Get(), true)
            mirror:SetVisible(source:IsVisible())
            return source:_AddMirror(mirror)
        elseif kind == "MultiDropdown" then
            local mirror
            mirror = target:CreateMultiDropdown(args[1], source:GetOptions(), source:Get(), function(list)
                source:Set(list, false, mirror)
            end)
            mirror:SetVisible(source:IsVisible())
            return source:_AddMirror(mirror)
        elseif kind == "Console" then
            local mirror = target:CreateConsole(args[1])
            return source:_AddMirror(mirror)
        end
        return nil
    end

    local function SetFavorite(record, favorited)
        favorited = favorited and true or false
        if record.Favorited == favorited or not FavoritesTab then
            return
        end
        record.Favorited = favorited

        if favorited then
            -- put the copy in whichever column is currently lighter
            local weight = {Left = 0, Right = 0}
            for _, other in ipairs(favoriteRecords) do
                weight[other.FavSide] = weight[other.FavSide] + #other.Elements + 1
            end
            record.FavSide = weight.Left <= weight.Right and "Left" or "Right"
            table.insert(favoriteRecords, record)

            record.Cleanups = {}
            record.MirrorSection = FavoritesTab:CreateSection(record.Name, record.FavSide, {Record = record})
            for _, element in ipairs(record.Elements) do
                local cleanup = MirrorElement(record.MirrorSection, element)
                if cleanup then
                    table.insert(record.Cleanups, cleanup)
                end
            end
        else
            for _, cleanup in ipairs(record.Cleanups or {}) do
                pcall(cleanup)
            end
            record.Cleanups = {}
            if record.MirrorSection then
                record.MirrorSection:_Destroy()
                record.MirrorSection = nil
            end
            local index = table.find(favoriteRecords, record)
            if index then
                table.remove(favoriteRecords, index)
            end
        end

        if record.RenderStar then
            record.RenderStar(favorited)
        end
        FavoritesTab:_SetEmpty(#favoriteRecords == 0)
        RequestSave()
    end

    -- Applies a config table to every control (callbacks fire). resetMissing = true puts every control that
    -- is not in `values` back to its default and replaces the favorites completely (used by Import).
    local function ApplyConfigData(values, favorites, resetMissing)
        Restoring = true
        for _, entry in ipairs(ConfigRegistry) do
            local saved = values[entry.Key]
            if saved == nil and resetMissing then
                saved = entry.Default
            end
            if saved ~= nil then
                pcall(function()
                    local object = entry.Object
                    if entry.Kind == "Toggle" then
                        if type(saved) == "boolean" then
                            object:Set(saved)
                        end
                    elseif entry.Kind == "Slider" then
                        if type(saved) == "number" then
                            object:Set(saved)
                        end
                    elseif entry.Kind == "Dropdown" then
                        if type(saved) == "string" then
                            object:Set(saved)
                        end
                    elseif entry.Kind == "Keybind" then
                        local keyCode = type(saved) == "string" and Enum.KeyCode[saved]
                        if keyCode and keyCode ~= object:Get() then
                            object:Set(keyCode)
                        end
                    end
                end)
            end
        end
        if resetMissing then
            for _, record in ipairs(table.clone(favoriteRecords)) do
                pcall(SetFavorite, record, false)
            end
        end
        for _, sectionKey in ipairs(favorites) do
            local record = ConfigSections[sectionKey]
            if record then
                pcall(SetFavorite, record, true)
            end
        end
        Restoring = false
    end

    ApplySavedConfig = function()
        local ok, err = pcall(ApplyConfigData, ConfigValues, ConfigFavorites, false)
        Restoring = false -- must never stay true, it blocks saving and mutes notifications
        configReady = true
        if not ok then
            warn("[Polaris] Restoring settings failed: " .. tostring(err))
        end
    end

    -- [ IMPORT / EXPORT ] --
    local CONFIGS_FOLDER = CONFIG_ROOT .. "/Configurations/AJHub"

    function Window:ConfigsSupported()
        return canSave
    end

    -- names (without .json) of every config in Polaris/Configurations
    function Window:ListConfigs()
        local names = {}
        if not canSave or type(listfiles) ~= "function" then
            return names
        end
        pcall(function()
            EnsureFolder(CONFIG_ROOT)
            EnsureFolder(CONFIGS_FOLDER)
            for _, path in ipairs(listfiles(CONFIGS_FOLDER)) do
                local name = string.match(path, "([^/\\]+)%.json$")
                if name then
                    table.insert(names, name)
                end
            end
        end)
        table.sort(names, function(a, b)
            return string.lower(a) < string.lower(b)
        end)
        return names
    end

    -- returns true, finalName  or  false, errorMessage. Never overwrites an existing config.
    function Window:ExportConfig(rawName)
        if not canSave then
            return false, "Your executor does not support saving files."
        end
        local name = tostring(rawName or "")
        name = (string.gsub(name, "%.[Jj][Ss][Oo][Nn]$", ""))
        name = (string.gsub(name, '[\\/:*?"<>|%c]', ""))
        name = (string.gsub(name, "^%s+", ""))
        name = (string.gsub(name, "%s+$", ""))
        name = string.sub(name, 1, 40)
        if name == "" then
            return false, "Type a name for the config first."
        end

        local path = CONFIGS_FOLDER .. "/" .. name .. ".json"
        for _, existing in ipairs(Window:ListConfigs()) do
            if string.lower(existing) == string.lower(name) then
                return false, 'A config named "' .. existing .. '" already exists. Pick another name.'
            end
        end
        local exists = false
        pcall(function()
            exists = isfile(path)
        end)
        if exists then
            return false, 'A config named "' .. name .. '" already exists. Pick another name.'
        end

        local ok = pcall(function()
            EnsureFolder(CONFIG_ROOT)
            EnsureFolder(CONFIGS_FOLDER)
            writefile(path, HttpService:JSONEncode(BuildConfigData()))
        end)
        if not ok then
            return false, "Could not write the config file."
        end
        return true, name
    end

    function Window:GetVersion()
        return VERSION
    end

    -- script version a config was exported with (nil when unknown, e.g. very old configs)
    function Window:GetConfigVersion(name)
        if not canSave then
            return nil
        end
        local version
        pcall(function()
            local decoded = HttpService:JSONDecode(readfile(CONFIGS_FOLDER .. "/" .. tostring(name) .. ".json"))
            if type(decoded) == "table" and type(decoded.ScriptVersion) == "string" then
                version = decoded.ScriptVersion
            end
        end)
        return version
    end

    -- Replaces ALL current settings with the ones in the config, then saves them as your settings.
    function Window:ImportConfig(name)
        if not canSave then
            return false, "Your executor does not support saving files."
        end
        local path = CONFIGS_FOLDER .. "/" .. tostring(name) .. ".json"
        local decoded
        local ok = pcall(function()
            decoded = HttpService:JSONDecode(readfile(path))
        end)
        if not ok or type(decoded) ~= "table" or type(decoded.Values) ~= "table" then
            return false, "That config could not be read."
        end
        local applied, applyError = pcall(
            ApplyConfigData,
            decoded.Values,
            type(decoded.Favorites) == "table" and decoded.Favorites or {},
            true
        )
        Restoring = false
        SaveConfig()
        if not applied then
            return false, "Importing failed: " .. tostring(applyError)
        end
        return true
    end

    -- [ 4. TABS ] --
    -- internal (optional, used by the Favorites tab): {Color = Color3}
    function Window:CreateTab(tabName, icon, description, internal, style)
        local Tab = {}
        local tabColor = (internal and internal.Color) or (style and style.Color) or THEME.Accent
        if not internal then
            RegisterLoadingItem("Tab", tabName)
        end

        local iconImage
        if type(icon) == "number" then
            iconImage = "rbxassetid://" .. tostring(icon)
        elseif type(icon) == "string" then
            iconImage = string.match(icon, "^%d+$") and ("rbxassetid://" .. icon) or icon
        elseif icon ~= nil then
            error("CreateTab icon must be a Roblox asset ID number or image URI string.", 2)
        end
        
        local TabBtn = Instance.new("TextButton")
        TabBtn.Parent = TabContainer
        TabBtn.BackgroundColor3 = tabColor
        TabBtn.LayoutOrder = internal and -1 or (style and style.Order) or 0
        TabBtn.BackgroundTransparency = 1
        TabBtn.BorderSizePixel = 0
        TabBtn.Size = UDim2.new(1, -24, 0, 38)
        TabBtn.Text = ""
        TabBtn.AutoButtonColor = false
        TabBtn.ClipsDescendants = true
        Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 10)

        TabBtn:SetAttribute("Selected", false)
        TabBtn:SetAttribute("Hovered", false)
        TabBtn:SetAttribute("TabColor", tabColor)
        TabBtn:SetAttribute("TabTextColor", (internal or (style and style.Color)) and tabColor or THEME.Text)
        if style and style.Color then
            -- styled (e.g. event) tabs keep a tinted icon even when not selected
            TabBtn:SetAttribute("TabIdleIcon", tabColor:Lerp(THEME.Muted, 0.4))
        end

        local Indicator = Instance.new("Frame")
        Indicator.Name = "Indicator"
        Indicator.Parent = TabBtn
        Indicator.BackgroundColor3 = tabColor
        Indicator.BackgroundTransparency = 1
        Indicator.BorderSizePixel = 0
        Indicator.AnchorPoint = Vector2.new(0, 0.5)
        Indicator.Position = UDim2.new(0, 0, 0.5, 0)
        Indicator.Size = UDim2.new(0, 3, 0, 6)
        Instance.new("UICorner", Indicator).CornerRadius = UDim.new(1, 0)

        local TabLabel = Instance.new("TextLabel")
        TabLabel.Name = "TabLabel"
        TabLabel.Parent = TabBtn
        TabLabel.ZIndex = TabBtn.ZIndex + 1
        TabLabel.BackgroundTransparency = 1
        TabLabel.Position = UDim2.new(0, iconImage and 42 or 16, 0, 0)
        TabLabel.Size = UDim2.new(1, iconImage and -52 or -28, 1, 0)
        TabLabel.FontFace = UIFont(Enum.FontWeight.Medium)
        TabLabel.Text = tabName
        TabLabel.TextColor3 = THEME.Muted
        TabLabel.TextSize = 13
        TabLabel.TextXAlignment = Enum.TextXAlignment.Left

        -- optional pill on the right of the tab (style.Badge = "EVENT")
        if style and style.Badge then
            TabLabel.Size = UDim2.new(1, (iconImage and -52 or -28) - 48, 1, 0)
            local Badge = Instance.new("TextLabel")
            Badge.Name = "Badge"
            Badge.Parent = TabBtn
            Badge.ZIndex = TabBtn.ZIndex + 1
            Badge.AnchorPoint = Vector2.new(1, 0.5)
            Badge.Position = UDim2.new(1, -10, 0.5, 0)
            Badge.Size = UDim2.new(0, 42, 0, 16)
            Badge.BackgroundColor3 = tabColor
            Badge.BackgroundTransparency = 0.82
            Badge.BorderSizePixel = 0
            Badge.FontFace = UIFont(Enum.FontWeight.Bold)
            Badge.Text = tostring(style.Badge)
            Badge.TextColor3 = tabColor
            Badge.TextSize = 9
            Instance.new("UICorner", Badge).CornerRadius = UDim.new(1, 0)
            AddStroke(Badge, tabColor, 1, 0.6)
        end

        if style and style.Sunrays then
            -- small sun halo around the icon: a faint glow and a ring of short rays that slowly rotates
            local SunGlow = Instance.new("Frame")
            SunGlow.Name = "SunGlow"
            SunGlow.Parent = TabBtn
            SunGlow.ZIndex = 0
            SunGlow.AnchorPoint = Vector2.new(0.5, 0.5)
            SunGlow.Position = UDim2.new(0, 25, 0.5, 0)
            SunGlow.Size = UDim2.fromOffset(24, 24)
            SunGlow.BackgroundColor3 = tabColor
            SunGlow.BackgroundTransparency = 0.9
            SunGlow.BorderSizePixel = 0
            Instance.new("UICorner", SunGlow).CornerRadius = UDim.new(1, 0)
            TweenService:Create(
                SunGlow,
                TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
                {BackgroundTransparency = 0.78}
            ):Play()

            local SunRays = Instance.new("Frame")
            SunRays.Name = "SunRays"
            SunRays.Parent = TabBtn
            SunRays.ZIndex = 0
            SunRays.BackgroundTransparency = 1
            SunRays.AnchorPoint = Vector2.new(0.5, 0.5)
            SunRays.Position = UDim2.new(0, 25, 0.5, 0)
            SunRays.Size = UDim2.fromOffset(0, 0)
            for index = 0, 7 do
                -- every spoke is an empty frame that is rotated; its ray sits a few pixels away from the centre
                local Spoke = Instance.new("Frame")
                Spoke.Parent = SunRays
                Spoke.ZIndex = 0
                Spoke.BackgroundTransparency = 1
                Spoke.AnchorPoint = Vector2.new(0.5, 0.5)
                Spoke.Position = UDim2.new(0.5, 0, 0.5, 0)
                Spoke.Size = UDim2.fromOffset(0, 0)
                Spoke.Rotation = index * 45
                local Ray = Instance.new("Frame")
                Ray.Parent = Spoke
                Ray.ZIndex = 0
                Ray.AnchorPoint = Vector2.new(0, 0.5)
                Ray.Position = UDim2.fromOffset(14, 0)
                Ray.Size = UDim2.fromOffset(5, 2)
                Ray.BackgroundColor3 = tabColor
                Ray.BackgroundTransparency = 0.45
                Ray.BorderSizePixel = 0
                Instance.new("UICorner", Ray).CornerRadius = UDim.new(1, 0)
            end
            TweenService:Create(
                SunRays,
                TweenInfo.new(24, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
                {Rotation = 360}
            ):Play()
        end

        local TabIcon
        if iconImage and iconImage ~= "" then
            TabIcon = Instance.new("ImageLabel")
            TabIcon.Name = "TabIcon"
            TabIcon.Parent = TabBtn
            TabIcon.ZIndex = TabBtn.ZIndex + 1
            TabIcon.BackgroundTransparency = 1
            TabIcon.Position = UDim2.new(0, 16, 0.5, -9)
            TabIcon.Size = UDim2.new(0, 18, 0, 18)
            TabIcon.Image = iconImage
            TabIcon.ImageColor3 = THEME.Muted
            TabIcon.ScaleType = Enum.ScaleType.Fit
        end

        local function UpdateTabButton(button)
            local selected = button:GetAttribute("Selected")
            local hovered = button:GetAttribute("Hovered")
            local accent = button:GetAttribute("TabColor") or THEME.Accent
            local selectedText = button:GetAttribute("TabTextColor") or THEME.Text
            local textColor = selected and selectedText or (hovered and THEME.SubText or THEME.Muted)

            Tween(button, {
                BackgroundTransparency = selected and 0.84 or (hovered and 0.93 or 1),
            }, 0.18)
            Tween(button.TabLabel, {TextColor3 = textColor}, 0.18)
            button.TabLabel.FontFace = UIFont(selected and Enum.FontWeight.Bold or Enum.FontWeight.Medium)
            Tween(button.Indicator, {
                BackgroundTransparency = selected and 0 or 1,
                Size = selected and UDim2.new(0, 3, 0, 18) or UDim2.new(0, 3, 0, 6),
            }, 0.22, Enum.EasingStyle.Quad)

            local buttonIcon = button:FindFirstChild("TabIcon")
            if buttonIcon then
                Tween(buttonIcon, {ImageColor3 = selected and accent or (button:GetAttribute("TabIdleIcon") or textColor)}, 0.18)
            end
        end

        local function SetTabSelected(button, selected)
            button:SetAttribute("Selected", selected)
            UpdateTabButton(button)
        end

        TabBtn.MouseEnter:Connect(function()
            TabBtn:SetAttribute("Hovered", true)
            UpdateTabButton(TabBtn)
        end)
        TabBtn.MouseLeave:Connect(function()
            TabBtn:SetAttribute("Hovered", false)
            UpdateTabButton(TabBtn)
        end)

        local TabPage = Instance.new("ScrollingFrame")
        TabPage.Parent = ContentArea
        TabPage.BackgroundTransparency = 1
        TabPage.Size = UDim2.new(1, 0, 1, 0)
        TabPage.BorderSizePixel = 0
        TabPage.ScrollBarThickness = 4
        TabPage.ScrollBarImageColor3 = Color3.fromRGB(70, 68, 104)
        TabPage.Visible = firstTab and not internal
        TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)

        local PageScale = Instance.new("UIScale")
        PageScale.Parent = TabPage
        table.insert(contentScalers, {Page = TabPage, Scale = PageScale})
        ApplyContentScale()

        local PagePadding = Instance.new("UIPadding", TabPage)
        PagePadding.PaddingLeft = UDim.new(0, 16)
        PagePadding.PaddingRight = UDim.new(0, 16)
        PagePadding.PaddingTop = UDim.new(0, 14)
        PagePadding.PaddingBottom = UDim.new(0, 16)

        -- Columns
        local LeftCol = Instance.new("Frame")
        LeftCol.Name = "LeftCol"
        LeftCol.Parent = TabPage
        LeftCol.BackgroundTransparency = 1
        LeftCol.Position = UDim2.new(0, 0, 0, 0)
        LeftCol.Size = UDim2.new(0.5, -8, 1, 0)

        local RightCol = Instance.new("Frame")
        RightCol.Name = "RightCol"
        RightCol.Parent = TabPage
        RightCol.BackgroundTransparency = 1
        RightCol.Position = UDim2.new(0.5, 8, 0, 0)
        RightCol.Size = UDim2.new(0.5, -8, 1, 0)

        local FullSectionsContainer = Instance.new("Frame")
        FullSectionsContainer.Name = "FullSections"
        FullSectionsContainer.Parent = TabPage
        FullSectionsContainer.BackgroundTransparency = 1
        FullSectionsContainer.Size = UDim2.new(1, 0, 1, 0)

        local FullSectionsLayout = Instance.new("UIListLayout")
        FullSectionsLayout.Parent = FullSectionsContainer
        FullSectionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
        FullSectionsLayout.Padding = UDim.new(0, 10)

        local EmptyStateLabel = Instance.new("TextLabel")
        EmptyStateLabel.Name = "EmptyStateLabel"
        EmptyStateLabel.Parent = TabPage
        EmptyStateLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        EmptyStateLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        EmptyStateLabel.Size = UDim2.new(1, -40, 0, 30)
        EmptyStateLabel.BackgroundTransparency = 1
        EmptyStateLabel.FontFace = UIFont(Enum.FontWeight.Medium)
        EmptyStateLabel.Text = "Nothing to see here"
        EmptyStateLabel.TextColor3 = THEME.Muted
        EmptyStateLabel.TextSize = 14
        EmptyStateLabel.ZIndex = 2

        local LeftList = Instance.new("UIListLayout", LeftCol)
        LeftList.SortOrder = Enum.SortOrder.LayoutOrder
        LeftList.Padding = UDim.new(0, 10)

        local RightList = Instance.new("UIListLayout", RightCol)
        RightList.SortOrder = Enum.SortOrder.LayoutOrder
        RightList.Padding = UDim.new(0, 10)

        local function UpdateCanvas()
            local leftSize = UnscaleContent(LeftList.AbsoluteContentSize.Y)
            local rightSize = UnscaleContent(RightList.AbsoluteContentSize.Y)
            local fullSize = UnscaleContent(FullSectionsLayout.AbsoluteContentSize.Y)
            -- full width sections go BELOW the two columns (they used to be drawn on top of them)
            local columnsSize = math.max(leftSize, rightSize)
            local gap = (columnsSize > 0 and fullSize > 0) and 10 or 0
            FullSectionsContainer.Position = UDim2.new(0, 0, 0, columnsSize + gap)
            TabPage.CanvasSize = UDim2.new(0, 0, 0, columnsSize + gap + fullSize + 30)
        end

        LeftList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
        RightList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
        FullSectionsLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)

        function Tab:_SetEmpty(visible, text)
            if text then
                EmptyStateLabel.Text = text
            end
            EmptyStateLabel.Visible = visible
        end

        if firstTab and not internal then
            SetTabSelected(TabBtn, true)
            HeaderTitle.Text = tabName; HeaderSub.Text = description or ""
            firstTab = false
        end

        TabBtn.MouseButton1Click:Connect(function()
            for _, child in pairs(TabContainer:GetChildren()) do
                if child:IsA("TextButton") then
                    SetTabSelected(child, false)
                end
            end
            SetTabSelected(TabBtn, true)

            for _, page in pairs(ContentArea:GetChildren()) do
                if page:IsA("ScrollingFrame") then page.Visible = false end
            end
            TabPage.Visible = true
            HeaderTitle.Text = tabName; HeaderSub.Text = description or ""
        end)

        -- [ 5. SECTIONS ] --
        -- internal (used by the Favorites tab): {Record = sectionRecord} makes this section a live copy
        function Tab:CreateSection(sectionName, side, internal)
            local Section = {}
            side = side or "Left"
            local isMirror = internal ~= nil
            local RegisterLoadingItem = isMirror and function() end or RegisterLoadingItem
            RegisterLoadingItem("Section", sectionName)
            EmptyStateLabel.Visible = false
            local sectionRecord = isMirror and internal.Record or {
                Name = sectionName,
                Side = side,
                Elements = {},
                Cleanups = {},
                Favorited = false,
            }
            local parentCol
            if side == "Full" then
                parentCol = FullSectionsContainer
            else
                parentCol = (side == "Left") and LeftCol or RightCol
            end

            local SecFrame = Instance.new("Frame")
            SecFrame.Parent = parentCol
            SecFrame.BackgroundColor3 = THEME.Card
            SecFrame.BorderSizePixel = 0
            SecFrame.Size = UDim2.new(1, 0, 0, 44)
            Instance.new("UICorner", SecFrame).CornerRadius = UDim.new(0, 10)
            AddStroke(SecFrame, THEME.Stroke, 1)

            local SecDot = Instance.new("Frame")
            SecDot.Name = "SecDot"
            SecDot.Parent = SecFrame
            SecDot.BackgroundColor3 = Color3.new(1, 1, 1)
            SecDot.BorderSizePixel = 0
            SecDot.Position = UDim2.new(0, 18, 0, 18)
            SecDot.Size = UDim2.new(0, 7, 0, 7)
            Instance.new("UICorner", SecDot).CornerRadius = UDim.new(1, 0)
            AccentGradient(SecDot, 45)

            local SecTitle = Instance.new("TextLabel")
            SecTitle.Parent = SecFrame
            SecTitle.BackgroundTransparency = 1
            SecTitle.Position = UDim2.new(0, 33, 0, 11)
            SecTitle.Size = UDim2.new(1, -84, 0, 19)
            SecTitle.FontFace = UIFont(Enum.FontWeight.Bold)
            SecTitle.Text = sectionName
            SecTitle.TextColor3 = THEME.Text
            SecTitle.TextSize = 14
            SecTitle.TextXAlignment = Enum.TextXAlignment.Left

            -- favorite star (green star-plus -> red star-minus)
            local StarButton = Instance.new("ImageButton")
            StarButton.Name = "FavoriteButton"
            StarButton.Parent = SecFrame
            StarButton.BackgroundTransparency = 1
            StarButton.AnchorPoint = Vector2.new(1, 0)
            StarButton.Position = UDim2.new(1, -16, 0, 10)
            StarButton.Size = UDim2.new(0, 20, 0, 20)
            StarButton.ScaleType = Enum.ScaleType.Fit
            StarButton.AutoButtonColor = false
            StarButton.ImageTransparency = 0.2

            local function RenderStar(favorited)
                StarButton.Image = "rbxassetid://" .. icons[favorited and "star-minus" or "star-plus"]
                StarButton.ImageColor3 = favorited and STAR_REMOVE_COLOR or STAR_ADD_COLOR
            end
            if isMirror then
                RenderStar(true)
            else
                sectionRecord.Section = Section
                sectionRecord.Key = tabName .. "/" .. sectionName
                ConfigSections[sectionRecord.Key] = sectionRecord
                sectionRecord.RenderStar = RenderStar
                RenderStar(false)
            end
            StarButton.MouseEnter:Connect(function()
                Tween(StarButton, {ImageTransparency = 0}, 0.12)
            end)
            StarButton.MouseLeave:Connect(function()
                Tween(StarButton, {ImageTransparency = 0.2}, 0.12)
            end)
            StarButton.Activated:Connect(function()
                SetFavorite(sectionRecord, not sectionRecord.Favorited)
            end)

            local SecDivider = Instance.new("Frame")
            SecDivider.Parent = SecFrame
            SecDivider.BackgroundColor3 = THEME.Stroke
            SecDivider.BorderSizePixel = 0
            SecDivider.Position = UDim2.new(0, 18, 0, 36)
            SecDivider.Size = UDim2.new(1, -36, 0, 1)
            local dividerFade = Instance.new("UIGradient")
            dividerFade.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 1),
            })
            dividerFade.Parent = SecDivider

            local SecContent = Instance.new("Frame")
            SecContent.Parent = SecFrame
            SecContent.BackgroundTransparency = 1
            SecContent.Position = UDim2.new(0, 0, 0, 46)
            SecContent.Size = UDim2.new(1, 0, 1, -46)

            local SecLayout = Instance.new("UIListLayout")
            SecLayout.Parent = SecContent
            SecLayout.SortOrder = Enum.SortOrder.LayoutOrder
            SecLayout.Padding = UDim.new(0, 5)

            local SecPadding = Instance.new("UIPadding", SecContent)
            SecPadding.PaddingLeft = UDim.new(0, 8)
            SecPadding.PaddingRight = UDim.new(0, 8)
            SecPadding.PaddingBottom = UDim.new(0, 10)

            local function ResizeSection()
                SecFrame.Size = UDim2.new(1, 0, 0, math.floor(UnscaleContent(SecLayout.AbsoluteContentSize.Y) + 0.5) + 56)
                UpdateCanvas()
            end

            SecLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(ResizeSection)

            function Section:SetFavorite(state)
                SetFavorite(sectionRecord, state)
            end

            function Section:IsFavorite()
                return sectionRecord.Favorited
            end

            function Section:_Destroy()
                SecFrame:Destroy()
            end

            -- the frame that holds this section's elements (for custom widgets)
            function Section:GetContent()
                return SecContent
            end

            -- remembers every element so the section can be copied into the Favorites tab
            local function RecordElement(kind, args, object)
                if isMirror then
                    return
                end
                local element = {Kind = kind, Args = args, Object = object}
                if (kind == "Toggle" or kind == "Slider" or kind == "Keybind" or kind == "Dropdown")
                    and not (kind == "Dropdown" and args[5]) and not Window.NoSaveControls[tostring(args[1])]
                    and (Window.SaveOnlyTabs == nil or Window.SaveOnlyTabs[tabName]) then
                    local default
                    if kind == "Toggle" then
                        default = args[2] and true or false
                    elseif kind == "Slider" then
                        default = args[4] or args[2]
                    elseif kind == "Keybind" then
                        default = args[2] and args[2].Name or nil
                    elseif kind == "Dropdown" then
                        default = args[3] or (args[2] and args[2][1])
                    end
                    RegisterConfig(tabName .. "/" .. sectionName .. "/" .. tostring(args[1]), kind, object, default)
                end
                table.insert(sectionRecord.Elements, element)
                if sectionRecord.Favorited and sectionRecord.MirrorSection then
                    local cleanup = MirrorElement(sectionRecord.MirrorSection, element)
                    if cleanup then
                        table.insert(sectionRecord.Cleanups, cleanup)
                    end
                end
            end

            -- [ 6. ELEMENTS ] --

            -- icon (optional): an image asset id (number, digits or rbxassetid://...) or an emoji
            function Section:CreateLabel(text, icon)
                RegisterLoadingItem("Label", text)
                local label = Instance.new("TextLabel")
                label.Parent = SecContent
                label.BackgroundColor3 = THEME.Element
                label.BackgroundTransparency = 0.4
                label.BorderSizePixel = 0
                label.Size = UDim2.new(1, 0, 0, 28) -- minimum height, grows when the text wraps
                label.AutomaticSize = Enum.AutomaticSize.Y
                label.FontFace = UIFont(Enum.FontWeight.Regular)
                label.Text = tostring(text)
                label.TextColor3 = THEME.SubText
                label.TextSize = 11
                label.TextWrapped = true
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.TextYAlignment = Enum.TextYAlignment.Center
                Instance.new("UICorner", label).CornerRadius = UDim.new(0, 8)
                local labelPadding = Instance.new("UIPadding", label)
                labelPadding.PaddingLeft = UDim.new(0, 10)
                labelPadding.PaddingRight = UDim.new(0, 10)
                labelPadding.PaddingTop = UDim.new(0, 6)
                labelPadding.PaddingBottom = UDim.new(0, 6)
                if icon and icon ~= "" then
                    labelPadding.PaddingLeft = UDim.new(0, 36) -- make room for the icon
                    local image = tostring(icon)
                    if string.match(image, "^%d+$") then
                        image = "rbxassetid://" .. image
                    end
                    local isImage = string.match(image, "^rbx") ~= nil
                    local iconObject = Instance.new(isImage and "ImageLabel" or "TextLabel")
                    iconObject.Name = "Icon"
                    iconObject.BackgroundTransparency = 1
                    iconObject.AnchorPoint = Vector2.new(0, 0.5)
                    iconObject.Position = UDim2.new(0, -28, 0.5, 0) -- relative to the padded area
                    iconObject.Size = UDim2.new(0, 20, 0, 20)
                    if isImage then
                        iconObject.Image = image
                        iconObject.ScaleType = Enum.ScaleType.Fit
                    else
                        iconObject.Text = image
                        iconObject.TextSize = 15
                    end
                    iconObject.Parent = label
                end
                RecordElement("Label", {text, icon}, label)
                return label
            end

            function Section:CreateConsole(height)
                RegisterLoadingItem("Console", sectionName)
                local console = {}
                local entries = {}
                local entriesByMessage = {}
                local mirrors = {}
                local maxEntries = 200
                local maximumHeight = math.max(80, math.floor((UnscaleContent(TabPage.AbsoluteWindowSize.Y) - 100) * 0.55))
                local minimumHeight = math.min(height or 100, maximumHeight)

                local function FormatEntries()
                    local formattedEntries = {}
                    for _, entry in ipairs(entries) do
                        table.insert(
                            formattedEntries,
                            entry.Count > 1 and string.format("[x%d] %s", entry.Count, entry.Message)
                                or entry.Message
                        )
                    end
                    return table.concat(formattedEntries, "\n")
                end

                local consoleFrame = Instance.new("ScrollingFrame")
                consoleFrame.Name = "Console"
                consoleFrame.Parent = SecContent
                consoleFrame.Size = UDim2.new(1, 0, 0, minimumHeight)
                consoleFrame.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
                consoleFrame.BorderSizePixel = 0
                consoleFrame.ScrollBarThickness = 3
                consoleFrame.ScrollBarImageColor3 = Color3.fromRGB(70, 72, 82)
                consoleFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
                Instance.new("UICorner", consoleFrame).CornerRadius = UDim.new(0, 6)

                local logText = Instance.new("TextLabel")
                logText.Name = "LogText"
                logText.Parent = consoleFrame
                logText.Position = UDim2.new(0, 8, 0, 6)
                logText.Size = UDim2.new(1, -16, 0, 0)
                logText.BackgroundTransparency = 1
                logText.Font = Enum.Font.Code
                logText.Text = ""
                logText.TextColor3 = Color3.fromRGB(190, 205, 190)
                logText.TextSize = 11
                logText.TextWrapped = true
                logText.TextXAlignment = Enum.TextXAlignment.Left
                logText.TextYAlignment = Enum.TextYAlignment.Top

                local function UpdateConsoleSize()
                    local textWidth = math.max(1, UnscaleContent(consoleFrame.AbsoluteSize.X) - 24)
                    local textHeight = math.ceil(TextService:GetTextSize(
                        logText.Text,
                        logText.TextSize,
                        logText.Font,
                        Vector2.new(textWidth, 100000)
                    ).Y)
                    local contentHeight = math.max(18, textHeight)
                    local availableHeight = math.max(80, math.floor((UnscaleContent(TabPage.AbsoluteWindowSize.Y) - 100) * 0.55))
                    maximumHeight = availableHeight
                    minimumHeight = math.min(minimumHeight, maximumHeight)
                    local frameHeight = math.min(math.max(minimumHeight, contentHeight + 12), maximumHeight)

                    logText.Size = UDim2.new(1, -16, 0, contentHeight)
                    consoleFrame.Size = UDim2.new(1, 0, 0, frameHeight)
                    consoleFrame.CanvasSize = UDim2.new(0, 0, 0, contentHeight + 12)
                    ResizeSection()
                end

                TabPage:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(function()
                    if consoleFrame.Parent then
                        UpdateConsoleSize()
                    end
                end)
                UpdateConsoleSize()

                function console:Log(message)
                    local messageText = tostring(message)
                    for _, m in ipairs(mirrors) do
                        m:Log(messageText)
                    end
                    local entry = entriesByMessage[messageText]
                    if entry then
                        entry.Count = entry.Count + 1
                    else
                        entry = {
                            Message = messageText,
                            Count = 1,
                        }
                        table.insert(entries, entry)
                        entriesByMessage[messageText] = entry
                        if #entries > maxEntries then
                            local removedEntry = table.remove(entries, 1)
                            entriesByMessage[removedEntry.Message] = nil
                        end
                    end
                    logText.Text = FormatEntries()
                    task.defer(function()
                        if consoleFrame.Parent then
                            UpdateConsoleSize()
                            consoleFrame.CanvasPosition = Vector2.new(
                                0,
                                math.max(0, consoleFrame.CanvasSize.Y.Offset - UnscaleContent(consoleFrame.AbsoluteWindowSize.Y))
                            )
                        end
                    end)
                end

                function console:Clear()
                    for _, m in ipairs(mirrors) do
                        m:Clear()
                    end
                    table.clear(entries)
                    table.clear(entriesByMessage)
                    logText.Text = ""
                    task.defer(function()
                        if consoleFrame.Parent then
                            UpdateConsoleSize()
                            consoleFrame.CanvasPosition = Vector2.new(0, 0)
                        end
                    end)
                end

                function console:GetText()
                    return FormatEntries()
                end

                function console:_AddMirror(m)
                    for _, entry in ipairs(entries) do
                        for _ = 1, entry.Count do
                            m:Log(entry.Message)
                        end
                    end
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end

                RecordElement("Console", {height}, console)
                return console
            end

            -- BUTTON
            function Section:CreateButton(text, callback)
                RegisterLoadingItem("Button", text)
                local hovered = false

                local btn = Instance.new("TextButton")
                btn.Parent = SecContent
                btn.BackgroundColor3 = THEME.Element
                btn.BorderSizePixel = 0
                btn.Size = UDim2.new(1, 0, 0, 34)
                btn.FontFace = UIFont(Enum.FontWeight.Medium)
                btn.Text = text
                btn.TextColor3 = THEME.SubText
                btn.TextSize = 12
                btn.TextXAlignment = Enum.TextXAlignment.Left
                btn.AutoButtonColor = false
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
                local btnStroke = AddStroke(btn, THEME.Stroke, 1)
                Instance.new("UIPadding", btn).PaddingLeft = UDim.new(0, 12)

                local icon = Instance.new("ImageLabel")
                icon.Parent = btn
                icon.BackgroundTransparency = 1
                icon.Size = UDim2.new(0, 16, 0, 16)
                icon.Position = UDim2.new(1, -28, 0.5, -8)
                icon.Image = "rbxassetid://98397774104189"
                icon.ImageColor3 = THEME.Muted
                icon.ScaleType = Enum.ScaleType.Fit

                btn.MouseEnter:Connect(function()
                    hovered = true
                    Tween(btn, {BackgroundColor3 = THEME.ElementHover, TextColor3 = THEME.Text}, 0.15)
                    Tween(btnStroke, {Color = THEME.Accent}, 0.15)
                    Tween(icon, {ImageColor3 = THEME.Accent}, 0.15)
                end)
                btn.MouseLeave:Connect(function()
                    hovered = false
                    Tween(btn, {BackgroundColor3 = THEME.Element, TextColor3 = THEME.SubText}, 0.15)
                    Tween(btnStroke, {Color = THEME.Stroke}, 0.15)
                    Tween(icon, {ImageColor3 = THEME.Muted}, 0.15)
                end)
                btn.MouseButton1Down:Connect(function()
                    Tween(btn, {BackgroundColor3 = THEME.Card}, 0.08)
                end)
                btn.MouseButton1Up:Connect(function()
                    Tween(btn, {BackgroundColor3 = hovered and THEME.ElementHover or THEME.Element}, 0.12)
                end)
                btn.MouseButton1Click:Connect(function()
                    if callback then callback() end
                end)
                local ButtonObject = {}
                function ButtonObject:SetVisible(visible)
                    btn.Visible = visible
                end
                function ButtonObject:IsVisible()
                    return btn.Visible
                end
                function ButtonObject:SetText(newText)
                    btn.Text = tostring(newText)
                end
                RecordElement("Button", {text, callback}, nil)
                return ButtonObject
            end

            -- MULTI DROPDOWN: several options can be ticked at once. callback(arrayOfSelected)
            function Section:CreateMultiDropdown(text, options, default, callback)
                RegisterLoadingItem("Dropdown", text)
                options = options or {}
                local selected = {}
                for _, name in ipairs(default or {}) do
                    selected[tostring(name)] = true
                end
                local expanded = false
                local MultiDropdown = {}
                local mirrors = {}
                local dropVisible = true
                local optionButtons = {}
                local placeholder

                local HEADER_HEIGHT = 34
                local ROW_HEIGHT = 30
                local ROW_GAP = 2
                local MAX_ROWS = 6

                local function ListHeight()
                    local shown = math.min(math.max(#options, 1), MAX_ROWS)
                    return shown * ROW_HEIGHT + (shown - 1) * ROW_GAP
                end

                local function ExpandedHeight()
                    return HEADER_HEIGHT + 6 + ListHeight() + 6
                end

                -- selected options in list order (entries that are not in the list any more are kept at the end)
                local function GetList()
                    local list, used = {}, {}
                    for _, name in ipairs(options) do
                        if selected[name] then
                            list[#list + 1] = name
                            used[name] = true
                        end
                    end
                    for name in pairs(selected) do
                        if not used[name] then
                            list[#list + 1] = name
                        end
                    end
                    return list
                end

                local dropFrame = Instance.new("Frame")
                dropFrame.Name = "MultiDropdown"
                dropFrame.Parent = SecContent
                dropFrame.BackgroundColor3 = THEME.Element
                dropFrame.BorderSizePixel = 0
                dropFrame.Size = UDim2.new(1, 0, 0, HEADER_HEIGHT)
                dropFrame.ClipsDescendants = true
                Instance.new("UICorner", dropFrame).CornerRadius = UDim.new(0, 8)
                local dropStroke = AddStroke(dropFrame, THEME.Stroke, 1)

                local mainBtn = Instance.new("TextButton")
                mainBtn.Name = "Header"
                mainBtn.Parent = dropFrame
                mainBtn.BackgroundTransparency = 1
                mainBtn.Size = UDim2.new(1, 0, 0, HEADER_HEIGHT)
                mainBtn.Text = ""
                mainBtn.AutoButtonColor = false

                local titleLabel = Instance.new("TextLabel")
                titleLabel.Parent = mainBtn
                titleLabel.BackgroundTransparency = 1
                titleLabel.Position = UDim2.new(0, 12, 0, 0)
                titleLabel.Size = UDim2.new(0.5, -12, 1, 0)
                titleLabel.FontFace = UIFont(Enum.FontWeight.Medium)
                titleLabel.Text = text
                titleLabel.TextColor3 = THEME.SubText
                titleLabel.TextSize = 12
                titleLabel.TextXAlignment = Enum.TextXAlignment.Left
                titleLabel.TextTruncate = Enum.TextTruncate.AtEnd

                local valueLabel = Instance.new("TextLabel")
                valueLabel.Parent = mainBtn
                valueLabel.BackgroundTransparency = 1
                valueLabel.Position = UDim2.new(0.5, 0, 0, 0)
                valueLabel.Size = UDim2.new(0.5, -36, 1, 0)
                valueLabel.FontFace = UIFont(Enum.FontWeight.Bold)
                valueLabel.TextSize = 12
                valueLabel.TextXAlignment = Enum.TextXAlignment.Right
                valueLabel.TextTruncate = Enum.TextTruncate.AtEnd

                local chevron = Instance.new("Frame")
                chevron.Parent = mainBtn
                chevron.BackgroundTransparency = 1
                chevron.AnchorPoint = Vector2.new(1, 0.5)
                chevron.Position = UDim2.new(1, -13, 0.5, 0)
                chevron.Size = UDim2.new(0, 12, 0, 12)
                local chevronBars = {}
                for _, spec in ipairs({{0.28, 45}, {0.72, -45}}) do
                    local bar = Instance.new("Frame")
                    bar.Parent = chevron
                    bar.AnchorPoint = Vector2.new(0.5, 0.5)
                    bar.Position = UDim2.new(spec[1], 0, 0.42, 0)
                    bar.Size = UDim2.new(0, 7, 0, 2)
                    bar.Rotation = spec[2]
                    bar.BackgroundColor3 = THEME.Muted
                    bar.BorderSizePixel = 0
                    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
                    table.insert(chevronBars, bar)
                end

                local divider = Instance.new("Frame")
                divider.Parent = dropFrame
                divider.BackgroundColor3 = THEME.Stroke
                divider.BorderSizePixel = 0
                divider.Position = UDim2.new(0, 10, 0, HEADER_HEIGHT)
                divider.Size = UDim2.new(1, -20, 0, 1)

                local optScroll = Instance.new("ScrollingFrame")
                optScroll.Name = "Options"
                optScroll.Parent = dropFrame
                optScroll.BackgroundTransparency = 1
                optScroll.BorderSizePixel = 0
                optScroll.Position = UDim2.new(0, 6, 0, HEADER_HEIGHT + 6)
                optScroll.Size = UDim2.new(1, -12, 0, ListHeight())
                optScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                optScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                optScroll.ScrollingDirection = Enum.ScrollingDirection.Y
                optScroll.ScrollBarThickness = 3
                optScroll.ScrollBarImageColor3 = THEME.Muted
                optScroll.ScrollBarImageTransparency = 0.3

                local optLayout = Instance.new("UIListLayout")
                optLayout.Parent = optScroll
                optLayout.SortOrder = Enum.SortOrder.LayoutOrder
                optLayout.Padding = UDim.new(0, ROW_GAP)

                local function SetExpanded(state)
                    expanded = state
                    Tween(dropFrame, {Size = UDim2.new(1, 0, 0, expanded and ExpandedHeight() or HEADER_HEIGHT)}, 0.22, Enum.EasingStyle.Quart)
                    Tween(chevron, {Rotation = expanded and 180 or 0}, 0.2)
                    Tween(dropStroke, {Color = expanded and THEME.Accent or THEME.Stroke}, 0.15)
                    for _, bar in ipairs(chevronBars) do
                        Tween(bar, {BackgroundColor3 = expanded and THEME.Accent or THEME.Muted}, 0.15)
                    end
                end

                mainBtn.MouseButton1Click:Connect(function()
                    SetExpanded(not expanded)
                end)
                mainBtn.MouseEnter:Connect(function()
                    Tween(dropFrame, {BackgroundColor3 = THEME.ElementHover}, 0.15)
                    if not expanded then
                        Tween(dropStroke, {Color = THEME.Accent}, 0.15)
                    end
                end)
                mainBtn.MouseLeave:Connect(function()
                    Tween(dropFrame, {BackgroundColor3 = THEME.Element}, 0.15)
                    if not expanded then
                        Tween(dropStroke, {Color = THEME.Stroke}, 0.15)
                    end
                end)

                local function StyleOption(opt, hovered)
                    local record = optionButtons[opt]
                    if not record then
                        return
                    end
                    local isSelected = selected[opt] == true
                    record.Button.BackgroundColor3 = isSelected and THEME.Accent or THEME.ElementHover
                    Tween(record.Button, {
                        BackgroundTransparency = isSelected and (hovered and 0.72 or 0.86) or (hovered and 0.1 or 1),
                        TextColor3 = (isSelected or hovered) and THEME.Text or THEME.SubText,
                    }, 0.12)
                    record.Dot.Visible = isSelected
                end

                local function Refresh()
                    local list = GetList()
                    if #list == 0 then
                        valueLabel.Text = "None"
                        valueLabel.TextColor3 = THEME.Muted
                    else
                        valueLabel.Text = #list == 1 and list[1] or (#list .. " selected")
                        valueLabel.TextColor3 = THEME.Text
                    end
                    for name in pairs(optionButtons) do
                        StyleOption(name, false)
                    end
                end

                local function SyncMirrors(source)
                    for _, m in ipairs(mirrors) do
                        if m ~= source then
                            m:Set(GetList(), true)
                        end
                    end
                end

                local function BuildOptions(list)
                    for _, record in pairs(optionButtons) do
                        record.Button:Destroy()
                    end
                    table.clear(optionButtons)
                    if placeholder then
                        placeholder:Destroy()
                        placeholder = nil
                    end

                    for index, rawOpt in ipairs(list) do
                        local opt = tostring(rawOpt)
                        local optBtn = Instance.new("TextButton")
                        optBtn.Name = "Option"
                        optBtn.Parent = optScroll
                        optBtn.LayoutOrder = index
                        optBtn.BackgroundColor3 = THEME.Accent
                        optBtn.BackgroundTransparency = 1
                        optBtn.BorderSizePixel = 0
                        optBtn.Size = UDim2.new(1, -6, 0, ROW_HEIGHT)
                        optBtn.AutoButtonColor = false
                        optBtn.FontFace = UIFont(Enum.FontWeight.Medium)
                        optBtn.Text = opt
                        optBtn.TextColor3 = THEME.SubText
                        optBtn.TextSize = 12
                        optBtn.TextXAlignment = Enum.TextXAlignment.Left
                        optBtn.TextTruncate = Enum.TextTruncate.AtEnd
                        Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 6)
                        local optPadding = Instance.new("UIPadding", optBtn)
                        optPadding.PaddingLeft = UDim.new(0, 10)
                        optPadding.PaddingRight = UDim.new(0, 26)

                        local dot = Instance.new("Frame")
                        dot.Name = "SelectedDot"
                        dot.Parent = optBtn
                        dot.AnchorPoint = Vector2.new(1, 0.5)
                        dot.Position = UDim2.new(1, 18, 0.5, 0)
                        dot.Size = UDim2.new(0, 6, 0, 6)
                        dot.BackgroundColor3 = THEME.Accent
                        dot.BorderSizePixel = 0
                        dot.Visible = false
                        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

                        optionButtons[opt] = {Button = optBtn, Dot = dot}

                        optBtn.MouseEnter:Connect(function()
                            StyleOption(opt, true)
                        end)
                        optBtn.MouseLeave:Connect(function()
                            StyleOption(opt, false)
                        end)
                        optBtn.MouseButton1Click:Connect(function()
                            selected[opt] = (not selected[opt]) and true or nil
                            Refresh()
                            if callback then callback(GetList()) end
                            SyncMirrors()
                        end)
                    end

                    if #list == 0 then
                        placeholder = Instance.new("TextLabel")
                        placeholder.Name = "NoOptions"
                        placeholder.Parent = optScroll
                        placeholder.BackgroundTransparency = 1
                        placeholder.Size = UDim2.new(1, -6, 0, ROW_HEIGHT)
                        placeholder.FontFace = UIFont(Enum.FontWeight.Regular)
                        placeholder.Text = "No options"
                        placeholder.TextColor3 = THEME.Muted
                        placeholder.TextSize = 12
                        placeholder.TextXAlignment = Enum.TextXAlignment.Left
                        Instance.new("UIPadding", placeholder).PaddingLeft = UDim.new(0, 10)
                    end

                    optScroll.Size = UDim2.new(1, -12, 0, ListHeight())
                    if expanded then
                        Tween(dropFrame, {Size = UDim2.new(1, 0, 0, ExpandedHeight())}, 0.15)
                    end
                end

                local stringOptions = {}
                for index, opt in ipairs(options) do
                    stringOptions[index] = tostring(opt)
                end
                options = stringOptions
                BuildOptions(options)
                Refresh()

                -- Set(list, silent): replaces the selection, silent = true skips the callback
                function MultiDropdown:Set(list, silent, source)
                    local newSelected = {}
                    for _, name in ipairs(list or {}) do
                        newSelected[tostring(name)] = true
                    end
                    local same = true
                    for name in pairs(newSelected) do
                        if not selected[name] then
                            same = false
                        end
                    end
                    for name in pairs(selected) do
                        if not newSelected[name] then
                            same = false
                        end
                    end
                    if same then
                        return
                    end
                    selected = newSelected
                    Refresh()
                    SyncMirrors(source)
                    if callback and not silent then
                        callback(GetList())
                    end
                end

                function MultiDropdown:Get()
                    return GetList()
                end

                function MultiDropdown:GetOptions()
                    return options
                end

                function MultiDropdown:SetOptions(list)
                    local converted = {}
                    for index, opt in ipairs(list or {}) do
                        converted[index] = tostring(opt)
                    end
                    options = converted
                    BuildOptions(options)
                    Refresh()
                    for _, m in ipairs(mirrors) do
                        m:SetOptions(options)
                        m:Set(GetList(), true)
                    end
                end

                function MultiDropdown:SetVisible(visible)
                    dropVisible = visible
                    dropFrame.Visible = visible
                    for _, m in ipairs(mirrors) do
                        m:SetVisible(visible)
                    end
                end

                function MultiDropdown:IsVisible()
                    return dropVisible
                end

                function MultiDropdown:_AddMirror(m)
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end

                RecordElement("MultiDropdown", {text, options, default, callback}, MultiDropdown)
                return MultiDropdown
            end

            -- DROPDOWN
            -- noSave (optional): keep this dropdown's choice out of the settings file
            function Section:CreateDropdown(text, options, default, callback, noSave)
                RegisterLoadingItem("Dropdown", text)
                options = options or {}
                local selected = default or options[1] or ""
                local expanded = false
                local Dropdown = {}
                local mirrors = {}
                local dropVisible = true
                local optionButtons = {}
                local placeholder

                local HEADER_HEIGHT = 34
                local ROW_HEIGHT = 30
                local ROW_GAP = 2
                local MAX_ROWS = 6

                local function ListHeight()
                    local rows = math.max(#options, 1) -- an empty list still shows a "No options" row
                    local shown = math.min(rows, MAX_ROWS)
                    return shown * ROW_HEIGHT + (shown - 1) * ROW_GAP
                end

                local function ExpandedHeight()
                    return HEADER_HEIGHT + 6 + ListHeight() + 6
                end

                local dropFrame = Instance.new("Frame")
                dropFrame.Name = "Dropdown"
                dropFrame.Parent = SecContent
                dropFrame.BackgroundColor3 = THEME.Element
                dropFrame.BorderSizePixel = 0
                dropFrame.Size = UDim2.new(1, 0, 0, HEADER_HEIGHT)
                dropFrame.ClipsDescendants = true
                Instance.new("UICorner", dropFrame).CornerRadius = UDim.new(0, 8)
                local dropStroke = AddStroke(dropFrame, THEME.Stroke, 1)

                -- header: label on the left, current value + chevron on the right
                local mainBtn = Instance.new("TextButton")
                mainBtn.Name = "Header"
                mainBtn.Parent = dropFrame
                mainBtn.BackgroundTransparency = 1
                mainBtn.Size = UDim2.new(1, 0, 0, HEADER_HEIGHT)
                mainBtn.Text = ""
                mainBtn.AutoButtonColor = false

                local titleLabel = Instance.new("TextLabel")
                titleLabel.Parent = mainBtn
                titleLabel.BackgroundTransparency = 1
                titleLabel.Position = UDim2.new(0, 12, 0, 0)
                titleLabel.Size = UDim2.new(0.5, -12, 1, 0)
                titleLabel.FontFace = UIFont(Enum.FontWeight.Medium)
                titleLabel.Text = text
                titleLabel.TextColor3 = THEME.SubText
                titleLabel.TextSize = 12
                titleLabel.TextXAlignment = Enum.TextXAlignment.Left
                titleLabel.TextTruncate = Enum.TextTruncate.AtEnd

                local valueLabel = Instance.new("TextLabel")
                valueLabel.Parent = mainBtn
                valueLabel.BackgroundTransparency = 1
                valueLabel.Position = UDim2.new(0.5, 0, 0, 0)
                valueLabel.Size = UDim2.new(0.5, -36, 1, 0)
                valueLabel.FontFace = UIFont(Enum.FontWeight.Bold)
                valueLabel.TextSize = 12
                valueLabel.TextXAlignment = Enum.TextXAlignment.Right
                valueLabel.TextTruncate = Enum.TextTruncate.AtEnd

                -- chevron drawn from two bars, rotates when the list opens
                local chevron = Instance.new("Frame")
                chevron.Parent = mainBtn
                chevron.BackgroundTransparency = 1
                chevron.AnchorPoint = Vector2.new(1, 0.5)
                chevron.Position = UDim2.new(1, -13, 0.5, 0)
                chevron.Size = UDim2.new(0, 12, 0, 12)
                local chevronBars = {}
                for _, spec in ipairs({{0.28, 45}, {0.72, -45}}) do
                    local bar = Instance.new("Frame")
                    bar.Parent = chevron
                    bar.AnchorPoint = Vector2.new(0.5, 0.5)
                    bar.Position = UDim2.new(spec[1], 0, 0.42, 0)
                    bar.Size = UDim2.new(0, 7, 0, 2)
                    bar.Rotation = spec[2]
                    bar.BackgroundColor3 = THEME.Muted
                    bar.BorderSizePixel = 0
                    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
                    table.insert(chevronBars, bar)
                end

                local divider = Instance.new("Frame")
                divider.Parent = dropFrame
                divider.BackgroundColor3 = THEME.Stroke
                divider.BorderSizePixel = 0
                divider.Position = UDim2.new(0, 10, 0, HEADER_HEIGHT)
                divider.Size = UDim2.new(1, -20, 0, 1)

                -- option list (scrolls when there are more than MAX_ROWS options)
                local optScroll = Instance.new("ScrollingFrame")
                optScroll.Name = "Options"
                optScroll.Parent = dropFrame
                optScroll.BackgroundTransparency = 1
                optScroll.BorderSizePixel = 0
                optScroll.Position = UDim2.new(0, 6, 0, HEADER_HEIGHT + 6)
                optScroll.Size = UDim2.new(1, -12, 0, ListHeight())
                optScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                optScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
                optScroll.ScrollingDirection = Enum.ScrollingDirection.Y
                optScroll.ScrollBarThickness = 3
                optScroll.ScrollBarImageColor3 = THEME.Muted
                optScroll.ScrollBarImageTransparency = 0.3

                local optLayout = Instance.new("UIListLayout")
                optLayout.Parent = optScroll
                optLayout.SortOrder = Enum.SortOrder.LayoutOrder
                optLayout.Padding = UDim.new(0, ROW_GAP)

                local function SetExpanded(state)
                    expanded = state
                    Tween(dropFrame, {Size = UDim2.new(1, 0, 0, expanded and ExpandedHeight() or HEADER_HEIGHT)}, 0.22, Enum.EasingStyle.Quart)
                    Tween(chevron, {Rotation = expanded and 180 or 0}, 0.2)
                    Tween(dropStroke, {Color = expanded and THEME.Accent or THEME.Stroke}, 0.15)
                    for _, bar in ipairs(chevronBars) do
                        Tween(bar, {BackgroundColor3 = expanded and THEME.Accent or THEME.Muted}, 0.15)
                    end
                end

                mainBtn.MouseButton1Click:Connect(function()
                    SetExpanded(not expanded)
                end)
                mainBtn.MouseEnter:Connect(function()
                    Tween(dropFrame, {BackgroundColor3 = THEME.ElementHover}, 0.15)
                    if not expanded then
                        Tween(dropStroke, {Color = THEME.Accent}, 0.15)
                    end
                end)
                mainBtn.MouseLeave:Connect(function()
                    Tween(dropFrame, {BackgroundColor3 = THEME.Element}, 0.15)
                    if not expanded then
                        Tween(dropStroke, {Color = THEME.Stroke}, 0.15)
                    end
                end)

                local function StyleOption(opt, hovered)
                    local record = optionButtons[opt]
                    if not record then
                        return
                    end
                    local isSelected = opt == selected
                    record.Button.BackgroundColor3 = isSelected and THEME.Accent or THEME.ElementHover
                    Tween(record.Button, {
                        BackgroundTransparency = isSelected and (hovered and 0.72 or 0.86) or (hovered and 0.1 or 1),
                        TextColor3 = (isSelected or hovered) and THEME.Text or THEME.SubText,
                    }, 0.12)
                    record.Dot.Visible = isSelected
                end

                local function ApplySelection(opt, skipSave)
                    selected = opt
                    if not skipSave then
                        RequestSave()
                    end
                    valueLabel.Text = selected ~= "" and selected or "None"
                    valueLabel.TextColor3 = selected ~= "" and THEME.Text or THEME.Muted
                    for name in pairs(optionButtons) do
                        StyleOption(name, false)
                    end
                end

                local function SyncMirrors(source)
                    for _, m in ipairs(mirrors) do
                        if m ~= source then
                            m:Set(selected, true)
                        end
                    end
                end

                local function BuildOptions(list)
                    for _, record in pairs(optionButtons) do
                        record.Button:Destroy()
                    end
                    table.clear(optionButtons)
                    if placeholder then
                        placeholder:Destroy()
                        placeholder = nil
                    end

                    for index, opt in ipairs(list) do
                        local optBtn = Instance.new("TextButton")
                        optBtn.Name = "Option"
                        optBtn.Parent = optScroll
                        optBtn.LayoutOrder = index
                        optBtn.BackgroundColor3 = THEME.Accent
                        optBtn.BackgroundTransparency = 1
                        optBtn.BorderSizePixel = 0
                        optBtn.Size = UDim2.new(1, -6, 0, ROW_HEIGHT)
                        optBtn.AutoButtonColor = false
                        optBtn.FontFace = UIFont(Enum.FontWeight.Medium)
                        optBtn.Text = tostring(opt)
                        optBtn.TextColor3 = THEME.SubText
                        optBtn.TextSize = 12
                        optBtn.TextXAlignment = Enum.TextXAlignment.Left
                        optBtn.TextTruncate = Enum.TextTruncate.AtEnd
                        Instance.new("UICorner", optBtn).CornerRadius = UDim.new(0, 6)
                        local optPadding = Instance.new("UIPadding", optBtn)
                        optPadding.PaddingLeft = UDim.new(0, 10)
                        optPadding.PaddingRight = UDim.new(0, 26)

                        local dot = Instance.new("Frame")
                        dot.Name = "SelectedDot"
                        dot.Parent = optBtn
                        dot.AnchorPoint = Vector2.new(1, 0.5)
                        dot.Position = UDim2.new(1, 18, 0.5, 0) -- padding is 26 on the right, this sits at 8px from the edge
                        dot.Size = UDim2.new(0, 6, 0, 6)
                        dot.BackgroundColor3 = THEME.Accent
                        dot.BorderSizePixel = 0
                        dot.Visible = false
                        Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

                        optionButtons[opt] = {Button = optBtn, Dot = dot}

                        optBtn.MouseEnter:Connect(function()
                            StyleOption(opt, true)
                        end)
                        optBtn.MouseLeave:Connect(function()
                            StyleOption(opt, false)
                        end)
                        optBtn.MouseButton1Click:Connect(function()
                            ApplySelection(opt)
                            SetExpanded(false)
                            if callback then callback(selected) end
                            SyncMirrors()
                        end)
                    end

                    if #list == 0 then
                        placeholder = Instance.new("TextLabel")
                        placeholder.Name = "NoOptions"
                        placeholder.Parent = optScroll
                        placeholder.BackgroundTransparency = 1
                        placeholder.Size = UDim2.new(1, -6, 0, ROW_HEIGHT)
                        placeholder.FontFace = UIFont(Enum.FontWeight.Regular)
                        placeholder.Text = "No options"
                        placeholder.TextColor3 = THEME.Muted
                        placeholder.TextSize = 12
                        placeholder.TextXAlignment = Enum.TextXAlignment.Left
                        local placeholderPadding = Instance.new("UIPadding", placeholder)
                        placeholderPadding.PaddingLeft = UDim.new(0, 10)
                    end

                    optScroll.Size = UDim2.new(1, -12, 0, ListHeight())
                    if expanded then
                        Tween(dropFrame, {Size = UDim2.new(1, 0, 0, ExpandedHeight())}, 0.15)
                    end
                end

                BuildOptions(options)
                ApplySelection(selected, true) -- initial state: must not trigger a save before saved settings are restored

                -- Set(option, silent): silent = true skips the callback
                function Dropdown:Set(opt, silent, source)
                    if opt == selected or not optionButtons[opt] then
                        return
                    end
                    ApplySelection(opt)
                    SyncMirrors(source)
                    if callback and not silent then
                        callback(selected)
                    end
                end

                function Dropdown:Get()
                    return selected
                end

                function Dropdown:GetOptions()
                    return options
                end

                -- SetOptions(list)            keeps the selection if it still exists, otherwise clears it
                -- SetOptions(list, preferred) selects `preferred`, or the first option when it is missing
                -- Returns the resulting selection. Never fires the callback.
                function Dropdown:SetOptions(list, ...)
                    options = list or {}
                    BuildOptions(options)
                    local choice = selected
                    if select("#", ...) > 0 then
                        local preferred = ...
                        local found = false
                        for _, option in ipairs(options) do
                            if option == preferred then
                                found = true
                                break
                            end
                        end
                        choice = found and preferred or (options[1] or "")
                    elseif not optionButtons[choice] then
                        choice = ""
                    end
                    ApplySelection(choice)
                    for _, m in ipairs(mirrors) do
                        m:SetOptions(options)
                        m:Set(selected, true)
                    end
                    return selected
                end

                function Dropdown:SetVisible(visible)
                    dropVisible = visible
                    dropFrame.Visible = visible
                    for _, m in ipairs(mirrors) do
                        m:SetVisible(visible)
                    end
                end

                function Dropdown:IsVisible()
                    return dropVisible
                end

                function Dropdown:_AddMirror(m)
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end

                RecordElement("Dropdown", {text, options, default, callback, noSave}, Dropdown)
                return Dropdown
            end

            -- TOGGLE
            function Section:CreateToggle(text, default, callback)
                RegisterLoadingItem("Toggle", text)
                local state = default or false
                local Toggle = {}
                local mirrors = {}
                local toggleVisible = true

                local OFF_TRACK = Color3.fromRGB(46, 46, 62)
                local OFF_STROKE = Color3.fromRGB(64, 64, 84)
                local OFF_KNOB = Color3.fromRGB(176, 176, 196)

                local togFrame = Instance.new("TextButton")
                togFrame.Parent = SecContent
                togFrame.BackgroundColor3 = THEME.Element
                togFrame.BackgroundTransparency = 0.55
                togFrame.BorderSizePixel = 0
                togFrame.Size = UDim2.new(1, 0, 0, 32)
                togFrame.Text = ""
                togFrame.AutoButtonColor = false
                Instance.new("UICorner", togFrame).CornerRadius = UDim.new(0, 8)

                local togLabel = Instance.new("TextLabel")
                togLabel.Parent = togFrame
                togLabel.BackgroundTransparency = 1
                togLabel.Position = UDim2.new(0, 10, 0, 0)
                togLabel.Size = UDim2.new(1, -64, 1, 0)
                togLabel.FontFace = UIFont(Enum.FontWeight.Medium)
                togLabel.Text = text
                togLabel.TextColor3 = state and THEME.Text or THEME.SubText
                togLabel.TextSize = 12
                togLabel.TextXAlignment = Enum.TextXAlignment.Left
                togLabel.TextTruncate = Enum.TextTruncate.AtEnd

                local togTrack = Instance.new("Frame")
                togTrack.Parent = togFrame
                togTrack.BackgroundColor3 = state and ACCENT or OFF_TRACK
                togTrack.BorderSizePixel = 0
                togTrack.AnchorPoint = Vector2.new(1, 0.5)
                togTrack.Position = UDim2.new(1, -10, 0.5, 0)
                togTrack.Size = UDim2.new(0, 38, 0, 20)
                Instance.new("UICorner", togTrack).CornerRadius = UDim.new(1, 0)
                local togStroke = AddStroke(togTrack, state and ACCENT or OFF_STROKE, 1, 0)

                local togKnob = Instance.new("Frame")
                togKnob.Parent = togTrack
                togKnob.BackgroundColor3 = state and Color3.new(1, 1, 1) or OFF_KNOB
                togKnob.BorderSizePixel = 0
                togKnob.AnchorPoint = Vector2.new(0, 0.5)
                togKnob.Size = UDim2.new(0, 14, 0, 14)
                togKnob.Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
                Instance.new("UICorner", togKnob).CornerRadius = UDim.new(1, 0)

                -- Set(state, silent): silent = true skips the callback
                function Toggle:Set(newState, silent, source)
                    newState = newState and true or false
                    if newState == state then
                        return
                    end
                    state = newState

                    Tween(togTrack, {BackgroundColor3 = state and ACCENT or OFF_TRACK}, 0.2)
                    Tween(togStroke, {Color = state and ACCENT or OFF_STROKE}, 0.2)
                    Tween(togKnob, {
                        Position = state and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
                        BackgroundColor3 = state and Color3.new(1, 1, 1) or OFF_KNOB,
                    }, 0.24, Enum.EasingStyle.Back)
                    Tween(togLabel, {TextColor3 = state and THEME.Text or THEME.SubText}, 0.2)

                    RequestSave()
                    for _, m in ipairs(mirrors) do
                        if m ~= source then
                            m:Set(state, true)
                        end
                    end

                    if callback and not silent then
                        callback(state)
                    end
                end

                function Toggle:Get()
                    return state
                end

                function Toggle:SetVisible(visible)
                    toggleVisible = visible
                    togFrame.Visible = visible
                    for _, m in ipairs(mirrors) do
                        m:SetVisible(visible)
                    end
                end

                function Toggle:IsVisible()
                    return toggleVisible
                end

                function Toggle:_AddMirror(m)
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end

                togFrame.MouseEnter:Connect(function()
                    Tween(togFrame, {BackgroundTransparency = 0.28}, 0.15)
                end)
                togFrame.MouseLeave:Connect(function()
                    Tween(togFrame, {BackgroundTransparency = 0.55}, 0.15)
                end)
                togFrame.MouseButton1Click:Connect(function()
                    Toggle:Set(not state)
                end)

                RecordElement("Toggle", {text, default, callback}, Toggle)
                return Toggle
            end

            -- SLIDER
            function Section:CreateSlider(text, min, max, default, callback, step, allowCustomInput)
                RegisterLoadingItem("Slider", text)
                step = (step and step > 0) and step or 1
                local value = default or min
                local stepDecimals = #(string.match(tostring(step), "%.(%d+)$") or "")
                local function Snap(number)
                    return tonumber(string.format("%." .. stepDecimals .. "f", number))
                end
                local mirrors = {}
                local sliderVisible = true
                local function SyncMirrors(source)
                    for _, m in ipairs(mirrors) do
                        if m ~= source then
                            m:Set(value, true)
                        end
                    end
                end
                local sldFrame = Instance.new("Frame")
                sldFrame.Parent = SecContent
                sldFrame.BackgroundTransparency = 1
                sldFrame.Size = UDim2.new(1, 0, 0, 48)
                local sldPad = Instance.new("UIPadding", sldFrame)
                sldPad.PaddingLeft = UDim.new(0, 8)
                sldPad.PaddingRight = UDim.new(0, 8)

                local sldLabel = Instance.new("TextLabel")
                sldLabel.Parent = sldFrame
                sldLabel.BackgroundTransparency = 1
                sldLabel.Size = UDim2.new(1, -56, 0, 22)
                sldLabel.FontFace = UIFont(Enum.FontWeight.Medium)
                sldLabel.Text = text
                sldLabel.TextColor3 = THEME.SubText
                sldLabel.TextSize = 12
                sldLabel.TextXAlignment = Enum.TextXAlignment.Left

                local valBox = Instance.new("TextBox")
                valBox.Parent = sldFrame
                valBox.BackgroundColor3 = THEME.Element
                valBox.BorderSizePixel = 0
                valBox.ClearTextOnFocus = false
                valBox.Size = UDim2.new(0, 46, 0, 22)
                valBox.Position = UDim2.new(1, -46, 0, 0)
                valBox.FontFace = UIFont(Enum.FontWeight.Bold)
                valBox.Text = tostring(value)
                valBox.TextColor3 = THEME.Text
                valBox.TextSize = 11
                Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 6)
                AddStroke(valBox, THEME.Stroke, 1)

                local sldBg = Instance.new("TextButton")
                sldBg.Parent = sldFrame
                sldBg.BackgroundTransparency = 1
                sldBg.Size = UDim2.new(1, 0, 0, 20)
                sldBg.Position = UDim2.new(0, 0, 1, -22)
                sldBg.Text = ""
                sldBg.AutoButtonColor = false

                local sldTrack = Instance.new("Frame")
                sldTrack.Parent = sldBg
                sldTrack.BackgroundColor3 = Color3.fromRGB(42, 42, 58)
                sldTrack.BorderSizePixel = 0
                sldTrack.AnchorPoint = Vector2.new(0, 0.5)
                sldTrack.Position = UDim2.new(0, 0, 0.5, 0)
                sldTrack.Size = UDim2.new(1, 0, 0, 6)
                Instance.new("UICorner", sldTrack).CornerRadius = UDim.new(1, 0)

                local sldFill = Instance.new("Frame")
                sldFill.Parent = sldTrack
                sldFill.BackgroundColor3 = Color3.new(1, 1, 1)
                sldFill.BorderSizePixel = 0
                local initialPct = (max == min) and 0 or math.clamp((value - min) / (max - min), 0, 1)
                sldFill.Size = UDim2.new(initialPct, 0, 1, 0)
                Instance.new("UICorner", sldFill).CornerRadius = UDim.new(1, 0)
                AccentGradient(sldFill, 0)

                local sldKnob = Instance.new("Frame")
                sldKnob.Parent = sldFill
                sldKnob.BackgroundColor3 = Color3.new(1, 1, 1)
                sldKnob.BorderSizePixel = 0
                sldKnob.AnchorPoint = Vector2.new(0.5, 0.5)
                sldKnob.Size = UDim2.new(0, 12, 0, 12)
                sldKnob.Position = UDim2.new(1, 0, 0.5, 0)
                Instance.new("UICorner", sldKnob).CornerRadius = UDim.new(1, 0)
                AddStroke(sldKnob, ACCENT, 2, 0)

                local dragging = false
                sldBg.MouseEnter:Connect(function()
                    Tween(sldKnob, {Size = UDim2.new(0, 16, 0, 16)}, 0.12)
                end)
                sldBg.MouseLeave:Connect(function()
                    if not dragging then
                        Tween(sldKnob, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
                    end
                end)
                local callbackInterval = 0.1
                local lastCallbackTime = 0
                local pendingCallbackValue
                local callbackScheduled = false

                local function dispatchCallback(newValue)
                    lastCallbackTime = os.clock()
                    if callback then
                        task.defer(callback, newValue)
                    end
                end

                local function scheduleCallback(newValue)
                    if not callback then
                        return
                    end

                    pendingCallbackValue = newValue
                    local elapsed = os.clock() - lastCallbackTime
                    if elapsed >= callbackInterval then
                        pendingCallbackValue = nil
                        dispatchCallback(newValue)
                    elseif not callbackScheduled then
                        callbackScheduled = true
                        task.delay(callbackInterval - elapsed, function()
                            callbackScheduled = false
                            if pendingCallbackValue ~= nil then
                                local valueToSend = pendingCallbackValue
                                pendingCallbackValue = nil
                                dispatchCallback(valueToSend)
                            end
                        end)
                    end
                end

                local function flushCallback()
                    if pendingCallbackValue ~= nil then
                        local valueToSend = pendingCallbackValue
                        pendingCallbackValue = nil
                        dispatchCallback(valueToSend)
                    end
                end

                local function updateSlider(input, sliderLeft, sliderWidth)
                    local pct = math.clamp((input.Position.X - sliderLeft) / sliderWidth, 0, 1)
                    local rawVal = min + ((max - min) * pct)
                    local currentVal = math.clamp(Snap(min + math.floor((rawVal - min) / step + 0.5) * step), min, max)
                    
                    if currentVal ~= value then
                        value = currentVal
                        local valuePct = (max == min) and 0 or (currentVal - min) / (max - min)
                        sldFill.Size = UDim2.new(valuePct, 0, 1, 0)
                        valBox.Text = tostring(currentVal)
                        scheduleCallback(currentVal)
                        SyncMirrors()
                        RequestSave()
                    end
                end

                local inputChangedConnection
                local inputEndedConnection
                local function stopDragging()
                    dragging = false
                    Tween(sldKnob, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
                    flushCallback()
                    if inputChangedConnection then
                        inputChangedConnection:Disconnect()
                        inputChangedConnection = nil
                    end
                    if inputEndedConnection then
                        inputEndedConnection:Disconnect()
                        inputEndedConnection = nil
                    end
                end

                sldBg.InputBegan:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        dragging = true
                        local sliderLeft = sldBg.AbsolutePosition.X
                        local sliderWidth = sldBg.AbsoluteSize.X
                        if sliderWidth <= 0 then
                            stopDragging()
                            return
                        end
                        updateSlider(input, sliderLeft, sliderWidth)
                        inputChangedConnection = UserInputService.InputChanged:Connect(function(changedInput)
                            if dragging and (changedInput.UserInputType == Enum.UserInputType.MouseMovement or changedInput.UserInputType == Enum.UserInputType.Touch) then
                                updateSlider(changedInput, sliderLeft, sliderWidth)
                            end
                        end)
                        inputEndedConnection = UserInputService.InputEnded:Connect(function(endedInput)
                            if endedInput.UserInputType == Enum.UserInputType.MouseButton1 or endedInput.UserInputType == Enum.UserInputType.Touch then
                                stopDragging()
                            end
                        end)
                    end
                end)

                valBox.FocusLost:Connect(function()
                    local num = tonumber(valBox.Text)
                    if num and num == num and num ~= math.huge and num ~= -math.huge then
                        if allowCustomInput then
                            num = math.clamp(num, min, max)
                        else
                            num = math.clamp(min + math.floor((num - min) / step + 0.5) * step, min, max)
                        end
                        local pct = (max == min) and 0 or (num - min) / (max - min)
                        value = num
                        sldFill.Size = UDim2.new(pct, 0, 1, 0)
                        valBox.Text = tostring(num)
                        pendingCallbackValue = nil
                        dispatchCallback(num)
                        SyncMirrors()
                        RequestSave()
                    else
                        valBox.Text = tostring(value)
                    end
                end)

                local Slider = {}
                -- Set(newValue, silent): silent = true skips the callback
                function Slider:Set(newValue, silent, source)
                    newValue = tonumber(newValue)
                    if not newValue then
                        return
                    end
                    if allowCustomInput then
                        newValue = math.clamp(newValue, min, max)
                    else
                        newValue = math.clamp(Snap(min + math.floor((newValue - min) / step + 0.5) * step), min, max)
                    end
                    if newValue == value then
                        return
                    end
                    value = newValue
                    local pct = (max == min) and 0 or (value - min) / (max - min)
                    sldFill.Size = UDim2.new(pct, 0, 1, 0)
                    valBox.Text = tostring(value)
                    SyncMirrors(source)
                    RequestSave()
                    if not silent then
                        pendingCallbackValue = nil
                        dispatchCallback(value)
                    end
                end
                function Slider:SetVisible(visible)
                    sliderVisible = visible
                    sldFrame.Visible = visible
                    for _, m in ipairs(mirrors) do
                        m:SetVisible(visible)
                    end
                end
                function Slider:IsVisible()
                    return sliderVisible
                end
                function Slider:Get()
                    return value
                end
                function Slider:_AddMirror(m)
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end
                RecordElement("Slider", {text, min, max, default, callback, step}, Slider)
                return Slider
            end

            function Section:CreateKeybind(text, default, callback)
                RegisterLoadingItem("Keybind", text)
                local Keybind = {}
                local key = default
                local binding = false
                local mirrors = {}
                local keybindVisible = true

                local kbFrame = Instance.new("Frame")
                kbFrame.Parent = SecContent
                kbFrame.BackgroundTransparency = 1
                kbFrame.Size = UDim2.new(1, 0, 0, 32)

                local kbLabel = Instance.new("TextLabel")
                kbLabel.Parent = kbFrame
                kbLabel.BackgroundTransparency = 1
                kbLabel.Position = UDim2.new(0, 8, 0, 0)
                kbLabel.Size = UDim2.new(1, -120, 1, 0)
                kbLabel.FontFace = UIFont(Enum.FontWeight.Medium)
                kbLabel.Text = text
                kbLabel.TextColor3 = THEME.SubText
                kbLabel.TextSize = 12
                kbLabel.TextXAlignment = Enum.TextXAlignment.Left
                kbLabel.TextTruncate = Enum.TextTruncate.AtEnd

                local kbBtn = Instance.new("TextButton")
                kbBtn.Parent = kbFrame
                kbBtn.BackgroundColor3 = THEME.Element
                kbBtn.BorderSizePixel = 0
                kbBtn.AnchorPoint = Vector2.new(1, 0.5)
                kbBtn.Size = UDim2.new(0, 100, 0, 24)
                kbBtn.Position = UDim2.new(1, -8, 0.5, 0)
                kbBtn.FontFace = UIFont(Enum.FontWeight.Bold)
                kbBtn.TextSize = 11
                kbBtn.TextColor3 = THEME.Text
                kbBtn.AutoButtonColor = false
                Instance.new("UICorner", kbBtn).CornerRadius = UDim.new(0, 7)
                local kbStroke = AddStroke(kbBtn, THEME.Stroke, 1)

                local function Render()
                    kbBtn.Text = binding and "Press a key..." or (key and key.Name or "None")
                    kbBtn.TextColor3 = binding and ACCENT or THEME.Text
                    Tween(kbStroke, {Color = binding and ACCENT or THEME.Stroke}, 0.15)
                end
                Render()

                kbBtn.MouseEnter:Connect(function()
                    if not binding then
                        Tween(kbBtn, {BackgroundColor3 = THEME.ElementHover}, 0.15)
                    end
                end)
                kbBtn.MouseLeave:Connect(function()
                    Tween(kbBtn, {BackgroundColor3 = THEME.Element}, 0.15)
                end)

                function Keybind:Set(newKey, silent, source)
                    key = newKey
                    Render()
                    RequestSave()
                    for _, m in ipairs(mirrors) do
                        if m ~= source then
                            m:Set(key, true)
                        end
                    end
                    if callback and not silent then
                        callback(key)
                    end
                end

                function Keybind:Get()
                    return key
                end

                function Keybind:SetVisible(visible)
                    keybindVisible = visible
                    kbFrame.Visible = visible
                    for _, m in ipairs(mirrors) do
                        m:SetVisible(visible)
                    end
                end

                function Keybind:IsVisible()
                    return keybindVisible
                end

                function Keybind:_AddMirror(m)
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end

                kbBtn.MouseButton1Click:Connect(function()
                    if binding then
                        return
                    end
                    binding = true
                    isBinding = true
                    Render()
                    local conn
                    conn = UserInputService.InputBegan:Connect(function(input)
                        if input.UserInputType ~= Enum.UserInputType.Keyboard then
                            return
                        end
                        conn:Disconnect()
                        binding = false
                        task.delay(0.15, function()
                            isBinding = false
                        end)
                        if input.KeyCode == Enum.KeyCode.Escape then
                            Render()
                            return
                        end
                        Keybind:Set(input.KeyCode)
                    end)
                end)

                RecordElement("Keybind", {text, default, callback}, Keybind)
                return Keybind
            end

            -- SUBHEADER: small caption that groups the controls below it (divider = thin line above)
            function Section:CreateSubheader(text, divider)
                RegisterLoadingItem("Subheader", text)
                local holder = Instance.new("Frame")
                holder.Name = "Subheader"
                holder.Parent = SecContent
                holder.BackgroundTransparency = 1
                holder.Size = UDim2.new(1, 0, 0, divider and 34 or 22)

                if divider then
                    local line = Instance.new("Frame")
                    line.Parent = holder
                    line.BackgroundColor3 = THEME.Stroke
                    line.BorderSizePixel = 0
                    line.Position = UDim2.new(0, 8, 0, 8)
                    line.Size = UDim2.new(1, -16, 0, 1)
                end

                local label = Instance.new("TextLabel")
                label.Parent = holder
                label.BackgroundTransparency = 1
                label.Position = UDim2.new(0, 8, 0, divider and 16 or 4)
                label.Size = UDim2.new(1, -16, 0, 14)
                label.FontFace = UIFont(Enum.FontWeight.Bold)
                label.Text = string.upper(tostring(text))
                label.TextColor3 = THEME.Muted
                label.TextSize = 10
                label.TextXAlignment = Enum.TextXAlignment.Left

                RecordElement("Subheader", {text, divider}, nil)
                return holder
            end

            -- BUTTON ROW: several buttons side by side. items = {{"Text", callback}, ...}
            function Section:CreateButtonRow(items)
                items = items or {}
                local count = math.max(1, #items)
                RegisterLoadingItem("ButtonRow", count .. " buttons")

                local row = Instance.new("Frame")
                row.Name = "ButtonRow"
                row.Parent = SecContent
                row.BackgroundTransparency = 1
                row.Size = UDim2.new(1, 0, 0, 34)
                local rowLayout = Instance.new("UIListLayout")
                rowLayout.Parent = row
                rowLayout.FillDirection = Enum.FillDirection.Horizontal
                rowLayout.SortOrder = Enum.SortOrder.LayoutOrder
                rowLayout.Padding = UDim.new(0, 8)

                for index, item in ipairs(items) do
                    local itemCallback = item[2]
                    local hovered = false
                    local btn = Instance.new("TextButton")
                    btn.Parent = row
                    btn.LayoutOrder = index
                    btn.BackgroundColor3 = THEME.Element
                    btn.BorderSizePixel = 0
                    btn.Size = UDim2.new(1 / count, -(8 * (count - 1)) / count, 1, 0)
                    btn.FontFace = UIFont(Enum.FontWeight.Medium)
                    btn.Text = tostring(item[1])
                    btn.TextColor3 = THEME.SubText
                    btn.TextSize = 12
                    btn.TextTruncate = Enum.TextTruncate.AtEnd
                    btn.AutoButtonColor = false
                    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
                    local btnStroke = AddStroke(btn, THEME.Stroke, 1)
                    local btnPadding = Instance.new("UIPadding", btn)
                    btnPadding.PaddingLeft = UDim.new(0, 8)
                    btnPadding.PaddingRight = UDim.new(0, 8)

                    btn.MouseEnter:Connect(function()
                        hovered = true
                        Tween(btn, {BackgroundColor3 = THEME.ElementHover, TextColor3 = THEME.Text}, 0.15)
                        Tween(btnStroke, {Color = THEME.Accent}, 0.15)
                    end)
                    btn.MouseLeave:Connect(function()
                        hovered = false
                        Tween(btn, {BackgroundColor3 = THEME.Element, TextColor3 = THEME.SubText}, 0.15)
                        Tween(btnStroke, {Color = THEME.Stroke}, 0.15)
                    end)
                    btn.MouseButton1Down:Connect(function()
                        Tween(btn, {BackgroundColor3 = THEME.Card}, 0.08)
                    end)
                    btn.MouseButton1Up:Connect(function()
                        Tween(btn, {BackgroundColor3 = hovered and THEME.ElementHover or THEME.Element}, 0.12)
                    end)
                    btn.MouseButton1Click:Connect(function()
                        if itemCallback then
                            itemCallback()
                        end
                    end)
                end

                RecordElement("ButtonRow", {items}, nil)
                return row
            end

            -- TEXTBOX: callback(value) fires when the box loses focus
            function Section:CreateTextBox(text, placeholder, callback)
                RegisterLoadingItem("TextBox", text)
                local TextBoxObject = {}
                local mirrors = {}
                local boxVisible = true

                local box = Instance.new("TextBox")
                box.Name = "TextBox"
                box.Parent = SecContent
                box.BackgroundColor3 = THEME.Element
                box.BorderSizePixel = 0
                box.Size = UDim2.new(1, 0, 0, 32)
                box.ClearTextOnFocus = false
                box.ClipsDescendants = true
                box.FontFace = UIFont(Enum.FontWeight.Medium)
                box.PlaceholderText = placeholder or text
                box.PlaceholderColor3 = THEME.Muted
                box.Text = ""
                box.TextColor3 = THEME.Text
                box.TextSize = 12
                box.TextXAlignment = Enum.TextXAlignment.Left
                Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
                local boxStroke = AddStroke(box, THEME.Stroke, 1)
                local boxPadding = Instance.new("UIPadding", box)
                boxPadding.PaddingLeft = UDim.new(0, 12)
                boxPadding.PaddingRight = UDim.new(0, 12)

                box.Focused:Connect(function()
                    Tween(boxStroke, {Color = ACCENT}, 0.15)
                end)
                box.FocusLost:Connect(function()
                    Tween(boxStroke, {Color = THEME.Stroke}, 0.15)
                    for _, m in ipairs(mirrors) do
                        m:Set(box.Text, true)
                    end
                    if callback then
                        callback(box.Text)
                    end
                end)

                function TextBoxObject:Get()
                    return box.Text
                end

                function TextBoxObject:Set(newValue, silent, source)
                    newValue = tostring(newValue or "")
                    if newValue == box.Text then
                        return
                    end
                    box.Text = newValue
                    for _, m in ipairs(mirrors) do
                        if m ~= source then
                            m:Set(newValue, true)
                        end
                    end
                    if callback and not silent then
                        callback(newValue)
                    end
                end

                function TextBoxObject:SetVisible(visible)
                    boxVisible = visible
                    box.Visible = visible
                    for _, m in ipairs(mirrors) do
                        m:SetVisible(visible)
                    end
                end

                function TextBoxObject:IsVisible()
                    return boxVisible
                end

                function TextBoxObject:_AddMirror(m)
                    table.insert(mirrors, m)
                    return function()
                        local index = table.find(mirrors, m)
                        if index then
                            table.remove(mirrors, index)
                        end
                    end
                end

                RecordElement("TextBox", {text, placeholder, callback}, TextBoxObject)
                return TextBoxObject
            end

            return Section
        end

        return Tab
    end
    
    -- Favorites tab: always first in the sidebar, yellow while selected
    FavoritesTab = Window:CreateTab("Favorites", icons["star"], "Sections you starred", {Color = FAVORITE_COLOR})
    FavoritesTab:_SetEmpty(true, "No favorites yet - click the star on any section")

    return Window
end

Library.Icons = icons
return Library
end)()

-- ============ Stat Training script ============
local Events = game:GetService("ReplicatedStorage").RSPackage.Events
local StatEvent = Events.StatFunction
local GeneralEvent = Events.GeneralEvent

local Window = Library:CreateWindow("My Hub")
-- re-executing destroys this window, so every loop below stops when it is gone
local Gui = Window:GetScreenGui()
local MainTab = Window:CreateTab("Main", Library.Icons["house"], "Training")
local TrainSection = MainTab:CreateSection("Training", "Left")

-- Dropdown options (Agility & Speed trains both at once)
local TRAIN_OPTIONS = {"Strength", "Durability", "Chakra", "Sword", "Agility", "Speed", "Agility & Speed"}
local TRAIN_TARGETS = {
    ["Strength"] = {"Strength"},
    ["Durability"] = {"Durability"},
    ["Chakra"] = {"Chakra"},
    ["Sword"] = {"Sword"},
    ["Agility"] = {"Agility"},
    ["Speed"] = {"Speed"},
    ["Agility & Speed"] = {"Agility", "Speed"},
}

-- Zones from the game's own data: {area, requirement, multiplier, questLocked, position}
-- Quest-locked zones (Beach needs "Deko Mastering") are skipped when picking the best area
local V = Vector3.new
local ZONES = {
    Strength = {
        {"Dummies", 100, 5, false, V(25, 64, 152)},
        {"Gym", 10000, 15, false, V(1374, 139, -120)},
        {"Beach", 100000, 50, true, V(-1225, 59, 503)},
        {"Meteor", 1000000, 100, false, V(-876, 47, 195)},
        {"Lookout Island", 10000000, 500, false, V(-2227, 614, 555)},
        {"Arena", 100000000, 1000, false, V(-8, 84, -1288)},
        {"Excalibur", 1000000000, 5000, false, V(756, 145, 944)},
        {"Monster", 100000000000, 10000, false, V(1884, 146, 110)},
    },
    Speed = {
        {"Treadmills", 100, 5, false, V(-75, 66, -487)},
        {"Gravity Chamber", 10000, 20, false, V(-404, 134, -59)},
    },
    Agility = {
        {"Trampoline", 100, 5, false, V(74, 86, 470)},
        {"Gravity Chamber", 10000, 20, false, V(-404, 134, -59)},
    },
    Durability = {
        {"Pirate Ship", 100, 5, false, V(86, 86, 896)},
        {"Desert Island", 10000, 15, false, V(-1619, 58, -523)},
        {"Snowy Rock", 100000, 50, false, V(-49, 81, 2049)},
        {"Paw", 1000000, 100, false, V(-593, 191, 753)},
        {"Volcano", 10000000, 500, false, V(-1028, 108, -912)},
        {"Black Flame Pit", 100000000, 1000, false, V(-306, 61, -1633)},
        {"Planet", 1000000000, 5000, false, V(2491, 1439, -354)},
    },
    Chakra = {
        {"Spirit Tree", 500, 5, false, V(25, 70, -107)},
        {"Death Book", 15000, 15, false, V(1454, 144, -568)},
        {"Waterfall of Truth", 150000, 50, false, V(943, 138, 802)},
        {"Temple", 1500000, 100, false, V(1646, 446, 660)},
        {"Demon Fox Statue", 15000000, 500, false, V(367, -152, -1812)},
        {"Sakura Tree", 250000000, 2000, false, V(1058, 255, -609)},
        {"Tower of Heaven", 100000000000, 10000, false, V(1529, 486, 1907)},
    },
}

-- 1500000 -> "1.5M", 10000 -> "10K"
local SUFFIXES = {"", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc"}
local function abbreviate(number)
    if type(number) ~= "number" then
        return "?"
    end
    local sign = number < 0 and "-" or ""
    number = math.abs(number)
    if number < 1000 then
        return sign .. tostring(math.floor(number))
    end
    local index = 0
    while number >= 1000 and index < #SUFFIXES - 1 do
        number = number / 1000
        index = index + 1
    end
    number = math.floor(number * 100) / 100 -- cut instead of round, so 999.999K never shows as 1000K
    local text = string.format("%.2f", number):gsub("%.?0+$", "")
    return sign .. text .. SUFFIXES[index + 1]
end

-- Highest multiplier zone you can currently use for a stat
local function bestZone(stat, value)
    local best
    for _, zone in ipairs(ZONES[stat] or {}) do
        if not zone[4] and value >= zone[2] and (not best or zone[3] > best[3]) then
            best = zone
        end
    end
    return best
end

local TrainPlayer = game:GetService("Players").LocalPlayer
local AUTO_RADIUS = 15 -- studs you can drift from the area before Auto Best Training Area pulls you back

local selectedOption = TRAIN_OPTIONS[1]
local trainingOn = false
local autoBestOn = false
local swordWhileDurability = false
local SwordToggle -- only shown while Durability is selected
local enabled = {}
local generation = {}

local function setSwordEquipped(equipped)
    pcall(function()
        GeneralEvent:FireServer("SE", equipped)
    end)
end

local function startLoop(stat, delay)
    generation[stat] = (generation[stat] or 0) + 1
    local myGeneration = generation[stat]
    task.spawn(function()
        if delay then
            task.wait(delay)
        end
        while enabled[stat] and generation[stat] == myGeneration and Gui.Parent do
            pcall(function()
                StatEvent:InvokeServer("Stat", stat)
            end)
            task.wait(0.1)
        end
    end)
end

-- Which stats are actually fired. With "Train Sword while Durability" on, Durability fires Sword instead
-- (the area, label and Auto Best Training Area still use the Durability zones).
local function trainStats()
    if selectedOption == "Durability" and swordWhileDurability then
        return {"Sword"}
    end
    return TRAIN_TARGETS[selectedOption] or {}
end

-- Makes the running loops match the dropdown + toggle
local function applyTraining()
    local wanted = {}
    if trainingOn then
        for _, stat in ipairs(trainStats()) do
            wanted[stat] = true
        end
    end

    for _, stat in ipairs({"Strength", "Durability", "Chakra", "Sword", "Agility", "Speed"}) do
        if wanted[stat] and not enabled[stat] then
            enabled[stat] = true
            if stat == "Sword" then
                setSwordEquipped(true)
                startLoop(stat, 0.3) -- give the server a moment to equip it
            else
                startLoop(stat)
            end
        elseif not wanted[stat] and enabled[stat] then
            enabled[stat] = false
            if stat == "Sword" then
                setSwordEquipped(false)
            end
        end
    end
end

-- Best zone for every stat in the current selection.
-- Returns nil while stats are still loading, an empty list for Sword (no area)
local function computeBest()
    local results = {}
    for _, stat in ipairs(TRAIN_TARGETS[selectedOption] or {}) do
        if stat ~= "Sword" then
            local value = getStat and getStat(stat)
            if type(value) ~= "number" then
                return nil
            end
            table.insert(results, {stat = stat, zone = bestZone(stat, value)})
        end
    end
    return results
end

local BestAreaLabel

local function updateBestArea()
    if not BestAreaLabel then return end
    local results = computeBest()
    local text
    if results == nil then
        text = "loading..."
    elseif #results == 0 then
        text = "none (Sword has no area)"
    else
        local texts = {}
        for index, result in ipairs(results) do
            texts[index] = result.zone
                and (abbreviate(result.zone[2]) .. " (x" .. abbreviate(result.zone[3]) .. ")")
                or "none unlocked yet"
        end
        if #results == 2 and texts[1] == texts[2] then
            text = texts[1] -- Agility & Speed share the same best area
        elseif #results == 2 then
            text = results[1].stat .. " " .. texts[1] .. " | " .. results[2].stat .. " " .. texts[2]
        else
            text = texts[1]
        end
    end
    BestAreaLabel.Text = "Best training area: " .. text
end

-- Reads a value stored either as an attribute or as a Value object
local function readField(object, name)
    local value = object:GetAttribute(name)
    if value == nil then
        local child = object:FindFirstChild(name)
        if child and child:IsA("ValueBase") then
            value = child.Value
        end
    end
    return value
end

-- Uses the real zone part when it is loaded, otherwise the saved position
local function zonePosition(stat, zone)
    local folder = workspace:FindFirstChild("MouseIgnore")
    if folder then
        for _, object in ipairs(folder:GetChildren()) do
            if object.Name == stat and object:IsA("BasePart") and readField(object, "AreaName") == zone[1] then
                return object.Position
            end
        end
    end
    return zone[5]
end

-- Walks you back to the best area whenever you are further than AUTO_RADIUS from it
local function keepInBestArea()
    local results = computeBest()
    local best
    for _, result in ipairs(results or {}) do
        if result.zone and (not best or result.zone[3] > best.zone[3]) then
            best = result
        end
    end
    local character = TrainPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not (best and root) then return end

    local target = zonePosition(best.stat, best.zone)
    if not target then return end

    local offset = Vector3.new(root.Position.X - target.X, 0, root.Position.Z - target.Z)
    if offset.Magnitude > AUTO_RADIUS then
        root.AssemblyLinearVelocity = Vector3.zero
        root.CFrame = CFrame.new(target + Vector3.new(0, 3, 0))
    end
end

TrainSection:CreateDropdown("Training", TRAIN_OPTIONS, selectedOption, function(option)
    selectedOption = option
    if SwordToggle then
        SwordToggle:SetVisible(option == "Durability")
    end
    applyTraining()
    pcall(updateBestArea)
end)

SwordToggle = TrainSection:CreateToggle("Train Sword while Durability", false, function(state)
    swordWhileDurability = state
    applyTraining()
end)
SwordToggle:SetVisible(selectedOption == "Durability")

TrainSection:CreateToggle("Enable Training", false, function(state)
    trainingOn = state
    applyTraining()
end)

TrainSection:CreateToggle("Auto Best Training Area", false, function(state)
    autoBestOn = state
    if state then
        pcall(keepInBestArea)
    end
end)

BestAreaLabel = TrainSection:CreateLabel("Best training area: loading...")

task.spawn(function()
    while Gui.Parent do
        pcall(updateBestArea)
        if autoBestOn then
            pcall(keepInBestArea)
        end
        task.wait(0.5)
    end
end)

Gui.Destroying:Connect(function()
    if enabled.Sword then
        setSwordEquipped(false)
    end
    table.clear(enabled)
end)

-- ============ Stat Finder tab ============
local FinderTab = Window:CreateTab("Stat Finder", Library.Icons["list"], "Find where stats are stored")
local FinderSection = FinderTab:CreateSection("Stat Finder", "Full")
local FinderConsole = FinderSection:CreateConsole(220)

local KEYWORDS = {"strength", "durability", "chakra", "sword", "agility", "speed", "stat", "data"}
local MAX_RESULTS = 150

local function matches(name)
    name = string.lower(name)
    for _, word in ipairs(KEYWORDS) do
        if string.find(name, word, 1, true) then return true end
    end
    return false
end

local function runScan()
    FinderConsole:Clear()
    FinderConsole:Log("Scanning...")
    local plr = game:GetService("Players").LocalPlayer
    local found = 0

    local function log(text)
        found = found + 1
        if found <= MAX_RESULTS then
            FinderConsole:Log(text)
        end
    end

    local function checkAttributes(inst)
        for key, value in pairs(inst:GetAttributes()) do
            if matches(key) then
                log("[ATTR] " .. inst:GetFullName() .. " | " .. key .. " = " .. tostring(value))
            end
        end
    end

    local roots = {plr, plr.Character, plr:FindFirstChild("PlayerGui"), game:GetService("ReplicatedStorage")}
    for _, root in ipairs(roots) do
        if root then
            checkAttributes(root)
            for _, inst in ipairs(root:GetDescendants()) do
                if matches(inst.Name) then
                    local extra = ""
                    if inst:IsA("ValueBase") then
                        extra = " = " .. tostring(inst.Value)
                    elseif inst:IsA("TextLabel") or inst:IsA("TextButton") then
                        extra = ' text: "' .. inst.Text .. '"'
                    end
                    if inst:IsA("ValueBase") or inst:IsA("Folder") or inst:IsA("TextLabel") or inst:IsA("TextButton") then
                        log("[" .. inst.ClassName .. "] " .. inst:GetFullName() .. extra)
                    end
                end
                checkAttributes(inst)
            end
        end
    end

    -- Check what the training remote sends back
    local ok, result = pcall(function()
        return StatEvent:InvokeServer("Stat", "Speed")
    end)
    log("[REMOTE RETURN] ok=" .. tostring(ok) .. " type=" .. typeof(result) .. " value=" .. tostring(result))
    if type(result) == "table" then
        for k, v in pairs(result) do
            log("    " .. tostring(k) .. " = " .. tostring(v))
        end
    end

    if found > MAX_RESULTS then
        FinderConsole:Log("...and " .. (found - MAX_RESULTS) .. " more results not shown")
    end
    FinderConsole:Log("Done. " .. found .. " result(s).")
end

FinderSection:CreateButton("Scan for Stats", function()
    task.spawn(runScan)
end)

FinderSection:CreateButton("Copy Results", function()
    if setclipboard then
        setclipboard(FinderConsole:GetText())
        Window:Notify("Copied", "Results copied to clipboard", 3, "success")
    else
        Window:Notify("Not supported", "Your executor has no setclipboard", 3, "error")
    end
end)

-- ============ Data Sniffer (find where the UI gets stats from) ============
local SnifferSection = FinderTab:CreateSection("Data Sniffer", "Full")
local SnifferConsole = SnifferSection:CreateConsole(220)

-- Turns any value (including nested tables) into readable text
local function serialize(value, depth)
    depth = depth or 0
    if type(value) ~= "table" then
        if typeof(value) == "Instance" then
            return value:GetFullName()
        end
        return tostring(value)
    end
    if depth >= 3 then
        return "{...}"
    end
    local parts = {}
    local count = 0
    for k, v in pairs(value) do
        count = count + 1
        if count > 25 then
            table.insert(parts, "...")
            break
        end
        table.insert(parts, tostring(k) .. "=" .. serialize(v, depth + 1))
    end
    return "{" .. table.concat(parts, ", ") .. "}"
end

local function cap(text)
    if #text > 400 then
        return string.sub(text, 1, 400) .. " ...(cut)"
    end
    return text
end

-- 1) Listen to every RemoteEvent the server can send data through
local listenConnections = {}
local listening = false

SnifferSection:CreateToggle("Listen to Server Remotes", false, function(state)
    listening = state
    for _, conn in ipairs(listenConnections) do
        conn:Disconnect()
    end
    table.clear(listenConnections)
    if not state then
        SnifferConsole:Log("Stopped listening.")
        return
    end

    local count = 0
    for _, inst in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
        if inst:IsA("RemoteEvent") or inst:IsA("UnreliableRemoteEvent") then
            count = count + 1
            local path = inst:GetFullName()
            table.insert(listenConnections, inst.OnClientEvent:Connect(function(...)
                local args = {...}
                local parts = {}
                for i = 1, select("#", ...) do
                    table.insert(parts, serialize(args[i]))
                end
                SnifferConsole:Log(cap("[" .. path .. "] " .. table.concat(parts, " | ")))
            end))
        end
    end
    SnifferConsole:Log("Listening to " .. count .. " remote(s). Now train a stat or open the Stats menu.")
end)

Gui.Destroying:Connect(function()
    for _, conn in ipairs(listenConnections) do
        conn:Disconnect()
    end
    table.clear(listenConnections)
end)

-- 2) Look inside the client stat module, which may cache your data
SnifferSection:CreateButton("Inspect StatModuleClient", function()
    task.spawn(function()
        local folder = game:GetService("ReplicatedStorage").Assets.Client.Interface:FindFirstChild("StatModuleClient")
        if not folder then
            SnifferConsole:Log("StatModuleClient not found.")
            return
        end
        SnifferConsole:Log("Contents of " .. folder:GetFullName() .. ":")
        for _, inst in ipairs(folder:GetDescendants()) do
            SnifferConsole:Log("  [" .. inst.ClassName .. "] " .. inst.Name)
            if inst:IsA("ModuleScript") then
                local ok, result = pcall(require, inst)
                if ok then
                    SnifferConsole:Log(cap("    returns: " .. serialize(result)))
                else
                    SnifferConsole:Log("    could not require: " .. tostring(result))
                end
            end
        end
    end)
end)

SnifferSection:CreateButton("Copy Sniffer Results", function()
    if setclipboard then
        setclipboard(SnifferConsole:GetText())
        Window:Notify("Copied", "Sniffer results copied to clipboard", 3, "success")
    else
        Window:Notify("Not supported", "Your executor has no setclipboard", 3, "error")
    end
end)

SnifferSection:CreateButton("Clear Sniffer", function()
    SnifferConsole:Clear()
end)

-- ============ Replica Reader (exact stats from the game's own data) ============
local ReplicaSection = FinderTab:CreateSection("Replica Reader", "Full")
local ReplicaConsole = ReplicaSection:CreateConsole(220)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local ReplicaController = nil
local playerReplica = nil
local knownReplicaId = nil
local liveCache = {} -- stat -> exact value, kept fresh by listening to updates

-- Remember the replica id and newest values whenever the server updates a stat
local setValueRemote = game:GetService("ReplicatedStorage"):FindFirstChild("ReplicaSetValue", true)
    or game:GetService("ReplicatedStorage"):FindFirstChild("Replica_ReplicaSetValue", true)
if setValueRemote then
    local valueConnection = setValueRemote.OnClientEvent:Connect(function(replicaId, path, value)
        if type(path) == "table" and path[1] == "Stats" and path[2] then
            knownReplicaId = replicaId
            liveCache[path[2]] = value
        end
    end)
    Gui.Destroying:Connect(function()
        valueConnection:Disconnect()
    end)
end

local function findReplicaController()
    if ReplicaController then
        return ReplicaController
    end
    local module
    for _, container in ipairs({game:GetService("ReplicatedStorage"), LocalPlayer:FindFirstChild("PlayerScripts")}) do
        if container then
            module = container:FindFirstChild("ReplicaController", true)
            if module and module:IsA("ModuleScript") then
                break
            end
            module = nil
        end
    end
    if not module then
        return nil, "ReplicaController module not found"
    end
    local ok, result = pcall(require, module)
    if not ok then
        return nil, "could not require ReplicaController: " .. tostring(result)
    end
    ReplicaController = result
    return result
end

-- Finds the replica that holds this player's stats
local function findPlayerReplica()
    if playerReplica and playerReplica.Data then
        return playerReplica
    end
    local controller, err = findReplicaController()
    if not controller then
        return nil, err
    end

    local candidates = {}
    if type(controller._replicas) == "table" then
        for _, replica in pairs(controller._replicas) do
            table.insert(candidates, replica)
        end
    end
    if knownReplicaId and type(controller.GetReplicaById) == "function" then
        local ok, replica = pcall(controller.GetReplicaById, knownReplicaId)
        if ok and replica then
            table.insert(candidates, 1, replica)
        end
    end

    local fallback
    for _, replica in ipairs(candidates) do
        if type(replica) == "table" and type(replica.Data) == "table" and type(replica.Data.Stats) == "table" then
            local tags = replica.Tags
            if type(tags) == "table" and tags.Player == LocalPlayer then
                playerReplica = replica
                return replica
            end
            fallback = fallback or replica
        end
    end
    if fallback then
        playerReplica = fallback
        return fallback
    end
    return nil, "no replica with Stats found (try training once so the id is learned)"
end

-- Returns the exact value of a stat, e.g. getStat("Strength")
function getStat(statName)
    local replica = findPlayerReplica()
    if replica then
        local entry = replica.Data.Stats[statName]
        if type(entry) == "table" then
            return entry[1]
        elseif entry ~= nil then
            return entry
        end
    end
    return liveCache[statName]
end

ReplicaSection:CreateButton("Show My Stats", function()
    local replica, err = findPlayerReplica()
    if not replica then
        ReplicaConsole:Log("Replica not found: " .. tostring(err))
        ReplicaConsole:Log("Values seen from live updates:")
        for stat, value in pairs(liveCache) do
            ReplicaConsole:Log("  " .. stat .. " = " .. tostring(value))
        end
        return
    end
    ReplicaConsole:Log("---- Stats (exact) ----")
    for stat, entry in pairs(replica.Data.Stats) do
        ReplicaConsole:Log(cap("  " .. tostring(stat) .. " = " .. serialize(entry)))
    end
    if replica.Data.Total ~= nil then
        ReplicaConsole:Log("  Total = " .. tostring(replica.Data.Total))
    end
end)

ReplicaSection:CreateButton("Dump All Player Data", function()
    local replica, err = findPlayerReplica()
    if not replica then
        ReplicaConsole:Log("Replica not found: " .. tostring(err))
        return
    end
    ReplicaConsole:Log("---- Replica " .. tostring(replica.Id) .. " (" .. tostring(replica.Class) .. ") ----")
    for key, value in pairs(replica.Data) do
        ReplicaConsole:Log(cap(tostring(key) .. " = " .. serialize(value)))
    end
end)

ReplicaSection:CreateButton("Copy Replica Results", function()
    if setclipboard then
        setclipboard(ReplicaConsole:GetText())
        Window:Notify("Copied", "Replica results copied to clipboard", 3, "success")
    else
        Window:Notify("Not supported", "Your executor has no setclipboard", 3, "error")
    end
end)

-- ============ Live stats on the Main tab ============
local StatsSection = MainTab:CreateSection("My Stats", "Right")

local DISPLAY_STATS = {"Strength", "Durability", "Chakra", "Sword", "Agility", "Speed", "Slayer"}

-- Icons taken from the game's Stats menu (Total has no picture there, so it uses an emoji)
local STAT_ICONS = {
    Strength = "rbxassetid://3637259080",
    Durability = "rbxassetid://3637258608",
    Chakra = "rbxassetid://3637259807",
    Sword = "rbxassetid://3637779290",
    Agility = "rbxassetid://3711417216",
    Speed = "rbxassetid://3878141833",
    Slayer = "rbxassetid://7582755559",
    Total = "🏆",
}

local statLabels = {}
for _, stat in ipairs(DISPLAY_STATS) do
    statLabels[stat] = StatsSection:CreateLabel(stat .. ": loading...", STAT_ICONS[stat])
end
local totalLabel = StatsSection:CreateLabel("Total: loading...", STAT_ICONS.Total)

-- Lists images in the game that look like they belong to a stat (results show in the Stat Finder console)
FinderSection:CreateButton("Find Stat Icons", function()
    FinderConsole:Clear()
    local found, seen = 0, {}

    local function statFor(inst)
        -- check the image's own name and two parents, then any text sitting next to it
        local texts = {}
        local node = inst
        for _ = 1, 3 do
            if node then
                table.insert(texts, node.Name)
                node = node.Parent
            end
        end
        if inst.Parent then
            for _, sibling in ipairs(inst.Parent:GetChildren()) do
                if sibling:IsA("TextLabel") or sibling:IsA("TextButton") then
                    table.insert(texts, sibling.Text)
                end
            end
        end
        for _, text in ipairs(texts) do
            for _, stat in ipairs(DISPLAY_STATS) do
                if string.find(string.lower(text), string.lower(stat), 1, true) then
                    return stat
                end
            end
        end
        return nil
    end

    for _, root in ipairs({LocalPlayer:FindFirstChild("PlayerGui"), game:GetService("ReplicatedStorage")}) do
        for _, inst in ipairs(root:GetDescendants()) do
            if (inst:IsA("ImageLabel") or inst:IsA("ImageButton")) and inst.Image ~= "" then
                local stat = statFor(inst)
                if stat and not seen[stat .. inst.Image] and found < 100 then
                    seen[stat .. inst.Image] = true
                    found = found + 1
                    FinderConsole:Log("[" .. stat .. "] " .. inst.Image .. "  (" .. inst:GetFullName() .. ")")
                end
            end
        end
    end
    FinderConsole:Log("Done. " .. found .. " image(s). Open the game's Stats menu first if the list is empty.")
end)

-- Finds the training areas that exist in the game world and prints where they are (results show in the Stat Finder console)
-- Names come from the community guide, lowest tier first. Only the game itself can confirm what exists, so anything
-- not found is listed too. Training areas far away may not be loaded yet (StreamingEnabled), walk closer and scan again.
local TRAINING_AREAS = {
    Strength = {"Dummy", "Boulder", "Gym", "Trash Beach", "Meteor", "Lookout Tower", "Cell Arena", "Excalibur", "Executor", "Evolution House", "Sorcerer Academy", "S Class Sparring", "Double Dungeon", "Wrecked Warship"},
    Durability = {"Hot Spring", "Pirate Ship", "Desert Mansion", "Snowy Rock", "Paw", "Lower Five Web", "Volcano", "Planet", "Time Chamber", "Iron Mountain Coffin", "Prison Realm", "Gematria Zone", "Subway Dungeon", "Jason's Room"},
    Chakra = {"Chakra Tree", "Ramen Shop", "Death Book", "Waterfall of Truth", "Temple", "Demon Fox Lair", "Sakura Tree", "Meditation Platform", "Tower of Heaven", "Coffin Boat", "Shrine", "Inner World", "Demon Castle", "Kame House"},
    Speed = {"Treadmill", "Motorless Treadmill", "Bruce"},
    Agility = {"Trampoline", "Gravity Chamber"},
}
local TRAINING_ORDER = {"Strength", "Durability", "Chakra", "Speed", "Agility"}

local function normalizeName(text)
    return (string.gsub(string.lower(text), "[^%w]", ""))
end

local function positionOf(inst)
    if inst:IsA("BasePart") then
        return inst.Position
    elseif inst:IsA("Model") then
        local ok, pivot = pcall(function()
            return inst:GetPivot().Position
        end)
        if ok then
            return pivot
        end
    end
    -- folders and other containers: use the first part inside
    for _, child in ipairs(inst:GetDescendants()) do
        if child:IsA("BasePart") then
            return child.Position
        end
    end
    return nil
end

FinderSection:CreateButton("Find Training Areas", function()
    task.spawn(function()
        FinderConsole:Clear()
        FinderConsole:Log("Scanning the world for training areas...")

        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        -- every area name we are looking for -> normalized name
        local wanted = {}
        for _, stat in ipairs(TRAINING_ORDER) do
            for _, areaName in ipairs(TRAINING_AREAS[stat]) do
                table.insert(wanted, {Stat = stat, Name = areaName, Key = normalizeName(areaName), Matches = {}})
            end
        end

        local scanned = 0
        for _, inst in ipairs(workspace:GetDescendants()) do
            scanned = scanned + 1
            if scanned % 4000 == 0 then
                task.wait() -- keep the game from freezing on big maps
            end
            if inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Folder") then
                local key = normalizeName(inst.Name)
                if key ~= "" then
                    for _, area in ipairs(wanted) do
                        -- exact match only, so "Gym" does not match "GymEquipment" and "Paw" does not match "Pawn"
                        if key == area.Key and #area.Matches < 3 then
                            table.insert(area.Matches, inst)
                        end
                    end
                end
            end
        end

        local foundCount, missing = 0, {}
        local lastStat
        for _, area in ipairs(wanted) do
            if area.Stat ~= lastStat then
                lastStat = area.Stat
                FinderConsole:Log("---- " .. area.Stat .. " ----")
            end
            if #area.Matches == 0 then
                table.insert(missing, area.Stat .. ": " .. area.Name)
            else
                foundCount = foundCount + 1
                for _, inst in ipairs(area.Matches) do
                    local position = positionOf(inst)
                    local where = "no position"
                    if position then
                        where = string.format("at %d, %d, %d", position.X, position.Y, position.Z)
                        if root then
                            where = where .. string.format("  (%d studs away)", (root.Position - position).Magnitude)
                        end
                    end
                    FinderConsole:Log("[" .. area.Name .. "] " .. where .. "  " .. inst:GetFullName())
                end
            end
        end

        -- anything else in the world whose name suggests training (to catch areas the guide names differently)
        FinderConsole:Log("---- Other names containing 'train' ----")
        local extra, seenExtra = 0, {}
        for _, inst in ipairs(workspace:GetDescendants()) do
            if (inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Folder")) and string.find(string.lower(inst.Name), "train", 1, true) then
                local path = inst:GetFullName()
                if not seenExtra[path] and extra < 40 then
                    seenExtra[path] = true
                    extra = extra + 1
                    local position = positionOf(inst)
                    FinderConsole:Log("[" .. inst.Name .. "] " .. (position and string.format("at %d, %d, %d", position.X, position.Y, position.Z) or "no position") .. "  " .. path)
                end
            end
        end

        if #missing > 0 then
            FinderConsole:Log("---- Not found ----")
            FinderConsole:Log(table.concat(missing, ", "))
            FinderConsole:Log("Missing areas may be far away and not loaded yet, or named differently in the game.")
        end
        FinderConsole:Log("Done. Found " .. foundCount .. " of " .. #wanted .. " areas.")
    end)
end)

-- Reads what the game itself says about its training zones: every zone-like object with its attributes / values
-- (multiplier, requirement, stat), plus the contents of Workspace.TrainingGuide. Results show in the Stat Finder console.
FinderSection:CreateButton("Scan Real Training Zones", function()
    task.spawn(function()
        FinderConsole:Clear()
        FinderConsole:Log("Reading the game's own zone data...")

        local ZONE_WORDS = {"mult", "require", "req", "stat", "train", "zone", "area", "tier", "needed", "min"}
        local function zoneLike(name)
            name = string.lower(name)
            for _, word in ipairs(ZONE_WORDS) do
                if string.find(name, word, 1, true) then
                    return true
                end
            end
            return false
        end

        local function describe(inst)
            local parts = {}
            for key, value in pairs(inst:GetAttributes()) do
                table.insert(parts, tostring(key) .. "=" .. tostring(value))
            end
            for _, child in ipairs(inst:GetChildren()) do
                if child:IsA("ValueBase") then
                    table.insert(parts, child.Name .. "=" .. tostring(child.Value))
                end
            end
            return table.concat(parts, ", ")
        end

        -- 1) the training guide object
        local guide = workspace:FindFirstChild("TrainingGuide")
        if guide then
            FinderConsole:Log("---- Workspace.TrainingGuide ----")
            local count = 0
            for _, inst in ipairs(guide:GetDescendants()) do
                if count >= 60 then
                    FinderConsole:Log("...more not shown")
                    break
                end
                local extra = ""
                if inst:IsA("TextLabel") or inst:IsA("TextButton") then
                    extra = ' text: "' .. inst.Text .. '"'
                elseif inst:IsA("ValueBase") then
                    extra = " = " .. tostring(inst.Value)
                end
                local info = describe(inst)
                if extra ~= "" or info ~= "" or inst:IsA("Model") or inst:IsA("Folder") then
                    count = count + 1
                    FinderConsole:Log("[" .. inst.ClassName .. "] " .. inst:GetFullName() .. extra .. (info ~= "" and ("  {" .. info .. "}") or ""))
                end
            end
        end

        -- 2) everything in the world that carries zone-style data
        FinderConsole:Log("---- Objects with zone data ----")
        local found, scanned = 0, 0
        for _, inst in ipairs(workspace:GetDescendants()) do
            scanned = scanned + 1
            if scanned % 4000 == 0 then
                task.wait()
            end
            if found < 80 and (inst:IsA("BasePart") or inst:IsA("Model") or inst:IsA("Folder")) then
                local hasData = false
                for key in pairs(inst:GetAttributes()) do
                    if zoneLike(key) then
                        hasData = true
                        break
                    end
                end
                if not hasData then
                    for _, child in ipairs(inst:GetChildren()) do
                        if child:IsA("ValueBase") and zoneLike(child.Name) then
                            hasData = true
                            break
                        end
                    end
                end
                if hasData then
                    found = found + 1
                    local position = positionOf(inst)
                    FinderConsole:Log(string.format(
                        "[%s] %s  {%s}%s",
                        inst.ClassName,
                        inst:GetFullName(),
                        describe(inst),
                        position and string.format("  at %d, %d, %d", position.X, position.Y, position.Z) or ""
                    ))
                end
            end
        end

        -- 3) what is inside the folders that held the matches earlier
        for _, folderName in ipairs({"MiscModels", "MiscParts", "Dummies"}) do
            local folder = workspace:FindFirstChild(folderName)
            if folder then
                FinderConsole:Log("---- Workspace." .. folderName .. " (named children) ----")
                -- the console only keeps the last 200 lines, so skip unnamed filler parts and cap the list
                local listed = 0
                for _, child in ipairs(folder:GetChildren()) do
                    local generic = child.Name == "Part" or child.Name == "Wedge" or child.Name == "Truss"
                    if not generic and listed < 40 then
                        listed = listed + 1
                        local position = positionOf(child)
                        FinderConsole:Log("[" .. child.ClassName .. "] " .. child.Name .. (position and string.format("  at %d, %d, %d", position.X, position.Y, position.Z) or ""))
                    end
                end
            end
        end

        FinderConsole:Log("Done. " .. found .. " object(s) with zone data.")
    end)
end)

-- 1234567 -> "1,234,567"
local function commas(number)
    local text = tostring(math.floor(number))
    local formatted = text:reverse():gsub("(%d%d%d)", "%1,"):reverse()
    return (formatted:gsub("^,", ""):gsub("^%-,", "-"))
end

local function updateStatLabels()
    local replica = findPlayerReplica()
    for _, stat in ipairs(DISPLAY_STATS) do
        local value, mult
        if replica then
            local entry = replica.Data.Stats[stat]
            if type(entry) == "table" then
                value, mult = entry[1], entry[2]
            else
                value = entry
            end
        end
        value = value or liveCache[stat]

        local text = stat .. ": " .. abbreviate(value)
        if type(mult) == "number" then
            text = text .. "  (x" .. abbreviate(mult) .. ")"
        end
        statLabels[stat].Text = text
    end
    local total = replica and replica.Data.Total
    totalLabel.Text = "Total: " .. abbreviate(total)
end

task.spawn(function()
    while Gui.Parent do
        pcall(updateStatLabels)
        task.wait(0.5)
    end
end)

-- Polaris shows a loading screen until this is called
Window:FinishLoading()
