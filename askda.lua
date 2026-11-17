local Library = {}

local IS_PREMIUM = true
local VERSION = "v1.1"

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
}

local ACCENT = Color3.fromRGB(124, 108, 220)
local UI_FONT_FAMILY = Font.fromEnum(Enum.Font.Ubuntu).Family
local function UIFont(weight)
    return Font.new(UI_FONT_FAMILY, weight or Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end

-- [ 1. DESTROY PREVIOUS INSTANCE ] --
local uiName = "Node"
if CoreGui:FindFirstChild(uiName) then
    CoreGui[uiName]:Destroy()
end

-- [ 2. DRAGGING UTILITY ] --
local function MakeDraggable(dragPoint, mainFrame)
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
                    targetPos = UDim2.new(
                        startPos.X.Scale,
                        startPos.X.Offset + delta.X,
                        startPos.Y.Scale,
                        startPos.Y.Offset + delta.Y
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
                local alpha = 1 - math.exp(-24 * deltaTime)
                mainFrame.Position = mainFrame.Position:Lerp(targetPos, alpha)
            end)
        end
    end)

    return dragState
end

-- [ 3. MAIN WINDOW ] --
function Library:CreateWindow(hubName, versionText)
    local Window = {}
    local firstTab = true
    local loadingItems = {}
    local loadingFinishing = false

    local function RegisterLoadingItem(itemType, itemName)
        table.insert(loadingItems, {
            Type = itemType,
            Name = tostring(itemName),
        })
    end
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = uiName
    ScreenGui.Parent = CoreGui
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local LoadingOverlay = Instance.new("Frame")
    LoadingOverlay.Name = "LoadingOverlay"
    LoadingOverlay.Parent = ScreenGui
    LoadingOverlay.Size = UDim2.new(1, 0, 1, 0)
    LoadingOverlay.BackgroundTransparency = 1
    LoadingOverlay.BorderSizePixel = 0
    LoadingOverlay.ZIndex = 100

    local LoadingCard = Instance.new("Frame")
    LoadingCard.Name = "LoadingCard"
    LoadingCard.Parent = LoadingOverlay
    LoadingCard.AnchorPoint = Vector2.new(0.5, 0.5)
    LoadingCard.Position = UDim2.new(0.5, 0, 0.5, 0)
    LoadingCard.Size = UDim2.new(0, 360, 0, 124)
    LoadingCard.BackgroundColor3 = Color3.fromRGB(21, 22, 28)
    LoadingCard.BorderSizePixel = 0
    LoadingCard.ZIndex = 101
    Instance.new("UICorner", LoadingCard).CornerRadius = UDim.new(0, 10)

    local LoadingTitle = Instance.new("TextLabel")
    LoadingTitle.Name = "LoadingTitle"
    LoadingTitle.Parent = LoadingCard
    LoadingTitle.BackgroundTransparency = 1
    LoadingTitle.Position = UDim2.new(0, 18, 0, 16)
    LoadingTitle.Size = UDim2.new(1, -36, 0, 24)
    LoadingTitle.FontFace = UIFont(Enum.FontWeight.Bold)
    LoadingTitle.Text = hubName or "Node Hub"
    LoadingTitle.TextColor3 = Color3.fromRGB(245, 245, 250)
    LoadingTitle.TextSize = 16
    LoadingTitle.TextXAlignment = Enum.TextXAlignment.Left
    LoadingTitle.ZIndex = 102

    local LoadingStatus = Instance.new("TextLabel")
    LoadingStatus.Name = "LoadingStatus"
    LoadingStatus.Parent = LoadingCard
    LoadingStatus.BackgroundTransparency = 1
    LoadingStatus.Position = UDim2.new(0, 18, 0, 54)
    LoadingStatus.Size = UDim2.new(1, -36, 0, 18)
    LoadingStatus.FontFace = UIFont(Enum.FontWeight.Regular)
    LoadingStatus.Text = "Loading: Preparing UI (0/0)"
    LoadingStatus.TextColor3 = Color3.fromRGB(175, 175, 185)
    LoadingStatus.TextSize = 11
    LoadingStatus.TextXAlignment = Enum.TextXAlignment.Left
    LoadingStatus.ZIndex = 102

    local LoadingTrack = Instance.new("Frame")
    LoadingTrack.Name = "LoadingTrack"
    LoadingTrack.Parent = LoadingCard
    LoadingTrack.Position = UDim2.new(0, 18, 0, 84)
    LoadingTrack.Size = UDim2.new(1, -36, 0, 8)
    LoadingTrack.BackgroundColor3 = Color3.fromRGB(40, 41, 48)
    LoadingTrack.BorderSizePixel = 0
    LoadingTrack.ZIndex = 102
    Instance.new("UICorner", LoadingTrack).CornerRadius = UDim.new(1, 0)

    local LoadingFill = Instance.new("Frame")
    LoadingFill.Name = "LoadingFill"
    LoadingFill.Parent = LoadingTrack
    LoadingFill.Size = UDim2.new(0, 0, 1, 0)
    LoadingFill.BackgroundColor3 = Color3.fromRGB(225, 225, 235)
    LoadingFill.BorderSizePixel = 0
    LoadingFill.ZIndex = 103
    Instance.new("UICorner", LoadingFill).CornerRadius = UDim.new(1, 0)

    local function FadeOutLoadingOverlay()
        local fadeInfo = TweenInfo.new(0.25)
        for _, object in ipairs({LoadingOverlay, LoadingCard, LoadingTitle, LoadingStatus, LoadingTrack, LoadingFill}) do
            local properties = {}
            if object:IsA("TextLabel") then
                properties.TextTransparency = 1
            elseif object:IsA("Frame") then
                properties.BackgroundTransparency = 1
            end
            TweenService:Create(object, fadeInfo, properties):Play()
        end
        task.wait(0.25)
        if LoadingOverlay.Parent then
            LoadingOverlay:Destroy()
        end
    end

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    MainFrame.Size = UDim2.new(0, 720, 0, 460)
    MainFrame.BorderSizePixel = 0
    MainFrame.Visible = false
    MainFrame.ClipsDescendants = true
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

    local MainScale = Instance.new("UIScale")
    MainScale.Parent = MainFrame

    local viewportConnection
    local function UpdateMainScale()
        local camera = Workspace.CurrentCamera
        if not camera then
            MainScale.Scale = 1
            return
        end

        local viewportSize = camera.ViewportSize
        local horizontalScale = (viewportSize.X * 0.9) / 720
        local verticalScale = (viewportSize.Y * 0.9) / 460
        MainScale.Scale = math.clamp(math.min(1, horizontalScale, verticalScale), 0.1, 1)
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

    local VisibilityButton = Instance.new("TextButton")
    VisibilityButton.Name = "VisibilityButton"
    VisibilityButton.Parent = ScreenGui
    VisibilityButton.AnchorPoint = Vector2.new(0.5, 0)
    VisibilityButton.Position = UDim2.new(0.5, 0, 0, 12)
    VisibilityButton.Size = UDim2.new(0, 96, 0, 34)
    VisibilityButton.BackgroundColor3 = Color3.fromRGB(30, 31, 38)
    VisibilityButton.BorderSizePixel = 0
    VisibilityButton.FontFace = UIFont(Enum.FontWeight.Medium)
    VisibilityButton.Text = "HIDE"
    VisibilityButton.TextColor3 = Color3.fromRGB(240, 240, 245)
    VisibilityButton.TextSize = 13
    VisibilityButton.AutoButtonColor = false
    VisibilityButton.ZIndex = 10
    VisibilityButton.Visible = false
    Instance.new("UICorner", VisibilityButton).CornerRadius = UDim.new(0, 8)
    local visibilityButtonDrag = MakeDraggable(VisibilityButton, VisibilityButton)

    local function SetWindowVisible(visible)
        MainFrame.Visible = visible
        VisibilityButton.Text = visible and "HIDE" or "SHOW"
    end

    VisibilityButton.MouseButton1Click:Connect(function()
        if visibilityButtonDrag.WasDragged then
            visibilityButtonDrag.WasDragged = false
            return
        end
        SetWindowVisible(not MainFrame.Visible)
    end)

    function Window:FinishLoading()
        if loadingFinishing or not LoadingOverlay.Parent then
            return
        end
        loadingFinishing = true

        local totalSteps = #loadingItems
        if totalSteps == 0 then
            totalSteps = 1
            loadingItems[1] = {Type = "Preparing", Name = "UI"}
        end

        local stepDelay = math.min(0.04, 0.8 / totalSteps)
        for step, item in ipairs(loadingItems) do
            if not LoadingOverlay.Parent then
                return
            end

            local itemLabel = item.Type == "Tab" and (item.Name .. " Tab")
                or (item.Type .. ": " .. item.Name)
            LoadingStatus.Text = string.format("Loading: %s (%d/%d)", itemLabel, step, totalSteps)
            TweenService:Create(LoadingFill, TweenInfo.new(stepDelay), {
                Size = UDim2.new(step / totalSteps, 0, 1, 0),
            }):Play()
            task.wait(stepDelay)
        end

        FadeOutLoadingOverlay()
        MainFrame.Visible = true
        VisibilityButton.Visible = true
    end

    local NotificationContainer = Instance.new("Frame")
    NotificationContainer.Name = "Notifications"
    NotificationContainer.Parent = ScreenGui
    NotificationContainer.AnchorPoint = Vector2.new(1, 1)
    NotificationContainer.Position = UDim2.new(1, -20, 1, -20)
    NotificationContainer.Size = UDim2.new(0, 320, 1, -40)
    NotificationContainer.BackgroundTransparency = 1
    NotificationContainer.ClipsDescendants = true
    NotificationContainer.ZIndex = 20

    local NotificationLayout = Instance.new("UIListLayout")
    NotificationLayout.Parent = NotificationContainer
    NotificationLayout.SortOrder = Enum.SortOrder.LayoutOrder
    NotificationLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
    NotificationLayout.Padding = UDim.new(0, 8)

    local notificationOrder = 0
    function Window:Notify(title, message, duration)
        title = title or "Notification"
        message = message or ""
        duration = duration or 4
        notificationOrder = notificationOrder + 1

        local titleText = tostring(title)
        local messageText = tostring(message)
        local textWidth = 292
        local titleHeight = math.max(18, math.ceil(TextService:GetTextSize(
            titleText,
            13,
            Enum.Font.Ubuntu,
            Vector2.new(textWidth, 100000)
        ).Y))
        local messageHeight = math.max(14, math.ceil(TextService:GetTextSize(
            messageText,
            11,
            Enum.Font.Ubuntu,
            Vector2.new(textWidth, 100000)
        ).Y))
        local messageTop = 10 + titleHeight + 4
        local notificationHeight = messageTop + messageHeight + 12

        local notification = Instance.new("Frame")
        notification.Name = "Notification"
        notification.Parent = NotificationContainer
        notification.LayoutOrder = notificationOrder
        notification.Size = UDim2.new(1, 0, 0, notificationHeight)
        notification.BackgroundColor3 = Color3.fromRGB(28, 29, 36)
        notification.BackgroundTransparency = 1
        notification.BorderSizePixel = 0
        notification.ZIndex = 20
        Instance.new("UICorner", notification).CornerRadius = UDim.new(0, 8)

        local titleLabel = Instance.new("TextLabel")
        titleLabel.Parent = notification
        titleLabel.BackgroundTransparency = 1
        titleLabel.Position = UDim2.new(0, 14, 0, 10)
        titleLabel.Size = UDim2.new(1, -28, 0, titleHeight)
        titleLabel.FontFace = UIFont(Enum.FontWeight.Medium)
        titleLabel.Text = titleText
        titleLabel.TextColor3 = Color3.fromRGB(245, 245, 250)
        titleLabel.TextSize = 13
        titleLabel.TextWrapped = true
        titleLabel.TextXAlignment = Enum.TextXAlignment.Left
        titleLabel.TextTransparency = 1
        titleLabel.ZIndex = 21

        local messageLabel = Instance.new("TextLabel")
        messageLabel.Parent = notification
        messageLabel.BackgroundTransparency = 1
        messageLabel.Position = UDim2.new(0, 14, 0, messageTop)
        messageLabel.Size = UDim2.new(1, -28, 0, messageHeight)
        messageLabel.FontFace = UIFont(Enum.FontWeight.Regular)
        messageLabel.Text = messageText
        messageLabel.TextColor3 = Color3.fromRGB(165, 165, 175)
        messageLabel.TextSize = 11
        messageLabel.TextWrapped = true
        messageLabel.TextXAlignment = Enum.TextXAlignment.Left
        messageLabel.TextYAlignment = Enum.TextYAlignment.Top
        messageLabel.TextTransparency = 1
        messageLabel.ZIndex = 21

        TweenService:Create(notification, TweenInfo.new(0.2), {
            BackgroundTransparency = 0,
        }):Play()
        TweenService:Create(titleLabel, TweenInfo.new(0.2), {
            TextTransparency = 0,
        }):Play()
        TweenService:Create(messageLabel, TweenInfo.new(0.2), {
            TextTransparency = 0,
        }):Play()

        task.delay(math.max(0, duration), function()
            if not notification.Parent then
                return
            end

            TweenService:Create(notification, TweenInfo.new(0.2), {
                BackgroundTransparency = 1,
            }):Play()
            TweenService:Create(titleLabel, TweenInfo.new(0.2), {
                TextTransparency = 1,
            }):Play()
            TweenService:Create(messageLabel, TweenInfo.new(0.2), {
                TextTransparency = 1,
            }):Play()
            task.wait(0.2)
            notification:Destroy()
        end)

        return notification
    end

    local toggleKey = Enum.KeyCode.RightControl
    local isBinding = false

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
    Sidebar.BackgroundColor3 = Color3.fromRGB(20, 21, 26)
    Sidebar.Size = UDim2.new(0, 200, 1, 0)
    Sidebar.BorderSizePixel = 0

    local SidebarTitle = Instance.new("TextLabel")
    SidebarTitle.Parent = Sidebar
    SidebarTitle.BackgroundTransparency = 1
    SidebarTitle.Position = UDim2.new(0, 20, 0, 20)
    SidebarTitle.Size = UDim2.new(1, -40, 0, 20)
    SidebarTitle.FontFace = UIFont(Enum.FontWeight.Bold)
    SidebarTitle.Text = hubName or "Hub Name"
    SidebarTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    SidebarTitle.TextSize = 16
    SidebarTitle.TextXAlignment = Enum.TextXAlignment.Left

    local SidebarSub = Instance.new("TextLabel")
    SidebarSub.Parent = Sidebar
    SidebarSub.BackgroundTransparency = 1
    SidebarSub.Position = UDim2.new(0, 20, 0, 40)
    SidebarSub.FontFace = UIFont(Enum.FontWeight.Regular)
    local discordInvite = versionText and tostring(versionText)
    local hasDiscordInvite = discordInvite and string.find(discordInvite, "discord.gg/", 1, true) ~= nil
    SidebarSub.Size = UDim2.new(1, hasDiscordInvite and -60 or -40, 0, 15)
    SidebarSub.Text = discordInvite or "v1.0.0"
    SidebarSub.TextColor3 = Color3.fromRGB(120, 120, 130)
    SidebarSub.TextSize = 11
    SidebarSub.TextXAlignment = Enum.TextXAlignment.Left
    SidebarSub.TextTruncate = Enum.TextTruncate.AtEnd

    if hasDiscordInvite then
        local CopyInviteButton = Instance.new("ImageButton")
        CopyInviteButton.Name = "CopyInviteButton"
        CopyInviteButton.Parent = Sidebar
        CopyInviteButton.BackgroundTransparency = 1
        CopyInviteButton.Position = UDim2.new(1, -30, 0, 39)
        CopyInviteButton.Size = UDim2.new(0, 16, 0, 16)
        CopyInviteButton.Image = "rbxassetid://" .. icons["copy"]
        CopyInviteButton.ImageColor3 = Color3.fromRGB(120, 120, 130)
        CopyInviteButton.ScaleType = Enum.ScaleType.Fit

        local copyStateId = 0
        CopyInviteButton.Activated:Connect(function()
            if type(setclipboard) ~= "function" then
                Window:Notify("Clipboard unavailable", "setclipboard() is not supported in this environment.", 4)
                return
            end

            setclipboard(discordInvite)
            copyStateId = copyStateId + 1
            local currentCopyStateId = copyStateId
            CopyInviteButton.Image = "rbxassetid://" .. icons["checkmark"]
            task.delay(1.25, function()
                if CopyInviteButton.Parent and copyStateId == currentCopyStateId then
                    CopyInviteButton.Image = "rbxassetid://" .. icons["copy"]
                end
            end)
            Window:Notify("Copied to clipboard!", "Discord invite copied.", 3)
        end)
    end

    local TabContainer = Instance.new("ScrollingFrame")
    TabContainer.Parent = Sidebar
    TabContainer.BackgroundTransparency = 1
    TabContainer.Position = UDim2.new(0, 0, 0, 70)
    TabContainer.Size = UDim2.new(1, 0, 1, -136)
    TabContainer.ScrollBarThickness = 0
    TabContainer.CanvasSize = UDim2.new(0, 0, 0, 0)

    local TabListLayout = Instance.new("UIListLayout")
    TabListLayout.Parent = TabContainer
    TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    TabListLayout.Padding = UDim.new(0, 4)
    TabListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

    local function UpdateTabCanvas()
        local contentHeight = TabListLayout.AbsoluteContentSize.Y
        TabContainer.CanvasSize = UDim2.new(0, 0, 0, contentHeight)

        local maxCanvasY = math.max(0, contentHeight - TabContainer.AbsoluteWindowSize.Y)
        if TabContainer.CanvasPosition.Y > maxCanvasY then
            TabContainer.CanvasPosition = Vector2.new(0, maxCanvasY)
        end
    end

    TabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateTabCanvas)
    TabContainer:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(UpdateTabCanvas)

    local ProfileCard = Instance.new("Frame")
    ProfileCard.Name = "ProfileCard"
    ProfileCard.Parent = Sidebar
    ProfileCard.AnchorPoint = Vector2.new(0.5, 1)
    ProfileCard.Position = UDim2.new(0.5, 0, 1, -8)
    ProfileCard.Size = UDim2.new(1, -20, 0, 50)
    ProfileCard.BackgroundColor3 = Color3.fromRGB(28, 29, 36)
    ProfileCard.BorderSizePixel = 0
    Instance.new("UICorner", ProfileCard).CornerRadius = UDim.new(0, 8)

    local PlayerAvatar = Instance.new("ImageLabel")
    PlayerAvatar.Name = "PlayerAvatar"
    PlayerAvatar.Parent = ProfileCard
    PlayerAvatar.BackgroundColor3 = Color3.fromRGB(40, 41, 48)
    PlayerAvatar.Position = UDim2.new(0, 6, 0.5, -19)
    PlayerAvatar.Size = UDim2.new(0, 38, 0, 38)
    PlayerAvatar.ScaleType = Enum.ScaleType.Crop
    Instance.new("UICorner", PlayerAvatar).CornerRadius = UDim.new(1, 0)

    local ProfileName = Instance.new("TextLabel")
    ProfileName.Name = "ProfileName"
    ProfileName.Parent = ProfileCard
    ProfileName.BackgroundTransparency = 1
    ProfileName.Position = UDim2.new(0, 52, 0, 4)
    ProfileName.Size = UDim2.new(1, -58, 0, 14)
    ProfileName.FontFace = UIFont(Enum.FontWeight.Medium)
    ProfileName.Text = Players.LocalPlayer.Name
    ProfileName.TextColor3 = Color3.fromRGB(240, 240, 245)
    ProfileName.TextSize = 11
    ProfileName.TextTruncate = Enum.TextTruncate.AtEnd
    ProfileName.TextXAlignment = Enum.TextXAlignment.Left

    local VersionLabel = Instance.new("TextLabel")
    VersionLabel.Name = "VersionLabel"
    VersionLabel.Parent = ProfileCard
    VersionLabel.BackgroundTransparency = 1
    VersionLabel.Position = UDim2.new(0, 52, 0, 34)
    VersionLabel.Size = UDim2.new(0, 36, 0, 14)
    VersionLabel.FontFace = UIFont(Enum.FontWeight.Regular)
    VersionLabel.Text = VERSION
    VersionLabel.TextColor3 = Color3.fromRGB(135, 135, 145)
    VersionLabel.TextSize = 9
    VersionLabel.TextXAlignment = Enum.TextXAlignment.Left

    local MembershipLabel = Instance.new("TextLabel")
    MembershipLabel.Name = "MembershipLabel"
    MembershipLabel.Parent = ProfileCard
    MembershipLabel.BackgroundTransparency = 1
    MembershipLabel.Position = UDim2.new(0, 52, 0, 20)
    MembershipLabel.Size = UDim2.new(1, -58, 0, 14)
    MembershipLabel.FontFace = UIFont(Enum.FontWeight.Regular)
    MembershipLabel.Text = IS_PREMIUM and "Premium" or "Free"
    MembershipLabel.TextColor3 = Color3.fromRGB(150, 150, 160)
    MembershipLabel.TextSize = 9
    MembershipLabel.TextXAlignment = Enum.TextXAlignment.Left

    if IS_PREMIUM then
        MembershipLabel.FontFace = UIFont(Enum.FontWeight.Bold)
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
        local image = Players:GetUserThumbnailAsync(
            Players.LocalPlayer.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size100x100
        )
        PlayerAvatar.Image = image
    end)

    -- Top Header
    local TopHeader = Instance.new("Frame")
    TopHeader.Name = "TopHeader"
    TopHeader.Parent = MainFrame
    TopHeader.BackgroundTransparency = 1
    TopHeader.Position = UDim2.new(0, 200, 0, 0)
    TopHeader.Size = UDim2.new(1, -200, 0, 60)
    TopHeader.BorderSizePixel = 0
    MakeDraggable(TopHeader, MainFrame)
    MakeDraggable(Sidebar, MainFrame)

    local HeaderTitle = Instance.new("TextLabel")
    HeaderTitle.Parent = TopHeader
    HeaderTitle.BackgroundTransparency = 1
    HeaderTitle.Position = UDim2.new(0, 36, 0, 9)
    HeaderTitle.Size = UDim2.new(1, -56, 0, 26)
    HeaderTitle.FontFace = UIFont(Enum.FontWeight.Bold)
    HeaderTitle.Text = "Main"
    HeaderTitle.TextColor3 = Color3.fromRGB(245, 245, 250)
    HeaderTitle.TextSize = 22
    HeaderTitle.TextXAlignment = Enum.TextXAlignment.Left

    local HeaderAccent = Instance.new("Frame")
    HeaderAccent.Name = "HeaderAccent"
    HeaderAccent.Parent = TopHeader
    HeaderAccent.BackgroundColor3 = ACCENT
    HeaderAccent.BorderSizePixel = 0
    HeaderAccent.Position = UDim2.new(0, 20, 0, 11)
    HeaderAccent.Size = UDim2.new(0, 4, 0, 36)
    Instance.new("UICorner", HeaderAccent).CornerRadius = UDim.new(1, 0)

    local HeaderSub = Instance.new("TextLabel")
    HeaderSub.Name = "HeaderSub"
    HeaderSub.Parent = TopHeader
    HeaderSub.BackgroundTransparency = 1
    HeaderSub.Position = UDim2.new(0, 36, 0, 35)
    HeaderSub.Size = UDim2.new(1, -56, 0, 14)
    HeaderSub.FontFace = UIFont(Enum.FontWeight.Regular)
    HeaderSub.Text = ""
    HeaderSub.TextColor3 = Color3.fromRGB(125, 126, 138)
    HeaderSub.TextSize = 11
    HeaderSub.TextXAlignment = Enum.TextXAlignment.Left
    HeaderSub.TextTruncate = Enum.TextTruncate.AtEnd

    local HeaderDivider = Instance.new("Frame")
    HeaderDivider.Name = "HeaderDivider"
    HeaderDivider.Parent = TopHeader
    HeaderDivider.BackgroundColor3 = Color3.fromRGB(34, 35, 43)
    HeaderDivider.BorderSizePixel = 0
    HeaderDivider.Position = UDim2.new(0, 20, 1, -1)
    HeaderDivider.Size = UDim2.new(1, -40, 0, 1)

    -- Main Content Container
    local ContentArea = Instance.new("Frame")
    ContentArea.Name = "ContentArea"
    ContentArea.Parent = MainFrame
    ContentArea.BackgroundTransparency = 1
    ContentArea.Position = UDim2.new(0, 200, 0, 60)
    ContentArea.Size = UDim2.new(1, -200, 1, -60)

    -- [ 4. TABS ] --
    function Window:CreateTab(tabName, icon, description)
        local Tab = {}
        RegisterLoadingItem("Tab", tabName)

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
        TabBtn.BackgroundColor3 = Color3.fromRGB(30, 31, 38)
        TabBtn.BackgroundTransparency = 1
        TabBtn.Size = UDim2.new(0, 175, 0, 36)
        TabBtn.Text = ""
        TabBtn.AutoButtonColor = false
        TabBtn.ClipsDescendants = true
        Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 8)

        TabBtn:SetAttribute("Selected", false)
        TabBtn:SetAttribute("Hovered", false)

        local SelectionFade = Instance.new("Frame")
        SelectionFade.Name = "SelectionFade"
        SelectionFade.Parent = TabBtn
        SelectionFade.BackgroundColor3 = Color3.fromRGB(112, 96, 190)
        SelectionFade.BackgroundTransparency = 1
        SelectionFade.BorderSizePixel = 0
        SelectionFade.Position = UDim2.new(1, -48, 0, 0)
        SelectionFade.Size = UDim2.new(0, 48, 1, 0)
        SelectionFade.ZIndex = TabBtn.ZIndex

        local selectionGradient = Instance.new("UIGradient")
        selectionGradient.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.6, 0.72),
            NumberSequenceKeypoint.new(1, 0.3),
        })
        selectionGradient.Parent = SelectionFade

        local TabLabel = Instance.new("TextLabel")
        TabLabel.Name = "TabLabel"
        TabLabel.Parent = TabBtn
        TabLabel.ZIndex = TabBtn.ZIndex + 1
        TabLabel.BackgroundTransparency = 1
        TabLabel.Position = UDim2.new(0, iconImage and 38 or 12, 0, 0)
        TabLabel.Size = UDim2.new(1, iconImage and -48 or -24, 1, 0)
        TabLabel.FontFace = UIFont(Enum.FontWeight.Medium)
        TabLabel.Text = tabName
        TabLabel.TextColor3 = Color3.fromRGB(140, 140, 150)
        TabLabel.TextSize = 13
        TabLabel.TextXAlignment = Enum.TextXAlignment.Left

        local TabIcon
        if iconImage and iconImage ~= "" then
            TabIcon = Instance.new("ImageLabel")
            TabIcon.Name = "TabIcon"
            TabIcon.Parent = TabBtn
            TabIcon.ZIndex = TabBtn.ZIndex + 1
            TabIcon.BackgroundTransparency = 1
            TabIcon.Position = UDim2.new(0, 12, 0.5, -8)
            TabIcon.Size = UDim2.new(0, 16, 0, 16)
            TabIcon.Image = iconImage
            TabIcon.ImageColor3 = Color3.fromRGB(140, 140, 150)
            TabIcon.ScaleType = Enum.ScaleType.Fit
        end

        local function UpdateTabButton(button)
            local selected = button:GetAttribute("Selected")
            local hovered = button:GetAttribute("Hovered")
            local textColor = selected and Color3.fromRGB(255, 255, 255)
                or (hovered and Color3.fromRGB(205, 205, 215) or Color3.fromRGB(140, 140, 150))
            local backgroundTransparency = selected and 0 or (hovered and 0.82 or 1)
            TweenService:Create(button, TweenInfo.new(0.2), {
                BackgroundTransparency = backgroundTransparency,
            }):Play()
            TweenService:Create(button.TabLabel, TweenInfo.new(0.2), {
                TextColor3 = textColor,
            }):Play()
            TweenService:Create(button.SelectionFade, TweenInfo.new(0.2), {
                BackgroundTransparency = selected and 0 or 1,
            }):Play()

            local buttonIcon = button:FindFirstChild("TabIcon")
            if buttonIcon then
                TweenService:Create(buttonIcon, TweenInfo.new(0.2), {
                    ImageColor3 = textColor,
                }):Play()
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
        TabPage.ScrollBarThickness = 3
        TabPage.ScrollBarImageColor3 = Color3.fromRGB(50, 50, 60)
        TabPage.Visible = firstTab
        TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)

        local PagePadding = Instance.new("UIPadding", TabPage)
        PagePadding.PaddingLeft = UDim.new(0, 20)
        PagePadding.PaddingRight = UDim.new(0, 20)
        PagePadding.PaddingTop = UDim.new(0, 5)
        PagePadding.PaddingBottom = UDim.new(0, 20)

        -- Columns
        local LeftCol = Instance.new("Frame")
        LeftCol.Name = "LeftCol"
        LeftCol.Parent = TabPage
        LeftCol.BackgroundTransparency = 1
        LeftCol.Position = UDim2.new(0, 0, 0, 0)
        LeftCol.Size = UDim2.new(0.5, -10, 1, 0)

        local RightCol = Instance.new("Frame")
        RightCol.Name = "RightCol"
        RightCol.Parent = TabPage
        RightCol.BackgroundTransparency = 1
        RightCol.Position = UDim2.new(0.5, 10, 0, 0)
        RightCol.Size = UDim2.new(0.5, -10, 1, 0)

        local FullSectionsContainer = Instance.new("Frame")
        FullSectionsContainer.Name = "FullSections"
        FullSectionsContainer.Parent = TabPage
        FullSectionsContainer.BackgroundTransparency = 1
        FullSectionsContainer.Size = UDim2.new(1, 0, 1, 0)

        local FullSectionsLayout = Instance.new("UIListLayout")
        FullSectionsLayout.Parent = FullSectionsContainer
        FullSectionsLayout.SortOrder = Enum.SortOrder.LayoutOrder
        FullSectionsLayout.Padding = UDim.new(0, 12)

        local EmptyStateLabel = Instance.new("TextLabel")
        EmptyStateLabel.Name = "EmptyStateLabel"
        EmptyStateLabel.Parent = TabPage
        EmptyStateLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        EmptyStateLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        EmptyStateLabel.Size = UDim2.new(1, -40, 0, 30)
        EmptyStateLabel.BackgroundTransparency = 1
        EmptyStateLabel.FontFace = UIFont(Enum.FontWeight.Medium)
        EmptyStateLabel.Text = "Nothing to see here"
        EmptyStateLabel.TextColor3 = Color3.fromRGB(140, 140, 150)
        EmptyStateLabel.TextSize = 14
        EmptyStateLabel.ZIndex = 2

        local LeftList = Instance.new("UIListLayout", LeftCol)
        LeftList.SortOrder = Enum.SortOrder.LayoutOrder
        LeftList.Padding = UDim.new(0, 12)

        local RightList = Instance.new("UIListLayout", RightCol)
        RightList.SortOrder = Enum.SortOrder.LayoutOrder
        RightList.Padding = UDim.new(0, 12)

        local function UpdateCanvas()
            local leftSize = LeftList.AbsoluteContentSize.Y
            local rightSize = RightList.AbsoluteContentSize.Y
            local fullSize = FullSectionsLayout.AbsoluteContentSize.Y
            TabPage.CanvasSize = UDim2.new(0, 0, 0, math.max(leftSize, rightSize, fullSize) + 30)
        end

        LeftList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
        RightList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)
        FullSectionsLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvas)

        if firstTab then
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
        function Tab:CreateSection(sectionName, side)
            local Section = {}
            side = side or "Left"
            RegisterLoadingItem("Section", sectionName)
            EmptyStateLabel.Visible = false
            local parentCol
            if side == "Full" then
                parentCol = FullSectionsContainer
            else
                parentCol = (side == "Left") and LeftCol or RightCol
            end

            local SecFrame = Instance.new("Frame")
            SecFrame.Parent = parentCol
            SecFrame.BackgroundColor3 = Color3.fromRGB(21, 22, 28)
            SecFrame.Size = UDim2.new(1, 0, 0, 40)
            Instance.new("UICorner", SecFrame).CornerRadius = UDim.new(0, 8)
            local SecStroke = Instance.new("UIStroke")
            SecStroke.Color = Color3.fromRGB(38, 39, 48)
            SecStroke.Thickness = 1
            SecStroke.Parent = SecFrame

            local SecTitle = Instance.new("TextLabel")
            SecTitle.Parent = SecFrame
            SecTitle.BackgroundTransparency = 1
            SecTitle.Position = UDim2.new(0, 16, 0, 12)
            SecTitle.Size = UDim2.new(1, -32, 0, 16)
            SecTitle.FontFace = UIFont(Enum.FontWeight.Bold)
            SecTitle.Text = sectionName
            SecTitle.TextColor3 = Color3.fromRGB(238, 238, 245)
            SecTitle.TextSize = 14
            SecTitle.TextXAlignment = Enum.TextXAlignment.Left

            local SecDivider = Instance.new("Frame")
            SecDivider.Parent = SecFrame
            SecDivider.BackgroundColor3 = Color3.fromRGB(38, 39, 48)
            SecDivider.BorderSizePixel = 0
            SecDivider.Position = UDim2.new(0, 16, 0, 33)
            SecDivider.Size = UDim2.new(1, -32, 0, 1)

            local SecContent = Instance.new("Frame")
            SecContent.Parent = SecFrame
            SecContent.BackgroundTransparency = 1
            SecContent.Position = UDim2.new(0, 0, 0, 36)
            SecContent.Size = UDim2.new(1, 0, 1, -36)

            local SecLayout = Instance.new("UIListLayout")
            SecLayout.Parent = SecContent
            SecLayout.SortOrder = Enum.SortOrder.LayoutOrder
            SecLayout.Padding = UDim.new(0, 8)

            local SecPadding = Instance.new("UIPadding", SecContent)
            SecPadding.PaddingLeft = UDim.new(0, 16)
            SecPadding.PaddingRight = UDim.new(0, 16)
            SecPadding.PaddingBottom = UDim.new(0, 12)

            local function ResizeSection()
                SecFrame.Size = UDim2.new(1, 0, 0, SecLayout.AbsoluteContentSize.Y + 48)
                UpdateCanvas()
            end

            SecLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(ResizeSection)

            -- [ 6. ELEMENTS ] --

            function Section:CreateLabel(text)
                RegisterLoadingItem("Label", text)
                local label = Instance.new("TextLabel")
                label.Parent = SecContent
                label.BackgroundTransparency = 1
                label.Size = UDim2.new(1, 0, 0, 24)
                label.FontFace = UIFont(Enum.FontWeight.Regular)
                label.Text = tostring(text)
                label.TextColor3 = Color3.fromRGB(210, 210, 215)
                label.TextSize = 12
                label.TextXAlignment = Enum.TextXAlignment.Left
                return label
            end

            function Section:CreateConsole(height)
                RegisterLoadingItem("Console", sectionName)
                local console = {}
                local entries = {}
                local entriesByMessage = {}
                local maxEntries = 200
                local maximumHeight = math.max(80, math.floor((TabPage.AbsoluteWindowSize.Y - 100) * 0.55))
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
                    local textWidth = math.max(1, consoleFrame.AbsoluteSize.X - 24)
                    local textHeight = math.ceil(TextService:GetTextSize(
                        logText.Text,
                        logText.TextSize,
                        logText.Font,
                        Vector2.new(textWidth, 100000)
                    ).Y)
                    local contentHeight = math.max(18, textHeight)
                    local availableHeight = math.max(80, math.floor((TabPage.AbsoluteWindowSize.Y - 100) * 0.55))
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
                                math.max(0, consoleFrame.CanvasSize.Y.Offset - consoleFrame.AbsoluteWindowSize.Y)
                            )
                        end
                    end)
                end

                function console:Clear()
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

                return console
            end

            -- BUTTON
            function Section:CreateButton(text, callback)
                RegisterLoadingItem("Button", text)
                local btn = Instance.new("TextButton")
                btn.Parent = SecContent
                btn.BackgroundColor3 = Color3.fromRGB(28, 29, 36)
                btn.Size = UDim2.new(1, 0, 0, 34)
                btn.FontFace = UIFont(Enum.FontWeight.Regular)
                btn.Text = text
                btn.TextColor3 = Color3.fromRGB(210, 210, 215)
                btn.TextSize = 12
                btn.AutoButtonColor = false
                Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

                local btnPadding = Instance.new("UIPadding", btn)
                btnPadding.PaddingLeft = UDim.new(0, 12)
                
                btn.TextXAlignment = Enum.TextXAlignment.Left

                local icon = Instance.new("ImageLabel")
                icon.Parent = btn
                icon.BackgroundTransparency = 1
                icon.Size = UDim2.new(0, 16, 0, 16)
                icon.Position = UDim2.new(1, -25, 0.5, -8)
                icon.Image = "rbxassetid://98397774104189"
                icon.ImageColor3 = Color3.fromRGB(90, 92, 102)
                icon.ScaleType = Enum.ScaleType.Fit

                btn.MouseButton1Click:Connect(function()
                    TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(38, 39, 48)}):Play()
                    task.wait(0.1)
                    TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(28, 29, 36)}):Play()
                    if callback then callback() end
                end)
            end

            -- DROPDOWN (NEW)
            function Section:CreateDropdown(text, options, default, callback)
                RegisterLoadingItem("Dropdown", text)
                options = options or {}
                local selected = default or options[1] or ""
                local expanded = false

                local dropFrame = Instance.new("Frame")
                dropFrame.Parent = SecContent
                dropFrame.BackgroundColor3 = Color3.fromRGB(28, 29, 36)
                dropFrame.Size = UDim2.new(1, 0, 0, 34)
                dropFrame.ClipsDescendants = true
                Instance.new("UICorner", dropFrame).CornerRadius = UDim.new(0, 6)

                local mainBtn = Instance.new("TextButton")
                mainBtn.Parent = dropFrame
                mainBtn.BackgroundTransparency = 1
                mainBtn.Size = UDim2.new(1, 0, 0, 34)
                mainBtn.FontFace = UIFont(Enum.FontWeight.Regular)
                mainBtn.Text = text .. " • " .. selected
                mainBtn.TextColor3 = Color3.fromRGB(210, 210, 215)
                mainBtn.TextSize = 12
                mainBtn.TextXAlignment = Enum.TextXAlignment.Left
                mainBtn.AutoButtonColor = false

                local dropPadding = Instance.new("UIPadding", mainBtn)
                dropPadding.PaddingLeft = UDim.new(0, 12)

                local arrow = Instance.new("TextLabel")
                arrow.Parent = mainBtn
                arrow.BackgroundTransparency = 1
                arrow.Size = UDim2.new(0, 30, 1, 0)
                arrow.Position = UDim2.new(1, -30, 0, 0)
                arrow.FontFace = UIFont(Enum.FontWeight.Bold)
                arrow.Text = "v"
                arrow.TextColor3 = Color3.fromRGB(90, 90, 100)
                arrow.TextSize = 10

                local optContainer = Instance.new("Frame")
                optContainer.Parent = dropFrame
                optContainer.BackgroundTransparency = 1
                optContainer.Position = UDim2.new(0, 0, 0, 34)
                optContainer.Size = UDim2.new(1, 0, 0, 0)

                local optLayout = Instance.new("UIListLayout", optContainer)
                optLayout.SortOrder = Enum.SortOrder.LayoutOrder
                optLayout.Padding = UDim.new(0, 2)

                local function ToggleDropdown()
                    expanded = not expanded
                    local targetHeight = expanded and (34 + optLayout.AbsoluteContentSize.Y + 6) or 34
                    arrow.Text = expanded and "^" or "v"
                    
                    TweenService:Create(dropFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, targetHeight)}):Play()
                    task.wait(0.25)
                    ResizeSection()
                end

                mainBtn.MouseButton1Click:Connect(ToggleDropdown)

                for _, opt in ipairs(options) do
                    local optBtn = Instance.new("TextButton")
                    optBtn.Parent = optContainer
                    optBtn.BackgroundTransparency = 1
                    optBtn.Size = UDim2.new(1, 0, 0, 26)
                    optBtn.FontFace = UIFont(Enum.FontWeight.Regular)
                    optBtn.Text = "  " .. opt
                    optBtn.TextColor3 = (opt == selected) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 160)
                    optBtn.TextSize = 11
                    optBtn.TextXAlignment = Enum.TextXAlignment.Left

                    optBtn.MouseButton1Click:Connect(function()
                        selected = opt
                        mainBtn.Text = text .. " • " .. selected
                        for _, child in pairs(optContainer:GetChildren()) do
                            if child:IsA("TextButton") then
                                child.TextColor3 = Color3.fromRGB(150, 150, 160)
                            end
                        end
                        optBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                        ToggleDropdown()
                        if callback then callback(selected) end
                    end)
                end

                optLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                    if expanded then
                        dropFrame.Size = UDim2.new(1, 0, 0, 34 + optLayout.AbsoluteContentSize.Y + 6)
                        ResizeSection()
                    end
                end)
            end

            -- TOGGLE
            function Section:CreateToggle(text, default, callback)
                RegisterLoadingItem("Toggle", text)
                local state = default or false
                local Toggle = {}
                local togFrame = Instance.new("Frame")
                togFrame.Parent = SecContent
                togFrame.BackgroundTransparency = 1
                togFrame.Size = UDim2.new(1, 0, 0, 28)

                local togLabel = Instance.new("TextLabel")
                togLabel.Parent = togFrame
                togLabel.BackgroundTransparency = 1
                togLabel.Size = UDim2.new(1, -50, 1, 0)
                togLabel.FontFace = UIFont(Enum.FontWeight.Regular)
                togLabel.Text = text
                togLabel.TextColor3 = Color3.fromRGB(190, 190, 195)
                togLabel.TextSize = 12
                togLabel.TextXAlignment = Enum.TextXAlignment.Left

                local togBtn = Instance.new("TextButton")
                togBtn.Parent = togFrame
                togBtn.BackgroundColor3 = state and ACCENT or Color3.fromRGB(45, 46, 54)
                togBtn.Size = UDim2.new(0, 36, 0, 20)
                togBtn.Position = UDim2.new(1, -36, 0.5, -10)
                togBtn.Text = ""
                Instance.new("UICorner", togBtn).CornerRadius = UDim.new(1, 0)

                local togKnob = Instance.new("Frame")
                togKnob.Parent = togBtn
                togKnob.BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 255, 255)
                togKnob.Size = UDim2.new(0, 14, 0, 14)
                togKnob.Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
                Instance.new("UICorner", togKnob).CornerRadius = UDim.new(1, 0)

                -- Set(state, silent): silent = true skips the callback
                function Toggle:Set(newState, silent)
                    newState = newState and true or false
                    if newState == state then
                        return
                    end
                    state = newState
                    local goalColor = state and ACCENT or Color3.fromRGB(45, 46, 54)
                    local knobGoalColor = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 255, 255)
                    local goalPos = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)

                    TweenService:Create(togBtn, TweenInfo.new(0.2), {BackgroundColor3 = goalColor}):Play()
                    TweenService:Create(togKnob, TweenInfo.new(0.2), {Position = goalPos, BackgroundColor3 = knobGoalColor}):Play()

                    if callback and not silent then
                        callback(state)
                    end
                end

                function Toggle:Get()
                    return state
                end

                function Toggle:SetVisible(visible)
                    togFrame.Visible = visible
                end

                togBtn.MouseButton1Click:Connect(function()
                    Toggle:Set(not state)
                end)

                return Toggle
            end

            -- SLIDER
            function Section:CreateSlider(text, min, max, default, callback)
                RegisterLoadingItem("Slider", text)
                local value = default or min
                local sldFrame = Instance.new("Frame")
                sldFrame.Parent = SecContent
                sldFrame.BackgroundTransparency = 1
                sldFrame.Size = UDim2.new(1, 0, 0, 40)

                local sldLabel = Instance.new("TextLabel")
                sldLabel.Parent = sldFrame
                sldLabel.BackgroundTransparency = 1
                sldLabel.Size = UDim2.new(1, -40, 0, 18)
                sldLabel.FontFace = UIFont(Enum.FontWeight.Regular)
                sldLabel.Text = text
                sldLabel.TextColor3 = Color3.fromRGB(190, 190, 195)
                sldLabel.TextSize = 12
                sldLabel.TextXAlignment = Enum.TextXAlignment.Left

                local valBox = Instance.new("TextBox")
                valBox.Parent = sldFrame
                valBox.BackgroundColor3 = Color3.fromRGB(28, 29, 36)
                valBox.Size = UDim2.new(0, 35, 0, 18)
                valBox.Position = UDim2.new(1, -35, 0, 0)
                valBox.FontFace = UIFont(Enum.FontWeight.Regular)
                valBox.Text = tostring(value)
                valBox.TextColor3 = Color3.fromRGB(230, 230, 235)
                valBox.TextSize = 11
                Instance.new("UICorner", valBox).CornerRadius = UDim.new(0, 4)

                local sldBg = Instance.new("TextButton")
                sldBg.Parent = sldFrame
                sldBg.BackgroundColor3 = Color3.fromRGB(40, 41, 48)
                sldBg.Size = UDim2.new(1, 0, 0, 4)
                sldBg.Position = UDim2.new(0, 0, 1, -6)
                sldBg.Text = ""
                Instance.new("UICorner", sldBg).CornerRadius = UDim.new(1, 0)

                local sldFill = Instance.new("Frame")
                sldFill.Parent = sldBg
                sldFill.BackgroundColor3 = ACCENT
                local initialPct = (max == min) and 0 or math.clamp((value - min) / (max - min), 0, 1)
                sldFill.Size = UDim2.new(initialPct, 0, 1, 0)
                Instance.new("UICorner", sldFill).CornerRadius = UDim.new(1, 0)

                local sldKnob = Instance.new("Frame")
                sldKnob.Parent = sldFill
                sldKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                sldKnob.Size = UDim2.new(0, 10, 0, 10)
                sldKnob.Position = UDim2.new(1, -5, 0.5, -5)
                Instance.new("UICorner", sldKnob).CornerRadius = UDim.new(1, 0)

                local dragging = false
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
                    local currentVal = math.floor(min + ((max - min) * pct))
                    
                    if currentVal ~= value then
                        value = currentVal
                        local valuePct = (max == min) and 0 or (currentVal - min) / (max - min)
                        sldFill.Size = UDim2.new(valuePct, 0, 1, 0)
                        valBox.Text = tostring(currentVal)
                        scheduleCallback(currentVal)
                    end
                end

                local inputChangedConnection
                local inputEndedConnection
                local function stopDragging()
                    dragging = false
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
                    if num then
                        num = math.clamp(num, min, max)
                        local pct = (max == min) and 0 or (num - min) / (max - min)
                        value = num
                        sldFill.Size = UDim2.new(pct, 0, 1, 0)
                        valBox.Text = tostring(num)
                        pendingCallbackValue = nil
                        dispatchCallback(num)
                    else
                        valBox.Text = tostring(value)
                    end
                end)
            end

            function Section:CreateKeybind(text, default, callback)
                RegisterLoadingItem("Keybind", text)
                local Keybind = {}
                local key = default
                local binding = false

                local kbFrame = Instance.new("Frame")
                kbFrame.Parent = SecContent
                kbFrame.BackgroundTransparency = 1
                kbFrame.Size = UDim2.new(1, 0, 0, 28)

                local kbLabel = Instance.new("TextLabel")
                kbLabel.Parent = kbFrame
                kbLabel.BackgroundTransparency = 1
                kbLabel.Size = UDim2.new(1, -96, 1, 0)
                kbLabel.FontFace = UIFont(Enum.FontWeight.Regular)
                kbLabel.Text = text
                kbLabel.TextColor3 = Color3.fromRGB(190, 190, 195)
                kbLabel.TextSize = 12
                kbLabel.TextXAlignment = Enum.TextXAlignment.Left

                local kbBtn = Instance.new("TextButton")
                kbBtn.Parent = kbFrame
                kbBtn.BackgroundColor3 = Color3.fromRGB(28, 29, 36)
                kbBtn.Size = UDim2.new(0, 88, 0, 22)
                kbBtn.Position = UDim2.new(1, -88, 0.5, -11)
                kbBtn.FontFace = UIFont(Enum.FontWeight.Medium)
                kbBtn.TextSize = 11
                kbBtn.TextColor3 = Color3.fromRGB(230, 230, 235)
                kbBtn.AutoButtonColor = false
                Instance.new("UICorner", kbBtn).CornerRadius = UDim.new(0, 6)

                local function Render()
                    kbBtn.Text = binding and "Press a key..." or (key and key.Name or "None")
                    kbBtn.TextColor3 = binding and ACCENT or Color3.fromRGB(230, 230, 235)
                end
                Render()

                function Keybind:Set(newKey, silent)
                    key = newKey
                    Render()
                    if callback and not silent then
                        callback(key)
                    end
                end

                function Keybind:Get()
                    return key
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

                return Keybind
            end

            return Section
        end

        return Tab
    end
    
    return Window
end

-- =============================================================================
-- SCRIPT
-- =============================================================================
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Re-execution safety: old loops stop, old objects get removed
local env = (getgenv and getgenv()) or _G
env.NodeRunId = (env.NodeRunId or 0) + 1
local myRun = env.NodeRunId
local function alive()
    return env.NodeRunId == myRun
end

local oldFolder = CoreGui:FindFirstChild("NodeESP")
if oldFolder then oldFolder:Destroy() end
local oldRange = Workspace:FindFirstChild("NodeGrabRange")
if oldRange then oldRange:Destroy() end

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "NodeESP"
ESPFolder.Parent = CoreGui

-- [ SETTINGS ] --
local MAX_PLAYER_DISTANCE = 500

local S = {
    QuickGrab = false,
    PanicMode = false,
    NoClip = false,
    NoClipKey = Enum.KeyCode.Z,
    PanicDistance = 40,
    PlayerESP = false,
    EntityESP = false,
    ShowNames = true,
    Transparency = 50,
    ItemESP = false,
    Mode = nil, -- nil | "Value" | "Light" | "Smart"
    CarryOverride = 0, -- 0 = auto detect
}

local PLAYER_COLOR = Color3.fromRGB(64, 140, 255)
local ENTITY_COLOR = Color3.fromRGB(255, 60, 60)
local DISTANCE_COLOR = Color3.fromRGB(205, 205, 212)

local Rarities = {
    {name = "Common", colour = Color3.fromRGB(156, 162, 170)},
    {name = "Uncommon", colour = Color3.fromRGB(84, 184, 104)},
    {name = "Rare", colour = Color3.fromRGB(152, 98, 216)},
    {name = "Mythic", colour = Color3.fromRGB(208, 62, 58)},
    {name = "Legendary", colour = Color3.fromRGB(228, 184, 62)},
    {name = "Secret", colour = Color3.fromRGB(14, 14, 16)},
    {name = "Boundless", colour = Color3.fromRGB(88, 255, 160)},
}
local rarityLookup = {}
for _, r in ipairs(Rarities) do
    rarityLookup[r.name:lower()] = r.colour
end

local carryLabel -- created in the UI section

-- [ HELPERS ] --
local function GetRoot(char)
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function GetItemPart(item)
    if item:IsA("BasePart") then
        return item
    end
    if item:IsA("Model") and item.PrimaryPart then
        return item.PrimaryPart
    end
    return item:FindFirstChildWhichIsA("BasePart", true)
end

local function Fmt(n)
    return tostring(math.floor(n * 100 + 0.5) / 100)
end

local function StrokeFor(color)
    local lum = 0.299 * color.R + 0.587 * color.G + 0.114 * color.B
    return lum < 0.2 and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
end

local function MakeLabel(parent, order, weight, size, color)
    local label = Instance.new("TextLabel")
    label.Parent = parent
    label.LayoutOrder = order
    label.BackgroundTransparency = 1
    label.Size = UDim2.new(1, 0, 0, size + 4)
    label.FontFace = UIFont(weight)
    label.TextSize = size
    label.TextColor3 = color
    label.TextStrokeTransparency = 1
    local stroke = Instance.new("UIStroke")
    stroke.Name = "Outline"
    stroke.Color = StrokeFor(color)
    stroke.Thickness = 1.5
    stroke.Transparency = 0
    stroke.LineJoinMode = Enum.LineJoinMode.Round
    stroke.Parent = label
    label.Text = ""
    return label
end

local function MakeBillboard(adornee, width, height, yOffset)
    local gui = Instance.new("BillboardGui")
    gui.AlwaysOnTop = true
    gui.Adornee = adornee
    gui.Size = UDim2.fromOffset(width, height)
    gui.StudsOffset = Vector3.new(0, yOffset, 0)
    gui.ResetOnSpawn = false
    local layout = Instance.new("UIListLayout")
    layout.Parent = gui
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    layout.VerticalAlignment = Enum.VerticalAlignment.Center
    gui.Parent = ESPFolder
    return gui
end

-- =============================================================================
-- QUICK GRAB
-- =============================================================================
local pickupRemote
local function GetPickupRemote()
    if pickupRemote and pickupRemote.Parent then
        return pickupRemote
    end
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    pickupRemote = remotes and remotes:FindFirstChild("PickupLoot")
    return pickupRemote
end

local ProximityPromptService = game:GetService("ProximityPromptService")
local lastGrab = {}

-- Fires the pickup remote the moment you START holding the prompt on a loot item
local function InstantPickup(prompt)
    if not S.QuickGrab then return end
    local loot = Workspace:FindFirstChild("MyLoot")
    local remote = GetPickupRemote()
    if not loot or not remote then return end

    -- walk up from the prompt to the item that sits directly inside MyLoot
    local item = prompt
    while item and item.Parent ~= loot do
        item = item.Parent
    end
    if not item then return end

    local spot = item:GetAttribute("SpotId")
    if not spot then return end

    local now = os.clock()
    if lastGrab[spot] and now - lastGrab[spot] < 1 then return end
    lastGrab[spot] = now
    pcall(function()
        remote:FireServer(spot)
    end)
end

local promptConn
promptConn = ProximityPromptService.PromptButtonHoldBegan:Connect(function(prompt)
    if not alive() then
        promptConn:Disconnect()
        return
    end
    InstantPickup(prompt)
end)


-- =============================================================================
-- PLAYER / ENTITY ESP
-- =============================================================================
local charESP = {} -- [model] = {Kind, Root, Highlight, Gui, Dist}

local function IsEntity(model)
    if model:GetAttribute("EntityKind") ~= nil then
        return true
    end
    for _, child in ipairs(model:GetChildren()) do
        if child:GetAttribute("EntityKind") ~= nil then
            return true
        end
    end
    return false
end

local function RemoveCharESP(model)
    local data = charESP[model]
    if not data then return end
    charESP[model] = nil
    if data.Highlight then data.Highlight:Destroy() end
    if data.Gui then data.Gui:Destroy() end
end

local function CreateCharESP(model, kind)
    local root = GetRoot(model) or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
    if not root then return end
    local color = kind == "Entity" and ENTITY_COLOR or PLAYER_COLOR

    local highlight = Instance.new("Highlight")
    highlight.Adornee = model
    highlight.FillColor = color
    highlight.OutlineColor = color
    highlight.FillTransparency = S.Transparency / 100
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = ESPFolder

    local gui = MakeBillboard(root, 160, 40, 3.2)
    gui.Enabled = S.ShowNames
    local nameLabel = MakeLabel(gui, 1, Enum.FontWeight.Bold, 13, color)
    nameLabel.Text = model.Name
    local distLabel = MakeLabel(gui, 2, Enum.FontWeight.Medium, 11, DISTANCE_COLOR)

    charESP[model] = {Kind = kind, Root = root, Highlight = highlight, Gui = gui, Dist = distLabel}
end

local function ScanCharacters()
    local desired = {}
    local seen = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local char = plr.Character or Workspace:FindFirstChild(plr.Name)
            if char and char:IsA("Model") then
                seen[char] = true
                if IsEntity(char) then
                    if S.EntityESP then desired[char] = "Entity" end
                elseif S.PlayerESP then
                    desired[char] = "Player"
                end
            end
        end
    end
    -- Entities that are not tied to a Player object
    if S.EntityESP then
        for _, m in ipairs(Workspace:GetChildren()) do
            if m:IsA("Model") and not seen[m] and m ~= LocalPlayer.Character and m:GetAttribute("EntityKind") ~= nil then
                desired[m] = "Entity"
            end
        end
    end

    for model, data in pairs(charESP) do
        if desired[model] ~= data.Kind or not model.Parent then
            RemoveCharESP(model)
        end
    end
    for model, kind in pairs(desired) do
        if not charESP[model] then
            CreateCharESP(model, kind)
        end
    end
end

task.spawn(function()
    while alive() do
        pcall(ScanCharacters)
        task.wait(0.5)
    end
end)

task.spawn(function()
    while alive() do
        local myRoot = GetRoot(LocalPlayer.Character)
        for model, data in pairs(charESP) do
            if not model.Parent or not data.Root.Parent then
                RemoveCharESP(model)
            else
                local dist = myRoot and (data.Root.Position - myRoot.Position).Magnitude or 0
                -- players further than MAX_PLAYER_DISTANCE are hidden; entities always show
                local inRange = data.Kind ~= "Player" or dist <= MAX_PLAYER_DISTANCE
                data.Highlight.Enabled = inRange
                data.Highlight.FillTransparency = S.Transparency / 100
                data.Gui.Enabled = inRange and S.ShowNames
                if S.ShowNames and myRoot then
                    data.Dist.Text = math.floor(dist + 0.5) .. " studs"
                end
            end
        end
        task.wait(0.1)
    end
end)

-- =============================================================================
-- PANIC MODE
-- =============================================================================
local PANIC_DEPTH = 15      -- studs below where you were standing
local PANIC_HYSTERESIS = 15 -- entity must be this much further than the trigger distance before you come back up
local panicHidden = false
local panicHome -- CFrame we were standing at
local OnPanicChanged -- set in the UI section (shows a notification)

local function GetEntityRoots()
    local roots = {}
    local seen = {}
    local function addRoot(model)
        local r = GetRoot(model) or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart")
        if r then table.insert(roots, r) end
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local char = plr.Character or Workspace:FindFirstChild(plr.Name)
            if char and char:IsA("Model") then
                seen[char] = true
                if IsEntity(char) then addRoot(char) end
            end
        end
    end
    for _, m in ipairs(Workspace:GetChildren()) do
        if m:IsA("Model") and not seen[m] and m ~= LocalPlayer.Character and m:GetAttribute("EntityKind") ~= nil then
            addRoot(m)
        end
    end
    return roots
end

local function ExitPanic(root)
    if not panicHidden then return end
    panicHidden = false
    if root and root.Parent then
        if panicHome then
            root.CFrame = panicHome
        end
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
        root.Anchored = false
    end
    if OnPanicChanged then OnPanicChanged(false) end
end

task.spawn(function()
    while alive() do
        local root = GetRoot(LocalPlayer.Character)
        if not root then
            panicHidden = false -- character is gone (respawn)
        elseif S.PanicMode then
            -- while hidden, measure from where our body really is (above us), not the hiding spot
            local refPos = (panicHidden and panicHome) and panicHome.Position or root.Position
            local nearest = math.huge
            for _, entityRoot in ipairs(GetEntityRoots()) do
                local d = (entityRoot.Position - refPos).Magnitude
                if d < nearest then nearest = d end
            end

            if not panicHidden and nearest <= S.PanicDistance then
                panicHome = root.CFrame
                panicHidden = true
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
                root.CFrame = panicHome - Vector3.new(0, PANIC_DEPTH, 0)
                root.Anchored = true -- hold us there so we don't fall into the void
                if OnPanicChanged then OnPanicChanged(true) end
            elseif panicHidden and nearest > S.PanicDistance + PANIC_HYSTERESIS then
                ExitPanic(root)
            end
        elseif panicHidden then
            ExitPanic(root)
        end
        task.wait(0.1)
    end
    -- loop ended (unload / re-execute): never leave the player stuck under the map
    pcall(ExitPanic, GetRoot(LocalPlayer.Character))
end)

-- =============================================================================
-- NOCLIP
-- =============================================================================
local noclipChanged = {} -- parts we switched off, so we only restore those

local noclipConn
noclipConn = RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if alive() and S.NoClip and char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                noclipChanged[part] = true
                part.CanCollide = false
            end
        end
    elseif next(noclipChanged) then
        for part in pairs(noclipChanged) do
            if part.Parent then
                part.CanCollide = true
            end
        end
        noclipChanged = {}
    end
    if not alive() then
        noclipConn:Disconnect()
    end
end)

-- =============================================================================
-- BACKPACK INFO
-- =============================================================================
local function GetCapacity()
    local v = LocalPlayer:GetAttribute("CarryCapacity")
    if v == nil then
        local obj = LocalPlayer:FindFirstChild("CarryCapacity", true)
        if obj then
            local ok, val = pcall(function() return obj.Value end)
            if ok then v = val end
        end
    end
    if v == nil and LocalPlayer.Character then
        v = LocalPlayer.Character:GetAttribute("CarryCapacity")
    end
    return tonumber(v) or 0
end

local function IsWeightName(name)
    local n = name:lower()
    if n:find("capacity") or n:find("max") then
        return false
    end
    return n:find("weight") ~= nil or n:find("carry") ~= nil or n:find("load") ~= nil
end

-- How much the player is already carrying. Returns weight, source.
local function GetCarriedWeight()
    if S.CarryOverride > 0 then
        return S.CarryOverride, "manual"
    end

    -- 1) a numeric attribute with a weight-like name on the player / character
    local holders = {LocalPlayer}
    if LocalPlayer.Character then table.insert(holders, LocalPlayer.Character) end
    for _, holder in ipairs(holders) do
        for name, val in pairs(holder:GetAttributes()) do
            if type(val) == "number" and IsWeightName(name) then
                return val, name
            end
        end
    end

    -- 2) a Value object under the player with a weight-like name
    for _, d in ipairs(LocalPlayer:GetDescendants()) do
        if d:IsA("ValueBase") and IsWeightName(d.Name) then
            local ok, val = pcall(function() return d.Value end)
            if ok and type(val) == "number" then
                return val, d.Name
            end
        end
    end

    -- 3) tools in the backpack / character that carry a Weight attribute
    local total, found = 0, false
    local containers = {LocalPlayer:FindFirstChildOfClass("Backpack"), LocalPlayer.Character}
    for _, container in pairs(containers) do
        for _, child in ipairs(container:GetChildren()) do
            local w = tonumber(child:GetAttribute("Weight"))
            if w then
                total = total + w
                found = true
            end
        end
    end
    if found then
        return total, "tools"
    end

    return 0, "none"
end

local function PrintBackpackInfo()
    print("=== Node Hub: backpack info ===")
    print("CarryCapacity:", GetCapacity())
    for k, v in pairs(LocalPlayer:GetAttributes()) do
        print("[Player attribute]", k, v)
    end
    for _, d in ipairs(LocalPlayer:GetDescendants()) do
        if d:IsA("ValueBase") then
            print("[Player value]", d:GetFullName(), d.Value)
        end
    end
    if LocalPlayer.Character then
        for k, v in pairs(LocalPlayer.Character:GetAttributes()) do
            print("[Character attribute]", k, v)
        end
    end
    local carried, source = GetCarriedWeight()
    print("Detected carried weight:", carried, "from", source)
end

-- =============================================================================
-- ITEM ESP
-- =============================================================================
local itemESP = {} -- [instance] = {Gui, Name, Value, Weight, Part}

-- 0/1 knapsack: highest total value that fits in `capacity`
local function SolveKnapsack(items, capacity)
    local chosen = {}
    if capacity <= 0 then
        for _, it in ipairs(items) do
            if it.Weight <= 0 then chosen[it.Inst] = true end
        end
        return chosen
    end

    local cand = {}
    for _, it in ipairs(items) do
        if it.Weight <= 0 then
            chosen[it.Inst] = true -- weightless, always worth grabbing
        elseif it.Weight <= capacity + 1e-6 and it.Value > 0 then
            table.insert(cand, it)
        end
    end

    local function fits(x, s)
        return math.abs(x * s - math.round(x * s)) < 1e-6
    end

    -- smallest scale (1, 10, 100) that represents every weight exactly
    local scale = 100
    for _, s in ipairs({1, 10, 100}) do
        local ok = fits(capacity, s)
        if ok then
            for _, it in ipairs(cand) do
                if not fits(it.Weight, s) then ok = false break end
            end
        end
        if ok then scale = s break end
    end

    local C = math.floor(capacity * scale + 1e-6)
    local n = #cand
    if n == 0 or C <= 0 then
        return chosen
    end

    if n * C > 4e6 then
        -- too big for exact DP, fall back to value/weight greedy
        table.sort(cand, function(a, b) return a.Value / a.Weight > b.Value / b.Weight end)
        local left = capacity
        for _, it in ipairs(cand) do
            if it.Weight <= left + 1e-6 then
                chosen[it.Inst] = true
                left = left - it.Weight
            end
        end
        return chosen
    end

    local dp = table.create(C + 1, 0)
    local keep = table.create(n)
    local ws = table.create(n)
    for i = 1, n do
        local w = math.max(1, math.ceil(cand[i].Weight * scale - 1e-6))
        local v = cand[i].Value
        ws[i] = w
        local row = table.create(C + 1, false)
        for c = C, w, -1 do
            local nv = dp[c - w + 1] + v
            if nv > dp[c + 1] then
                dp[c + 1] = nv
                row[c + 1] = true
            end
        end
        keep[i] = row
    end

    local c = C
    for i = n, 1, -1 do
        if keep[i][c + 1] then
            chosen[cand[i].Inst] = true
            c = c - ws[i]
        end
    end
    return chosen
end

local function RemoveItemESP(inst)
    local data = itemESP[inst]
    if not data then return end
    itemESP[inst] = nil
    data.Gui:Destroy()
end

local function ClearItemESP()
    for inst in pairs(itemESP) do
        RemoveItemESP(inst)
    end
end

local smartSig, smartResult

local function ValuePerKg(it)
    return it.Value / math.max(it.Weight, 0.5)
end

local function RefreshItems()
    local showSmartLabel = S.ItemESP and S.Mode == "Smart"
    if carryLabel then
        carryLabel.Visible = showSmartLabel
    end

    local loot = Workspace:FindFirstChild("MyLoot")
    if not S.ItemESP or not loot then
        ClearItemESP()
        return
    end

    local items = {}
    local spots = {}
    for _, inst in ipairs(loot:GetChildren()) do
        local part = GetItemPart(inst)
        if part then
            table.insert(items, {
                Inst = inst,
                Part = part,
                Value = tonumber(inst:GetAttribute("Value")) or 0,
                Weight = tonumber(inst:GetAttribute("Weight")) or 0,
                Rarity = inst:GetAttribute("Rarity"),
            })
            table.insert(spots, tostring(inst:GetAttribute("SpotId")))
        end
    end

    -- Pick which items to show (nil = all)
    local selected
    if S.Mode == "Value" then
        local sorted = table.clone(items)
        table.sort(sorted, function(a, b)
            if a.Value ~= b.Value then return a.Value > b.Value end
            return a.Weight < b.Weight
        end)
        selected = {}
        for i = 1, math.min(10, #sorted) do selected[sorted[i].Inst] = true end
    elseif S.Mode == "Light" then
        local sorted = table.clone(items)
        table.sort(sorted, function(a, b)
            if a.Weight ~= b.Weight then return a.Weight < b.Weight end
            return a.Value > b.Value
        end)
        selected = {}
        for i = 1, math.min(10, #sorted) do selected[sorted[i].Inst] = true end
    elseif S.Mode == "Ratio" then
        local sorted = table.clone(items)
        table.sort(sorted, function(a, b)
            local ra, rb = ValuePerKg(a), ValuePerKg(b)
            if ra ~= rb then return ra > rb end
            return a.Value > b.Value
        end)
        selected = {}
        for i = 1, math.min(10, #sorted) do selected[sorted[i].Inst] = true end
    elseif S.Mode == "Smart" then
        -- room left = backpack size minus what we already carry
        local capacity = GetCapacity()
        local carried = GetCarriedWeight()
        local remaining = math.max(0, math.floor((capacity - carried) * 100 + 0.5) / 100)
        if carryLabel then
            carryLabel.Text = "Left " .. Fmt(remaining) .. " Kg  (" .. Fmt(carried) .. "/" .. Fmt(capacity) .. ")"
        end
        local sig = Fmt(remaining) .. "|" .. table.concat(spots, ",")
        if sig ~= smartSig then
            smartSig = sig
            smartResult = SolveKnapsack(items, remaining)
        end
        selected = smartResult
    else
        smartSig = nil
    end

    local present = {}
    for _, it in ipairs(items) do
        if not selected or selected[it.Inst] then
            present[it.Inst] = true
            local data = itemESP[it.Inst]
            if data and data.Part ~= it.Part then
                RemoveItemESP(it.Inst)
                data = nil
            end
            if not data then
                local gui = MakeBillboard(it.Part, 150, 54, 1.5)
                data = {
                    Gui = gui,
                    Part = it.Part,
                    Name = MakeLabel(gui, 1, Enum.FontWeight.Bold, 13, Color3.new(1, 1, 1)),
                    Value = MakeLabel(gui, 2, Enum.FontWeight.Medium, 11, Color3.fromRGB(225, 225, 230)),
                    Weight = MakeLabel(gui, 3, Enum.FontWeight.Medium, 11, DISTANCE_COLOR),
                }
                itemESP[it.Inst] = data
            end
            local color = rarityLookup[tostring(it.Rarity or ""):lower()] or Color3.new(1, 1, 1)
            data.Name.Text = it.Inst.Name
            data.Name.TextColor3 = color
            data.Name.Outline.Color = StrokeFor(color)
            data.Value.Text = "Value: " .. Fmt(it.Value)
            data.Weight.Text = Fmt(it.Weight) .. " Kg"
            if S.Mode == "Ratio" then
                data.Weight.Text = data.Weight.Text .. "  |  " .. Fmt(ValuePerKg(it)) .. "/Kg"
            end
        end
    end
    for inst in pairs(itemESP) do
        if not present[inst] then
            RemoveItemESP(inst)
        end
    end
end

task.spawn(function()
    while alive() do
        pcall(RefreshItems)
        task.wait(0.5)
    end
end)

-- =============================================================================
-- UI
-- =============================================================================
local Hub = Library:CreateWindow("Node Hub", "discord.gg/ToBeDeterminated")

local function Unload()
    env.NodeRunId = env.NodeRunId + 1 -- stops every loop
    ClearItemESP()
    for model in pairs(charESP) do
        RemoveCharESP(model)
    end
    ESPFolder:Destroy()
    if promptConn then promptConn:Disconnect() end
    Hub:Destroy()
end

OnPanicChanged = function(hidden)
    if hidden then
        Hub:Notify("Panic Mode", "Entity close - hiding under the map.", 3)
    else
        Hub:Notify("Panic Mode", "Entity gone - back up.", 3)
    end
end

local MainTab = Hub:CreateTab("Main", icons["house"], "Loot pickup tools")
local ESPTab = Hub:CreateTab("ESP", icons["shield-check"], "Players, entities and loot highlights")
local SettingsTab = Hub:CreateTab("Settings", icons["settings"], "Keybinds and script controls")

-- MAIN
local GrabSec = MainTab:CreateSection("Quick Grab", "Left")
GrabSec:CreateToggle("Quick Grab Items", false, function(state)
    S.QuickGrab = state
end)
GrabSec:CreateLabel("Makes hold-to-pickup instant")

local PanicSec = MainTab:CreateSection("Panic Mode", "Left")
PanicSec:CreateToggle("Panic Mode", false, function(state)
    S.PanicMode = state
end)
PanicSec:CreateSlider("Panic Distance (studs)", 5, 200, S.PanicDistance, function(val)
    S.PanicDistance = val
end)

local MoveSec = MainTab:CreateSection("Movement", "Right")
local noclipToggle = MoveSec:CreateToggle("NoClip", false, function(state)
    S.NoClip = state
end)
MoveSec:CreateKeybind("NoClip Key", S.NoClipKey, function(key)
    S.NoClipKey = key
end)

local noclipKeyConn
noclipKeyConn = UserInputService.InputBegan:Connect(function(input, processed)
    if not alive() then
        noclipKeyConn:Disconnect()
        return
    end
    if processed or Hub:IsBinding() or UserInputService:GetFocusedTextBox() then
        return
    end
    if S.NoClipKey and input.KeyCode == S.NoClipKey then
        noclipToggle:Set(not noclipToggle:Get())
        Hub:Notify("NoClip", noclipToggle:Get() and "Enabled" or "Disabled", 2)
    end
end)

-- ESP (left)
local PlayerSec = ESPTab:CreateSection("Players & Entities", "Left")
PlayerSec:CreateToggle("Player ESP", false, function(state)
    S.PlayerESP = state
    pcall(ScanCharacters)
end)
PlayerSec:CreateToggle("Entity ESP", false, function(state)
    S.EntityESP = state
    pcall(ScanCharacters)
end)
PlayerSec:CreateToggle("Show Name & Distance", true, function(state)
    S.ShowNames = state
end)
PlayerSec:CreateSlider("ESP Transparency", 0, 100, S.Transparency, function(val)
    S.Transparency = val
end)

-- ESP (right)
local ItemSec = ESPTab:CreateSection("Item ESP", "Right")
local modeToggles = {}

local function SetMode(name, state)
    if state then
        S.Mode = name
        for key, tog in pairs(modeToggles) do
            if key ~= name then
                tog:Set(false, true) -- silent: only one mode at a time
            end
        end
    elseif S.Mode == name then
        S.Mode = nil
    end
    pcall(RefreshItems)
end

ItemSec:CreateToggle("Item ESP", false, function(state)
    S.ItemESP = state
    for _, tog in pairs(modeToggles) do
        tog:SetVisible(state)
        if not state then
            tog:Set(false, true)
        end
    end
    if not state then
        S.Mode = nil
    end
    pcall(RefreshItems)
end)

modeToggles.Value = ItemSec:CreateToggle("Show most 10 value", false, function(state)
    SetMode("Value", state)
end)
modeToggles.Light = ItemSec:CreateToggle("Show most 10 lightest", false, function(state)
    SetMode("Light", state)
end)
modeToggles.Ratio = ItemSec:CreateToggle("Show best 10 value per Kg", false, function(state)
    SetMode("Ratio", state)
end)
modeToggles.Smart = ItemSec:CreateToggle("Smart Value", false, function(state)
    SetMode("Smart", state)
end)
for _, tog in pairs(modeToggles) do
    tog:SetVisible(false)
end
carryLabel = ItemSec:CreateLabel("")
carryLabel.Visible = false

-- SETTINGS
local InterfaceSec = SettingsTab:CreateSection("Interface", "Left")
InterfaceSec:CreateKeybind("Hide / Show UI", Hub:GetToggleKey(), function(key)
    Hub:SetToggleKey(key)
    Hub:Notify("Keybind changed", "Hide / Show UI is now " .. key.Name .. ".", 3)
end)

local SmartSec = SettingsTab:CreateSection("Smart Value", "Right")
SmartSec:CreateSlider("Carried Kg override (0 = auto)", 0, 200, 0, function(val)
    S.CarryOverride = val
    pcall(RefreshItems)
end)
SmartSec:CreateButton("Print backpack info (F9)", function()
    PrintBackpackInfo()
    Hub:Notify("Backpack info", "Printed to the developer console (F9).", 3)
end)

local ScriptSec = SettingsTab:CreateSection("Script", "Left")
ScriptSec:CreateButton("Unload Script", Unload)

Hub:FinishLoading()
Hub:Notify("Node Hub loaded", "Press " .. Hub:GetToggleKey().Name .. " to hide or show the UI.", 4)
