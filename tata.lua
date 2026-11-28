if getgenv().AJ_HUB_LAUNCHED then
if type(getgenv().AJ_HUB_UNLOAD) ==string.char(102,117,110,99,116,105,111,110)then
pcall(getgenv().AJ_HUB_UNLOAD)
end
getgenv().AJ_HUB_UNLOAD = nil
task.wait(0.3)
end
getgenv().AJ_HUB_LAUNCHED = true
local _0x95D5 = _0x95D5
local _0x69F1 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x9DDA = game:GetService(string.char(87,111,114,107,115,112,97,99,101))
local _0xE13D = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0x054E = game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101))
local _0xDF71 = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x2563 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0x6439
pcall(function()
_0x6439 = game:GetService(string.char(86,105,114,116,117,97,108,85,115,101,114))
end)
local _0x8F1F = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0xD885 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local function _0x0F73()
local _0xCA46, _0xD349 = pcall(function()
return gethui and gethui()
end)
if _0xCA46 and _0xD349 then
return _0xD349
end
local _0x5DDA, _0xC00D = pcall(function()
return game:GetService(string.char(67,111,114,101,71,117,105))
end)
if _0x5DDA and _0xC00D then
return _0xC00D
end
local _0x0421 = _0x69F1.LocalPlayer
return _0x0421 and _0x0421:FindFirstChildOfClass(string.char(80,108,97,121,101,114,71,117,105))
end
local function _0x7A44()
local _0xC8BE = _0x9DDA.CurrentCamera
if _0xC8BE and _0xC8BE.ViewportSize and _0xC8BE.ViewportSize.X > 0 and _0xC8BE.ViewportSize.Y > 0 then
return _0xC8BE.ViewportSize
end
return Vector2.new(1280, 720)
end
if not game:IsLoaded() then
game.Loaded:Wait()
end
local _0xD5C8 = _0x69F1.LocalPlayer or _0x69F1.PlayerAdded:Wait()
repeat
task.wait(0.1)
until _0xD5C8.Character
and _0xD5C8.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
and _0xD5C8.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100))
and _0xD5C8.Character.Parent
local _0x35A6 = _0xE13D:WaitForChild(string.char(101,110,100,112,111,105,110,116,115)):WaitForChild(string.char(99,108,105,101,110,116,95,116,111,95,115,101,114,118,101,114))
local _0x6009 = _0x9DDA.CurrentCamera or _0x9DDA:WaitForChild(string.char(67,97,109,101,114,97))
if getgenv().AJ_HUB_SAVE_CONFIG then
pcall(getgenv().AJ_HUB_SAVE_CONFIG)
end
if getgenv().AJ_HUB_AUTOSAVE_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_AUTOSAVE_THREAD)
getgenv().AJ_HUB_AUTOSAVE_THREAD = nil
end
if getgenv().AJ_HUB_AUTOSUMMON_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_AUTOSUMMON_THREAD)
getgenv().AJ_HUB_AUTOSUMMON_THREAD = nil
end
if getgenv().AJ_HUB_HEARTBEAT then
getgenv().AJ_HUB_HEARTBEAT:Disconnect()
getgenv().AJ_HUB_HEARTBEAT = nil
end
if _G.AA_BUFF_STOP then
pcall(_G.AA_BUFF_STOP)
end
if getgenv and getgenv().AA_BUFF_STOP then
pcall(getgenv().AA_BUFF_STOP)
end
if getgenv and getgenv().AJ_HUB_BUFF_STOP then
pcall(getgenv().AJ_HUB_BUFF_STOP)
end
do
local _0x5C82 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if _0x5C82 then _0x5C82:Destroy() end
local _0x480D = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119))
if _0x480D then _0x480D:Destroy() end
local _0x515B = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114))
if _0x515B then _0x515B:Destroy() end
local _0x0706 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114))
if _0x0706 then _0x0706:Destroy() end
end
if getgenv().AJ_HUB_CLEANUP then
pcall(getgenv().AJ_HUB_CLEANUP)
getgenv().AJ_HUB_CLEANUP = nil
end
if getgenv().AJ_HUB_LIBRARY and getgenv().AJ_HUB_LIBRARY.unload_menu then
pcall(function() getgenv().AJ_HUB_LIBRARY:unload_menu() end)
getgenv().AJ_HUB_LIBRARY = nil
end
getgenv().AJ_HUB_LOADED = nil
pcall(function()
local function _0x3A89(_0x6B3F)
if not _0x6B3F then return end
for _0x620A, _0x2995 in ipairs(_0x6B3F:GetChildren()) do
if _0x2995:IsA(string.char(83,99,114,101,101,110,71,117,105)) then
local _0xD9A5 = false
if _0x2995.Name ==string.char(65,74,95,72,85,66,95,83,67,82,69,69,78,95,71,85,73)or _0x2995.Name ==string.char(65,74,95,72,85,66,95,79,84,72,69,82,95,71,85,73)or _0x2995.Name ==string.char(65,74,95,72,85,66,95,68,105,115,99,111,114,100,80,114,111,109,112,116)or _0x2995.Name ==string.char(65,74,95,72,85,66,95,77,111,98,105,108,101,84,111,103,103,108,101)or _0x2995:GetAttribute(string.char(65,74,95,72,85,66)) then
_0xD9A5 = true
elseif _0x2995.Name ==string.char(0)or _0x2995.Name ==""then
for _0x620A, _0x840D in ipairs(_0x2995:GetDescendants()) do
if _0x840D:IsA(string.char(84,101,120,116,76,97,98,101,108)) and _0x840D.Text and (_0x840D.Text ==string.char(65,74,32,72,85,66)or _0x840D.Text:find(string.char(65,74,32,72,85,66))) then
_0xD9A5 = true
break
end
end
end
if _0xD9A5 then
pcall(function() _0x2995:Destroy() end)
end
end
end
end
pcall(function()
if gethui then
_0x3A89(gethui())
end
end)
pcall(function()
_0x3A89(game:GetService(string.char(67,111,114,101,71,117,105)))
end)
_0x3A89(_0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105)))
end)
local _0xBE2B = (function()
local _0x0461 = {}
local _0xDB47 = true
local _0x54AF =string.char(118,49,46,50,49)local _0xED38 = game:GetService(string.char(67,111,114,101,71,117,105))
local _0x69F1 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0xD885 = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0xDF71 = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0xBB87 = game:GetService(string.char(84,101,120,116,83,101,114,118,105,99,101))
local _0x2563 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0x9DDA = game:GetService(string.char(87,111,114,107,115,112,97,99,101))
local _0x8F1F = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101))
local _0x73F7 = {
[string.char(104,111,117,115,101)] =string.char(49,51,50,48,51,48,55,49,54,56,48,54,52,52,57),
[string.char(115,101,116,116,105,110,103,115)] =string.char(49,50,48,52,48,50,48,48,52,50,54,50,57,52,55),
[string.char(115,104,111,112,112,105,110,103,45,99,97,114,116)] =string.char(49,50,49,57,50,51,53,54,51,53,53,56,54,52,57),
[string.char(115,104,105,101,108,100,45,99,104,101,99,107)] =string.char(57,52,53,50,52,48,50,53,50,57,57,57,51,48),
[string.char(98,97,99,107,112,97,99,107)] =string.char(55,54,48,51,53,56,50,48,51,55,53,48,56,51),
[string.char(112,108,97,121)] =string.char(57,49,55,50,48,57,50,48,57,52,57,48,53,54),
[string.char(99,97,108,101,110,100,97,114,45,99,108,111,99,107)] =string.char(49,51,57,52,52,53,57,54,53,48,56,55,57,51,52),
[string.char(108,105,115,116)] =string.char(56,57,50,57,48,49,56,49,56,53,52,54,54,50),
[string.char(99,111,112,121)] =string.char(55,54,53,54,50,53,57,57,55,56,56,49,57,54),
[string.char(99,104,101,99,107,109,97,114,107)] =string.char(56,51,57,55,56,51,49,49,51,52,49,55,52,52),
[string.char(115,116,97,114)] =string.char(57,57,56,52,52,57,55,54,52,49,54,51,51,48),
[string.char(115,116,97,114,45,112,108,117,115)] =string.char(49,51,53,56,55,50,56,51,51,54,50,56,55,55,52),
[string.char(115,116,97,114,45,109,105,110,117,115)] =string.char(57,54,51,57,56,51,53,55,55,54,50,56,49,56),
[string.char(117,115,101,114,115)] =string.char(57,50,52,56,52,57,52,52,48,53,48,51,56,53),
}
local _0x0BA0 = {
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
local _0x6382 = _0x0BA0.Accent
local _0xD3C8 = Color3.fromRGB(255, 200, 60)local _0x6DF9 = Color3.fromRGB(84, 220, 128)local _0x54B0 = Color3.fromRGB(240, 82, 98)local _0x0286 = Font.fromEnum(Enum.Font.Ubuntu).Family
local function _0x17C6(_0x7A6C)
return Font.new(_0x0286, _0x7A6C or Enum.FontWeight.Regular, Enum.FontStyle.Normal)
end
local function _0xC056(_0x0030, properties, duration, _0xFD7E, direction)
local _0x2961 = _0x2563:Create(
_0x0030,
TweenInfo.new(duration or 0.18, _0xFD7E or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out),
properties
)
_0x2961:Play()
return _0x2961
end
local function _0xC24A(parent, _0xFC27, thickness, transparency)
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x63E0.Color = _0xFC27 or _0x0BA0.Stroke
_0x63E0.Thickness = thickness or 1
_0x63E0.Transparency = transparency or 0
_0x63E0.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x63E0.Parent = parent
return _0x63E0
endlocal function _0x8D96(parent, rotation)
local _0xAD48 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0xAD48.Color = ColorSequence.new(_0x0BA0.Accent, _0x0BA0.AccentDark)
_0xAD48.Rotation = rotation or 0
_0xAD48.Parent = parent
return _0xAD48
endlocal _0xED77 =string.char(65,74,72,117,98,80,111,108,97,114,105,115)if _0xED38:FindFirstChild(_0xED77) then
_0xED38[_0xED77]:Destroy()
endlocal function _0x7E1B(_0x7490, _0x36B2, topLeft)
local _0xD08C = _0x36B2.AbsolutePosition
local _0x71ED = _0x36B2.AbsoluteSize - _0x7490.AbsoluteSize
return Vector2.new(
_0xD08C.X + math.clamp(topLeft.X - _0xD08C.X, 0, math.max(0, _0x71ED.X)),
_0xD08C.Y + math.clamp(topLeft.Y - _0xD08C.Y, 0, math.max(0, _0x71ED.Y))
)
endlocal function _0xCC46(dragPoint, mainFrame, _0x36B2, isSmart)
local _0x31B3 = { WasDragged = false }
local _0x7694 = false
dragPoint.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if _0x7694 then
return
end
_0x7694 = true
_0x31B3.WasDragged = false
local _0xC3CC = input.Position
local _0x2A33 = mainFrame.Position
local _0x28E6 = mainFrame.AbsolutePosition
local _0x5D6F = _0x2A33
local _0x7306
local _0x00F8
local _0xF571
local function _0x879C()
if not _0x7694 then
return
end
_0x7694 = false
mainFrame.Position = _0x5D6F
_0x7306:Disconnect()
_0x00F8:Disconnect()
_0xF571:Disconnect()
end
_0x7306 = _0xD885.InputChanged:Connect(function(changedInput)
if changedInput.UserInputType == Enum.UserInputType.MouseMovement
or changedInput.UserInputType == Enum.UserInputType.Touch then
local _0x953E = changedInput.Position - _0xC3CC
if _0x953E.Magnitude > 4 then
_0x31B3.WasDragged = true
end
local _0x90AD = Vector2.new(_0x953E.X, _0x953E.Y)
if isSmart and isSmart() then
_0x90AD = _0x7E1B(mainFrame, _0x36B2, _0x28E6 + _0x90AD) - _0x28E6
end
_0x5D6F = UDim2.new(
_0x2A33.X.Scale,
_0x2A33.X.Offset + _0x90AD.X,
_0x2A33.Y.Scale,
_0x2A33.Y.Offset + _0x90AD.Y
)
end
end)
_0x00F8 = _0xD885.InputEnded:Connect(function(endedInput)
if (input.UserInputType == Enum.UserInputType.MouseButton1 and endedInput.UserInputType == Enum.UserInputType.MouseButton1)
or (input.UserInputType == Enum.UserInputType.Touch and endedInput == input) then
_0x879C()
end
end)
_0xF571 = _0xDF71.RenderStepped:Connect(function(deltaTime)
if isSmart and isSmart() then
local _0x1160 = 1 - math.exp(-20 * deltaTime)
mainFrame.Position = mainFrame.Position:Lerp(_0x5D6F, _0x1160)
else
mainFrame.Position = _0x5D6F
end
end)
end
end)
return _0x31B3
endfunction _0x0461:CreateWindow(hubName)
local _0x53F1 = {}
_0x53F1.NoSaveControls = {}
_0x53F1.SaveOnlyTabs = nillocal _0x8023 = true
local _0xD2BE = {}
local _0x0C6D = false
local _0xB982 = falselocal _0x7A7Blocal _0x3501local function _0xD8BD(itemType, _0xCF17)
local _0x376C = {Type = itemType, Name = tostring(_0xCF17)}
table.insert(_0xD2BE, _0x376C)
if _0x3501 then
_0x3501(_0x376C)
end
end
local _0x14AD = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x14AD.Name = _0xED77
_0x14AD.Parent = _0xED38
_0x14AD.ResetOnSpawn = false
_0x14AD.ZIndexBehavior = Enum.ZIndexBehavior.Siblinglocal _0xED29 = Instance.new(string.char(70,114,97,109,101))
_0xED29.Name =string.char(66,111,117,110,100,115)_0xED29.Parent = _0x14AD
_0xED29.BackgroundTransparency = 1
_0xED29.BorderSizePixel = 0
_0xED29.Active = false
_0xED29.Size = UDim2.new(1, 0, 1, 0)
local _0x4E28 = Instance.new(string.char(70,114,97,109,101))
_0x4E28.Name =string.char(76,111,97,100,105,110,103,79,118,101,114,108,97,121)_0x4E28.Parent = _0x14AD
_0x4E28.Size = UDim2.new(1, 0, 1, 0)
_0x4E28.BackgroundColor3 = Color3.fromRGB(4, 4, 8)
_0x4E28.BackgroundTransparency = 1
_0x4E28.BorderSizePixel = 0
_0x4E28.Active = true_0x4E28.ZIndex = 100
_0x2563:Create(_0x4E28, TweenInfo.new(0.35), {BackgroundTransparency = 0.4}):Play()
local _0x4185 = Instance.new(string.char(67,97,110,118,97,115,71,114,111,117,112))
_0x4185.Name =string.char(76,111,97,100,105,110,103,67,97,114,100)_0x4185.Parent = _0x4E28
_0x4185.AnchorPoint = Vector2.new(0.5, 0.5)
_0x4185.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x4185.Size = UDim2.new(0, 420, 0, 176)
_0x4185.BackgroundColor3 = _0x0BA0.Card
_0x4185.BorderSizePixel = 0
_0x4185.GroupTransparency = 1
_0x4185.ZIndex = 101
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x4185).CornerRadius = UDim.new(0, 16)
_0xC24A(_0x4185, _0x0BA0.Stroke, 1)
local _0x9DF8 = Instance.new(string.char(85,73,83,99,97,108,101))
_0x9DF8.Scale = 0.94
_0x9DF8.Parent = _0x4185
_0x2563:Create(_0x4185, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {GroupTransparency = 0}):Play()
_0x2563:Create(_0x9DF8, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Scale = 1}):Play()local _0x4EF5 = Instance.new(string.char(70,114,97,109,101))
_0x4EF5.Name =string.char(84,111,112,76,105,110,101)_0x4EF5.Parent = _0x4185
_0x4EF5.Size = UDim2.new(1, 0, 0, 3)
_0x4EF5.BackgroundColor3 = Color3.new(1, 1, 1)
_0x4EF5.BorderSizePixel = 0
_0x4EF5.ZIndex = 102
_0x8D96(_0x4EF5, 0)local _0x1C48 = Instance.new(string.char(70,114,97,109,101))
_0x1C48.Name =string.char(83,112,105,110,110,101,114,84,114,97,99,107)_0x1C48.Parent = _0x4185
_0x1C48.Position = UDim2.new(0, 22, 0, 26)
_0x1C48.Size = UDim2.new(0, 36, 0, 36)
_0x1C48.BackgroundTransparency = 1
_0x1C48.ZIndex = 102
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x1C48).CornerRadius = UDim.new(1, 0)
_0xC24A(_0x1C48, _0x0BA0.Accent, 3, 0.82)
local _0x015C = Instance.new(string.char(70,114,97,109,101))
_0x015C.Name =string.char(83,112,105,110,110,101,114)_0x015C.Parent = _0x4185
_0x015C.Position = UDim2.new(0, 22, 0, 26)
_0x015C.Size = UDim2.new(0, 36, 0, 36)
_0x015C.BackgroundTransparency = 1
_0x015C.ZIndex = 103
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x015C).CornerRadius = UDim.new(1, 0)
local _0x7338 = _0xC24A(_0x015C, _0x0BA0.Accent, 3, 0)
local _0x0C29 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x0C29.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(0.4, 0.1),
NumberSequenceKeypoint.new(0.55, 1),
NumberSequenceKeypoint.new(1, 1),
})
_0x0C29.Parent = _0x7338
_0x2563:Create(
_0x0C29,
TweenInfo.new(0.9, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
{Rotation = 360}
):Play()
local _0x8700 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x8700.Name =string.char(76,111,97,100,105,110,103,84,105,116,108,101)_0x8700.Parent = _0x4185
_0x8700.BackgroundTransparency = 1
_0x8700.Position = UDim2.new(0, 72, 0, 24)
_0x8700.Size = UDim2.new(1, -94, 0, 22)
_0x8700.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x8700.Text = hubName orstring.char(80,111,108,97,114,105,115)_0x8700.TextColor3 = Color3.fromRGB(245, 245, 250)
_0x8700.TextSize = 18
_0x8700.TextXAlignment = Enum.TextXAlignment.Left
_0x8700.TextTruncate = Enum.TextTruncate.AtEnd
_0x8700.ZIndex = 102
local _0x1E02 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x1E02.Name =string.char(76,111,97,100,105,110,103,83,117,98)_0x1E02.Parent = _0x4185
_0x1E02.BackgroundTransparency = 1
_0x1E02.Position = UDim2.new(0, 72, 0, 46)
_0x1E02.Size = UDim2.new(1, -94, 0, 16)
_0x1E02.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0x1E02.Text =string.char(80,114,101,112,97,114,105,110,103,32,105,110,116,101,114,102,97,99,101,46,46,46)_0x1E02.TextColor3 = _0x0BA0.SubText
_0x1E02.TextSize = 11
_0x1E02.TextXAlignment = Enum.TextXAlignment.Left
_0x1E02.ZIndex = 102
local _0xC38D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xC38D.Name =string.char(76,111,97,100,105,110,103,83,116,97,116,117,115)_0xC38D.Parent = _0x4185
_0xC38D.BackgroundTransparency = 1
_0xC38D.Position = UDim2.new(0, 22, 0, 90)
_0xC38D.Size = UDim2.new(1, -92, 0, 16)
_0xC38D.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xC38D.Text =string.char(83,116,97,114,116,105,110,103,46,46,46)_0xC38D.TextColor3 = _0x0BA0.Text
_0xC38D.TextSize = 12
_0xC38D.TextXAlignment = Enum.TextXAlignment.Left
_0xC38D.TextTruncate = Enum.TextTruncate.AtEnd
_0xC38D.ZIndex = 102
local _0xF513 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xF513.Name =string.char(76,111,97,100,105,110,103,80,101,114,99,101,110,116)_0xF513.Parent = _0x4185
_0xF513.BackgroundTransparency = 1
_0xF513.AnchorPoint = Vector2.new(1, 0)
_0xF513.Position = UDim2.new(1, -22, 0, 90)
_0xF513.Size = UDim2.new(0, 60, 0, 16)
_0xF513.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0xF513.Text =""_0xF513.TextColor3 = _0x0BA0.Accent
_0xF513.TextSize = 12
_0xF513.TextXAlignment = Enum.TextXAlignment.Right
_0xF513.ZIndex = 102
local _0xAC92 = Instance.new(string.char(70,114,97,109,101))
_0xAC92.Name =string.char(76,111,97,100,105,110,103,84,114,97,99,107)_0xAC92.Parent = _0x4185
_0xAC92.Position = UDim2.new(0, 22, 0, 114)
_0xAC92.Size = UDim2.new(1, -44, 0, 8)
_0xAC92.BackgroundColor3 = _0x0BA0.Element
_0xAC92.BorderSizePixel = 0
_0xAC92.ClipsDescendants = true
_0xAC92.ZIndex = 102
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xAC92).CornerRadius = UDim.new(1, 0)
local _0x8A05 = Instance.new(string.char(70,114,97,109,101))
_0x8A05.Name =string.char(76,111,97,100,105,110,103,70,105,108,108)_0x8A05.Parent = _0xAC92
_0x8A05.Size = UDim2.new(0, 0, 1, 0)
_0x8A05.BackgroundColor3 = Color3.new(1, 1, 1)
_0x8D96(_0x8A05, 0)
_0x8A05.BorderSizePixel = 0
_0x8A05.ZIndex = 103
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8A05).CornerRadius = UDim.new(1, 0)local _0x5046 = Instance.new(string.char(70,114,97,109,101))
_0x5046.Name =string.char(76,111,97,100,105,110,103,82,117,110,110,101,114)_0x5046.Parent = _0xAC92
_0x5046.Size = UDim2.new(0.35, 0, 1, 0)
_0x5046.Position = UDim2.new(-0.35, 0, 0, 0)
_0x5046.BackgroundColor3 = Color3.new(1, 1, 1)
_0x5046.BorderSizePixel = 0
_0x5046.ZIndex = 103
_0x8D96(_0x5046, 0)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x5046).CornerRadius = UDim.new(1, 0)
_0x2563:Create(
_0x5046,
TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1),
{Position = UDim2.new(1, 0, 0, 0)}
):Play()
local _0x9840 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9840.Name =string.char(76,111,97,100,105,110,103,70,111,111,116,101,114)_0x9840.Parent = _0x4185
_0x9840.BackgroundTransparency = 1
_0x9840.Position = UDim2.new(0, 22, 1, -30)
_0x9840.Size = UDim2.new(1, -44, 0, 14)
_0x9840.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0x9840.Text =string.char(80,111,108,97,114,105,115,32,85,73,32).. tostring(_0x54AF)
_0x9840.TextColor3 = _0x0BA0.Muted
_0x9840.TextSize = 10
_0x9840.TextXAlignment = Enum.TextXAlignment.Left
_0x9840.ZIndex = 102
local function _0xC4E2(_0x376C)
return _0x376C.Type ==string.char(84,97,98)and (_0x376C.Name ..string.char(32,84,97,98)) or (_0x376C.Type ..string.char(58,32).. _0x376C.Name)
end_0x3501 = function(_0x376C)
_0xC38D.Text =string.char(66,117,105,108,100,105,110,103,32).. _0xC4E2(_0x376C)
_0x1E02.Text = string.format(string.char(66,117,105,108,100,105,110,103,32,105,110,116,101,114,102,97,99,101,32,32,45,32,32,37,100,32,101,108,101,109,101,110,116,115), #_0xD2BE)
end
local function _0x043B()
local _0xA04D = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
_0x2563:Create(_0x4E28, _0xA04D, {BackgroundTransparency = 1}):Play()
_0x2563:Create(_0x4185, _0xA04D, {GroupTransparency = 1}):Play()
_0x2563:Create(_0x9DF8, _0xA04D, {Scale = 1.04}):Play()
task.wait(0.3)
if _0x4E28.Parent then
_0x4E28:Destroy()
end
end
local _0xEA47 = Instance.new(string.char(70,114,97,109,101))
_0xEA47.Name =string.char(77,97,105,110,70,114,97,109,101)_0xEA47.Parent = _0x14AD
_0xEA47.BackgroundColor3 = Color3.new(1, 1, 1)
_0xEA47.AnchorPoint = Vector2.new(0.5, 0.5)
_0xEA47.Position = UDim2.new(0.5, 0, 0.5, 0)
_0xEA47.Size = UDim2.new(0, 760, 0, 480)
_0xEA47.BorderSizePixel = 0
_0xEA47.Visible = false
_0xEA47.ClipsDescendants = falseInstance.new(string.char(85,73,67,111,114,110,101,114), _0xEA47).CornerRadius = UDim.new(0, 14)
_0xC24A(_0xEA47, _0x0BA0.Stroke, 1)
local _0xC22B = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0xC22B.Color = ColorSequence.new(Color3.fromRGB(17, 17, 24), Color3.fromRGB(11, 11, 16))
_0xC22B.Rotation = 90
_0xC22B.Parent = _0xEA47local _0x237F = 10
local _0x805F = 3
for i = 1, _0x237F do
local _0xA498 = i * _0x805F
local _0x4C03 = Instance.new(string.char(70,114,97,109,101))
_0x4C03.Name =string.char(71,108,111,119,82,105,110,103).. i
_0x4C03.Parent = _0xEA47
_0x4C03.BackgroundTransparency = 1
_0x4C03.BorderSizePixel = 0
_0x4C03.AnchorPoint = Vector2.new(0.5, 0.5)
_0x4C03.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x4C03.Size = UDim2.new(1, _0xA498 * 2, 1, _0xA498 * 2)
_0x4C03.ZIndex = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x4C03).CornerRadius = UDim.new(0, 14 + _0xA498)
local _0xA221 = 0.8 + (i - 1) * 0.02
local _0xF7A3 = _0xC24A(_0x4C03, _0x0BA0.Accent, _0x805F + 1, _0xA221)_0x2563:Create(
_0xF7A3,
TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{Transparency = math.min(1, _0xA221 + 0.05)}
):Play()
end
local _0x518E = Instance.new(string.char(85,73,83,99,97,108,101))
_0x518E.Parent = _0xEA47local function _0xAB78(pixels)
local _0xE3FE = _0x518E.Scale
return _0xE3FE > 0 and (pixels / _0xE3FE) or pixels
endlocal _0x8144 = 1
local _0xFE58 = {}
local function _0xECCE(pixels)
return _0xAB78(pixels) / _0x8144
end
local function _0x73E3()
for _0x620A, _0x0245 in ipairs(_0xFE58) do
_0x0245.Scale.Scale = _0x8144
_0x0245.Page.Size = UDim2.new(1 / _0x8144, 0, 1 / _0x8144, 0)
end
endlocal _0x149B = true
local _0xA00C = 1
local _0x3E40
local function _0xCEF9()
local _0x6E0D = _0x9DDA.CurrentCamera
if not _0x6E0D then
_0x518E.Scale = math.clamp(_0xA00C, 0.1, 3)
return
end
local _0xD255 = _0x6E0D.ViewportSize
local _0x6207 = math.min((_0xD255.X * 0.9) / 760, (_0xD255.Y * 0.9) / 480)
local _0x6A11 = 1
if _0x149B then
_0x6A11 = math.max(1, math.min(_0xD255.X / 1920, _0xD255.Y / 1080))
end
_0x518E.Scale = math.clamp(math.min(_0x6A11 * _0xA00C, _0x6207), 0.1, 3)
end
local function _0x5A27()
if _0x3E40 then
_0x3E40:Disconnect()
_0x3E40 = nil
end
local _0x6E0D = _0x9DDA.CurrentCamera
if _0x6E0D then
_0x3E40 = _0x6E0D:GetPropertyChangedSignal(string.char(86,105,101,119,112,111,114,116,83,105,122,101)):Connect(_0xCEF9)
end
_0xCEF9()
end
local _0x8F5D = _0x9DDA:GetPropertyChangedSignal(string.char(67,117,114,114,101,110,116,67,97,109,101,114,97)):Connect(_0x5A27)
_0x5A27()
_0x14AD.Destroying:Connect(function()
_0x8F5D:Disconnect()
if _0x3E40 then
_0x3E40:Disconnect()
end
end)local _0x3439 = true
local function _0xA6C9()
return _0x3439
end
local function _0xCBA0(animate)
if not _0x3439 or not _0xEA47.Visible then
return
end
local _0x3AA6 = _0xEA47.AbsolutePosition
local _0x90AD = _0x7E1B(_0xEA47, _0xED29, _0x3AA6) - _0x3AA6
if _0x90AD.Magnitude < 0.5 then
return
end
local _0x7726 = _0xEA47.Position
local _0x9E2D = UDim2.new(
_0x7726.X.Scale, _0x7726.X.Offset + _0x90AD.X,
_0x7726.Y.Scale, _0x7726.Y.Offset + _0x90AD.Y
)
if animate then
_0xC056(_0xEA47, {Position = _0x9E2D}, 0.25)
else
_0xEA47.Position = _0x9E2D
end
end
_0x14AD:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,83,105,122,101)):Connect(function()
task.delay(0.1, _0xCBA0, false)
end)
local _0xE340 = 78
local _0x2935 = 34
local _0x32DF = 14
local _0x150E = 0.5
local _0xFCFC = false
local _0x0B24 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x0B24.Name =string.char(86,105,115,105,98,105,108,105,116,121,66,117,116,116,111,110)_0x0B24.Parent = _0x14AD
_0x0B24.AnchorPoint = Vector2.new(1, 0.5)
_0x0B24.Position = UDim2.new(1, -_0x32DF, 0.5, 0)
_0x0B24.Size = UDim2.new(0, _0xE340, 0, _0x2935)
_0x0B24.BackgroundColor3 = _0x0BA0.Card
_0x0B24.BorderSizePixel = 0
_0x0B24.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x0B24.Text =string.char(72,73,68,69)_0x0B24.TextColor3 = _0x0BA0.Text
_0x0B24.TextSize = 12
_0x0B24.AutoButtonColor = false
_0x0B24.ZIndex = 10
_0x0B24.Visible = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x0B24).CornerRadius = UDim.new(0, 10)
local _0x7F3F = _0xC24A(_0x0B24, _0x0BA0.Accent, 1.5, 0.45)local function _0xBF6A()
local _0x522A = _0x14AD.AbsoluteSize.Y
if _0x522A <= 0 then
return
end
local _0x8565 = _0x2935 / 2 + 6
local _0xDA42 = math.clamp(_0x150E * _0x522A, _0x8565, math.max(_0x8565, _0x522A - _0x8565))
_0x150E = _0xDA42 / _0x522A
_0x0B24.Position = UDim2.new(1, -_0x32DF, 0, _0xDA42)
end
_0xBF6A()
local _0x7EF8 = _0x14AD:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,83,105,122,101)):Connect(_0xBF6A)
local _0x01C6 = false
local _0x0A91 = 0
local _0x5CE7 = 0
_0x0B24.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x01C6 = true
_0xFCFC = false
_0x0A91 = input.Position.Y
_0x5CE7 = _0x150E * _0x14AD.AbsoluteSize.Y
end
end)
local _0x7342 = _0xD885.InputChanged:Connect(function(input)
if _0x01C6 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local _0x953E = input.Position.Y - _0x0A91
if math.abs(_0x953E) > 4 then
_0xFCFC = true
end
if _0xFCFC then
local _0x522A = _0x14AD.AbsoluteSize.Y
if _0x522A > 0 then
_0x150E = (_0x5CE7 + _0x953E) / _0x522A
_0xBF6A()
end
end
end
end)
local _0x4C3D = _0xD885.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x01C6 = false
end
end)
_0x14AD.Destroying:Connect(function()
_0x7EF8:Disconnect()
_0x7342:Disconnect()
_0x4C3D:Disconnect()
end)
_0x0B24.MouseEnter:Connect(function()
_0xC056(_0x0B24, {BackgroundColor3 = _0x0BA0.ElementHover}, 0.15)
_0xC056(_0x7F3F, {Transparency = 0}, 0.15)
end)
_0x0B24.MouseLeave:Connect(function()
_0xC056(_0x0B24, {BackgroundColor3 = _0x0BA0.Card}, 0.15)
_0xC056(_0x7F3F, {Transparency = 0.45}, 0.15)
end)local _0x7BAD = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x7BAD.Name =string.char(86,105,115,105,98,105,108,105,116,121,84,111,97,115,116)_0x7BAD.Parent = _0x14AD
_0x7BAD.AnchorPoint = Vector2.new(0.5, 1)
_0x7BAD.Position = UDim2.new(0.5, 0, 1, -48)
_0x7BAD.Size = UDim2.new(0, 300, 0, 32)
_0x7BAD.BackgroundTransparency = 1
_0x7BAD.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x7BAD.Text =""_0x7BAD.TextSize = 22
_0x7BAD.TextTransparency = 1
_0x7BAD.ZIndex = 30
local _0x94ED = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x94ED.Color = Color3.new(0, 0, 0)
_0x94ED.Thickness = 1.5
_0x94ED.Transparency = 1
_0x94ED.Parent = _0x7BAD
local _0x02B0 = 0
local function _0x62D0(visible)
_0x02B0 = _0x02B0 + 1
local _0xB826 = _0x02B0
_0x7BAD.Text = visible andstring.char(85,73,32,83,104,111,119,110,33)orstring.char(85,73,32,72,105,100,100,101,110,33)_0x7BAD.TextColor3 = visible and Color3.fromRGB(84, 220, 128) or Color3.fromRGB(240, 82, 98)
_0x7BAD.Position = UDim2.new(0.5, 0, 1, -34)
_0x7BAD.TextTransparency = 1
_0x94ED.Transparency = 1
_0xC056(_0x7BAD, {TextTransparency = 0, Position = UDim2.new(0.5, 0, 1, -48)}, 0.2)
_0xC056(_0x94ED, {Transparency = 0.35}, 0.2)
task.delay(1.4, function()
if _0x02B0 ~= _0xB826 or not _0x7BAD.Parent then
return
end
_0xC056(_0x7BAD, {TextTransparency = 1}, 0.35)
_0xC056(_0x94ED, {Transparency = 1}, 0.35)
end)
end
local function _0xA490(visible)
_0xEA47.Visible = visible
if visible then
task.delay(0.05, _0xCBA0, false)
end
_0x0B24.Text = visible andstring.char(72,73,68,69)orstring.char(83,72,79,87)_0x62D0(visible)
end
_0x0B24.MouseButton1Click:Connect(function()
if _0xFCFC then
_0xFCFC = false
return
end
_0xA490(not _0xEA47.Visible)
end)
function _0x53F1:FinishLoading()
if _0x0C6D or not _0x4E28.Parent then
return
end
_0x0C6D = true
if _0x7A7B then
_0x7A7B()
end
local _0x5530 = #_0xD2BE
if _0x5530 == 0 then
_0x5530 = 1
_0xD2BE[1] = {Type =string.char(80,114,101,112,97,114,105,110,103), Name =string.char(85,73)}
end_0x5046.Visible = false
_0x1E02.Text =string.char(70,105,110,105,115,104,105,110,103,32,117,112,46,46,46)local _0xEA36 = math.max(1, math.ceil(_0x5530 / 45))for step, _0x376C in ipairs(_0xD2BE) do
if not _0x4E28.Parent then
return
end
if step % _0xEA36 == 0 or step == _0x5530 then
local _0x827E = step / _0x5530
_0xC38D.Text = _0xC4E2(_0x376C)
_0xF513.Text = string.format(string.char(37,100,37,37), math.floor(_0x827E * 100 + 0.5))
_0x2563:Create(_0x8A05, TweenInfo.new(0.08), {Size = UDim2.new(_0x827E, 0, 1, 0)}):Play()
task.wait()
end
end
_0xC38D.Text =string.char(82,101,97,100,121)_0x1E02.Text =string.char(87,101,108,99,111,109,101,32,98,97,99,107)_0xF513.Text =string.char(49,48,48,37)task.wait(0.25)
_0x043B()
_0xEA47.Visible = true
_0x0B24.Visible = true
end
local _0x0839 = Instance.new(string.char(70,114,97,109,101))
_0x0839.Name =string.char(78,111,116,105,102,105,99,97,116,105,111,110,115)_0x0839.Parent = _0x14AD
_0x0839.AnchorPoint = Vector2.new(0.5, 0)
_0x0839.Position = UDim2.new(0.5, 0, 0, 18)
_0x0839.Size = UDim2.new(0, 340, 1, -36)
_0x0839.BackgroundTransparency = 1
_0x0839.ZIndex = 20
local _0x2826 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x2826.Parent = _0x0839
_0x2826.SortOrder = Enum.SortOrder.LayoutOrder
_0x2826.VerticalAlignment = Enum.VerticalAlignment.Top
_0x2826.HorizontalAlignment = Enum.HorizontalAlignment.Center
_0x2826.Padding = UDim.new(0, 8)
local _0x90E1 = {
_0xCC16 = _0x0BA0.Accent,
_0x026E = Color3.fromRGB(84, 200, 128),
warning = Color3.fromRGB(242, 184, 72),
error = Color3.fromRGB(240, 82, 98),
}
local _0xD6D1 = 0function _0x53F1:Notify(_0x3E7E, message, duration, _0xDCD6)
if _0xB982 then
return
end
_0x3E7E = tostring(_0x3E7E orstring.char(78,111,116,105,102,105,99,97,116,105,111,110))
message = tostring(message or"")
duration = duration or 4
local _0xFC27 = _0x90E1[_0xDCD6 orstring.char(105,110,102,111)] or _0x0BA0.Accent
_0xD6D1 = _0xD6D1 + 1
local _0xD68E = 340
local _0x498D = 20
local _0x181B = 16
local _0x0A32 = _0xD68E - _0x498D - _0x181B
local _0x7E75 = 0
if message ~=""then
_0x7E75 = math.max(14, math.ceil(_0xBB87:GetTextSize(
message,
12,
Enum.Font.Ubuntu,
Vector2.new(_0x0A32, 100000)
).Y))
end
local _0xDDAD = 16 + (_0x7E75 > 0 and (3 + _0x7E75) or 0)
local _0x9EA3 = math.max(56, _0xDDAD + 28)
local _0x05AB = math.floor((_0x9EA3 - _0xDDAD) / 2)
local _0x311E = Instance.new(string.char(70,114,97,109,101))
_0x311E.Name =string.char(78,111,116,105,102,105,99,97,116,105,111,110,83,108,111,116)_0x311E.Parent = _0x0839
_0x311E.LayoutOrder = _0xD6D1
_0x311E.BackgroundTransparency = 1
_0x311E.Size = UDim2.new(0, _0xD68E, 0, _0x9EA3)
_0x311E.ZIndex = 20
local _0x6777 = Instance.new(string.char(70,114,97,109,101))
_0x6777.Name =string.char(78,111,116,105,102,105,99,97,116,105,111,110)_0x6777.Parent = _0x311E
_0x6777.BackgroundColor3 = Color3.new(1, 1, 1)
_0x6777.BackgroundTransparency = 1
_0x6777.BorderSizePixel = 0
_0x6777.Position = UDim2.new(0, 0, 0, -26)
_0x6777.Size = UDim2.new(1, 0, 1, 0)
_0x6777.ClipsDescendants = true
_0x6777.ZIndex = 21
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x6777).CornerRadius = UDim.new(0, 14)
local _0xEA43 = _0xC24A(_0x6777, _0x0BA0.Stroke, 1, 1)local _0xC0D7 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0xC0D7.Color = ColorSequence.new(
Color3.fromRGB(21, 21, 29):Lerp(_0xFC27, 0.2),
Color3.fromRGB(21, 21, 29)
)
_0xC0D7.Rotation = 0
_0xC0D7.Parent = _0x6777
local _0x333A = Instance.new(string.char(70,114,97,109,101))
_0x333A.Name =string.char(83,116,114,105,112)_0x333A.Parent = _0x6777
_0x333A.BackgroundColor3 = _0xFC27
_0x333A.BackgroundTransparency = 1
_0x333A.BorderSizePixel = 0
_0x333A.Position = UDim2.new(0, 7, 0, 10)
_0x333A.Size = UDim2.new(0, 3, 1, -20)
_0x333A.ZIndex = 22
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x333A).CornerRadius = UDim.new(1, 0)
local _0x8D1D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x8D1D.Parent = _0x6777
_0x8D1D.BackgroundTransparency = 1
_0x8D1D.Position = UDim2.new(0, _0x498D, 0, _0x05AB)
_0x8D1D.Size = UDim2.new(1, -(_0x498D + _0x181B), 0, 16)
_0x8D1D.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x8D1D.Text = _0x3E7E
_0x8D1D.TextColor3 = _0x0BA0.Text
_0x8D1D.TextSize = 13
_0x8D1D.TextTruncate = Enum.TextTruncate.AtEnd
_0x8D1D.TextXAlignment = Enum.TextXAlignment.Left
_0x8D1D.TextTransparency = 1
_0x8D1D.ZIndex = 22
local _0xEDD2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xEDD2.Parent = _0x6777
_0xEDD2.BackgroundTransparency = 1
_0xEDD2.Position = UDim2.new(0, _0x498D, 0, _0x05AB + 19)
_0xEDD2.Size = UDim2.new(1, -(_0x498D + _0x181B), 0, _0x7E75)
_0xEDD2.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0xEDD2.Text = message
_0xEDD2.TextColor3 = _0x0BA0.SubText
_0xEDD2.TextSize = 12
_0xEDD2.TextWrapped = true
_0xEDD2.TextXAlignment = Enum.TextXAlignment.Left
_0xEDD2.TextYAlignment = Enum.TextYAlignment.Top
_0xEDD2.TextTransparency = 1
_0xEDD2.ZIndex = 22
local _0xB3F5 = Instance.new(string.char(70,114,97,109,101))
_0xB3F5.Name =string.char(84,105,109,101,114)_0xB3F5.Parent = _0x6777
_0xB3F5.BackgroundColor3 = _0xFC27
_0xB3F5.BackgroundTransparency = 1
_0xB3F5.BorderSizePixel = 0
_0xB3F5.AnchorPoint = Vector2.new(0, 1)
_0xB3F5.Position = UDim2.new(0, 16, 1, -8)
_0xB3F5.Size = UDim2.new(1, -32, 0, 3)
_0xB3F5.ZIndex = 22
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB3F5).CornerRadius = UDim.new(1, 0)local _0x31FF = {
{_0x6777,string.char(66,97,99,107,103,114,111,117,110,100,84,114,97,110,115,112,97,114,101,110,99,121), 0},
{_0xEA43,string.char(84,114,97,110,115,112,97,114,101,110,99,121), 0},
{_0x333A,string.char(66,97,99,107,103,114,111,117,110,100,84,114,97,110,115,112,97,114,101,110,99,121), 0},
{_0x8D1D,string.char(84,101,120,116,84,114,97,110,115,112,97,114,101,110,99,121), 0},
{_0xEDD2,string.char(84,101,120,116,84,114,97,110,115,112,97,114,101,110,99,121), 0},
{_0xB3F5,string.char(66,97,99,107,103,114,111,117,110,100,84,114,97,110,115,112,97,114,101,110,99,121), 0.1},
}
for _0x620A, _0x9E2D in ipairs(_0x31FF) do
_0xC056(_0x9E2D[1], {[_0x9E2D[2]] = _0x9E2D[3]}, 0.25)
end
_0xC056(_0x6777, {Position = UDim2.new(0, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back)
_0xC056(_0xB3F5, {Size = UDim2.new(0, 0, 0, 3)}, math.max(0.1, duration), Enum.EasingStyle.Linear)
local _0x03EE = false
local function _0xD247()
if _0x03EE then
return
end
_0x03EE = true
if not _0x311E.Parent then
return
end
for _0x620A, _0x9E2D in ipairs(_0x31FF) do
_0xC056(_0x9E2D[1], {[_0x9E2D[2]] = 1}, 0.2)
end
_0xC056(_0x6777, {Position = UDim2.new(0, 0, 0, -16)}, 0.2)
task.wait(0.2)
if not _0x311E.Parent then
return
end
_0xC056(_0x311E, {Size = UDim2.new(0, _0xD68E, 0, 0)}, 0.15)
task.wait(0.15)
_0x311E:Destroy()
end
_0x6777.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
task.spawn(_0xD247)
end
end)
task.delay(math.max(0, duration), _0xD247)
return _0x6777
end
local _0x95B8 = Enum.KeyCode.RightControl
local _0xB8BD = falselocal _0xBFB2function _0x53F1:Confirm(message, _0xD032, confirmText, cancelText, note, countdown)
if _0xBFB2 then
_0xBFB2:Destroy()
_0xBFB2 = nil
end
message = tostring(message or"")
local _0xD68E = 380
local _0x7DDA = math.ceil(_0xBB87:GetTextSize(
message,
13,
Enum.Font.Ubuntu,
Vector2.new(_0xD68E - 40, 100000)
).Y)
local _0xD254 = 0
if note then
_0xD254 = math.ceil(_0xBB87:GetTextSize(
tostring(note),
12,
Enum.Font.Ubuntu,
Vector2.new(_0xD68E - 40, 100000)
).Y)
end
local _0x9EA3 = 48 + _0x7DDA + (_0xD254 > 0 and (12 + _0xD254) or 0) + 20 + 36 + 20
local _0x73A8 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x73A8.Name =string.char(67,111,110,102,105,114,109,79,118,101,114,108,97,121)_0x73A8.Parent = _0x14AD
_0x73A8.AutoButtonColor = false
_0x73A8.Text =""_0x73A8.BackgroundColor3 = Color3.new(0, 0, 0)
_0x73A8.BackgroundTransparency = 1
_0x73A8.BorderSizePixel = 0
_0x73A8.Size = UDim2.new(1, 0, 1, 0)
_0x73A8.ZIndex = 60
_0xBFB2 = _0x73A8
_0xC056(_0x73A8, {BackgroundTransparency = 0.5}, 0.15)
local _0x6777 = Instance.new(string.char(70,114,97,109,101))
_0x6777.Parent = _0x73A8
_0x6777.Active = true_0x6777.AnchorPoint = Vector2.new(0.5, 0.5)
_0x6777.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x6777.Size = UDim2.new(0, _0xD68E, 0, _0x9EA3)
_0x6777.BackgroundColor3 = _0x0BA0.Card
_0x6777.BorderSizePixel = 0
_0x6777.ZIndex = 61
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x6777).CornerRadius = UDim.new(0, 14)
_0xC24A(_0x6777, _0x0BA0.Accent, 1, 0.5)
local _0x3E7E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x3E7E.Parent = _0x6777
_0x3E7E.BackgroundTransparency = 1
_0x3E7E.Position = UDim2.new(0, 20, 0, 16)
_0x3E7E.Size = UDim2.new(1, -40, 0, 20)
_0x3E7E.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x3E7E.Text =string.char(67,111,110,102,105,114,109)_0x3E7E.TextColor3 = _0x0BA0.Text
_0x3E7E.TextSize = 15
_0x3E7E.TextXAlignment = Enum.TextXAlignment.Left
_0x3E7E.ZIndex = 62
local _0x271D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x271D.Parent = _0x6777
_0x271D.BackgroundTransparency = 1
_0x271D.Position = UDim2.new(0, 20, 0, 48)
_0x271D.Size = UDim2.new(1, -40, 0, _0x7DDA)
_0x271D.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0x271D.Text = message
_0x271D.TextColor3 = _0x0BA0.SubText
_0x271D.TextSize = 13
_0x271D.TextWrapped = true
_0x271D.TextXAlignment = Enum.TextXAlignment.Left
_0x271D.TextYAlignment = Enum.TextYAlignment.Top
_0x271D.ZIndex = 62
if note then
local _0xC918 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xC918.Parent = _0x6777
_0xC918.BackgroundTransparency = 1
_0xC918.Position = UDim2.new(0, 20, 0, 48 + _0x7DDA + 12)
_0xC918.Size = UDim2.new(1, -40, 0, _0xD254)
_0xC918.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xC918.Text = tostring(note)
_0xC918.TextColor3 = Color3.fromRGB(242, 184, 72)
_0xC918.TextSize = 12
_0xC918.TextWrapped = true
_0xC918.TextXAlignment = Enum.TextXAlignment.Left
_0xC918.TextYAlignment = Enum.TextYAlignment.Top
_0xC918.ZIndex = 62
end
local _0x3725 = false
local function _0x048D(_0x3E8C)
if _0x3725 then
return
end
_0x3725 = true
if _0xBFB2 == _0x73A8 then
_0xBFB2 = nil
end
_0x73A8:Destroy()
if _0xD032 then
task.spawn(_0xD032, _0x3E8C)
end
end
local _0x4425 = Instance.new(string.char(70,114,97,109,101))
_0x4425.Parent = _0x6777
_0x4425.BackgroundTransparency = 1
_0x4425.Position = UDim2.new(0, 20, 1, -56)
_0x4425.Size = UDim2.new(1, -40, 0, 36)
_0x4425.ZIndex = 62
local _0x459B = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x459B.Parent = _0x4425
_0x459B.FillDirection = Enum.FillDirection.Horizontal
_0x459B.SortOrder = Enum.SortOrder.LayoutOrder
_0x459B.Padding = UDim.new(0, 10)
local function _0xAF49(_0x76E8, _0xBA7F, primary)
local _0x92B5 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x92B5.Parent = _0x4425
_0x92B5.LayoutOrder = _0xBA7F
_0x92B5.Size = UDim2.new(0.5, -5, 1, 0)
_0x92B5.BorderSizePixel = 0
_0x92B5.AutoButtonColor = false
_0x92B5.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x92B5.Text = _0x76E8
_0x92B5.TextSize = 13
_0x92B5.ZIndex = 63
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x92B5).CornerRadius = UDim.new(0, 8)
if primary then_0x92B5.BackgroundColor3 = _0x0BA0.Accent
_0x92B5.TextColor3 = Color3.new(1, 1, 1)
_0x92B5.MouseEnter:Connect(function()
if _0x92B5:GetAttribute(string.char(76,111,99,107,101,100)) then
return
end
_0xC056(_0x92B5, {BackgroundColor3 = _0x0BA0.Accent:Lerp(Color3.new(1, 1, 1), 0.15)}, 0.15)
end)
_0x92B5.MouseLeave:Connect(function()
if _0x92B5:GetAttribute(string.char(76,111,99,107,101,100)) then
return
end
_0xC056(_0x92B5, {BackgroundColor3 = _0x0BA0.Accent}, 0.15)
end)
else
_0x92B5.BackgroundColor3 = _0x0BA0.Element
_0x92B5.TextColor3 = _0x0BA0.SubText
_0xC24A(_0x92B5, _0x0BA0.Stroke, 1)
_0x92B5.MouseEnter:Connect(function()
_0xC056(_0x92B5, {BackgroundColor3 = _0x0BA0.ElementHover}, 0.15)
end)
_0x92B5.MouseLeave:Connect(function()
_0xC056(_0x92B5, {BackgroundColor3 = _0x0BA0.Element}, 0.15)
end)
end
return _0x92B5
end
_0xAF49(cancelText orstring.char(67,97,110,99,101,108), 1, false).Activated:Connect(function()
_0x048D(false)
end)
local _0x6749 = confirmText orstring.char(67,111,110,116,105,110,117,101)local _0x9780 = _0xAF49(_0x6749, 2, true)
_0x9780.Activated:Connect(function()
if _0x9780:GetAttribute(string.char(76,111,99,107,101,100)) then
return
end
_0x048D(true)
end)
if countdown and countdown > 0 then
_0x9780:SetAttribute(string.char(76,111,99,107,101,100), true)
_0x9780.BackgroundColor3 = _0x0BA0.Accent:Lerp(_0x0BA0.Card, 0.65)
_0x9780.TextColor3 = _0x0BA0.SubText
task.spawn(function()
for _0x8985 = math.floor(countdown), 1, -1 do
if _0x3725 then
return
end
_0x9780.Text = _0x6749 ..string.char(32,40).. _0x8985 ..string.char(41)task.wait(1)
end
if _0x3725 then
return
end
_0x9780:SetAttribute(string.char(76,111,99,107,101,100), false)
_0x9780.Text = _0x6749
_0xC056(_0x9780, {BackgroundColor3 = _0x0BA0.Accent, TextColor3 = Color3.new(1, 1, 1)}, 0.2)
end)
end
_0x73A8.Activated:Connect(function()
_0x048D(false)
end)
endfunction _0x53F1:CreateTabCategory(text, _0xBA7F)
local _0x88CE = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x88CE.Name =string.char(84,97,98,67,97,116,101,103,111,114,121)_0x88CE.Parent = _0x0C4F
_0x88CE.LayoutOrder = _0xBA7F or 0
_0x88CE.BackgroundTransparency = 1
_0x88CE.Size = UDim2.new(1, -24, 0, 28)
_0x88CE.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x88CE.Text = string.upper(tostring(text))
_0x88CE.TextColor3 = _0x0BA0.Muted
_0x88CE.TextSize = 10
_0x88CE.TextXAlignment = Enum.TextXAlignment.Left
_0x88CE.TextYAlignment = Enum.TextYAlignment.Bottom
local _0xF4A7 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0xF4A7.Parent = _0x88CE
_0xF4A7.PaddingLeft = UDim.new(0, 12)
_0xF4A7.PaddingBottom = UDim.new(0, 4)
return _0x88CE
end
function _0x53F1:GetScreenGui()
return _0x14AD
end
function _0x53F1:SetVisible(visible)
_0xA490(visible and true or false)
end
function _0x53F1:IsVisible()
return _0xEA47.Visible
end
function _0x53F1:SetAutoScale(_0x5528)
_0x149B = _0x5528 and true or false
_0xCEF9()
task.delay(0.1, _0xCBA0, true)
end
function _0x53F1:GetAutoScale()
return _0x149B
endfunction _0x53F1:SetScaleMultiplier(percent)
_0xA00C = math.clamp((tonumber(percent) or 100) / 100, 0.25, 2)
_0xCEF9()
task.delay(0.1, _0xCBA0, true)
end
function _0x53F1:GetScaleMultiplier()
return _0xA00C * 100
endfunction _0x53F1:SetContentScale(percent)
_0x8144 = math.clamp((tonumber(percent) or 100) / 100, 0.5, 1.5)
_0x73E3()
end
function _0x53F1:GetContentScale()
return _0x8144 * 100
end
function _0x53F1:SetSmartDragging(_0x5528)
_0x3439 = _0x5528 and true or false
if _0x3439 then
_0xCBA0(true)
end
end
function _0x53F1:GetSmartDragging()
return _0x3439
end
function _0x53F1:SetToggleKey(_0x2278)
_0x95B8 = _0x2278
end
function _0x53F1:GetToggleKey()
return _0x95B8
end
function _0x53F1:IsBinding()
return _0xB8BD
end
function _0x53F1:Destroy()
_0x14AD:Destroy()
end
local _0x6526 = _0xD885.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed or _0xB8BD or _0xD885:GetFocusedTextBox() then
return
end
if _0x95B8 and input.KeyCode == _0x95B8 then
_0xA490(not _0xEA47.Visible)
end
end)
_0x14AD.Destroying:Connect(function()
_0x6526:Disconnect()
end)local _0xC90D = Instance.new(string.char(70,114,97,109,101))
_0xC90D.Name =string.char(83,105,100,101,98,97,114)_0xC90D.Parent = _0xEA47
_0xC90D.BackgroundColor3 = Color3.new(1, 1, 1)
_0xC90D.Size = UDim2.new(0, 200, 1, 0)
_0xC90D.BorderSizePixel = 0
local _0x2098 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x2098.Color = ColorSequence.new(Color3.fromRGB(22, 22, 31), Color3.fromRGB(15, 15, 21))
_0x2098.Rotation = 90
_0x2098.Parent = _0xC90D
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xC90D).CornerRadius = UDim.new(0, 14)local _0x9F85 = Instance.new(string.char(70,114,97,109,101))
_0x9F85.Name =string.char(83,105,100,101,98,97,114,70,105,108,108)_0x9F85.Parent = _0xC90D
_0x9F85.BackgroundColor3 = Color3.new(1, 1, 1)
_0x9F85.BorderSizePixel = 0
_0x9F85.AnchorPoint = Vector2.new(1, 0)
_0x9F85.Position = UDim2.new(1, 0, 0, 0)
_0x9F85.Size = UDim2.new(0, 24, 1, 0)
_0x2098:Clone().Parent = _0x9F85local _0x2368 = Instance.new(string.char(70,114,97,109,101))
_0x2368.Name =string.char(83,105,100,101,98,97,114,67,111,110,116,101,110,116)_0x2368.Parent = _0xC90D
_0x2368.BackgroundTransparency = 1
_0x2368.BorderSizePixel = 0
_0x2368.Size = UDim2.new(1, 0, 1, 0)
local _0xCF8E = Instance.new(string.char(85,73,83,99,97,108,101))
_0xCF8E.Parent = _0x2368
table.insert(_0xFE58, {Page = _0x2368, Scale = _0xCF8E})
_0x73E3()
local _0x4945 = Instance.new(string.char(70,114,97,109,101))
_0x4945.Name =string.char(83,105,100,101,98,97,114,83,101,112,97,114,97,116,111,114)_0x4945.Parent = _0xC90D
_0x4945.BackgroundColor3 = _0x0BA0.Stroke
_0x4945.BorderSizePixel = 0
_0x4945.AnchorPoint = Vector2.new(1, 0)
_0x4945.Position = UDim2.new(1, 0, 0, 0)
_0x4945.Size = UDim2.new(0, 1, 1, 0)
local _0x82B5 = Instance.new(string.char(70,114,97,109,101))
_0x82B5.Name =string.char(84,105,116,108,101,82,111,119)_0x82B5.Parent = _0x2368
_0x82B5.BackgroundTransparency = 1
_0x82B5.Position = UDim2.new(0, 20, 0, 20)
_0x82B5.Size = UDim2.new(1, -40, 0, 20)
local _0x7292 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x7292.Parent = _0x82B5
_0x7292.FillDirection = Enum.FillDirection.Horizontal
_0x7292.SortOrder = Enum.SortOrder.LayoutOrder
_0x7292.VerticalAlignment = Enum.VerticalAlignment.Center
_0x7292.Padding = UDim.new(0, 8)
local _0xFFC5 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xFFC5.Name =string.char(83,105,100,101,98,97,114,84,105,116,108,101)_0xFFC5.Parent = _0x82B5
_0xFFC5.LayoutOrder = 1
_0xFFC5.BackgroundTransparency = 1
_0xFFC5.AutomaticSize = Enum.AutomaticSize.X
_0xFFC5.Size = UDim2.new(0, 0, 1, 0)
_0xFFC5.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0xFFC5.Text = hubName orstring.char(72,117,98,32,78,97,109,101)_0xFFC5.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xFFC5.TextSize = 18
_0xFFC5.TextXAlignment = Enum.TextXAlignment.Leftlocal _0x5FAB = Instance.new(string.char(70,114,97,109,101))
_0x5FAB.Name =string.char(86,101,114,115,105,111,110,80,105,108,108)_0x5FAB.Parent = _0x82B5
_0x5FAB.LayoutOrder = 2
_0x5FAB.AutomaticSize = Enum.AutomaticSize.X
_0x5FAB.Size = UDim2.new(0, 0, 0, 16)
_0x5FAB.BackgroundColor3 = _0x0BA0.Accent
_0x5FAB.BackgroundTransparency = 0.85
_0x5FAB.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x5FAB).CornerRadius = UDim.new(1, 0)
_0xC24A(_0x5FAB, _0x0BA0.Accent, 1, 0.6)
local _0x2A9F = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x2A9F.Name =string.char(86,101,114,115,105,111,110,76,97,98,101,108)_0x2A9F.Parent = _0x5FAB
_0x2A9F.BackgroundTransparency = 1
_0x2A9F.AutomaticSize = Enum.AutomaticSize.X
_0x2A9F.Size = UDim2.new(0, 0, 1, 0)
_0x2A9F.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x2A9F.Text = _0x54AF
_0x2A9F.TextColor3 = _0x0BA0.Accent
_0x2A9F.TextSize = 10
local _0xE00F = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0xE00F.PaddingLeft = UDim.new(0, 7)
_0xE00F.PaddingRight = UDim.new(0, 7)
_0xE00F.Parent = _0x2A9F
local _0x9EAD = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9EAD.Name =string.char(77,101,110,117,67,97,112,116,105,111,110)_0x9EAD.Parent = _0x2368
_0x9EAD.BackgroundTransparency = 1
_0x9EAD.Position = UDim2.new(0, 24, 0, 58)
_0x9EAD.Size = UDim2.new(1, -48, 0, 14)
_0x9EAD.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x9EAD.Text =string.char(77,69,78,85)_0x9EAD.TextColor3 = _0x0BA0.Muted
_0x9EAD.TextSize = 10
_0x9EAD.TextXAlignment = Enum.TextXAlignment.Left
local _0x0C4F = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x0C4F.Parent = _0x2368
_0x0C4F.BackgroundTransparency = 1
_0x0C4F.Position = UDim2.new(0, 0, 0, 78)
_0x0C4F.Size = UDim2.new(1, 0, 1, -144)
_0x0C4F.ScrollBarThickness = 0
_0x0C4F.CanvasSize = UDim2.new(0, 0, 0, 0)
local _0xD5B0 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0xD5B0.Parent = _0x0C4F
_0xD5B0.SortOrder = Enum.SortOrder.LayoutOrder
_0xD5B0.Padding = UDim.new(0, 4)
_0xD5B0.HorizontalAlignment = Enum.HorizontalAlignment.Center
local function _0x5CB6()
local _0x1EE2 = _0xECCE(_0xD5B0.AbsoluteContentSize.Y)
_0x0C4F.CanvasSize = UDim2.new(0, 0, 0, _0x1EE2)
local _0x6300 = math.max(0, _0x1EE2 - _0xECCE(_0x0C4F.AbsoluteWindowSize.Y))
if _0x0C4F.CanvasPosition.Y > _0x6300 then
_0x0C4F.CanvasPosition = Vector2.new(0, _0x6300)
end
end
_0xD5B0:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)):Connect(_0x5CB6)
_0x0C4F:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,87,105,110,100,111,119,83,105,122,101)):Connect(_0x5CB6)local _0x8C00 = Instance.new(string.char(70,114,97,109,101))
_0x8C00.Name =string.char(80,114,111,102,105,108,101,68,105,118,105,100,101,114)_0x8C00.Parent = _0x2368
_0x8C00.BackgroundColor3 = _0x0BA0.Stroke
_0x8C00.BorderSizePixel = 0
_0x8C00.Position = UDim2.new(0, 20, 1, -64)
_0x8C00.Size = UDim2.new(1, -40, 0, 1)
local _0xC86B = Instance.new(string.char(70,114,97,109,101))
_0xC86B.Name =string.char(80,114,111,102,105,108,101,67,97,114,100)_0xC86B.Parent = _0x2368
_0xC86B.AnchorPoint = Vector2.new(0, 1)
_0xC86B.Position = UDim2.new(0, 20, 1, -12)
_0xC86B.Size = UDim2.new(1, -40, 0, 40)
_0xC86B.BackgroundTransparency = 1
local _0x6C5B = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x6C5B.Name =string.char(80,108,97,121,101,114,65,118,97,116,97,114)_0x6C5B.Parent = _0xC86B
_0x6C5B.BackgroundColor3 = _0x0BA0.Element
_0x6C5B.AnchorPoint = Vector2.new(0, 0.5)
_0x6C5B.Position = UDim2.new(0, 0, 0.5, 0)
_0x6C5B.Size = UDim2.new(0, 36, 0, 36)
_0x6C5B.ScaleType = Enum.ScaleType.Crop
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x6C5B).CornerRadius = UDim.new(1, 0)
_0xC24A(_0x6C5B, _0x0BA0.Accent, 1.5, 0.35)
local _0x3928 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x3928.Name =string.char(80,114,111,102,105,108,101,78,97,109,101)_0x3928.Parent = _0xC86B
_0x3928.BackgroundTransparency = 1
_0x3928.Position = UDim2.new(0, 46, 0, 2)
_0x3928.Size = UDim2.new(1, -46, 0, 17)
_0x3928.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x3928.Text = _0x69F1.LocalPlayer.DisplayName ~=""and _0x69F1.LocalPlayer.DisplayName or _0x69F1.LocalPlayer.Name
_0x3928.TextColor3 = _0x0BA0.Text
_0x3928.TextSize = 13
_0x3928.TextTruncate = Enum.TextTruncate.AtEnd
_0x3928.TextXAlignment = Enum.TextXAlignment.Left
local _0xA5D4 = Instance.new(string.char(70,114,97,109,101))
_0xA5D4.Name =string.char(77,101,109,98,101,114,115,104,105,112,80,105,108,108)_0xA5D4.Parent = _0xC86B
_0xA5D4.AutomaticSize = Enum.AutomaticSize.X
_0xA5D4.Position = UDim2.new(0, 46, 0, 22)
_0xA5D4.Size = UDim2.new(0, 0, 0, 15)
_0xA5D4.BackgroundColor3 = _0xDB47 and Color3.fromRGB(44, 36, 16) or _0x0BA0.Element
_0xA5D4.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xA5D4).CornerRadius = UDim.new(1, 0)
_0xC24A(_0xA5D4, _0xDB47 and Color3.fromRGB(190, 125, 25) or _0x0BA0.Stroke, 1, _0xDB47 and 0.45 or 0)
local _0x013C = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x013C.Name =string.char(77,101,109,98,101,114,115,104,105,112,76,97,98,101,108)_0x013C.Parent = _0xA5D4
_0x013C.BackgroundTransparency = 1
_0x013C.AutomaticSize = Enum.AutomaticSize.X
_0x013C.Size = UDim2.new(0, 0, 1, 0)
_0x013C.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x013C.Text = _0xDB47 andstring.char(80,82,69,77,73,85,77)orstring.char(70,82,69,69)_0x013C.TextColor3 = _0x0BA0.SubText
_0x013C.TextSize = 9
local _0xF4D2 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0xF4D2.PaddingLeft = UDim.new(0, 7)
_0xF4D2.PaddingRight = UDim.new(0, 7)
_0xF4D2.Parent = _0x013C
if _0xDB47 then
_0x013C.TextColor3 = Color3.fromRGB(255, 255, 255)
local _0x6960 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x6960.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(190, 125, 25)),
ColorSequenceKeypoint.new(0.35, Color3.fromRGB(255, 205, 75)),
ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 245, 180)),
ColorSequenceKeypoint.new(0.65, Color3.fromRGB(255, 205, 75)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 125, 25)),
})
_0x6960.Offset = Vector2.new(-1, 0)
_0x6960.Parent = _0x013C
_0x2563:Create(
_0x6960,
TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{Offset = Vector2.new(1, 0)}
):Play()
end
task.spawn(function()
local _0xCA46, _0xE4AF = pcall(function()
return _0x69F1:GetUserThumbnailAsync(
_0x69F1.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size100x100
)
end)
if _0xCA46 and _0x6C5B.Parent then
_0x6C5B.Image = _0xE4AF
end
end)local _0xF75D = Instance.new(string.char(70,114,97,109,101))
_0xF75D.Name =string.char(84,111,112,72,101,97,100,101,114)_0xF75D.Parent = _0xEA47
_0xF75D.BackgroundTransparency = 1
_0xF75D.Position = UDim2.new(0, 200, 0, 0)
_0xF75D.Size = UDim2.new(1, -200, 0, 60)
_0xF75D.BorderSizePixel = 0
_0xCC46(_0xF75D, _0xEA47, _0xED29, _0xA6C9)
_0xCC46(_0xC90D, _0xEA47, _0xED29, _0xA6C9)
local _0xA735 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA735.Parent = _0xF75D
_0xA735.BackgroundTransparency = 1
_0xA735.Position = UDim2.new(0, 36, 0, 9)
_0xA735.Size = UDim2.new(1, -56, 0, 26)
_0xA735.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0xA735.Text =string.char(77,97,105,110)_0xA735.TextColor3 = _0x0BA0.Text
_0xA735.TextSize = 22
_0xA735.TextXAlignment = Enum.TextXAlignment.Left
local _0x8937 = Instance.new(string.char(70,114,97,109,101))
_0x8937.Name =string.char(72,101,97,100,101,114,65,99,99,101,110,116)_0x8937.Parent = _0xF75D
_0x8937.BackgroundColor3 = Color3.new(1, 1, 1)
_0x8937.BorderSizePixel = 0
_0x8937.Position = UDim2.new(0, 20, 0, 11)
_0x8937.Size = UDim2.new(0, 4, 0, 36)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8937).CornerRadius = UDim.new(1, 0)
_0x8D96(_0x8937, 90)
local _0xC0B3 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xC0B3.Name =string.char(72,101,97,100,101,114,83,117,98)_0xC0B3.Parent = _0xF75D
_0xC0B3.BackgroundTransparency = 1
_0xC0B3.Position = UDim2.new(0, 36, 0, 35)
_0xC0B3.Size = UDim2.new(1, -56, 0, 14)
_0xC0B3.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0xC0B3.Text =""_0xC0B3.TextColor3 = _0x0BA0.Muted
_0xC0B3.TextSize = 12
_0xC0B3.TextXAlignment = Enum.TextXAlignment.Left
_0xC0B3.TextTruncate = Enum.TextTruncate.AtEnd
local _0xE147 = Instance.new(string.char(70,114,97,109,101))
_0xE147.Name =string.char(72,101,97,100,101,114,68,105,118,105,100,101,114)_0xE147.Parent = _0xF75D
_0xE147.BackgroundColor3 = _0x0BA0.Stroke
_0xE147.BorderSizePixel = 0
_0xE147.Position = UDim2.new(0, 20, 1, -1)
_0xE147.Size = UDim2.new(1, -40, 0, 1)local _0xCF3F = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xCF3F.Name =string.char(67,108,111,115,101,66,117,116,116,111,110)_0xCF3F.Parent = _0xF75D
_0xCF3F.BackgroundColor3 = _0x0BA0.Element
_0xCF3F.BorderSizePixel = 0
_0xCF3F.AnchorPoint = Vector2.new(1, 0)
_0xCF3F.Position = UDim2.new(1, -20, 0, 16)
_0xCF3F.Size = UDim2.new(0, 28, 0, 28)
_0xCF3F.Text =""_0xCF3F.AutoButtonColor = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xCF3F).CornerRadius = UDim.new(1, 0)
local _0x6DF2 = _0xC24A(_0xCF3F, _0x0BA0.Stroke, 1)
local _0x5D94 = {}
for _0x620A, rotation in ipairs({45, -45}) do
local _0xB3F5 = Instance.new(string.char(70,114,97,109,101))
_0xB3F5.Parent = _0xCF3F
_0xB3F5.AnchorPoint = Vector2.new(0.5, 0.5)
_0xB3F5.Position = UDim2.new(0.5, 0, 0.5, 0)
_0xB3F5.Size = UDim2.new(0, 12, 0, 2)
_0xB3F5.Rotation = rotation
_0xB3F5.BackgroundColor3 = _0x0BA0.Muted
_0xB3F5.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB3F5).CornerRadius = UDim.new(1, 0)
table.insert(_0x5D94, _0xB3F5)
end
local function _0xBD5D(background, _0x63E0, bars)
_0xC056(_0xCF3F, {BackgroundColor3 = background}, 0.15)
_0xC056(_0x6DF2, {Color = _0x63E0}, 0.15)
for _0x620A, _0xB3F5 in ipairs(_0x5D94) do
_0xC056(_0xB3F5, {BackgroundColor3 = bars}, 0.15)
end
end
_0xCF3F.MouseEnter:Connect(function()
_0xBD5D(Color3.fromRGB(198, 64, 76), Color3.fromRGB(226, 96, 108), Color3.new(1, 1, 1))
end)
_0xCF3F.MouseLeave:Connect(function()
_0xBD5D(_0x0BA0.Element, _0x0BA0.Stroke, _0x0BA0.Muted)
end)
_0xCF3F.MouseButton1Down:Connect(function()
_0xC056(_0xCF3F, {Size = UDim2.new(0, 24, 0, 24)}, 0.08)
end)
_0xCF3F.MouseButton1Up:Connect(function()
_0xC056(_0xCF3F, {Size = UDim2.new(0, 28, 0, 28)}, 0.12)
end)
_0xCF3F.MouseButton1Click:Connect(function()
_0xA490(false)
end)local _0xA883 = Instance.new(string.char(70,114,97,109,101))
_0xA883.Name =string.char(67,111,110,116,101,110,116,65,114,101,97)_0xA883.Parent = _0xEA47
_0xA883.BackgroundTransparency = 1
_0xA883.Position = UDim2.new(0, 200, 0, 60)
_0xA883.Size = UDim2.new(1, -200, 1, -60)local _0xC1B8
local _0x861D = {}local _0x0F3D =string.char(80,111,108,97,114,105,115)local _0x8531 = {}local _0xCD4B = {}
local _0x6648 = {}local _0xA19A, _0x82D3 = {}, {}
local _0xE7A8 = type(writefile) ==string.char(102,117,110,99,116,105,111,110)and type(readfile) ==string.char(102,117,110,99,116,105,111,110)and type(isfile) ==string.char(102,117,110,99,116,105,111,110)and type(isfolder) ==string.char(102,117,110,99,116,105,111,110)and type(makefolder) ==string.char(102,117,110,99,116,105,111,110)local function _0xA6A5()
return _0x0F3D ..string.char(47).. tostring(game.PlaceId)
end
local function _0x4034()
local _0xAC13 = _0x69F1.LocalPlayer
local _0xB19E = string.gsub(_0xAC13.Name,string.char(91,94,37,119,95,37,45,93),string.char(95))
return _0xA6A5() ..string.char(47).. _0xB19E ..string.char(95).. tostring(_0xAC13.UserId) ..string.char(95,97,106,104,117,98,95,115,101,116,116,105,110,103,115,46,106,115,111,110)end
local _0x2568 = _0xE7A8 andstring.char(110,111,32,115,97,118,101,100,32,115,101,116,116,105,110,103,115,32,121,101,116)orstring.char(116,104,105,115,32,101,120,101,99,117,116,111,114,32,104,97,115,32,110,111,32,102,105,108,101,32,102,117,110,99,116,105,111,110,115,44,32,115,101,116,116,105,110,103,115,32,99,97,110,110,111,116,32,98,101,32,115,97,118,101,100)if _0xE7A8 then
local _0x275C, _0x3DEA = pcall(function()
local _0xA28E = _0x4034()
if isfile(_0xA28E) then
local _0xB4D8 = _0x8F1F:JSONDecode(readfile(_0xA28E))
if type(_0xB4D8) ==string.char(116,97,98,108,101)then
_0xA19A = type(_0xB4D8.Values) ==string.char(116,97,98,108,101)and _0xB4D8.Values or {}
_0x82D3 = type(_0xB4D8.Favorites) ==string.char(116,97,98,108,101)and _0xB4D8.Favorites or {}
_0x2568 =string.char(108,111,97,100,101,100,32).. _0xA28E
end
else
_0x2568 =string.char(110,111,32,115,97,118,101,100,32,115,101,116,116,105,110,103,115,32,121,101,116,32,40).. _0xA28E ..string.char(41)end
end)
if not _0x275C then
_0x2568 =string.char(99,111,117,108,100,32,110,111,116,32,114,101,97,100,32,116,104,101,32,115,101,116,116,105,110,103,115,32,102,105,108,101,58,32).. tostring(_0x3DEA)
end
end
print(string.char(91,80,111,108,97,114,105,115,93,32,83,101,116,116,105,110,103,115,58,32).. _0x2568)
local function _0xB7AE(_0xA28E)
local _0x1EA2 =""for part in string.gmatch(_0xA28E,string.char(91,94,47,93,43)) do
_0x1EA2 = _0x1EA2 ==""and part or (_0x1EA2 ..string.char(47).. part)
if not isfolder(_0x1EA2) then
makefolder(_0x1EA2)
end
end
endlocal _0x8A57 = false
local function _0x9408()
local _0x0B4F = {}
for _0x620A, _0x0245 in ipairs(_0x8531) do
local _0xCA46, _0xA714 = pcall(function()
local _0x3AA6 = _0x0245.Object:Get()
if _0x0245.Kind ==string.char(75,101,121,98,105,110,100)then
return _0x3AA6 and _0x3AA6.Name orstring.char(78,111,110,101)end
return _0x3AA6
end)
if _0xCA46 and _0xA714 ~= nil then
_0x0B4F[_0x0245.Key] = _0xA714
end
end
local _0xB9FD = {}
for _0x620A, _0xF615 in ipairs(_0x861D) do
table.insert(_0xB9FD, _0xF615.Key)
end
return {Version = 1, ScriptVersion = _0x54AF, Values = _0x0B4F, Favorites = _0xB9FD}
end
local function _0x4DDD()
if not _0xE7A8 or _0xB982 or not _0x8A57 then
return
end
local _0xCA46, _0xF133 = pcall(function()
_0xB7AE(_0x0F3D)
_0xB7AE(_0xA6A5())
writefile(_0x4034(), _0x8F1F:JSONEncode(_0x9408()))
end)
if not _0xCA46 then
warn(string.char(91,80,111,108,97,114,105,115,93,32,67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,115,101,116,116,105,110,103,115,58,32).. tostring(_0xF133))
end
end
local _0xD2A0 = false
local function _0x8C96()
if not _0xE7A8 or _0xB982 or not _0x8A57 or _0xD2A0 then
return
end
_0xD2A0 = true
task.delay(0.75, function()
_0xD2A0 = false
_0x4DDD()
end)
end
local function _0x9937(keyBase, _0xDCD6, _0x0030, _0xFFC2)
_0xCD4B[keyBase] = (_0xCD4B[keyBase] or 0) + 1
local _0x2278 = _0xCD4B[keyBase] > 1 and (keyBase ..string.char(32,35).. _0xCD4B[keyBase]) or keyBase
table.insert(_0x8531, {Key = _0x2278, Kind = _0xDCD6, Object = _0x0030, Default = _0xFFC2})
endlocal function _0x8876(_0x9E2D, _0xE530)
local _0xDCD6, _0x1FCD, _0xD9FE = _0xE530.Kind, _0xE530.Args, _0xE530.Object
if _0xDCD6 ==string.char(76,97,98,101,108)then
local _0x76E8 = _0x9E2D:CreateLabel(_0xD9FE.Text)
_0x76E8.Visible = _0xD9FE.Visible
local _0x13BD = _0xD9FE:GetPropertyChangedSignal(string.char(84,101,120,116)):Connect(function()
_0x76E8.Text = _0xD9FE.Text
end)
local _0x54AB = _0xD9FE:GetPropertyChangedSignal(string.char(86,105,115,105,98,108,101)):Connect(function()
_0x76E8.Visible = _0xD9FE.Visible
end)
return function()
_0x13BD:Disconnect()
_0x54AB:Disconnect()
end
elseif _0xDCD6 ==string.char(66,117,116,116,111,110)then
_0x9E2D:CreateButton(_0x1FCD[1], _0x1FCD[2])
elseif _0xDCD6 ==string.char(84,111,103,103,108,101)then
local _0xF26B
_0xF26B = _0x9E2D:CreateToggle(_0x1FCD[1], _0xD9FE:Get(), function(_0x5528)
_0xD9FE:Set(_0x5528, false, _0xF26B)
end)
_0xF26B:SetVisible(_0xD9FE:IsVisible())
return _0xD9FE:_AddMirror(_0xF26B)
elseif _0xDCD6 ==string.char(83,108,105,100,101,114)then
local _0xF26B
_0xF26B = _0x9E2D:CreateSlider(_0x1FCD[1], _0x1FCD[2], _0x1FCD[3], _0xD9FE:Get(), function(_0xA714)
_0xD9FE:Set(_0xA714, false, _0xF26B)
end, _0x1FCD[6])
_0xF26B:SetVisible(_0xD9FE:IsVisible())
return _0xD9FE:_AddMirror(_0xF26B)
elseif _0xDCD6 ==string.char(75,101,121,98,105,110,100)then
local _0xF26B
_0xF26B = _0x9E2D:CreateKeybind(_0x1FCD[1], _0xD9FE:Get(), function(_0x2278)
_0xD9FE:Set(_0x2278, false, _0xF26B)
end)
_0xF26B:SetVisible(_0xD9FE:IsVisible())
return _0xD9FE:_AddMirror(_0xF26B)
elseif _0xDCD6 ==string.char(68,114,111,112,100,111,119,110)then
local _0xF26B
_0xF26B = _0x9E2D:CreateDropdown(_0x1FCD[1], _0xD9FE:GetOptions(), _0xD9FE:Get(), function(option)
_0xD9FE:Set(option, false, _0xF26B)
end)
_0xF26B:SetVisible(_0xD9FE:IsVisible())
return _0xD9FE:_AddMirror(_0xF26B)
elseif _0xDCD6 ==string.char(83,117,98,104,101,97,100,101,114)then
_0x9E2D:CreateSubheader(_0x1FCD[1], _0x1FCD[2])
elseif _0xDCD6 ==string.char(66,117,116,116,111,110,82,111,119)then
_0x9E2D:CreateButtonRow(_0x1FCD[1])
elseif _0xDCD6 ==string.char(84,101,120,116,66,111,120)then
local _0xF26B
_0xF26B = _0x9E2D:CreateTextBox(_0x1FCD[1], _0x1FCD[2], function(_0xA714)
_0xD9FE:Set(_0xA714, false, _0xF26B)
end)
_0xF26B:Set(_0xD9FE:Get(), true)
_0xF26B:SetVisible(_0xD9FE:IsVisible())
return _0xD9FE:_AddMirror(_0xF26B)
elseif _0xDCD6 ==string.char(77,117,108,116,105,68,114,111,112,100,111,119,110)then
local _0xF26B
_0xF26B = _0x9E2D:CreateMultiDropdown(_0x1FCD[1], _0xD9FE:GetOptions(), _0xD9FE:Get(), function(_0x1008)
_0xD9FE:Set(_0x1008, false, _0xF26B)
end)
_0xF26B:SetVisible(_0xD9FE:IsVisible())
return _0xD9FE:_AddMirror(_0xF26B)
elseif _0xDCD6 ==string.char(67,111,110,115,111,108,101)then
local _0xF26B = _0x9E2D:CreateConsole(_0x1FCD[1])
return _0xD9FE:_AddMirror(_0xF26B)
end
return nil
end
local function _0x3D45(_0xF615, favorited)
favorited = favorited and true or false
if _0xF615.Favorited == favorited or not _0xC1B8 then
return
end
_0xF615.Favorited = favorited
if favorited thenlocal _0x7A6C = {Left = 0, Right = 0}
for _0x620A, _0x166C in ipairs(_0x861D) do
_0x7A6C[_0x166C.FavSide] = _0x7A6C[_0x166C.FavSide] + #_0x166C.Elements + 1
end
_0xF615.FavSide = _0x7A6C.Left <= _0x7A6C.Right andstring.char(76,101,102,116)orstring.char(82,105,103,104,116)table.insert(_0x861D, _0xF615)
_0xF615.Cleanups = {}
_0xF615.MirrorSection = _0xC1B8:CreateSection(_0xF615.Name, _0xF615.FavSide, {Record = _0xF615})
for _0x620A, _0xE530 in ipairs(_0xF615.Elements) do
local _0x1C90 = _0x8876(_0xF615.MirrorSection, _0xE530)
if _0x1C90 then
table.insert(_0xF615.Cleanups, _0x1C90)
end
end
else
for _0x620A, _0x1C90 in ipairs(_0xF615.Cleanups or {}) do
pcall(_0x1C90)
end
_0xF615.Cleanups = {}
if _0xF615.MirrorSection then
_0xF615.MirrorSection:_Destroy()
_0xF615.MirrorSection = nil
end
local _0x27C9 = table.find(_0x861D, _0xF615)
if _0x27C9 then
table.remove(_0x861D, _0x27C9)
end
end
if _0xF615.RenderStar then
_0xF615.RenderStar(favorited)
end
_0xC1B8:_SetEmpty(#_0x861D == 0)
_0x8C96()
endlocal function _0x7D98(_0x0B4F, _0xB9FD, resetMissing)
_0xB982 = true
for _0x620A, _0x0245 in ipairs(_0x8531) do
local _0xCDF2 = _0x0B4F[_0x0245.Key]
if _0xCDF2 == nil and resetMissing then
_0xCDF2 = _0x0245.Default
end
if _0xCDF2 ~= nil then
pcall(function()
local _0x0030 = _0x0245.Object
if _0x0245.Kind ==string.char(84,111,103,103,108,101)then
if type(_0xCDF2) ==string.char(98,111,111,108,101,97,110)then
_0x0030:Set(_0xCDF2)
end
elseif _0x0245.Kind ==string.char(83,108,105,100,101,114)then
if type(_0xCDF2) ==string.char(110,117,109,98,101,114)then
_0x0030:Set(_0xCDF2)
end
elseif _0x0245.Kind ==string.char(68,114,111,112,100,111,119,110)then
if type(_0xCDF2) ==string.char(115,116,114,105,110,103)then
_0x0030:Set(_0xCDF2)
end
elseif _0x0245.Kind ==string.char(75,101,121,98,105,110,100)then
local _0xBDB5 = type(_0xCDF2) ==string.char(115,116,114,105,110,103)and Enum.KeyCode[_0xCDF2]
if _0xBDB5 and _0xBDB5 ~= _0x0030:Get() then
_0x0030:Set(_0xBDB5)
end
end
end)
end
end
if resetMissing then
for _0x620A, _0xF615 in ipairs(table.clone(_0x861D)) do
pcall(_0x3D45, _0xF615, false)
end
end
for _0x620A, sectionKey in ipairs(_0xB9FD) do
local _0xF615 = _0x6648[sectionKey]
if _0xF615 then
pcall(_0x3D45, _0xF615, true)
end
end
_0xB982 = false
end
_0x7A7B = function()
local _0xCA46, _0xF133 = pcall(_0x7D98, _0xA19A, _0x82D3, false)
_0xB982 = false_0x8A57 = true
if not _0xCA46 then
warn(string.char(91,80,111,108,97,114,105,115,93,32,82,101,115,116,111,114,105,110,103,32,115,101,116,116,105,110,103,115,32,102,97,105,108,101,100,58,32).. tostring(_0xF133))
end
endlocal _0x9A45 = _0x0F3D ..string.char(47,67,111,110,102,105,103,117,114,97,116,105,111,110,115,47,65,74,72,117,98)function _0x53F1:ConfigsSupported()
return _0xE7A8
endfunction _0x53F1:ListConfigs()
local _0xA3F2 = {}
if not _0xE7A8 or type(listfiles) ~=string.char(102,117,110,99,116,105,111,110)then
return _0xA3F2
end
pcall(function()
_0xB7AE(_0x0F3D)
_0xB7AE(_0x9A45)
for _0x620A, _0xA28E in ipairs(listfiles(_0x9A45)) do
local _0x0B53 = string.match(_0xA28E,string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0x0B53 then
table.insert(_0xA3F2, _0x0B53)
end
end
end)
table.sort(_0xA3F2, function(_0x3C0B, _0x37AA)
return string.lower(_0x3C0B) < string.lower(_0x37AA)
end)
return _0xA3F2
endfunction _0x53F1:ExportConfig(_0xCF95)
if not _0xE7A8 then
return false,string.char(89,111,117,114,32,101,120,101,99,117,116,111,114,32,100,111,101,115,32,110,111,116,32,115,117,112,112,111,114,116,32,115,97,118,105,110,103,32,102,105,108,101,115,46)end
local _0x0B53 = tostring(_0xCF95 or"")
_0x0B53 = (string.gsub(_0x0B53,string.char(37,46,91,74,106,93,91,83,115,93,91,79,111,93,91,78,110,93,36),""))
_0x0B53 = (string.gsub(_0x0B53,string.char(91,92,47,58,42,63,34,60,62,124,37,99,93),""))
_0x0B53 = (string.gsub(_0x0B53,string.char(94,37,115,43),""))
_0x0B53 = (string.gsub(_0x0B53,string.char(37,115,43,36),""))
_0x0B53 = string.sub(_0x0B53, 1, 40)
if _0x0B53 ==""then
return false,string.char(84,121,112,101,32,97,32,110,97,109,101,32,102,111,114,32,116,104,101,32,99,111,110,102,105,103,32,102,105,114,115,116,46)end
local _0xA28E = _0x9A45 ..string.char(47).. _0x0B53 ..string.char(46,106,115,111,110)for _0x620A, existing in ipairs(_0x53F1:ListConfigs()) do
if string.lower(existing) == string.lower(_0x0B53) then
return false,string.char(65,32,99,111,110,102,105,103,32,110,97,109,101,100,32,34).. existing ..string.char(34,32,97,108,114,101,97,100,121,32,101,120,105,115,116,115,46,32,80,105,99,107,32,97,110,111,116,104,101,114,32,110,97,109,101,46)end
end
local _0x7909 = false
pcall(function()
_0x7909 = isfile(_0xA28E)
end)
if _0x7909 then
return false,string.char(65,32,99,111,110,102,105,103,32,110,97,109,101,100,32,34).. _0x0B53 ..string.char(34,32,97,108,114,101,97,100,121,32,101,120,105,115,116,115,46,32,80,105,99,107,32,97,110,111,116,104,101,114,32,110,97,109,101,46)end
local _0xCA46 = pcall(function()
_0xB7AE(_0x0F3D)
_0xB7AE(_0x9A45)
writefile(_0xA28E, _0x8F1F:JSONEncode(_0x9408()))
end)
if not _0xCA46 then
return false,string.char(67,111,117,108,100,32,110,111,116,32,119,114,105,116,101,32,116,104,101,32,99,111,110,102,105,103,32,102,105,108,101,46)end
return true, _0x0B53
end
function _0x53F1:GetVersion()
return _0x54AF
endfunction _0x53F1:GetConfigVersion(_0x0B53)
if not _0xE7A8 then
return nil
end
local _0x80FC
pcall(function()
local _0xB4D8 = _0x8F1F:JSONDecode(readfile(_0x9A45 ..string.char(47).. tostring(_0x0B53) ..string.char(46,106,115,111,110)))
if type(_0xB4D8) ==string.char(116,97,98,108,101)and type(_0xB4D8.ScriptVersion) ==string.char(115,116,114,105,110,103)then
_0x80FC = _0xB4D8.ScriptVersion
end
end)
return _0x80FC
endfunction _0x53F1:ImportConfig(_0x0B53)
if not _0xE7A8 then
return false,string.char(89,111,117,114,32,101,120,101,99,117,116,111,114,32,100,111,101,115,32,110,111,116,32,115,117,112,112,111,114,116,32,115,97,118,105,110,103,32,102,105,108,101,115,46)end
local _0xA28E = _0x9A45 ..string.char(47).. tostring(_0x0B53) ..string.char(46,106,115,111,110)local _0xB4D8
local _0xCA46 = pcall(function()
_0xB4D8 = _0x8F1F:JSONDecode(readfile(_0xA28E))
end)
if not _0xCA46 or type(_0xB4D8) ~=string.char(116,97,98,108,101)or type(_0xB4D8.Values) ~=string.char(116,97,98,108,101)then
return false,string.char(84,104,97,116,32,99,111,110,102,105,103,32,99,111,117,108,100,32,110,111,116,32,98,101,32,114,101,97,100,46)end
local _0xC20A, _0x6705 = pcall(
_0x7D98,
_0xB4D8.Values,
type(_0xB4D8.Favorites) ==string.char(116,97,98,108,101)and _0xB4D8.Favorites or {},
true
)
_0xB982 = false
_0x4DDD()
if not _0xC20A then
return false,string.char(73,109,112,111,114,116,105,110,103,32,102,97,105,108,101,100,58,32).. tostring(_0x6705)
end
return true
endfunction _0x53F1:CreateTab(_0xC86E, _0x123C, _0xC314, internal, _0xFD7E)
local _0x1C86 = {}
local _0x5F15 = (internal and internal.Color) or (_0xFD7E and _0xFD7E.Color) or _0x0BA0.Accent
if not internal then
_0xD8BD(string.char(84,97,98), _0xC86E)
end
local _0x46A0
if type(_0x123C) ==string.char(110,117,109,98,101,114)then
_0x46A0 =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. tostring(_0x123C)
elseif type(_0x123C) ==string.char(115,116,114,105,110,103)then
_0x46A0 = string.match(_0x123C,string.char(94,37,100,43,36)) and (string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0x123C) or _0x123C
elseif _0x123C ~= nil then
error(string.char(67,114,101,97,116,101,84,97,98,32,105,99,111,110,32,109,117,115,116,32,98,101,32,97,32,82,111,98,108,111,120,32,97,115,115,101,116,32,73,68,32,110,117,109,98,101,114,32,111,114,32,105,109,97,103,101,32,85,82,73,32,115,116,114,105,110,103,46), 2)
end
local _0x50B7 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x50B7.Parent = _0x0C4F
_0x50B7.BackgroundColor3 = _0x5F15
_0x50B7.LayoutOrder = internal and -1 or (_0xFD7E and _0xFD7E.Order) or 0
_0x50B7.BackgroundTransparency = 1
_0x50B7.BorderSizePixel = 0
_0x50B7.Size = UDim2.new(1, -24, 0, 38)
_0x50B7.Text =""_0x50B7.AutoButtonColor = false
_0x50B7.ClipsDescendants = true
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x50B7).CornerRadius = UDim.new(0, 10)
_0x50B7:SetAttribute(string.char(83,101,108,101,99,116,101,100), false)
_0x50B7:SetAttribute(string.char(72,111,118,101,114,101,100), false)
_0x50B7:SetAttribute(string.char(84,97,98,67,111,108,111,114), _0x5F15)
_0x50B7:SetAttribute(string.char(84,97,98,84,101,120,116,67,111,108,111,114), (internal or (_0xFD7E and _0xFD7E.Color)) and _0x5F15 or _0x0BA0.Text)
if _0xFD7E and _0xFD7E.Color then_0x50B7:SetAttribute(string.char(84,97,98,73,100,108,101,73,99,111,110), _0x5F15:Lerp(_0x0BA0.Muted, 0.4))
end
local _0xD547 = Instance.new(string.char(70,114,97,109,101))
_0xD547.Name =string.char(73,110,100,105,99,97,116,111,114)_0xD547.Parent = _0x50B7
_0xD547.BackgroundColor3 = _0x5F15
_0xD547.BackgroundTransparency = 1
_0xD547.BorderSizePixel = 0
_0xD547.AnchorPoint = Vector2.new(0, 0.5)
_0xD547.Position = UDim2.new(0, 0, 0.5, 0)
_0xD547.Size = UDim2.new(0, 3, 0, 6)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xD547).CornerRadius = UDim.new(1, 0)
local _0xCC8B = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xCC8B.Name =string.char(84,97,98,76,97,98,101,108)_0xCC8B.Parent = _0x50B7
_0xCC8B.ZIndex = _0x50B7.ZIndex + 1
_0xCC8B.BackgroundTransparency = 1
_0xCC8B.Position = UDim2.new(0, _0x46A0 and 42 or 16, 0, 0)
_0xCC8B.Size = UDim2.new(1, _0x46A0 and -52 or -28, 1, 0)
_0xCC8B.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xCC8B.Text = _0xC86E
_0xCC8B.TextColor3 = _0x0BA0.Muted
_0xCC8B.TextSize = 13
_0xCC8B.TextXAlignment = Enum.TextXAlignment.Leftif _0xFD7E and _0xFD7E.Badge then
_0xCC8B.Size = UDim2.new(1, (_0x46A0 and -52 or -28) - 48, 1, 0)
local _0x35EE = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x35EE.Name =string.char(66,97,100,103,101)_0x35EE.Parent = _0x50B7
_0x35EE.ZIndex = _0x50B7.ZIndex + 1
_0x35EE.AnchorPoint = Vector2.new(1, 0.5)
_0x35EE.Position = UDim2.new(1, -10, 0.5, 0)
_0x35EE.Size = UDim2.new(0, 42, 0, 16)
_0x35EE.BackgroundColor3 = _0x5F15
_0x35EE.BackgroundTransparency = 0.82
_0x35EE.BorderSizePixel = 0
_0x35EE.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x35EE.Text = tostring(_0xFD7E.Badge)
_0x35EE.TextColor3 = _0x5F15
_0x35EE.TextSize = 9
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x35EE).CornerRadius = UDim.new(1, 0)
_0xC24A(_0x35EE, _0x5F15, 1, 0.6)
end
if _0xFD7E and _0xFD7E.Sunrays thenlocal _0x55B7 = Instance.new(string.char(70,114,97,109,101))
_0x55B7.Name =string.char(83,117,110,71,108,111,119)_0x55B7.Parent = _0x50B7
_0x55B7.ZIndex = 0
_0x55B7.AnchorPoint = Vector2.new(0.5, 0.5)
_0x55B7.Position = UDim2.new(0, 25, 0.5, 0)
_0x55B7.Size = UDim2.fromOffset(24, 24)
_0x55B7.BackgroundColor3 = _0x5F15
_0x55B7.BackgroundTransparency = 0.9
_0x55B7.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x55B7).CornerRadius = UDim.new(1, 0)
_0x2563:Create(
_0x55B7,
TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
{BackgroundTransparency = 0.78}
):Play()
local _0x1C3B = Instance.new(string.char(70,114,97,109,101))
_0x1C3B.Name =string.char(83,117,110,82,97,121,115)_0x1C3B.Parent = _0x50B7
_0x1C3B.ZIndex = 0
_0x1C3B.BackgroundTransparency = 1
_0x1C3B.AnchorPoint = Vector2.new(0.5, 0.5)
_0x1C3B.Position = UDim2.new(0, 25, 0.5, 0)
_0x1C3B.Size = UDim2.fromOffset(0, 0)
for _0x27C9 = 0, 7 dolocal _0x22C9 = Instance.new(string.char(70,114,97,109,101))
_0x22C9.Parent = _0x1C3B
_0x22C9.ZIndex = 0
_0x22C9.BackgroundTransparency = 1
_0x22C9.AnchorPoint = Vector2.new(0.5, 0.5)
_0x22C9.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x22C9.Size = UDim2.fromOffset(0, 0)
_0x22C9.Rotation = _0x27C9 * 45
local _0x731D = Instance.new(string.char(70,114,97,109,101))
_0x731D.Parent = _0x22C9
_0x731D.ZIndex = 0
_0x731D.AnchorPoint = Vector2.new(0, 0.5)
_0x731D.Position = UDim2.fromOffset(14, 0)
_0x731D.Size = UDim2.fromOffset(5, 2)
_0x731D.BackgroundColor3 = _0x5F15
_0x731D.BackgroundTransparency = 0.45
_0x731D.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x731D).CornerRadius = UDim.new(1, 0)
end
_0x2563:Create(
_0x1C3B,
TweenInfo.new(24, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1),
{Rotation = 360}
):Play()
end
local _0x6F4C
if _0x46A0 and _0x46A0 ~=""then
_0x6F4C = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x6F4C.Name =string.char(84,97,98,73,99,111,110)_0x6F4C.Parent = _0x50B7
_0x6F4C.ZIndex = _0x50B7.ZIndex + 1
_0x6F4C.BackgroundTransparency = 1
_0x6F4C.Position = UDim2.new(0, 16, 0.5, -9)
_0x6F4C.Size = UDim2.new(0, 18, 0, 18)
_0x6F4C.Image = _0x46A0
_0x6F4C.ImageColor3 = _0x0BA0.Muted
_0x6F4C.ScaleType = Enum.ScaleType.Fit
end
local function _0xD1FC(_0x92B5)
local _0x1733 = _0x92B5:GetAttribute(string.char(83,101,108,101,99,116,101,100))
local _0xE2CD = _0x92B5:GetAttribute(string.char(72,111,118,101,114,101,100))
local _0x58B9 = _0x92B5:GetAttribute(string.char(84,97,98,67,111,108,111,114)) or _0x0BA0.Accent
local _0x0D4C = _0x92B5:GetAttribute(string.char(84,97,98,84,101,120,116,67,111,108,111,114)) or _0x0BA0.Text
local _0xDC9E = _0x1733 and _0x0D4C or (_0xE2CD and _0x0BA0.SubText or _0x0BA0.Muted)
_0xC056(_0x92B5, {
BackgroundTransparency = _0x1733 and 0.84 or (_0xE2CD and 0.93 or 1),
}, 0.18)
_0xC056(_0x92B5.TabLabel, {TextColor3 = _0xDC9E}, 0.18)
_0x92B5.TabLabel.FontFace = _0x17C6(_0x1733 and Enum.FontWeight.Bold or Enum.FontWeight.Medium)
_0xC056(_0x92B5.Indicator, {
BackgroundTransparency = _0x1733 and 0 or 1,
Size = _0x1733 and UDim2.new(0, 3, 0, 18) or UDim2.new(0, 3, 0, 6),
}, 0.22, Enum.EasingStyle.Quad)
local _0x7B00 = _0x92B5:FindFirstChild(string.char(84,97,98,73,99,111,110))
if _0x7B00 then
_0xC056(_0x7B00, {ImageColor3 = _0x1733 and _0x58B9 or (_0x92B5:GetAttribute(string.char(84,97,98,73,100,108,101,73,99,111,110)) or _0xDC9E)}, 0.18)
end
end
local function _0x75C0(_0x92B5, _0x1733)
_0x92B5:SetAttribute(string.char(83,101,108,101,99,116,101,100), _0x1733)
_0xD1FC(_0x92B5)
end
_0x50B7.MouseEnter:Connect(function()
_0x50B7:SetAttribute(string.char(72,111,118,101,114,101,100), true)
_0xD1FC(_0x50B7)
end)
_0x50B7.MouseLeave:Connect(function()
_0x50B7:SetAttribute(string.char(72,111,118,101,114,101,100), false)
_0xD1FC(_0x50B7)
end)
local _0x7B51 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x7B51.Parent = _0xA883
_0x7B51.BackgroundTransparency = 1
_0x7B51.Size = UDim2.new(1, 0, 1, 0)
_0x7B51.BorderSizePixel = 0
_0x7B51.ScrollBarThickness = 4
_0x7B51.ScrollBarImageColor3 = Color3.fromRGB(70, 68, 104)
_0x7B51.Visible = _0x8023 and not internal
_0x7B51.CanvasSize = UDim2.new(0, 0, 0, 0)
local _0x027C = Instance.new(string.char(85,73,83,99,97,108,101))
_0x027C.Parent = _0x7B51
table.insert(_0xFE58, {Page = _0x7B51, Scale = _0x027C})
_0x73E3()
local _0xB596 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x7B51)
_0xB596.PaddingLeft = UDim.new(0, 20)
_0xB596.PaddingRight = UDim.new(0, 20)
_0xB596.PaddingTop = UDim.new(0, 16)
_0xB596.PaddingBottom = UDim.new(0, 20)local _0x1D74 = Instance.new(string.char(70,114,97,109,101))
_0x1D74.Name =string.char(76,101,102,116,67,111,108)_0x1D74.Parent = _0x7B51
_0x1D74.BackgroundTransparency = 1
_0x1D74.Position = UDim2.new(0, 0, 0, 0)
_0x1D74.Size = UDim2.new(0.5, -10, 1, 0)
local _0x929D = Instance.new(string.char(70,114,97,109,101))
_0x929D.Name =string.char(82,105,103,104,116,67,111,108)_0x929D.Parent = _0x7B51
_0x929D.BackgroundTransparency = 1
_0x929D.Position = UDim2.new(0.5, 10, 0, 0)
_0x929D.Size = UDim2.new(0.5, -10, 1, 0)
local _0x171D = Instance.new(string.char(70,114,97,109,101))
_0x171D.Name =string.char(70,117,108,108,83,101,99,116,105,111,110,115)_0x171D.Parent = _0x7B51
_0x171D.BackgroundTransparency = 1
_0x171D.Size = UDim2.new(1, 0, 1, 0)
local _0x2480 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x2480.Parent = _0x171D
_0x2480.SortOrder = Enum.SortOrder.LayoutOrder
_0x2480.Padding = UDim.new(0, 12)
local _0x51E6 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x51E6.Name =string.char(69,109,112,116,121,83,116,97,116,101,76,97,98,101,108)_0x51E6.Parent = _0x7B51
_0x51E6.AnchorPoint = Vector2.new(0.5, 0.5)
_0x51E6.Position = UDim2.new(0.5, 0, 0.5, 0)
_0x51E6.Size = UDim2.new(1, -40, 0, 30)
_0x51E6.BackgroundTransparency = 1
_0x51E6.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x51E6.Text =string.char(78,111,116,104,105,110,103,32,116,111,32,115,101,101,32,104,101,114,101)_0x51E6.TextColor3 = _0x0BA0.Muted
_0x51E6.TextSize = 14
_0x51E6.ZIndex = 2
local _0x7F97 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x1D74)
_0x7F97.SortOrder = Enum.SortOrder.LayoutOrder
_0x7F97.Padding = UDim.new(0, 14)
local _0x4C5E = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x929D)
_0x4C5E.SortOrder = Enum.SortOrder.LayoutOrder
_0x4C5E.Padding = UDim.new(0, 14)
local function _0x112B()
local _0xB302 = _0xECCE(_0x7F97.AbsoluteContentSize.Y)
local _0x48B3 = _0xECCE(_0x4C5E.AbsoluteContentSize.Y)
local _0x7057 = _0xECCE(_0x2480.AbsoluteContentSize.Y)local _0x456B = math.max(_0xB302, _0x48B3)
local _0xB591 = (_0x456B > 0 and _0x7057 > 0) and 14 or 0
_0x171D.Position = UDim2.new(0, 0, 0, _0x456B + _0xB591)
_0x7B51.CanvasSize = UDim2.new(0, 0, 0, _0x456B + _0xB591 + _0x7057 + 30)
end
_0x7F97:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)):Connect(_0x112B)
_0x4C5E:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)):Connect(_0x112B)
_0x2480:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)):Connect(_0x112B)
function _0x1C86:_SetEmpty(visible, text)
if text then
_0x51E6.Text = text
end
_0x51E6.Visible = visible
end
if _0x8023 and not internal then
_0x75C0(_0x50B7, true)
_0xA735.Text = _0xC86E; _0xC0B3.Text = _0xC314 or""_0x8023 = false
end
_0x50B7.MouseButton1Click:Connect(function()
for _0x620A, child in pairs(_0x0C4F:GetChildren()) do
if child:IsA(string.char(84,101,120,116,66,117,116,116,111,110)) then
_0x75C0(child, false)
end
end
_0x75C0(_0x50B7, true)
for _0x620A, _0xFA7F in pairs(_0xA883:GetChildren()) do
if _0xFA7F:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) then _0xFA7F.Visible = false end
end
_0x7B51.Visible = true
_0xA735.Text = _0xC86E; _0xC0B3.Text = _0xC314 or""end)function _0x1C86:CreateSection(sectionName, _0xA31A, internal)
local _0xCE93 = {}
_0xA31A = _0xA31A orstring.char(76,101,102,116)local _0x2D23 = internal ~= nil
local _0xD8BD = _0x2D23 and function() end or _0xD8BD
_0xD8BD(string.char(83,101,99,116,105,111,110), sectionName)
_0x51E6.Visible = false
local _0x0BBC = _0x2D23 and internal.Record or {
Name = sectionName,
Side = _0xA31A,
Elements = {},
Cleanups = {},
Favorited = false,
}
local _0xC831
if _0xA31A ==string.char(70,117,108,108)then
_0xC831 = _0x171D
else
_0xC831 = (_0xA31A ==string.char(76,101,102,116)) and _0x1D74 or _0x929D
end
local _0x27A3 = Instance.new(string.char(70,114,97,109,101))
_0x27A3.Parent = _0xC831
_0x27A3.BackgroundColor3 = _0x0BA0.Card
_0x27A3.BorderSizePixel = 0
_0x27A3.Size = UDim2.new(1, 0, 0, 46)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x27A3).CornerRadius = UDim.new(0, 12)
_0xC24A(_0x27A3, _0x0BA0.Stroke, 1)
local _0x885C = Instance.new(string.char(70,114,97,109,101))
_0x885C.Name =string.char(83,101,99,68,111,116)_0x885C.Parent = _0x27A3
_0x885C.BackgroundColor3 = Color3.new(1, 1, 1)
_0x885C.BorderSizePixel = 0
_0x885C.Position = UDim2.new(0, 18, 0, 18)
_0x885C.Size = UDim2.new(0, 7, 0, 7)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x885C).CornerRadius = UDim.new(1, 0)
_0x8D96(_0x885C, 45)
local _0x2BC8 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x2BC8.Parent = _0x27A3
_0x2BC8.BackgroundTransparency = 1
_0x2BC8.Position = UDim2.new(0, 33, 0, 12)
_0x2BC8.Size = UDim2.new(1, -84, 0, 19)
_0x2BC8.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x2BC8.Text = sectionName
_0x2BC8.TextColor3 = _0x0BA0.Text
_0x2BC8.TextSize = 14
_0x2BC8.TextXAlignment = Enum.TextXAlignment.Leftlocal _0x6F4D = Instance.new(string.char(73,109,97,103,101,66,117,116,116,111,110))
_0x6F4D.Name =string.char(70,97,118,111,114,105,116,101,66,117,116,116,111,110)_0x6F4D.Parent = _0x27A3
_0x6F4D.BackgroundTransparency = 1
_0x6F4D.AnchorPoint = Vector2.new(1, 0)
_0x6F4D.Position = UDim2.new(1, -16, 0, 10)
_0x6F4D.Size = UDim2.new(0, 20, 0, 20)
_0x6F4D.ScaleType = Enum.ScaleType.Fit
_0x6F4D.AutoButtonColor = false
_0x6F4D.ImageTransparency = 0.2
local function _0x5E14(favorited)
_0x6F4D.Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0x73F7[favorited andstring.char(115,116,97,114,45,109,105,110,117,115)orstring.char(115,116,97,114,45,112,108,117,115)]
_0x6F4D.ImageColor3 = favorited and _0x54B0 or _0x6DF9
end
if _0x2D23 then
_0x5E14(true)
else
_0x0BBC.Section = _0xCE93
_0x0BBC.Key = _0xC86E ..string.char(47).. sectionName
_0x6648[_0x0BBC.Key] = _0x0BBC
_0x0BBC.RenderStar = _0x5E14
_0x5E14(false)
end
_0x6F4D.MouseEnter:Connect(function()
_0xC056(_0x6F4D, {ImageTransparency = 0}, 0.12)
end)
_0x6F4D.MouseLeave:Connect(function()
_0xC056(_0x6F4D, {ImageTransparency = 0.2}, 0.12)
end)
_0x6F4D.Activated:Connect(function()
_0x3D45(_0x0BBC, not _0x0BBC.Favorited)
end)
local _0x6FF0 = Instance.new(string.char(70,114,97,109,101))
_0x6FF0.Parent = _0x27A3
_0x6FF0.BackgroundColor3 = _0x0BA0.Stroke
_0x6FF0.BorderSizePixel = 0
_0x6FF0.Position = UDim2.new(0, 18, 0, 38)
_0x6FF0.Size = UDim2.new(1, -36, 0, 1)
local _0xC03B = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0xC03B.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(1, 1),
})
_0xC03B.Parent = _0x6FF0
local _0x5456 = Instance.new(string.char(70,114,97,109,101))
_0x5456.Parent = _0x27A3
_0x5456.BackgroundTransparency = 1
_0x5456.Position = UDim2.new(0, 0, 0, 48)
_0x5456.Size = UDim2.new(1, 0, 1, -48)
local _0xB911 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0xB911.Parent = _0x5456
_0xB911.SortOrder = Enum.SortOrder.LayoutOrder
_0xB911.Padding = UDim.new(0, 6)
local _0x2E9C = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x5456)
_0x2E9C.PaddingLeft = UDim.new(0, 10)
_0x2E9C.PaddingRight = UDim.new(0, 10)
_0x2E9C.PaddingBottom = UDim.new(0, 12)
local function _0xB3F8()
_0x27A3.Size = UDim2.new(1, 0, 0, math.floor(_0xECCE(_0xB911.AbsoluteContentSize.Y) + 0.5) + 60)
_0x112B()
end
_0xB911:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,67,111,110,116,101,110,116,83,105,122,101)):Connect(_0xB3F8)
function _0xCE93:SetFavorite(_0x5528)
_0x3D45(_0x0BBC, _0x5528)
end
function _0xCE93:IsFavorite()
return _0x0BBC.Favorited
end
function _0xCE93:_Destroy()
_0x27A3:Destroy()
endfunction _0xCE93:GetContent()
return _0x5456
endlocal function _0x37D9(_0xDCD6, _0x1FCD, _0x0030)
if _0x2D23 then
return
end
local _0xE530 = {Kind = _0xDCD6, Args = _0x1FCD, Object = _0x0030}
if (_0xDCD6 ==string.char(84,111,103,103,108,101)or _0xDCD6 ==string.char(83,108,105,100,101,114)or _0xDCD6 ==string.char(75,101,121,98,105,110,100)or _0xDCD6 ==string.char(68,114,111,112,100,111,119,110))
and not (_0xDCD6 ==string.char(68,114,111,112,100,111,119,110)and _0x1FCD[5]) and not _0x53F1.NoSaveControls[tostring(_0x1FCD[1])]
and (_0x53F1.SaveOnlyTabs == nil or _0x53F1.SaveOnlyTabs[_0xC86E]) then
local _0xFFC2
if _0xDCD6 ==string.char(84,111,103,103,108,101)then
_0xFFC2 = _0x1FCD[2] and true or false
elseif _0xDCD6 ==string.char(83,108,105,100,101,114)then
_0xFFC2 = _0x1FCD[4] or _0x1FCD[2]
elseif _0xDCD6 ==string.char(75,101,121,98,105,110,100)then
_0xFFC2 = _0x1FCD[2] and _0x1FCD[2].Name or nil
elseif _0xDCD6 ==string.char(68,114,111,112,100,111,119,110)then
_0xFFC2 = _0x1FCD[3] or (_0x1FCD[2] and _0x1FCD[2][1])
end
_0x9937(_0xC86E ..string.char(47).. sectionName ..string.char(47).. tostring(_0x1FCD[1]), _0xDCD6, _0x0030, _0xFFC2)
end
table.insert(_0x0BBC.Elements, _0xE530)
if _0x0BBC.Favorited and _0x0BBC.MirrorSection then
local _0x1C90 = _0x8876(_0x0BBC.MirrorSection, _0xE530)
if _0x1C90 then
table.insert(_0x0BBC.Cleanups, _0x1C90)
end
end
endfunction _0xCE93:CreateLabel(text)
_0xD8BD(string.char(76,97,98,101,108), text)
local _0x76E8 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x76E8.Parent = _0x5456
_0x76E8.BackgroundColor3 = _0x0BA0.Element
_0x76E8.BackgroundTransparency = 0.4
_0x76E8.BorderSizePixel = 0
_0x76E8.Size = UDim2.new(1, 0, 0, 28)_0x76E8.AutomaticSize = Enum.AutomaticSize.Y
_0x76E8.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0x76E8.Text = tostring(text)
_0x76E8.TextColor3 = _0x0BA0.SubText
_0x76E8.TextSize = 11
_0x76E8.TextWrapped = true
_0x76E8.TextXAlignment = Enum.TextXAlignment.Left
_0x76E8.TextYAlignment = Enum.TextYAlignment.Center
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x76E8).CornerRadius = UDim.new(0, 8)
local _0x3912 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x76E8)
_0x3912.PaddingLeft = UDim.new(0, 10)
_0x3912.PaddingRight = UDim.new(0, 10)
_0x3912.PaddingTop = UDim.new(0, 6)
_0x3912.PaddingBottom = UDim.new(0, 6)
_0x37D9(string.char(76,97,98,101,108), {text}, _0x76E8)
return _0x76E8
end
function _0xCE93:CreateConsole(_0x522A)
_0xD8BD(string.char(67,111,110,115,111,108,101), sectionName)
local _0x9D50 = {}
local _0x3BAD = {}
local _0x7C87 = {}
local _0x45D0 = {}
local _0xCA9D = 200
local _0xE1D0 = math.max(80, math.floor((_0xECCE(_0x7B51.AbsoluteWindowSize.Y) - 100) * 0.55))
local _0x176F = math.min(_0x522A or 100, _0xE1D0)
local function _0xF4B7()
local _0xB123 = {}
for _0x620A, _0x0245 in ipairs(_0x3BAD) do
table.insert(
_0xB123,
_0x0245.Count > 1 and string.format(string.char(91,120,37,100,93,32,37,115), _0x0245.Count, _0x0245.Message)
or _0x0245.Message
)
end
return table.concat(_0xB123,string.char(10))
end
local _0x8174 = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x8174.Name =string.char(67,111,110,115,111,108,101)_0x8174.Parent = _0x5456
_0x8174.Size = UDim2.new(1, 0, 0, _0x176F)
_0x8174.BackgroundColor3 = Color3.fromRGB(15, 16, 20)
_0x8174.BorderSizePixel = 0
_0x8174.ScrollBarThickness = 3
_0x8174.ScrollBarImageColor3 = Color3.fromRGB(70, 72, 82)
_0x8174.CanvasSize = UDim2.new(0, 0, 0, 0)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8174).CornerRadius = UDim.new(0, 6)
local _0xEBDA = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xEBDA.Name =string.char(76,111,103,84,101,120,116)_0xEBDA.Parent = _0x8174
_0xEBDA.Position = UDim2.new(0, 8, 0, 6)
_0xEBDA.Size = UDim2.new(1, -16, 0, 0)
_0xEBDA.BackgroundTransparency = 1
_0xEBDA.Font = Enum.Font.Code
_0xEBDA.Text =""_0xEBDA.TextColor3 = Color3.fromRGB(190, 205, 190)
_0xEBDA.TextSize = 11
_0xEBDA.TextWrapped = true
_0xEBDA.TextXAlignment = Enum.TextXAlignment.Left
_0xEBDA.TextYAlignment = Enum.TextYAlignment.Top
local function _0xA496()
local _0x0A32 = math.max(1, _0xECCE(_0x8174.AbsoluteSize.X) - 24)
local _0x7DDA = math.ceil(_0xBB87:GetTextSize(
_0xEBDA.Text,
_0xEBDA.TextSize,
_0xEBDA.Font,
Vector2.new(_0x0A32, 100000)
).Y)
local _0x1EE2 = math.max(18, _0x7DDA)
local _0xC7BC = math.max(80, math.floor((_0xECCE(_0x7B51.AbsoluteWindowSize.Y) - 100) * 0.55))
_0xE1D0 = _0xC7BC
_0x176F = math.min(_0x176F, _0xE1D0)
local _0x52D8 = math.min(math.max(_0x176F, _0x1EE2 + 12), _0xE1D0)
_0xEBDA.Size = UDim2.new(1, -16, 0, _0x1EE2)
_0x8174.Size = UDim2.new(1, 0, 0, _0x52D8)
_0x8174.CanvasSize = UDim2.new(0, 0, 0, _0x1EE2 + 12)
_0xB3F8()
end
_0x7B51:GetPropertyChangedSignal(string.char(65,98,115,111,108,117,116,101,87,105,110,100,111,119,83,105,122,101)):Connect(function()
if _0x8174.Parent then
_0xA496()
end
end)
_0xA496()
function _0x9D50:Log(message)
local _0x493D = tostring(message)
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:Log(_0x493D)
end
local _0x0245 = _0x7C87[_0x493D]
if _0x0245 then
_0x0245.Count = _0x0245.Count + 1
else
_0x0245 = {
Message = _0x493D,
Count = 1,
}
table.insert(_0x3BAD, _0x0245)
_0x7C87[_0x493D] = _0x0245
if #_0x3BAD > _0xCA9D then
local _0x6B68 = table.remove(_0x3BAD, 1)
_0x7C87[_0x6B68.Message] = nil
end
end
_0xEBDA.Text = _0xF4B7()
task.defer(function()
if _0x8174.Parent then
_0xA496()
_0x8174.CanvasPosition = Vector2.new(
0,
math.max(0, _0x8174.CanvasSize.Y.Offset - _0xECCE(_0x8174.AbsoluteWindowSize.Y))
)
end
end)
end
function _0x9D50:Clear()
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:Clear()
end
table.clear(_0x3BAD)
table.clear(_0x7C87)
_0xEBDA.Text =""task.defer(function()
if _0x8174.Parent then
_0xA496()
_0x8174.CanvasPosition = Vector2.new(0, 0)
end
end)
end
function _0x9D50:GetText()
return _0xF4B7()
end
function _0x9D50:_AddMirror(_0xA342)
for _0x620A, _0x0245 in ipairs(_0x3BAD) do
for _0x620A = 1, _0x0245.Count do
_0xA342:Log(_0x0245.Message)
end
end
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x37D9(string.char(67,111,110,115,111,108,101), {_0x522A}, _0x9D50)
return _0x9D50
endfunction _0xCE93:CreateButton(text, _0xD032)
_0xD8BD(string.char(66,117,116,116,111,110), text)
local _0xE2CD = false
local _0x5F24 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x5F24.Parent = _0x5456
_0x5F24.BackgroundColor3 = _0x0BA0.Element
_0x5F24.BorderSizePixel = 0
_0x5F24.Size = UDim2.new(1, 0, 0, 36)
_0x5F24.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x5F24.Text = text
_0x5F24.TextColor3 = _0x0BA0.SubText
_0x5F24.TextSize = 12
_0x5F24.TextXAlignment = Enum.TextXAlignment.Left
_0x5F24.AutoButtonColor = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x5F24).CornerRadius = UDim.new(0, 8)
local _0x35E5 = _0xC24A(_0x5F24, _0x0BA0.Stroke, 1)
Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x5F24).PaddingLeft = UDim.new(0, 12)
local _0x123C = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x123C.Parent = _0x5F24
_0x123C.BackgroundTransparency = 1
_0x123C.Size = UDim2.new(0, 16, 0, 16)
_0x123C.Position = UDim2.new(1, -28, 0.5, -8)
_0x123C.Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,57,56,51,57,55,55,55,52,49,48,52,49,56,57)_0x123C.ImageColor3 = _0x0BA0.Muted
_0x123C.ScaleType = Enum.ScaleType.Fit
_0x5F24.MouseEnter:Connect(function()
_0xE2CD = true
_0xC056(_0x5F24, {BackgroundColor3 = _0x0BA0.ElementHover, TextColor3 = _0x0BA0.Text}, 0.15)
_0xC056(_0x35E5, {Color = _0x0BA0.Accent}, 0.15)
_0xC056(_0x123C, {ImageColor3 = _0x0BA0.Accent}, 0.15)
end)
_0x5F24.MouseLeave:Connect(function()
_0xE2CD = false
_0xC056(_0x5F24, {BackgroundColor3 = _0x0BA0.Element, TextColor3 = _0x0BA0.SubText}, 0.15)
_0xC056(_0x35E5, {Color = _0x0BA0.Stroke}, 0.15)
_0xC056(_0x123C, {ImageColor3 = _0x0BA0.Muted}, 0.15)
end)
_0x5F24.MouseButton1Down:Connect(function()
_0xC056(_0x5F24, {BackgroundColor3 = _0x0BA0.Card}, 0.08)
end)
_0x5F24.MouseButton1Up:Connect(function()
_0xC056(_0x5F24, {BackgroundColor3 = _0xE2CD and _0x0BA0.ElementHover or _0x0BA0.Element}, 0.12)
end)
_0x5F24.MouseButton1Click:Connect(function()
if _0xD032 then _0xD032() end
end)
local _0xACE2 = {}
function _0xACE2:SetVisible(visible)
_0x5F24.Visible = visible
end
function _0xACE2:IsVisible()
return _0x5F24.Visible
end
function _0xACE2:SetText(newText)
_0x5F24.Text = tostring(newText)
end
_0x37D9(string.char(66,117,116,116,111,110), {text, _0xD032}, nil)
return _0xACE2
endfunction _0xCE93:CreateMultiDropdown(text, options, _0xFFC2, _0xD032)
_0xD8BD(string.char(68,114,111,112,100,111,119,110), text)
options = options or {}
local _0x1733 = {}
for _0x620A, _0x0B53 in ipairs(_0xFFC2 or {}) do
_0x1733[tostring(_0x0B53)] = true
end
local _0xFA29 = false
local _0x4F32 = {}
local _0x45D0 = {}
local _0x35B6 = true
local _0x9334 = {}
local _0x9B70
local _0x0875 = 36
local _0xDFC1 = 30
local _0x1DFA = 2
local _0xE073 = 6
local function _0xA3C4()
local _0xD5C7 = math.min(math.max(#options, 1), _0xE073)
return _0xD5C7 * _0xDFC1 + (_0xD5C7 - 1) * _0x1DFA
end
local function _0xFDB3()
return _0x0875 + 6 + _0xA3C4() + 6
endlocal function _0x7B9F()
local _0x1008, _0xE619 = {}, {}
for _0x620A, _0x0B53 in ipairs(options) do
if _0x1733[_0x0B53] then
_0x1008[#_0x1008 + 1] = _0x0B53
_0xE619[_0x0B53] = true
end
end
for _0x0B53 in pairs(_0x1733) do
if not _0xE619[_0x0B53] then
_0x1008[#_0x1008 + 1] = _0x0B53
end
end
return _0x1008
end
local _0xB1F9 = Instance.new(string.char(70,114,97,109,101))
_0xB1F9.Name =string.char(77,117,108,116,105,68,114,111,112,100,111,119,110)_0xB1F9.Parent = _0x5456
_0xB1F9.BackgroundColor3 = _0x0BA0.Element
_0xB1F9.BorderSizePixel = 0
_0xB1F9.Size = UDim2.new(1, 0, 0, _0x0875)
_0xB1F9.ClipsDescendants = true
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB1F9).CornerRadius = UDim.new(0, 8)
local _0x4161 = _0xC24A(_0xB1F9, _0x0BA0.Stroke, 1)
local _0x453D = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x453D.Name =string.char(72,101,97,100,101,114)_0x453D.Parent = _0xB1F9
_0x453D.BackgroundTransparency = 1
_0x453D.Size = UDim2.new(1, 0, 0, _0x0875)
_0x453D.Text =""_0x453D.AutoButtonColor = false
local _0x8D1D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x8D1D.Parent = _0x453D
_0x8D1D.BackgroundTransparency = 1
_0x8D1D.Position = UDim2.new(0, 12, 0, 0)
_0x8D1D.Size = UDim2.new(0.5, -12, 1, 0)
_0x8D1D.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x8D1D.Text = text
_0x8D1D.TextColor3 = _0x0BA0.SubText
_0x8D1D.TextSize = 12
_0x8D1D.TextXAlignment = Enum.TextXAlignment.Left
_0x8D1D.TextTruncate = Enum.TextTruncate.AtEnd
local _0x9C4E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9C4E.Parent = _0x453D
_0x9C4E.BackgroundTransparency = 1
_0x9C4E.Position = UDim2.new(0.5, 0, 0, 0)
_0x9C4E.Size = UDim2.new(0.5, -36, 1, 0)
_0x9C4E.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x9C4E.TextSize = 12
_0x9C4E.TextXAlignment = Enum.TextXAlignment.Right
_0x9C4E.TextTruncate = Enum.TextTruncate.AtEnd
local _0x15C2 = Instance.new(string.char(70,114,97,109,101))
_0x15C2.Parent = _0x453D
_0x15C2.BackgroundTransparency = 1
_0x15C2.AnchorPoint = Vector2.new(1, 0.5)
_0x15C2.Position = UDim2.new(1, -13, 0.5, 0)
_0x15C2.Size = UDim2.new(0, 12, 0, 12)
local _0x0F3F = {}
for _0x620A, spec in ipairs({{0.28, 45}, {0.72, -45}}) do
local _0xB3F5 = Instance.new(string.char(70,114,97,109,101))
_0xB3F5.Parent = _0x15C2
_0xB3F5.AnchorPoint = Vector2.new(0.5, 0.5)
_0xB3F5.Position = UDim2.new(spec[1], 0, 0.42, 0)
_0xB3F5.Size = UDim2.new(0, 7, 0, 2)
_0xB3F5.Rotation = spec[2]
_0xB3F5.BackgroundColor3 = _0x0BA0.Muted
_0xB3F5.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB3F5).CornerRadius = UDim.new(1, 0)
table.insert(_0x0F3F, _0xB3F5)
end
local _0xE4E3 = Instance.new(string.char(70,114,97,109,101))
_0xE4E3.Parent = _0xB1F9
_0xE4E3.BackgroundColor3 = _0x0BA0.Stroke
_0xE4E3.BorderSizePixel = 0
_0xE4E3.Position = UDim2.new(0, 10, 0, _0x0875)
_0xE4E3.Size = UDim2.new(1, -20, 0, 1)
local _0x78CE = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x78CE.Name =string.char(79,112,116,105,111,110,115)_0x78CE.Parent = _0xB1F9
_0x78CE.BackgroundTransparency = 1
_0x78CE.BorderSizePixel = 0
_0x78CE.Position = UDim2.new(0, 6, 0, _0x0875 + 6)
_0x78CE.Size = UDim2.new(1, -12, 0, _0xA3C4())
_0x78CE.CanvasSize = UDim2.new(0, 0, 0, 0)
_0x78CE.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x78CE.ScrollingDirection = Enum.ScrollingDirection.Y
_0x78CE.ScrollBarThickness = 3
_0x78CE.ScrollBarImageColor3 = _0x0BA0.Muted
_0x78CE.ScrollBarImageTransparency = 0.3
local _0x929E = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x929E.Parent = _0x78CE
_0x929E.SortOrder = Enum.SortOrder.LayoutOrder
_0x929E.Padding = UDim.new(0, _0x1DFA)
local function _0x449F(_0x5528)
_0xFA29 = _0x5528
_0xC056(_0xB1F9, {Size = UDim2.new(1, 0, 0, _0xFA29 and _0xFDB3() or _0x0875)}, 0.22, Enum.EasingStyle.Quart)
_0xC056(_0x15C2, {Rotation = _0xFA29 and 180 or 0}, 0.2)
_0xC056(_0x4161, {Color = _0xFA29 and _0x0BA0.Accent or _0x0BA0.Stroke}, 0.15)
for _0x620A, _0xB3F5 in ipairs(_0x0F3F) do
_0xC056(_0xB3F5, {BackgroundColor3 = _0xFA29 and _0x0BA0.Accent or _0x0BA0.Muted}, 0.15)
end
end
_0x453D.MouseButton1Click:Connect(function()
_0x449F(not _0xFA29)
end)
_0x453D.MouseEnter:Connect(function()
_0xC056(_0xB1F9, {BackgroundColor3 = _0x0BA0.ElementHover}, 0.15)
if not _0xFA29 then
_0xC056(_0x4161, {Color = _0x0BA0.Accent}, 0.15)
end
end)
_0x453D.MouseLeave:Connect(function()
_0xC056(_0xB1F9, {BackgroundColor3 = _0x0BA0.Element}, 0.15)
if not _0xFA29 then
_0xC056(_0x4161, {Color = _0x0BA0.Stroke}, 0.15)
end
end)
local function _0x939D(_0x20ED, _0xE2CD)
local _0xF615 = _0x9334[_0x20ED]
if not _0xF615 then
return
end
local _0x80E3 = _0x1733[_0x20ED] == true
_0xF615.Button.BackgroundColor3 = _0x80E3 and _0x0BA0.Accent or _0x0BA0.ElementHover
_0xC056(_0xF615.Button, {
BackgroundTransparency = _0x80E3 and (_0xE2CD and 0.72 or 0.86) or (_0xE2CD and 0.1 or 1),
TextColor3 = (_0x80E3 or _0xE2CD) and _0x0BA0.Text or _0x0BA0.SubText,
}, 0.12)
_0xF615.Dot.Visible = _0x80E3
end
local function _0x85EC()
local _0x1008 = _0x7B9F()
if #_0x1008 == 0 then
_0x9C4E.Text =string.char(78,111,110,101)_0x9C4E.TextColor3 = _0x0BA0.Muted
else
_0x9C4E.Text = #_0x1008 == 1 and _0x1008[1] or (#_0x1008 ..string.char(32,115,101,108,101,99,116,101,100))
_0x9C4E.TextColor3 = _0x0BA0.Text
end
for _0x0B53 in pairs(_0x9334) do
_0x939D(_0x0B53, false)
end
end
local function _0x3C29(_0xD9FE)
for _0x620A, _0xA342 in ipairs(_0x45D0) do
if _0xA342 ~= _0xD9FE then
_0xA342:Set(_0x7B9F(), true)
end
end
end
local function _0xB91E(_0x1008)
for _0x620A, _0xF615 in pairs(_0x9334) do
_0xF615.Button:Destroy()
end
table.clear(_0x9334)
if _0x9B70 then
_0x9B70:Destroy()
_0x9B70 = nil
end
for _0x27C9, rawOpt in ipairs(_0x1008) do
local _0x20ED = tostring(rawOpt)
local _0xFFFE = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xFFFE.Name =string.char(79,112,116,105,111,110)_0xFFFE.Parent = _0x78CE
_0xFFFE.LayoutOrder = _0x27C9
_0xFFFE.BackgroundColor3 = _0x0BA0.Accent
_0xFFFE.BackgroundTransparency = 1
_0xFFFE.BorderSizePixel = 0
_0xFFFE.Size = UDim2.new(1, -6, 0, _0xDFC1)
_0xFFFE.AutoButtonColor = false
_0xFFFE.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xFFFE.Text = _0x20ED
_0xFFFE.TextColor3 = _0x0BA0.SubText
_0xFFFE.TextSize = 12
_0xFFFE.TextXAlignment = Enum.TextXAlignment.Left
_0xFFFE.TextTruncate = Enum.TextTruncate.AtEnd
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xFFFE).CornerRadius = UDim.new(0, 6)
local _0xE516 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0xFFFE)
_0xE516.PaddingLeft = UDim.new(0, 10)
_0xE516.PaddingRight = UDim.new(0, 26)
local _0xEBC2 = Instance.new(string.char(70,114,97,109,101))
_0xEBC2.Name =string.char(83,101,108,101,99,116,101,100,68,111,116)_0xEBC2.Parent = _0xFFFE
_0xEBC2.AnchorPoint = Vector2.new(1, 0.5)
_0xEBC2.Position = UDim2.new(1, 18, 0.5, 0)
_0xEBC2.Size = UDim2.new(0, 6, 0, 6)
_0xEBC2.BackgroundColor3 = _0x0BA0.Accent
_0xEBC2.BorderSizePixel = 0
_0xEBC2.Visible = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xEBC2).CornerRadius = UDim.new(1, 0)
_0x9334[_0x20ED] = {Button = _0xFFFE, Dot = _0xEBC2}
_0xFFFE.MouseEnter:Connect(function()
_0x939D(_0x20ED, true)
end)
_0xFFFE.MouseLeave:Connect(function()
_0x939D(_0x20ED, false)
end)
_0xFFFE.MouseButton1Click:Connect(function()
_0x1733[_0x20ED] = (not _0x1733[_0x20ED]) and true or nil
_0x85EC()
if _0xD032 then _0xD032(_0x7B9F()) end
_0x3C29()
end)
end
if #_0x1008 == 0 then
_0x9B70 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9B70.Name =string.char(78,111,79,112,116,105,111,110,115)_0x9B70.Parent = _0x78CE
_0x9B70.BackgroundTransparency = 1
_0x9B70.Size = UDim2.new(1, -6, 0, _0xDFC1)
_0x9B70.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0x9B70.Text =string.char(78,111,32,111,112,116,105,111,110,115)_0x9B70.TextColor3 = _0x0BA0.Muted
_0x9B70.TextSize = 12
_0x9B70.TextXAlignment = Enum.TextXAlignment.Left
Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x9B70).PaddingLeft = UDim.new(0, 10)
end
_0x78CE.Size = UDim2.new(1, -12, 0, _0xA3C4())
if _0xFA29 then
_0xC056(_0xB1F9, {Size = UDim2.new(1, 0, 0, _0xFDB3())}, 0.15)
end
end
local _0xF054 = {}
for _0x27C9, _0x20ED in ipairs(options) do
_0xF054[_0x27C9] = tostring(_0x20ED)
end
options = _0xF054
_0xB91E(options)
_0x85EC()function _0x4F32:Set(_0x1008, silent, _0xD9FE)
local _0x9AB7 = {}
for _0x620A, _0x0B53 in ipairs(_0x1008 or {}) do
_0x9AB7[tostring(_0x0B53)] = true
end
local _0x03C4 = true
for _0x0B53 in pairs(_0x9AB7) do
if not _0x1733[_0x0B53] then
_0x03C4 = false
end
end
for _0x0B53 in pairs(_0x1733) do
if not _0x9AB7[_0x0B53] then
_0x03C4 = false
end
end
if _0x03C4 then
return
end
_0x1733 = _0x9AB7
_0x85EC()
_0x3C29(_0xD9FE)
if _0xD032 and not silent then
_0xD032(_0x7B9F())
end
end
function _0x4F32:Get()
return _0x7B9F()
end
function _0x4F32:GetOptions()
return options
end
function _0x4F32:SetOptions(_0x1008)
local _0xDDA7 = {}
for _0x27C9, _0x20ED in ipairs(_0x1008 or {}) do
_0xDDA7[_0x27C9] = tostring(_0x20ED)
end
options = _0xDDA7
_0xB91E(options)
_0x85EC()
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetOptions(options)
_0xA342:Set(_0x7B9F(), true)
end
end
function _0x4F32:SetVisible(visible)
_0x35B6 = visible
_0xB1F9.Visible = visible
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetVisible(visible)
end
end
function _0x4F32:IsVisible()
return _0x35B6
end
function _0x4F32:_AddMirror(_0xA342)
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x37D9(string.char(77,117,108,116,105,68,114,111,112,100,111,119,110), {text, options, _0xFFC2, _0xD032}, _0x4F32)
return _0x4F32
endfunction _0xCE93:CreateDropdown(text, options, _0xFFC2, _0xD032, noSave)
_0xD8BD(string.char(68,114,111,112,100,111,119,110), text)
options = options or {}
local _0x1733 = _0xFFC2 or options[1] or""local _0xFA29 = false
local _0x82FD = {}
local _0x45D0 = {}
local _0x35B6 = true
local _0x9334 = {}
local _0x9B70
local _0x0875 = 36
local _0xDFC1 = 30
local _0x1DFA = 2
local _0xE073 = 6
local function _0xA3C4()
local _0xE295 = math.max(#options, 1)local _0xD5C7 = math.min(_0xE295, _0xE073)
return _0xD5C7 * _0xDFC1 + (_0xD5C7 - 1) * _0x1DFA
end
local function _0xFDB3()
return _0x0875 + 6 + _0xA3C4() + 6
end
local _0xB1F9 = Instance.new(string.char(70,114,97,109,101))
_0xB1F9.Name =string.char(68,114,111,112,100,111,119,110)_0xB1F9.Parent = _0x5456
_0xB1F9.BackgroundColor3 = _0x0BA0.Element
_0xB1F9.BorderSizePixel = 0
_0xB1F9.Size = UDim2.new(1, 0, 0, _0x0875)
_0xB1F9.ClipsDescendants = true
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB1F9).CornerRadius = UDim.new(0, 8)
local _0x4161 = _0xC24A(_0xB1F9, _0x0BA0.Stroke, 1)local _0x453D = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x453D.Name =string.char(72,101,97,100,101,114)_0x453D.Parent = _0xB1F9
_0x453D.BackgroundTransparency = 1
_0x453D.Size = UDim2.new(1, 0, 0, _0x0875)
_0x453D.Text =""_0x453D.AutoButtonColor = false
local _0x8D1D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x8D1D.Parent = _0x453D
_0x8D1D.BackgroundTransparency = 1
_0x8D1D.Position = UDim2.new(0, 12, 0, 0)
_0x8D1D.Size = UDim2.new(0.5, -12, 1, 0)
_0x8D1D.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x8D1D.Text = text
_0x8D1D.TextColor3 = _0x0BA0.SubText
_0x8D1D.TextSize = 12
_0x8D1D.TextXAlignment = Enum.TextXAlignment.Left
_0x8D1D.TextTruncate = Enum.TextTruncate.AtEnd
local _0x9C4E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9C4E.Parent = _0x453D
_0x9C4E.BackgroundTransparency = 1
_0x9C4E.Position = UDim2.new(0.5, 0, 0, 0)
_0x9C4E.Size = UDim2.new(0.5, -36, 1, 0)
_0x9C4E.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x9C4E.TextSize = 12
_0x9C4E.TextXAlignment = Enum.TextXAlignment.Right
_0x9C4E.TextTruncate = Enum.TextTruncate.AtEndlocal _0x15C2 = Instance.new(string.char(70,114,97,109,101))
_0x15C2.Parent = _0x453D
_0x15C2.BackgroundTransparency = 1
_0x15C2.AnchorPoint = Vector2.new(1, 0.5)
_0x15C2.Position = UDim2.new(1, -13, 0.5, 0)
_0x15C2.Size = UDim2.new(0, 12, 0, 12)
local _0x0F3F = {}
for _0x620A, spec in ipairs({{0.28, 45}, {0.72, -45}}) do
local _0xB3F5 = Instance.new(string.char(70,114,97,109,101))
_0xB3F5.Parent = _0x15C2
_0xB3F5.AnchorPoint = Vector2.new(0.5, 0.5)
_0xB3F5.Position = UDim2.new(spec[1], 0, 0.42, 0)
_0xB3F5.Size = UDim2.new(0, 7, 0, 2)
_0xB3F5.Rotation = spec[2]
_0xB3F5.BackgroundColor3 = _0x0BA0.Muted
_0xB3F5.BorderSizePixel = 0
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xB3F5).CornerRadius = UDim.new(1, 0)
table.insert(_0x0F3F, _0xB3F5)
end
local _0xE4E3 = Instance.new(string.char(70,114,97,109,101))
_0xE4E3.Parent = _0xB1F9
_0xE4E3.BackgroundColor3 = _0x0BA0.Stroke
_0xE4E3.BorderSizePixel = 0
_0xE4E3.Position = UDim2.new(0, 10, 0, _0x0875)
_0xE4E3.Size = UDim2.new(1, -20, 0, 1)local _0x78CE = Instance.new(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101))
_0x78CE.Name =string.char(79,112,116,105,111,110,115)_0x78CE.Parent = _0xB1F9
_0x78CE.BackgroundTransparency = 1
_0x78CE.BorderSizePixel = 0
_0x78CE.Position = UDim2.new(0, 6, 0, _0x0875 + 6)
_0x78CE.Size = UDim2.new(1, -12, 0, _0xA3C4())
_0x78CE.CanvasSize = UDim2.new(0, 0, 0, 0)
_0x78CE.AutomaticCanvasSize = Enum.AutomaticSize.Y
_0x78CE.ScrollingDirection = Enum.ScrollingDirection.Y
_0x78CE.ScrollBarThickness = 3
_0x78CE.ScrollBarImageColor3 = _0x0BA0.Muted
_0x78CE.ScrollBarImageTransparency = 0.3
local _0x929E = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x929E.Parent = _0x78CE
_0x929E.SortOrder = Enum.SortOrder.LayoutOrder
_0x929E.Padding = UDim.new(0, _0x1DFA)
local function _0x449F(_0x5528)
_0xFA29 = _0x5528
_0xC056(_0xB1F9, {Size = UDim2.new(1, 0, 0, _0xFA29 and _0xFDB3() or _0x0875)}, 0.22, Enum.EasingStyle.Quart)
_0xC056(_0x15C2, {Rotation = _0xFA29 and 180 or 0}, 0.2)
_0xC056(_0x4161, {Color = _0xFA29 and _0x0BA0.Accent or _0x0BA0.Stroke}, 0.15)
for _0x620A, _0xB3F5 in ipairs(_0x0F3F) do
_0xC056(_0xB3F5, {BackgroundColor3 = _0xFA29 and _0x0BA0.Accent or _0x0BA0.Muted}, 0.15)
end
end
_0x453D.MouseButton1Click:Connect(function()
_0x449F(not _0xFA29)
end)
_0x453D.MouseEnter:Connect(function()
_0xC056(_0xB1F9, {BackgroundColor3 = _0x0BA0.ElementHover}, 0.15)
if not _0xFA29 then
_0xC056(_0x4161, {Color = _0x0BA0.Accent}, 0.15)
end
end)
_0x453D.MouseLeave:Connect(function()
_0xC056(_0xB1F9, {BackgroundColor3 = _0x0BA0.Element}, 0.15)
if not _0xFA29 then
_0xC056(_0x4161, {Color = _0x0BA0.Stroke}, 0.15)
end
end)
local function _0x939D(_0x20ED, _0xE2CD)
local _0xF615 = _0x9334[_0x20ED]
if not _0xF615 then
return
end
local _0x80E3 = _0x20ED == _0x1733
_0xF615.Button.BackgroundColor3 = _0x80E3 and _0x0BA0.Accent or _0x0BA0.ElementHover
_0xC056(_0xF615.Button, {
BackgroundTransparency = _0x80E3 and (_0xE2CD and 0.72 or 0.86) or (_0xE2CD and 0.1 or 1),
TextColor3 = (_0x80E3 or _0xE2CD) and _0x0BA0.Text or _0x0BA0.SubText,
}, 0.12)
_0xF615.Dot.Visible = _0x80E3
end
local function _0x8BF6(_0x20ED, skipSave)
_0x1733 = _0x20ED
if not skipSave then
_0x8C96()
end
_0x9C4E.Text = _0x1733 ~=""and _0x1733 orstring.char(78,111,110,101)_0x9C4E.TextColor3 = _0x1733 ~=""and _0x0BA0.Text or _0x0BA0.Muted
for _0x0B53 in pairs(_0x9334) do
_0x939D(_0x0B53, false)
end
end
local function _0x3C29(_0xD9FE)
for _0x620A, _0xA342 in ipairs(_0x45D0) do
if _0xA342 ~= _0xD9FE then
_0xA342:Set(_0x1733, true)
end
end
end
local function _0xB91E(_0x1008)
for _0x620A, _0xF615 in pairs(_0x9334) do
_0xF615.Button:Destroy()
end
table.clear(_0x9334)
if _0x9B70 then
_0x9B70:Destroy()
_0x9B70 = nil
end
for _0x27C9, _0x20ED in ipairs(_0x1008) do
local _0xFFFE = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xFFFE.Name =string.char(79,112,116,105,111,110)_0xFFFE.Parent = _0x78CE
_0xFFFE.LayoutOrder = _0x27C9
_0xFFFE.BackgroundColor3 = _0x0BA0.Accent
_0xFFFE.BackgroundTransparency = 1
_0xFFFE.BorderSizePixel = 0
_0xFFFE.Size = UDim2.new(1, -6, 0, _0xDFC1)
_0xFFFE.AutoButtonColor = false
_0xFFFE.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xFFFE.Text = tostring(_0x20ED)
_0xFFFE.TextColor3 = _0x0BA0.SubText
_0xFFFE.TextSize = 12
_0xFFFE.TextXAlignment = Enum.TextXAlignment.Left
_0xFFFE.TextTruncate = Enum.TextTruncate.AtEnd
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xFFFE).CornerRadius = UDim.new(0, 6)
local _0xE516 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0xFFFE)
_0xE516.PaddingLeft = UDim.new(0, 10)
_0xE516.PaddingRight = UDim.new(0, 26)
local _0xEBC2 = Instance.new(string.char(70,114,97,109,101))
_0xEBC2.Name =string.char(83,101,108,101,99,116,101,100,68,111,116)_0xEBC2.Parent = _0xFFFE
_0xEBC2.AnchorPoint = Vector2.new(1, 0.5)
_0xEBC2.Position = UDim2.new(1, 18, 0.5, 0)_0xEBC2.Size = UDim2.new(0, 6, 0, 6)
_0xEBC2.BackgroundColor3 = _0x0BA0.Accent
_0xEBC2.BorderSizePixel = 0
_0xEBC2.Visible = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xEBC2).CornerRadius = UDim.new(1, 0)
_0x9334[_0x20ED] = {Button = _0xFFFE, Dot = _0xEBC2}
_0xFFFE.MouseEnter:Connect(function()
_0x939D(_0x20ED, true)
end)
_0xFFFE.MouseLeave:Connect(function()
_0x939D(_0x20ED, false)
end)
_0xFFFE.MouseButton1Click:Connect(function()
_0x8BF6(_0x20ED)
_0x449F(false)
if _0xD032 then _0xD032(_0x1733) end
_0x3C29()
end)
end
if #_0x1008 == 0 then
_0x9B70 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9B70.Name =string.char(78,111,79,112,116,105,111,110,115)_0x9B70.Parent = _0x78CE
_0x9B70.BackgroundTransparency = 1
_0x9B70.Size = UDim2.new(1, -6, 0, _0xDFC1)
_0x9B70.FontFace = _0x17C6(Enum.FontWeight.Regular)
_0x9B70.Text =string.char(78,111,32,111,112,116,105,111,110,115)_0x9B70.TextColor3 = _0x0BA0.Muted
_0x9B70.TextSize = 12
_0x9B70.TextXAlignment = Enum.TextXAlignment.Left
local _0x0C1C = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x9B70)
_0x0C1C.PaddingLeft = UDim.new(0, 10)
end
_0x78CE.Size = UDim2.new(1, -12, 0, _0xA3C4())
if _0xFA29 then
_0xC056(_0xB1F9, {Size = UDim2.new(1, 0, 0, _0xFDB3())}, 0.15)
end
end
_0xB91E(options)
_0x8BF6(_0x1733, true)function _0x82FD:Set(_0x20ED, silent, _0xD9FE)
if _0x20ED == _0x1733 or not _0x9334[_0x20ED] then
return
end
_0x8BF6(_0x20ED)
_0x3C29(_0xD9FE)
if _0xD032 and not silent then
_0xD032(_0x1733)
end
end
function _0x82FD:Get()
return _0x1733
end
function _0x82FD:GetOptions()
return options
endfunction _0x82FD:SetOptions(_0x1008, ...)
options = _0x1008 or {}
_0xB91E(options)
local _0xCC84 = _0x1733
if select(string.char(35), ...) > 0 then
local _0x093A = ...
local _0x0935 = false
for _0x620A, option in ipairs(options) do
if option == _0x093A then
_0x0935 = true
break
end
end
_0xCC84 = _0x0935 and _0x093A or (options[1] or"")
elseif not _0x9334[_0xCC84] then
_0xCC84 =""end
_0x8BF6(_0xCC84)
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetOptions(options)
_0xA342:Set(_0x1733, true)
end
return _0x1733
end
function _0x82FD:SetVisible(visible)
_0x35B6 = visible
_0xB1F9.Visible = visible
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetVisible(visible)
end
end
function _0x82FD:IsVisible()
return _0x35B6
end
function _0x82FD:_AddMirror(_0xA342)
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x37D9(string.char(68,114,111,112,100,111,119,110), {text, options, _0xFFC2, _0xD032, noSave}, _0x82FD)
return _0x82FD
endfunction _0xCE93:CreateToggle(text, _0xFFC2, _0xD032)
_0xD8BD(string.char(84,111,103,103,108,101), text)
local _0x5528 = _0xFFC2 or false
local _0x6C71 = {}
local _0x45D0 = {}
local _0x7EC9 = true
local _0xE518 = Color3.fromRGB(46, 46, 62)
local _0x5575 = Color3.fromRGB(64, 64, 84)
local _0x2141 = Color3.fromRGB(176, 176, 196)
local _0x382D = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x382D.Parent = _0x5456
_0x382D.BackgroundColor3 = _0x0BA0.Element
_0x382D.BackgroundTransparency = 1
_0x382D.BorderSizePixel = 0
_0x382D.Size = UDim2.new(1, 0, 0, 34)
_0x382D.Text =""_0x382D.AutoButtonColor = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x382D).CornerRadius = UDim.new(0, 8)
local _0xE14A = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xE14A.Parent = _0x382D
_0xE14A.BackgroundTransparency = 1
_0xE14A.Position = UDim2.new(0, 8, 0, 0)
_0xE14A.Size = UDim2.new(1, -64, 1, 0)
_0xE14A.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xE14A.Text = text
_0xE14A.TextColor3 = _0x5528 and _0x0BA0.Text or _0x0BA0.SubText
_0xE14A.TextSize = 12
_0xE14A.TextXAlignment = Enum.TextXAlignment.Left
_0xE14A.TextTruncate = Enum.TextTruncate.AtEnd
local _0xC633 = Instance.new(string.char(70,114,97,109,101))
_0xC633.Parent = _0x382D
_0xC633.BackgroundColor3 = _0x5528 and _0x6382 or _0xE518
_0xC633.BorderSizePixel = 0
_0xC633.AnchorPoint = Vector2.new(1, 0.5)
_0xC633.Position = UDim2.new(1, -8, 0.5, 0)
_0xC633.Size = UDim2.new(0, 38, 0, 20)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xC633).CornerRadius = UDim.new(1, 0)
local _0x97BC = _0xC24A(_0xC633, _0x5528 and _0x6382 or _0x5575, 1, 0)
local _0xBB5D = Instance.new(string.char(70,114,97,109,101))
_0xBB5D.Parent = _0xC633
_0xBB5D.BackgroundColor3 = _0x5528 and Color3.new(1, 1, 1) or _0x2141
_0xBB5D.BorderSizePixel = 0
_0xBB5D.AnchorPoint = Vector2.new(0, 0.5)
_0xBB5D.Size = UDim2.new(0, 14, 0, 14)
_0xBB5D.Position = _0x5528 and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xBB5D).CornerRadius = UDim.new(1, 0)function _0x6C71:Set(newState, silent, _0xD9FE)
newState = newState and true or false
if newState == _0x5528 then
return
end
_0x5528 = newState
_0xC056(_0xC633, {BackgroundColor3 = _0x5528 and _0x6382 or _0xE518}, 0.2)
_0xC056(_0x97BC, {Color = _0x5528 and _0x6382 or _0x5575}, 0.2)
_0xC056(_0xBB5D, {
Position = _0x5528 and UDim2.new(1, -17, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
BackgroundColor3 = _0x5528 and Color3.new(1, 1, 1) or _0x2141,
}, 0.24, Enum.EasingStyle.Back)
_0xC056(_0xE14A, {TextColor3 = _0x5528 and _0x0BA0.Text or _0x0BA0.SubText}, 0.2)
_0x8C96()
for _0x620A, _0xA342 in ipairs(_0x45D0) do
if _0xA342 ~= _0xD9FE then
_0xA342:Set(_0x5528, true)
end
end
if _0xD032 and not silent then
_0xD032(_0x5528)
end
end
function _0x6C71:Get()
return _0x5528
end
function _0x6C71:SetVisible(visible)
_0x7EC9 = visible
_0x382D.Visible = visible
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetVisible(visible)
end
end
function _0x6C71:IsVisible()
return _0x7EC9
end
function _0x6C71:_AddMirror(_0xA342)
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x382D.MouseEnter:Connect(function()
_0xC056(_0x382D, {BackgroundTransparency = 0.45}, 0.15)
end)
_0x382D.MouseLeave:Connect(function()
_0xC056(_0x382D, {BackgroundTransparency = 1}, 0.15)
end)
_0x382D.MouseButton1Click:Connect(function()
_0x6C71:Set(not _0x5528)
end)
_0x37D9(string.char(84,111,103,103,108,101), {text, _0xFFC2, _0xD032}, _0x6C71)
return _0x6C71
endfunction _0xCE93:CreateSlider(text, _0x4C84, max, _0xFFC2, _0xD032, step)
_0xD8BD(string.char(83,108,105,100,101,114), text)
step = (step and step > 0) and step or 1
local _0xA714 = _0xFFC2 or _0x4C84
local _0x7DAA = #(string.match(tostring(step),string.char(37,46,40,37,100,43,41,36)) or"")
local function _0xC940(number)
return tonumber(string.format(string.char(37,46).. _0x7DAA ..string.char(102), number))
end
local _0x45D0 = {}
local _0x0484 = true
local function _0x3C29(_0xD9FE)
for _0x620A, _0xA342 in ipairs(_0x45D0) do
if _0xA342 ~= _0xD9FE then
_0xA342:Set(_0xA714, true)
end
end
end
local _0x9AB8 = Instance.new(string.char(70,114,97,109,101))
_0x9AB8.Parent = _0x5456
_0x9AB8.BackgroundTransparency = 1
_0x9AB8.Size = UDim2.new(1, 0, 0, 48)
local _0x2624 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x9AB8)
_0x2624.PaddingLeft = UDim.new(0, 8)
_0x2624.PaddingRight = UDim.new(0, 8)
local _0xCB72 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xCB72.Parent = _0x9AB8
_0xCB72.BackgroundTransparency = 1
_0xCB72.Size = UDim2.new(1, -56, 0, 22)
_0xCB72.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0xCB72.Text = text
_0xCB72.TextColor3 = _0x0BA0.SubText
_0xCB72.TextSize = 12
_0xCB72.TextXAlignment = Enum.TextXAlignment.Left
local _0x9D24 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x9D24.Parent = _0x9AB8
_0x9D24.BackgroundColor3 = _0x0BA0.Element
_0x9D24.BorderSizePixel = 0
_0x9D24.ClearTextOnFocus = false
_0x9D24.Size = UDim2.new(0, 46, 0, 22)
_0x9D24.Position = UDim2.new(1, -46, 0, 0)
_0x9D24.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x9D24.Text = tostring(_0xA714)
_0x9D24.TextColor3 = _0x0BA0.Text
_0x9D24.TextSize = 11
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x9D24).CornerRadius = UDim.new(0, 6)
_0xC24A(_0x9D24, _0x0BA0.Stroke, 1)
local _0x23C6 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x23C6.Parent = _0x9AB8
_0x23C6.BackgroundTransparency = 1
_0x23C6.Size = UDim2.new(1, 0, 0, 20)
_0x23C6.Position = UDim2.new(0, 0, 1, -22)
_0x23C6.Text =""_0x23C6.AutoButtonColor = false
local _0x8C46 = Instance.new(string.char(70,114,97,109,101))
_0x8C46.Parent = _0x23C6
_0x8C46.BackgroundColor3 = Color3.fromRGB(42, 42, 58)
_0x8C46.BorderSizePixel = 0
_0x8C46.AnchorPoint = Vector2.new(0, 0.5)
_0x8C46.Position = UDim2.new(0, 0, 0.5, 0)
_0x8C46.Size = UDim2.new(1, 0, 0, 6)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8C46).CornerRadius = UDim.new(1, 0)
local _0x0C55 = Instance.new(string.char(70,114,97,109,101))
_0x0C55.Parent = _0x8C46
_0x0C55.BackgroundColor3 = Color3.new(1, 1, 1)
_0x0C55.BorderSizePixel = 0
local _0x51CF = (max == _0x4C84) and 0 or math.clamp((_0xA714 - _0x4C84) / (max - _0x4C84), 0, 1)
_0x0C55.Size = UDim2.new(_0x51CF, 0, 1, 0)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x0C55).CornerRadius = UDim.new(1, 0)
_0x8D96(_0x0C55, 0)
local _0xBBD1 = Instance.new(string.char(70,114,97,109,101))
_0xBBD1.Parent = _0x0C55
_0xBBD1.BackgroundColor3 = Color3.new(1, 1, 1)
_0xBBD1.BorderSizePixel = 0
_0xBBD1.AnchorPoint = Vector2.new(0.5, 0.5)
_0xBBD1.Size = UDim2.new(0, 12, 0, 12)
_0xBBD1.Position = UDim2.new(1, 0, 0.5, 0)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xBBD1).CornerRadius = UDim.new(1, 0)
_0xC24A(_0xBBD1, _0x6382, 2, 0)
local _0x0785 = false
_0x23C6.MouseEnter:Connect(function()
_0xC056(_0xBBD1, {Size = UDim2.new(0, 16, 0, 16)}, 0.12)
end)
_0x23C6.MouseLeave:Connect(function()
if not _0x0785 then
_0xC056(_0xBBD1, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
end
end)
local _0x6A21 = 0.1
local _0x9781 = 0
local _0x980E
local _0x3B8F = false
local function _0x16B9(newValue)
_0x9781 = os.clock()
if _0xD032 then
task.defer(_0xD032, newValue)
end
end
local function _0x3C93(newValue)
if not _0xD032 then
return
end
_0x980E = newValue
local _0x9FEA = os.clock() - _0x9781
if _0x9FEA >= _0x6A21 then
_0x980E = nil
_0x16B9(newValue)
elseif not _0x3B8F then
_0x3B8F = true
task.delay(_0x6A21 - _0x9FEA, function()
_0x3B8F = false
if _0x980E ~= nil then
local _0x702B = _0x980E
_0x980E = nil
_0x16B9(_0x702B)
end
end)
end
end
local function _0x299A()
if _0x980E ~= nil then
local _0x702B = _0x980E
_0x980E = nil
_0x16B9(_0x702B)
end
end
local function _0xF902(input, _0x1AFB, _0x9809)
local _0x740C = math.clamp((input.Position.X - _0x1AFB) / _0x9809, 0, 1)
local _0x147A = _0x4C84 + ((max - _0x4C84) * _0x740C)
local _0x24CC = math.clamp(_0xC940(_0x4C84 + math.floor((_0x147A - _0x4C84) / step + 0.5) * step), _0x4C84, max)
if _0x24CC ~= _0xA714 then
_0xA714 = _0x24CC
local _0x1F6B = (max == _0x4C84) and 0 or (_0x24CC - _0x4C84) / (max - _0x4C84)
_0x0C55.Size = UDim2.new(_0x1F6B, 0, 1, 0)
_0x9D24.Text = tostring(_0x24CC)
_0x3C93(_0x24CC)
_0x3C29()
_0x8C96()
end
end
local _0x7306
local _0x00F8
local function _0x6DBE()
_0x0785 = false
_0xC056(_0xBBD1, {Size = UDim2.new(0, 12, 0, 12)}, 0.12)
_0x299A()
if _0x7306 then
_0x7306:Disconnect()
_0x7306 = nil
end
if _0x00F8 then
_0x00F8:Disconnect()
_0x00F8 = nil
end
end
_0x23C6.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x0785 = true
local _0x1AFB = _0x23C6.AbsolutePosition.X
local _0x9809 = _0x23C6.AbsoluteSize.X
if _0x9809 <= 0 then
_0x6DBE()
return
end
_0xF902(input, _0x1AFB, _0x9809)
_0x7306 = _0xD885.InputChanged:Connect(function(changedInput)
if _0x0785 and (changedInput.UserInputType == Enum.UserInputType.MouseMovement or changedInput.UserInputType == Enum.UserInputType.Touch) then
_0xF902(changedInput, _0x1AFB, _0x9809)
end
end)
_0x00F8 = _0xD885.InputEnded:Connect(function(endedInput)
if endedInput.UserInputType == Enum.UserInputType.MouseButton1 or endedInput.UserInputType == Enum.UserInputType.Touch then
_0x6DBE()
end
end)
end
end)
_0x9D24.FocusLost:Connect(function()
local _0xEC8D = tonumber(_0x9D24.Text)
if _0xEC8D then
_0xEC8D = math.clamp(_0x4C84 + math.floor((_0xEC8D - _0x4C84) / step + 0.5) * step, _0x4C84, max)
local _0x740C = (max == _0x4C84) and 0 or (_0xEC8D - _0x4C84) / (max - _0x4C84)
_0xA714 = _0xEC8D
_0x0C55.Size = UDim2.new(_0x740C, 0, 1, 0)
_0x9D24.Text = tostring(_0xEC8D)
_0x980E = nil
_0x16B9(_0xEC8D)
_0x3C29()
_0x8C96()
else
_0x9D24.Text = tostring(_0xA714)
end
end)
local _0xD061 = {}function _0xD061:Set(newValue, silent, _0xD9FE)
newValue = tonumber(newValue)
if not newValue then
return
end
newValue = math.clamp(_0xC940(_0x4C84 + math.floor((newValue - _0x4C84) / step + 0.5) * step), _0x4C84, max)
if newValue == _0xA714 then
return
end
_0xA714 = newValue
local _0x740C = (max == _0x4C84) and 0 or (_0xA714 - _0x4C84) / (max - _0x4C84)
_0x0C55.Size = UDim2.new(_0x740C, 0, 1, 0)
_0x9D24.Text = tostring(_0xA714)
_0x3C29(_0xD9FE)
_0x8C96()
if not silent then
_0x980E = nil
_0x16B9(_0xA714)
end
end
function _0xD061:SetVisible(visible)
_0x0484 = visible
_0x9AB8.Visible = visible
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetVisible(visible)
end
end
function _0xD061:IsVisible()
return _0x0484
end
function _0xD061:Get()
return _0xA714
end
function _0xD061:_AddMirror(_0xA342)
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x37D9(string.char(83,108,105,100,101,114), {text, _0x4C84, max, _0xFFC2, _0xD032, step}, _0xD061)
return _0xD061
end
function _0xCE93:CreateKeybind(text, _0xFFC2, _0xD032)
_0xD8BD(string.char(75,101,121,98,105,110,100), text)
local _0xA582 = {}
local _0x2278 = _0xFFC2
local _0x595E = false
local _0x45D0 = {}
local _0xF450 = true
local _0x1C04 = Instance.new(string.char(70,114,97,109,101))
_0x1C04.Parent = _0x5456
_0x1C04.BackgroundTransparency = 1
_0x1C04.Size = UDim2.new(1, 0, 0, 34)
local _0x1DE8 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x1DE8.Parent = _0x1C04
_0x1DE8.BackgroundTransparency = 1
_0x1DE8.Position = UDim2.new(0, 8, 0, 0)
_0x1DE8.Size = UDim2.new(1, -120, 1, 0)
_0x1DE8.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x1DE8.Text = text
_0x1DE8.TextColor3 = _0x0BA0.SubText
_0x1DE8.TextSize = 12
_0x1DE8.TextXAlignment = Enum.TextXAlignment.Left
_0x1DE8.TextTruncate = Enum.TextTruncate.AtEnd
local _0x5E96 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x5E96.Parent = _0x1C04
_0x5E96.BackgroundColor3 = _0x0BA0.Element
_0x5E96.BorderSizePixel = 0
_0x5E96.AnchorPoint = Vector2.new(1, 0.5)
_0x5E96.Size = UDim2.new(0, 100, 0, 24)
_0x5E96.Position = UDim2.new(1, -8, 0.5, 0)
_0x5E96.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x5E96.TextSize = 11
_0x5E96.TextColor3 = _0x0BA0.Text
_0x5E96.AutoButtonColor = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x5E96).CornerRadius = UDim.new(0, 7)
local _0x5428 = _0xC24A(_0x5E96, _0x0BA0.Stroke, 1)
local function _0xCE4F()
_0x5E96.Text = _0x595E andstring.char(80,114,101,115,115,32,97,32,107,101,121,46,46,46)or (_0x2278 and _0x2278.Name orstring.char(78,111,110,101))
_0x5E96.TextColor3 = _0x595E and _0x6382 or _0x0BA0.Text
_0xC056(_0x5428, {Color = _0x595E and _0x6382 or _0x0BA0.Stroke}, 0.15)
end
_0xCE4F()
_0x5E96.MouseEnter:Connect(function()
if not _0x595E then
_0xC056(_0x5E96, {BackgroundColor3 = _0x0BA0.ElementHover}, 0.15)
end
end)
_0x5E96.MouseLeave:Connect(function()
_0xC056(_0x5E96, {BackgroundColor3 = _0x0BA0.Element}, 0.15)
end)
function _0xA582:Set(newKey, silent, _0xD9FE)
_0x2278 = newKey
_0xCE4F()
_0x8C96()
for _0x620A, _0xA342 in ipairs(_0x45D0) do
if _0xA342 ~= _0xD9FE then
_0xA342:Set(_0x2278, true)
end
end
if _0xD032 and not silent then
_0xD032(_0x2278)
end
end
function _0xA582:Get()
return _0x2278
end
function _0xA582:SetVisible(visible)
_0xF450 = visible
_0x1C04.Visible = visible
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetVisible(visible)
end
end
function _0xA582:IsVisible()
return _0xF450
end
function _0xA582:_AddMirror(_0xA342)
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x5E96.MouseButton1Click:Connect(function()
if _0x595E then
return
end
_0x595E = true
_0xB8BD = true
_0xCE4F()
local _0x22CB
_0x22CB = _0xD885.InputBegan:Connect(function(input)
if input.UserInputType ~= Enum.UserInputType.Keyboard then
return
end
_0x22CB:Disconnect()
_0x595E = false
task.delay(0.15, function()
_0xB8BD = false
end)
if input.KeyCode == Enum.KeyCode.Escape then
_0xCE4F()
return
end
_0xA582:Set(input.KeyCode)
end)
end)
_0x37D9(string.char(75,101,121,98,105,110,100), {text, _0xFFC2, _0xD032}, _0xA582)
return _0xA582
endfunction _0xCE93:CreateSubheader(text, _0xE4E3)
_0xD8BD(string.char(83,117,98,104,101,97,100,101,114), text)
local _0x6D46 = Instance.new(string.char(70,114,97,109,101))
_0x6D46.Name =string.char(83,117,98,104,101,97,100,101,114)_0x6D46.Parent = _0x5456
_0x6D46.BackgroundTransparency = 1
_0x6D46.Size = UDim2.new(1, 0, 0, _0xE4E3 and 34 or 22)
if _0xE4E3 then
local _0xDB2A = Instance.new(string.char(70,114,97,109,101))
_0xDB2A.Parent = _0x6D46
_0xDB2A.BackgroundColor3 = _0x0BA0.Stroke
_0xDB2A.BorderSizePixel = 0
_0xDB2A.Position = UDim2.new(0, 8, 0, 8)
_0xDB2A.Size = UDim2.new(1, -16, 0, 1)
end
local _0x76E8 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x76E8.Parent = _0x6D46
_0x76E8.BackgroundTransparency = 1
_0x76E8.Position = UDim2.new(0, 8, 0, _0xE4E3 and 16 or 4)
_0x76E8.Size = UDim2.new(1, -16, 0, 14)
_0x76E8.FontFace = _0x17C6(Enum.FontWeight.Bold)
_0x76E8.Text = string.upper(tostring(text))
_0x76E8.TextColor3 = _0x0BA0.Muted
_0x76E8.TextSize = 10
_0x76E8.TextXAlignment = Enum.TextXAlignment.Left
_0x37D9(string.char(83,117,98,104,101,97,100,101,114), {text, _0xE4E3}, nil)
return _0x6D46
endfunction _0xCE93:CreateButtonRow(items)
items = items or {}
local _0x8FA6 = math.max(1, #items)
_0xD8BD(string.char(66,117,116,116,111,110,82,111,119), _0x8FA6 ..string.char(32,98,117,116,116,111,110,115))
local _0x4425 = Instance.new(string.char(70,114,97,109,101))
_0x4425.Name =string.char(66,117,116,116,111,110,82,111,119)_0x4425.Parent = _0x5456
_0x4425.BackgroundTransparency = 1
_0x4425.Size = UDim2.new(1, 0, 0, 36)
local _0x459B = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x459B.Parent = _0x4425
_0x459B.FillDirection = Enum.FillDirection.Horizontal
_0x459B.SortOrder = Enum.SortOrder.LayoutOrder
_0x459B.Padding = UDim.new(0, 8)
for _0x27C9, _0x376C in ipairs(items) do
local _0xF032 = _0x376C[2]
local _0xE2CD = false
local _0x5F24 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x5F24.Parent = _0x4425
_0x5F24.LayoutOrder = _0x27C9
_0x5F24.BackgroundColor3 = _0x0BA0.Element
_0x5F24.BorderSizePixel = 0
_0x5F24.Size = UDim2.new(1 / _0x8FA6, -(8 * (_0x8FA6 - 1)) / _0x8FA6, 1, 0)
_0x5F24.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x5F24.Text = tostring(_0x376C[1])
_0x5F24.TextColor3 = _0x0BA0.SubText
_0x5F24.TextSize = 12
_0x5F24.TextTruncate = Enum.TextTruncate.AtEnd
_0x5F24.AutoButtonColor = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x5F24).CornerRadius = UDim.new(0, 8)
local _0x35E5 = _0xC24A(_0x5F24, _0x0BA0.Stroke, 1)
local _0x8AE4 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x5F24)
_0x8AE4.PaddingLeft = UDim.new(0, 8)
_0x8AE4.PaddingRight = UDim.new(0, 8)
_0x5F24.MouseEnter:Connect(function()
_0xE2CD = true
_0xC056(_0x5F24, {BackgroundColor3 = _0x0BA0.ElementHover, TextColor3 = _0x0BA0.Text}, 0.15)
_0xC056(_0x35E5, {Color = _0x0BA0.Accent}, 0.15)
end)
_0x5F24.MouseLeave:Connect(function()
_0xE2CD = false
_0xC056(_0x5F24, {BackgroundColor3 = _0x0BA0.Element, TextColor3 = _0x0BA0.SubText}, 0.15)
_0xC056(_0x35E5, {Color = _0x0BA0.Stroke}, 0.15)
end)
_0x5F24.MouseButton1Down:Connect(function()
_0xC056(_0x5F24, {BackgroundColor3 = _0x0BA0.Card}, 0.08)
end)
_0x5F24.MouseButton1Up:Connect(function()
_0xC056(_0x5F24, {BackgroundColor3 = _0xE2CD and _0x0BA0.ElementHover or _0x0BA0.Element}, 0.12)
end)
_0x5F24.MouseButton1Click:Connect(function()
if _0xF032 then
_0xF032()
end
end)
end
_0x37D9(string.char(66,117,116,116,111,110,82,111,119), {items}, nil)
return _0x4425
endfunction _0xCE93:CreateTextBox(text, _0x9B70, _0xD032)
_0xD8BD(string.char(84,101,120,116,66,111,120), text)
local _0xD588 = {}
local _0x45D0 = {}
local _0xDF92 = true
local _0x7233 = Instance.new(string.char(84,101,120,116,66,111,120))
_0x7233.Name =string.char(84,101,120,116,66,111,120)_0x7233.Parent = _0x5456
_0x7233.BackgroundColor3 = _0x0BA0.Element
_0x7233.BorderSizePixel = 0
_0x7233.Size = UDim2.new(1, 0, 0, 34)
_0x7233.ClearTextOnFocus = false
_0x7233.ClipsDescendants = true
_0x7233.FontFace = _0x17C6(Enum.FontWeight.Medium)
_0x7233.PlaceholderText = _0x9B70 or text
_0x7233.PlaceholderColor3 = _0x0BA0.Muted
_0x7233.Text =""_0x7233.TextColor3 = _0x0BA0.Text
_0x7233.TextSize = 12
_0x7233.TextXAlignment = Enum.TextXAlignment.Left
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x7233).CornerRadius = UDim.new(0, 8)
local _0xDCCA = _0xC24A(_0x7233, _0x0BA0.Stroke, 1)
local _0x627B = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x7233)
_0x627B.PaddingLeft = UDim.new(0, 12)
_0x627B.PaddingRight = UDim.new(0, 12)
_0x7233.Focused:Connect(function()
_0xC056(_0xDCCA, {Color = _0x6382}, 0.15)
end)
_0x7233.FocusLost:Connect(function()
_0xC056(_0xDCCA, {Color = _0x0BA0.Stroke}, 0.15)
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:Set(_0x7233.Text, true)
end
if _0xD032 then
_0xD032(_0x7233.Text)
end
end)
function _0xD588:Get()
return _0x7233.Text
end
function _0xD588:Set(newValue, silent, _0xD9FE)
newValue = tostring(newValue or"")
if newValue == _0x7233.Text then
return
end
_0x7233.Text = newValue
for _0x620A, _0xA342 in ipairs(_0x45D0) do
if _0xA342 ~= _0xD9FE then
_0xA342:Set(newValue, true)
end
end
if _0xD032 and not silent then
_0xD032(newValue)
end
end
function _0xD588:SetVisible(visible)
_0xDF92 = visible
_0x7233.Visible = visible
for _0x620A, _0xA342 in ipairs(_0x45D0) do
_0xA342:SetVisible(visible)
end
end
function _0xD588:IsVisible()
return _0xDF92
end
function _0xD588:_AddMirror(_0xA342)
table.insert(_0x45D0, _0xA342)
return function()
local _0x27C9 = table.find(_0x45D0, _0xA342)
if _0x27C9 then
table.remove(_0x45D0, _0x27C9)
end
end
end
_0x37D9(string.char(84,101,120,116,66,111,120), {text, _0x9B70, _0xD032}, _0xD588)
return _0xD588
end
return _0xCE93
end
return _0x1C86
end_0xC1B8 = _0x53F1:CreateTab(string.char(70,97,118,111,114,105,116,101,115), _0x73F7[string.char(115,116,97,114)],string.char(83,101,99,116,105,111,110,115,32,121,111,117,32,115,116,97,114,114,101,100), {Color = _0xD3C8})
_0xC1B8:_SetEmpty(true,string.char(78,111,32,102,97,118,111,114,105,116,101,115,32,121,101,116,32,45,32,99,108,105,99,107,32,116,104,101,32,115,116,97,114,32,111,110,32,97,110,121,32,115,101,99,116,105,111,110))
return _0x53F1
end
_0x0461.Icons = _0x73F7
return _0x0461
end)()
local _0xF396 = {}
local function _0x5373(inst)
local _0xCDF2 = {}
local _0x14F0 = inst and inst.Parent
while _0x14F0 do
if _0x14F0:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) then
table.insert(_0xCDF2, { _0x7490 = _0x14F0, wasEnabled = _0x14F0.ScrollingEnabled })
_0x14F0.ScrollingEnabled = false
end
_0x14F0 = _0x14F0.Parent
end
return _0xCDF2
end
local function _0x630F(_0xCDF2)
if not _0xCDF2 then return end
for _0x620A, _0x0245 in ipairs(_0xCDF2) do
pcall(function()
if _0x0245.frame and _0x0245.frame.Parent then
_0x0245.frame.ScrollingEnabled = _0x0245.wasEnabled
end
end)
end
end
local function _0xCBEE(_0x7490, targetX, targetY)
local _0xED4E = _0x7A44()
local _0x52AE = _0x7490.AbsoluteSize.X
local _0x7AC1 = _0x7490.AbsoluteSize.Y
if _0x52AE <= 0 then _0x52AE = _0x7490.Size.X.Offset end
if _0x7AC1 <= 0 then _0x7AC1 = _0x7490.Size.Y.Offset end
local _0xE038 = math.max(0, _0xED4E.X - _0x52AE)
local _0x66F1 = math.max(0, _0xED4E.Y - _0x7AC1)
return UDim2.new(0, math.clamp(targetX, 0, _0xE038), 0, math.clamp(targetY, 0, _0x66F1))
end
local _0xE40D = setmetatable({}, { __mode =string.char(107)})
_0xF396._dragStateMap = _0xE40D
function _0xF396:attachDragHandle(handle, _0x45DB)
if not handle or not _0x45DB then return end
local _0xEB28 = _0xE40D[_0x45DB]
if not _0xEB28 then
_0xEB28 = {
_0x0785 = false,
dragInput = nil,
_0x5CF0 = false,
_0x2A33 = _0x45DB.Position,
_0xD71D = Vector3.new(),
savedScrolls = nil
}
_0xE40D[_0x45DB] = _0xEB28
_0xF396:connection(_0xD885.InputChanged, function(input)
if not _0xEB28.dragging or _0xF396._sliderDragging then return end
if _0xEB28.isTouch then
if input ~= _0xEB28.dragInput and input.UserInputType ~= Enum.UserInputType.Touch then
return
end
else
if input.UserInputType ~= Enum.UserInputType.MouseMovement then
return
end
end
local _0x1F29 = input.Position.X - _0xEB28.startInput.X
local _0x3493 = input.Position.Y - _0xEB28.startInput.Y
_0x45DB.Position = _0xCBEE(
_0x45DB,
_0xEB28.startPos.X.Offset + _0x1F29,
_0xEB28.startPos.Y.Offset + _0x3493
)
if _0xF396 and _0xF396.close_element then
pcall(function() _0xF396:close_element() end)
end
end)
_0xF396:connection(_0xD885.InputEnded, function(input)
if not _0xEB28.dragging then return end
local _0x2B36 = (_0xEB28.isTouch and (input == _0xEB28.dragInput or input.UserInputType == Enum.UserInputType.Touch))
or (not _0xEB28.isTouch and input.UserInputType == Enum.UserInputType.MouseButton1)
if _0x2B36 then
_0xEB28.dragging = false
_0xEB28.dragInput = nil
_0x630F(_0xEB28.savedScrolls)
_0xEB28.savedScrolls = nil
end
end)
end
handle.InputBegan:Connect(function(input)
if _0xF396._sliderDragging then return end
local _0x5CF0 = input.UserInputType == Enum.UserInputType.Touch
local _0xB2FF = input.UserInputType == Enum.UserInputType.MouseButton1
if not _0x5CF0 and not _0xB2FF then return end
_0xEB28.dragging = true
_0xEB28.isTouch = _0x5CF0
_0xEB28.dragInput = _0x5CF0 and input or nil
_0xEB28.startInput = input.Position
_0xEB28.startPos = _0x45DB.Position
if _0x5CF0 then
_0xEB28.savedScrolls = _0x5373(_0x45DB)
end
end)
end
function _0xF396:draggify(_0x7490)
_0xF396:attachDragHandle(_0x7490, _0x7490)
end
function _0xF396:resizify(_0x7490)
local _0x6A2F = _0xD885.TouchEnabled and 24 or 12
local _0x7EF5 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x7EF5.Name =string.char(65,74,82,101,115,105,122,101,71,114,105,112)_0x7EF5.Position = UDim2.new(1, -_0x6A2F, 1, -_0x6A2F)
_0x7EF5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_0x7EF5.Size = UDim2.new(0, _0x6A2F, 0, _0x6A2F)
_0x7EF5.BorderSizePixel = 0
_0x7EF5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_0x7EF5.Parent = _0x7490
_0x7EF5.BackgroundTransparency = 1
_0x7EF5.Text =""_0x7EF5.ZIndex = 50
local _0xB973 = false
local _0x7C86 = nil
local _0x3F7E = false
local _0x2BF5 = _0x7490.Size
local _0xD71D = Vector3.new()
local _0x420A = math.min(_0x7490.Size.X.Offset > 0 and _0x7490.Size.X.Offset or 480, 480)
local _0x339B = math.min(_0x7490.Size.Y.Offset > 0 and _0x7490.Size.Y.Offset or 320, 320)
_0x7EF5.InputBegan:Connect(function(input)
local _0x5CF0 = input.UserInputType == Enum.UserInputType.Touch
local _0xB2FF = input.UserInputType == Enum.UserInputType.MouseButton1
if not _0x5CF0 and not _0xB2FF then return end
_0xB973 = true
_0x3F7E = _0x5CF0
_0x7C86 = _0x5CF0 and input or nil
_0xD71D = input.Position
_0x2BF5 = _0x7490.Size
end)
_0xF396:connection(_0xD885.InputChanged, function(input)
if not _0xB973 then return end
if _0x3F7E then
if input ~= _0x7C86 and input.UserInputType ~= Enum.UserInputType.Touch then return end
else
if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
end
local _0xED4E = _0x7A44()
local _0xFF4D = math.max(_0x420A, _0xED4E.X - 12)
local _0xBBEB = math.max(_0x339B, _0xED4E.Y - 12)
_0x7490.Size = UDim2.new(
_0x2BF5.X.Scale,
math.clamp(_0x2BF5.X.Offset + (input.Position.X - _0xD71D.X), _0x420A, _0xFF4D),
_0x2BF5.Y.Scale,
math.clamp(_0x2BF5.Y.Offset + (input.Position.Y - _0xD71D.Y), _0x339B, _0xBBEB)
)
end)
_0xF396:connection(_0xD885.InputEnded, function(input)
if not _0xB973 then return end
if (_0x3F7E and (input == _0x7C86 or input.UserInputType == Enum.UserInputType.Touch))
or (not _0x3F7E and input.UserInputType == Enum.UserInputType.MouseButton1) then
_0xB973 = false
_0x7C86 = nil
end
end)
end
local _0x6BCA
local _0x31CF
local _0x5C78 = function() end
local _0xFFA3
local _0xFC75
local _0x34D7
local _0x50EF
local _0x6981 = false
local function _0x40FA()
if _0x6981 then return end
local _0xCDD8 = (_0x31CF and _0x31CF.CurrentProfile) orstring.char(68,101,102,97,117,108,116)if _0xFFA3 then
pcall(_0xFFA3, _0xCDD8)
elseif getgenv().AJ_HUB_SAVE_CONFIG then
pcall(getgenv().AJ_HUB_SAVE_CONFIG, _0xCDD8)
end
end
getgenv().AJ_HUB_TRIGGER_AUTOSAVE = _0x40FA
local function _0x8A65(options)
if type(options) ~=string.char(116,97,98,108,101)then return end
local _0xABA6 = options.callback
options.callback = function(...)
if _0xABA6 then
pcall(_0xABA6, ...)
end
_0x40FA()
end
end
local function _0xA29D(_0x2278, _0x3A18)
if not _0x6BCA then return end
_0x6BCA[_0x2278] = _0x3A18
if _0x3A18 then
local _0x3CFF = {string.char(65,117,116,111,74,111,105,110,83,116,111,114,121),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,83,116,111,114,121),string.char(74,111,105,110,76,97,115,116,65,99,116),string.char(65,117,116,111,74,111,105,110,76,101,103,101,110,100),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,76,101,103,101,110,100),string.char(65,117,116,111,74,111,105,110,82,97,105,100),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,82,97,105,100),string.char(65,117,116,111,74,111,105,110,77,97,110,115,105,111,110),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,77,97,110,115,105,111,110),string.char(65,117,116,111,74,111,105,110,65,114,116,105,102,97,99,116),string.char(65,117,116,111,74,111,105,110,67,104,97,108,108,101,110,103,101),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,67,104,97,108,108,101,110,103,101),string.char(65,117,116,111,74,111,105,110,68,97,105,108,121,67,104,97,108,108,101,110,103,101),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,68,97,105,108,121,67,104,97,108,108,101,110,103,101),string.char(65,117,116,111,74,111,105,110,83,117,109,109,101,114),string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,83,117,109,109,101,114)}
for _0x620A, otherKey in ipairs(_0x3CFF) do
if otherKey ~= _0x2278 then
_0x6BCA[otherKey] = false
end
end
end
if _0x5C78 then
pcall(_0x5C78)
end
_0x40FA()
end;(function()
_0xF396.flags = {}
_0xF396.config_flags = {}
_0xF396.current_open = nil
_0xF396._sliderDragging = false
_0xF396._connections = {}
_0xF396._pageByName = {}
_0xF396._elements = {}
_0xF396._tabCounter = 0
function _0xF396:connection(signal, _0xD032)
local _0x743B = signal:Connect(_0xD032)
table.insert(self._connections, _0x743B)
return _0x743B
end
function _0xF396:update_theme() end
function _0xF396:close_element() end
function _0xF396:tween(_0x0030, properties, duration)
local _0x2961 = _0x2563:Create(_0x0030, TweenInfo.new(duration or 0.2), properties)
_0x2961:Play()
return _0x2961
endfunction _0xF396:convert_enum(_0xA714)
if typeof(_0xA714) ==string.char(69,110,117,109,73,116,101,109)then
return _0xA714
end
if type(_0xA714) ~=string.char(115,116,114,105,110,103)then
return nil
end
local _0x0B53 = string.match(_0xA714,string.char(40,91,37,119,95,93,43,41,36))
if not _0x0B53 then
return nil
end
for _0x620A, enumType in ipairs({Enum.KeyCode, Enum.UserInputType}) do
local _0xCA46, _0x376C = pcall(function()
return enumType[_0x0B53]
end)
if _0xCA46 and typeof(_0x376C) ==string.char(69,110,117,109,73,116,101,109)then
return _0x376C
end
end
return nil
end
_0xF396.notifications = {}
function _0xF396.notifications:create_notification(options)
options = options or {}
local _0x075B = _0xF396._hub
if _0x075B then
_0x075B:Notify(tostring(options.name orstring.char(65,74,32,72,85,66)), tostring(options.info or options.text or""),
tonumber(options.time or options.duration) or 4)
end
end
function _0xF396:unload_menu()
for _0x620A, _0x743B in ipairs(self._connections) do
pcall(function()
_0x743B:Disconnect()
end)
end
table.clear(self._connections)
if self._hub then
pcall(function()
self._hub:Destroy()
end)
self._hub = nil
end
if self.other then
pcall(function()
self.other:Destroy()
end)
self.other = nil
end
endlocal function _0x75B3(_0xD032)
return function(...)
if _0xD032 then
pcall(_0xD032, ...)
end
_0x40FA()
end
endlocal function _0xDCBA(_0x0030)
return setmetatable({}, {
__newindex = function(_0x620A, _0x2278, _0xA714)
if _0x2278 ==string.char(86,105,115,105,98,108,101)and _0x0030.SetVisible then
_0x0030:SetVisible(_0xA714 and true or false)
end
end,
__index = function(_0x620A, _0x2278)
if _0x2278 ==string.char(86,105,115,105,98,108,101)and _0x0030.IsVisible then
return _0x0030:IsVisible()
end
return nil
end,
})
end
local function _0xDCAD(items)
local _0x1008 = {}
for _0x27C9, _0x376C in ipairs(items or {}) do
_0x1008[_0x27C9] = tostring(_0x376C)
end
return _0x1008
end
local function _0x05B2(section, sectionName)
local _0xF12D = {items = {elements = section:GetContent()}}local function _0xE7A0(_0x0B53, _0x81D4)
_0xF396._elements[tostring(sectionName) ..string.char(47).. tostring(_0x0B53)] = _0x81D4
return _0x81D4
end
function _0xF12D:toggle(options)
options = options or {}
local _0xDA40 = options.default
if _0xDA40 == nil then
_0xDA40 = options.enabled
end
local _0xC259 = section:CreateToggle(tostring(options.name orstring.char(84,111,103,103,108,101)), _0xDA40 == true, _0x75B3(options.callback))
local _0x81D4 = {_0x2A98 = options.flag, items = {_0xC259 = _0xDCBA(_0xC259)}}
_0x81D4.set = function(_0xA714)
_0xC259:Set(_0xA714 == true)
end
_0x81D4.set_silent = function(_0xA714)
_0xC259:Set(_0xA714 == true, true)end
_0x81D4.get = function()
return _0xC259:Get()
end
return _0xE7A0(options.name, _0x81D4)
end
function _0xF12D:dropdown(options)
options = options or {}
local _0x0B53 = tostring(options.name orstring.char(68,114,111,112,100,111,119,110))
local _0x1008 = _0xDCAD(options.items or options.options or options.content)
local _0x81D4 = {_0x2A98 = options.flag, items = {}}
if options.multi thenlocal _0xAB11 = {}
for _0x620A, optionName in ipairs(_0x1008) do
_0xAB11[optionName] = true
end
local function _0xC7A6(_0x0B4F)
if type(_0x0B4F) ==string.char(115,116,114,105,110,103)then
_0x0B4F = {_0x0B4F}
end
local _0x136E = {}
for _0x620A, _0xA714 in ipairs(_0xDCAD(_0x0B4F)) do
if _0xAB11[_0xA714] then
_0x136E[#_0x136E + 1] = _0xA714
end
end
return _0x136E
end
local _0xFFC2 = _0xC7A6(options.default)
local _0xD032 = _0x75B3(options.callback)
local _0xE190 = section:CreateMultiDropdown(_0x0B53, _0x1008, _0xFFC2, function(selection)
_0xD032(_0xC7A6(selection))
end)
_0x81D4.multi_items = _0xFFC2
_0x81D4.set = function(_0xA714)
_0xE190:Set(_0xC7A6(_0xA714))
end
_0x81D4.set_silent = function(_0xA714)
_0xE190:Set(_0xC7A6(_0xA714), true)
end
_0x81D4.get = function()
return _0xE190:Get()
end
_0x81D4.refresh_options = function(_0x620A, newItems)
local _0xC5F9 = _0xDCAD(newItems)
table.clear(_0xAB11)
for _0x620A, optionName in ipairs(_0xC5F9) do
_0xAB11[optionName] = true
end
_0xE190:SetOptions(_0xC5F9)
end
_0x81D4.items.dropdown = _0xDCBA(_0xE190)
return _0xE7A0(options.name, _0x81D4)
end
local _0xFFC2 = options.default
if _0xFFC2 ~= nil then
_0xFFC2 = tostring(_0xFFC2)
end
local _0xE190 = section:CreateDropdown(_0x0B53, _0x1008, _0xFFC2, _0x75B3(options.callback), true)
_0x81D4.set = function(_0xA714)
_0xE190:Set(tostring(_0xA714))
end
_0x81D4.set_silent = function(_0xA714)
_0xE190:Set(tostring(_0xA714), true)
end
_0x81D4.get = function()
return _0xE190:Get()
end
_0x81D4.refresh_options = function(_0x620A, newItems)
_0xE190:SetOptions(_0xDCAD(newItems))
end
_0x81D4.items.dropdown = _0xDCBA(_0xE190)
return _0xE7A0(options.name, _0x81D4)
end
function _0xF12D:slider(options)
options = options or {}
local _0x4C84 = options.min or 0
local _0x0B53 = tostring(options.name orstring.char(83,108,105,100,101,114))
if options.suffix and options.suffix ~=""then
_0x0B53 = _0x0B53 ..string.char(32,40).. tostring(options.suffix) ..string.char(41)end
local _0x3EAF = section:CreateSlider(_0x0B53, _0x4C84, options.max or 100, options.default or _0x4C84,
_0x75B3(options.callback), options.interval or options.step or 1)
local _0x81D4 = {_0x2A98 = options.flag, items = {_0x3EAF = _0xDCBA(_0x3EAF)}}
_0x81D4.set = function(_0xA714)
_0x3EAF:Set(_0xA714)
end
_0x81D4.set_silent = function(_0xA714)
_0x3EAF:Set(_0xA714, true)
end
_0x81D4.get = function()
return _0x3EAF:Get()
end
return _0xE7A0(options.name, _0x81D4)
end
function _0xF12D:button(options)
options = options or {}
local _0x92B5 = section:CreateButton(tostring(options.name orstring.char(66,117,116,116,111,110)), function()
if options.callback then
options.callback()
end
end)
return {items = {button_element = _0xDCBA(_0x92B5)}}
end
function _0xF12D:label(options)
options = options or {}
local _0x76E8 = section:CreateLabel(tostring(options.name or""))
return {items = {_0x0B53 = _0x76E8}}
end
function _0xF12D:textbox(options)
options = options or {}
local _0x2A98 = options.flag
if options.name then
section:CreateLabel(tostring(options.name))
end
local _0xD032 = _0x75B3(options.callback)
local _0x7233 = section:CreateTextBox(tostring(options.name orstring.char(84,101,120,116)), options.placeholder orstring.char(84,121,112,101,32,104,101,114,101,46,46,46), function(_0xA714)
if _0x2A98 then
_0xF396.flags[_0x2A98] = _0xA714
end
_0xD032(_0xA714)
end)
local _0xFFC2 = options.default ~= nil and tostring(options.default) or""if _0xFFC2 ~=""then
_0x7233:Set(_0xFFC2, true)
end
if _0x2A98 then
_0xF396.flags[_0x2A98] = _0xFFC2
_0xF396.config_flags[_0x2A98] = function(_0xA714)
_0x7233:Set(tostring(_0xA714 or""), true)
_0xF396.flags[_0x2A98] = tostring(_0xA714 or"")
end
end
return {_0x2A98 = _0x2A98, items = {}, _0xCF26 = function(_0xA714) _0x7233:Set(tostring(_0xA714 or""), true) end}
endfunction _0xF12D:colorpicker()
return {items = {}, _0xCF26 = function() end}
end
function _0xF12D:keybind()
return {items = {}, _0xCF26 = function() end}
end
return _0xF12D
end
function _0xF396:window(properties)
properties = properties or {}
local _0x075B = _0xBE2B:CreateWindow(tostring(properties.name orstring.char(65,74,32,72,85,66)))
_0x075B.SaveOnlyTabs = {[string.char(83,99,114,105,112,116,32,83,101,116,116,105,110,103,115)] = true}_0xF396._hub = _0x075B
_0x075B:CreateTabCategory(string.char(65,78,73,77,69,32,65,68,86,69,78,84,85,82,69,83), 5)_0xF396.items = _0x075B:GetScreenGui()
_0xF396.items.Name =string.char(65,74,95,72,85,66,95,83,67,82,69,69,78,95,71,85,73)_0xF396.items:SetAttribute(string.char(65,74,95,72,85,66), true)
local _0x166C = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x166C.Name =string.char(65,74,95,72,85,66,95,79,84,72,69,82,95,71,85,73)_0x166C.ResetOnSpawn = false
_0x166C:SetAttribute(string.char(65,74,95,72,85,66), true)
_0x166C.Parent = _0x0F73()
_0xF396.other = _0x166C
local _0x85D5 = {items = {}}
_0x85D5.toggle_menu = function(_0x5528)
_0x075B:SetVisible(_0x5528)
end
function _0x85D5:seperator() end
function _0x85D5:tab(tabProperties)
tabProperties = tabProperties or {}
local _0xA3F2 = tabProperties.tabs
if type(_0xA3F2) ~=string.char(116,97,98,108,101)or #_0xA3F2 == 0 then
_0xA3F2 = {tabProperties.name orstring.char(84,97,98)}
end
local _0x3FBD = #_0xA3F2 == 1
local function _0x9FC1(_0xF112)
local _0x123C = (string.gsub(tostring(_0xF112 or""),string.char(94,114,98,120,97,115,115,101,116,105,100,58,47,47),""))
if _0x123C ==""then
_0x123C = _0xBE2B.Icons[string.char(115,101,116,116,105,110,103,115)]
end
return _0x123C
endlocal _0x1199 = tabProperties.merge
local _0xFF71 = {}
for _0x27C9, subName in ipairs(_0xA3F2) do
local _0xC86E = (_0x1199 and _0x1199[_0x27C9]) or (_0x3FBD and (tabProperties.name or subName) or subName)
local _0xFA7F = _0xF396._pageByName[_0xC86E]
if not _0xFA7F then
_0xF396._tabCounter = _0xF396._tabCounter + 1
local _0xBA7F = (tabProperties.order and tabProperties.order[_0x27C9]) or (_0xF396._tabCounter * 10)
local _0xFD7E = {Order = _0xBA7F, Color = tabProperties.accent, _0x35EE = tabProperties.badge, Sunrays = tabProperties.sunrays}
local _0xC314 = tabProperties.description
if _0xC314 == nil and tabProperties.name and tabProperties.name ~= _0xC86E then
_0xC314 = tabProperties.name
end
local _0x123C = _0x9FC1((tabProperties.icons and tabProperties.icons[_0x27C9]) or tabProperties.icon)
local _0xA2F8 = _0x075B:CreateTab(_0xC86E, _0x123C, _0xC314, nil, _0xFD7E)
_0xFA7F = {_columns = 0}
function _0xFA7F:column(columnProperties)
self._columns = self._columns + 1
local _0xA31A = columnProperties and columnProperties.side
if not _0xA31A then
_0xA31A = (self._columns % 2 == 1) andstring.char(76,101,102,116)orstring.char(82,105,103,104,116)end
local _0x95DD = {}
function _0x95DD:section(sectionProperties)
sectionProperties = sectionProperties or {}
return _0x05B2(_0xA2F8:CreateSection(tostring(sectionProperties.name orstring.char(83,101,99,116,105,111,110)), _0xA31A), sectionProperties.name orstring.char(83,101,99,116,105,111,110))
end
return _0x95DD
end
_0xF396._pageByName[_0xC86E] = _0xFA7F
end
_0xFF71[#_0xFF71 + 1] = _0xFA7F
end
return unpack(_0xFF71)
end
return _0x85D5
end
end)()
_0x6BCA = {
AutoPlaceEnabled = false,
PlaceStickToPlayers = false,
AutoEquipPreset = false,
TeamPreset = {},
PathPercentage = 30,
PlacementSpacing = 2.0,PlaceAnywhere = false,
UseCustomPlacementArea = false,
CustomPlacementAreas = {},
AdvancedLanes = false,
FlankSide =string.char(66,111,116,104,32,83,105,100,101,115),
ShowPlaceArea = false,
ShowNextPlacement = false,
FarmPathPercentage = 85,
UpgradeFarmsFirst = false,
SmartFarmUpgrade = false,
AutoUpgradeEnabled = false,
GlobalMaxUpgrades = 15,
UpgradeInterval = 0.25,
PlacementInterval = 0.3,
PhoenixReincarnate = false,
AutoAbilitiesEnabled = false,
AbilityMode =string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121),
AbilityStartWave = 1,
BossDetectionRange = 75,
AbilityInterval = 0.35,
AntiPunishments = false,
AntiPunishment = false,
AutoLoad = false,
AutoLoadUrl =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,97,110,116,105,104,121,112,101,67,77,47,65,65,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,65,74,72,85,66,46,108,117,97),
AutoStart = false,
AutoWaveSkip = false,
AutoReplay = false,
AutoDismissResults = false,AutoNextStory = false,
AutoNextRoom = false,
AutoNextPortal = false,
LastPortalItemId ="",
LastPortalName ="",
AutoLeave = false,
AutoBuffWendy = false,
AutoBuffCommander = false,
AutoGriffith = false,
AutoGriffithWave = 1,
MenuAccent = { R = 183, G = 176, B = 205, Hex =string.char(66,55,66,48,67,68)},
MenuBind = { _0x2278 =string.char(78,79,78,69), _0x5A1E =string.char(84,111,103,103,108,101), _0x5C16 = true },
AutoFindMatchSummer = false,
AutoJoinSummer = false,
SummerSkipMap =string.char(78,111,110,101),
SummerSkipMaps = {},
SummerSkipWeatherOpt =string.char(78,111,110,101),
SummerSkipWeather = {},
AutoClaimMapBoard = false,
AutoEventQuests = false,
SummerLeaveLowLevel = false,
SummerLowLevelUnder = 10,
SummerLeaveWhenFound = 1,
SummerLeaveFewPlayers = false,
SummerLeaveUnder = 5,
AutoBuyMerchant = false,
MerchantItem =string.char(65,108,108),
MerchantItems = {string.char(65,108,108)},
KeepSummerPearls = 0,
KeepGems = 0,
AutoPickCards = false,
PrimaryTakeCard =string.char(65,116,116,97,99,107,32,68,97,109,97,103,101),
TakeCards = {string.char(83,117,109,109,101,114,32,80,101,97,114,108,115),string.char(65,116,116,97,99,107),string.char(82,97,110,103,101),string.char(67,111,111,108,100,111,119,110),string.char(66,111,115,115,32,68,97,109,97,103,101)},
TakeCardsPriority = {},
PrimaryAvoidCard =string.char(80,104,121,115,105,99,97,108,32,82,101,115,105,115,116),
AvoidCards = {string.char(80,104,121,115,105,99,97,108,32,82,101,115,105,115,116),string.char(77,97,103,105,99,32,82,101,115,105,115,116),string.char(69,110,101,109,121,32,82,101,103,101,110),string.char(69,110,101,109,121,32,83,112,101,101,100),string.char(69,110,101,109,121,32,72,101,97,108,116,104)},
AvoidCardsPriority = {},
WebhookEnabled = false,
WebhookUrl ="",
WebhookPingSecret = false,
AutoSummonEnabled = false,
AutoSummonBanner =string.char(83,117,109,109,101,114,50,48,50,54),
AutoSummonType =string.char(49,48,120),
AutoSummonSkipAnim = false,
AutoSummonDelay = 0.5,
AutoSummonSellUnits = false,
AutoSummonSellUnitRarities = {string.char(82,97,114,101),string.char(69,112,105,99)},
AutoSummonSellSkins = false,
AutoSummonSellSkinRarities = {string.char(82,97,114,101),string.char(69,112,105,99)},
AutoSummonKeepShiny = false,
AutoPartyEnabled = false,
PartyAutoInvite = false,
PartyAutoAccept = false,
PartyMainUser ="",
PartyAltUsers ="",
PartyWaitForMembers = false,
BestForEventCurrency = false,
DontShowDiscordPrompt = false,
HybridGround =string.char(78,111,110,101),
HybridHill =string.char(78,111,110,101),
StoryWorld =string.char(80,108,97,110,101,116,32,71,114,101,101,110,105,101),
StoryAct =string.char(65,99,116,32,49),
StoryDifficulty =string.char(78,111,114,109,97,108),
StoryFriendsOnly = false,
AutoJoinStory = false,
AutoFindMatchStory = false,
JoinLastAct = false,
WorldSkip = false,
LegendStage =string.char(77,97,103,105,99,32,72,105,108,108,115,32,40,69,108,102,32,73,110,118,97,115,105,111,110,41),
LegendAct =string.char(65,99,116,32,49),
AutoJoinLegend = false,
AutoFindMatchLegend = false,
RaidWorld =string.char(67,117,114,114,101,110,116,32,82,97,105,100),
RaidAct =string.char(65,99,116,32,49),
AutoJoinRaid = false,
AutoFindMatchRaid = false,
ArtifactJoinMode =string.char(70,105,110,100,32,77,97,116,99,104),
AutoJoinArtifact = false,
AutoClaimArtifactRewards = false,
MansionRoom = 1,
MansionDifficulty =string.char(72,97,114,100),
AutoJoinMansion = false,
JoinLastMansionRoom = false,
AutoFindMatchMansion = false,
ChallengeRewardFilter =string.char(65,108,108,32,47,32,65,110,121),
AutoJoinChallenge = false,
AutoFindMatchChallenge = false,
AutoJoinDailyChallenge = false,
AutoFindMatchDailyChallenge = false,
UseCustomPlacementOrder = false,
AutoPlaySets = {},AutoPlaySetOrder = {},
ActiveAutoPlaySet =string.char(68,101,102,97,117,108,116),
AutoSelectSetByTeam = false,
GlobalTargetPriority =string.char(65,117,116,111),
PlacementOrder = {1, 3, 6, 5, 2, 4},
SlotUpgradePriority = {[1] = 1, [2] = 2, [3] = 3, [4] = 3, [5] = 3, [6] = 3},SlotPlacement = {
[1] = true,
[2] = true,
[3] = true,
[4] = true,
[5] = true,
[6] = true,
},
SlotLimits = {
[1] = 6,
[2] = 6,
[3] = 6,
[4] = 6,
[5] = 6,
[6] = 6,
},
SlotMaxUpgrades = {
[1] = 15,
[2] = 15,
[3] = 15,
[4] = 15,
[5] = 15,
[6] = 15,
},
UnitCustomSettings = {
[1] = { Amount = 6, MaxUpgrade = 15, PlaceWave = 1, CustomPath = 0, Target =string.char(68,101,102,97,117,108,116), Ability =string.char(68,101,102,97,117,108,116), AbilityWave = 1, Reincarnate = false, IdealLoop = false, AutoGriffith = false, AutoGriffithWave = 1 },
[2] = { Amount = 6, MaxUpgrade = 15, PlaceWave = 1, CustomPath = 0, Target =string.char(68,101,102,97,117,108,116), Ability =string.char(68,101,102,97,117,108,116), AbilityWave = 1, Reincarnate = false, IdealLoop = false, AutoGriffith = false, AutoGriffithWave = 1 },
[3] = { Amount = 6, MaxUpgrade = 15, PlaceWave = 1, CustomPath = 0, Target =string.char(68,101,102,97,117,108,116), Ability =string.char(68,101,102,97,117,108,116), AbilityWave = 1, Reincarnate = false, IdealLoop = false, AutoGriffith = false, AutoGriffithWave = 1 },
[4] = { Amount = 6, MaxUpgrade = 15, PlaceWave = 1, CustomPath = 0, Target =string.char(68,101,102,97,117,108,116), Ability =string.char(68,101,102,97,117,108,116), AbilityWave = 1, Reincarnate = false, IdealLoop = false, AutoGriffith = false, AutoGriffithWave = 1 },
[5] = { Amount = 6, MaxUpgrade = 15, PlaceWave = 1, CustomPath = 0, Target =string.char(68,101,102,97,117,108,116), Ability =string.char(68,101,102,97,117,108,116), AbilityWave = 1, Reincarnate = false, IdealLoop = false, AutoGriffith = false, AutoGriffithWave = 1 },
[6] = { Amount = 6, MaxUpgrade = 15, PlaceWave = 1, CustomPath = 0, Target =string.char(68,101,102,97,117,108,116), Ability =string.char(68,101,102,97,117,108,116), AbilityWave = 1, Reincarnate = false, IdealLoop = false, AutoGriffith = false, AutoGriffithWave = 1 },
},
}
local function _0x5E5D()
local _0x6B3F = _0xD5C8 or game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
local _0xD015 = (_0x6B3F and _0x6B3F.UserId and _0x6B3F.UserId > 0) and tostring(_0x6B3F.UserId) orstring.char(48)local _0xCF95 = (_0x6B3F and _0x6B3F.Name and #_0x6B3F.Name > 0) and _0x6B3F.Name orstring.char(85,110,107,110,111,119,110)local _0x8B04 = _0xCF95:gsub(string.char(91,94,37,119,95,37,45,93),"")
return _0xD015, _0x8B04, _0xCF95
end
local function _0x428E()
pcall(function()
if makefolder and isfolder then
if not isfolder(string.char(65,74,95,72,85,66)) then makefolder(string.char(65,74,95,72,85,66)) end
if not isfolder(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115)) then makefolder(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115)) end
end
end)
end
local function _0xCC4D(profileName)
local _0xD015, _0x8B04 = _0x5E5D()
_0x428E()
if profileName and #profileName > 0 and profileName ~=string.char(68,101,102,97,117,108,116)then
local _0x4E76 = profileName:gsub(string.char(91,94,37,119,95,37,45,93),"")
return string.format(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115,47,37,115,95,37,115,95,37,115,46,106,115,111,110), _0x8B04, _0xD015, _0x4E76)
end
return string.format(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115,47,37,115,95,37,115,46,106,115,111,110), _0x8B04, _0xD015)
end
local function _0x75DC()
local _0xD015, _0x8B04 = _0x5E5D()
local _0x43BD = string.format(string.char(37,115,95,37,115), _0x8B04, _0xD015)
local _0x8918 = {string.char(68,101,102,97,117,108,116)}
pcall(function()
if listfiles and isfolder and isfolder(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115)) then
for _0x620A, f in ipairs(listfiles(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115))) do
local _0x61E3 = f:match(string.char(40,91,94,47,92,93,43,41,37,46,106,115,111,110,36))
if _0x61E3 then
if _0x61E3 == _0x43BD then
elseif _0x61E3:sub(1, #_0x43BD + 1) == _0x43BD ..string.char(95)then
local _0x9C07 = _0x61E3:sub(#_0x43BD + 2)
if #_0x9C07 > 0 and not table.find(_0x8918, _0x9C07) then
table.insert(_0x8918, _0x9C07)
end
end
end
end
end
end)
return _0x8918
end
function deleteAccountConfig(profileName)
if not profileName or profileName ==string.char(68,101,102,97,117,108,116)then return false end
local _0x3030 = _0xCC4D(profileName)
if delfile and isfile and isfile(_0x3030) then
pcall(function() delfile(_0x3030) end)
return true
end
return false
end
local function _0x22E9(tbl)
if type(tbl) ~=string.char(116,97,98,108,101)then return tbl end
local _0x4919 = {}
for _0x31C9, _0x22AE in pairs(tbl) do
local _0x5D59 = tonumber(_0x31C9)
local _0xA4F4 = (_0x5D59 ~= nil) and _0x5D59 or _0x31C9
if type(_0x22AE) ==string.char(116,97,98,108,101)then
_0x4919[_0xA4F4] = _0x22E9(_0x22AE)
else
_0x4919[_0xA4F4] = _0x22AE
end
end
if _0x4919.TakeCardsPriority and type(_0x4919.TakeCardsPriority) ==string.char(116,97,98,108,101)then
local _0x136E = {}
for _0x620A, it in pairs(_0x4919.TakeCardsPriority) do
if type(it) ==string.char(116,97,98,108,101)and it.name then
table.insert(_0x136E, { _0x0B53 = tostring(it.name), _0x7928 = tonumber(it.limit) or 0 })
elseif type(it) ==string.char(115,116,114,105,110,103)then
table.insert(_0x136E, { _0x0B53 = it, _0x7928 = 5 })
end
end
_0x4919.TakeCardsPriority = _0x136E
else
_0x4919.TakeCardsPriority = {}
end
if _0x4919.AvoidCardsPriority and type(_0x4919.AvoidCardsPriority) ==string.char(116,97,98,108,101)then
local _0x136E = {}
for _0x620A, it in pairs(_0x4919.AvoidCardsPriority) do
if type(it) ==string.char(116,97,98,108,101)and it.name then
table.insert(_0x136E, { _0x0B53 = tostring(it.name), _0x7928 = tonumber(it.limit) or 0 })
elseif type(it) ==string.char(115,116,114,105,110,103)then
table.insert(_0x136E, { _0x0B53 = it, _0x7928 = 0 })
end
end
_0x4919.AvoidCardsPriority = _0x136E
else
_0x4919.AvoidCardsPriority = {}
end
if _0x4919.CustomPlacementAreas and type(_0x4919.CustomPlacementAreas) ==string.char(116,97,98,108,101)then
local _0x2BA6 = {}
for mk, _0x0954 in pairs(_0x4919.CustomPlacementAreas) do
if type(_0x0954) ==string.char(116,97,98,108,101)then
local _0xEDCD = tonumber(_0x0954.x or _0x0954.X)
local _0x3403 = tonumber(_0x0954.y or _0x0954.Y)
local _0xFD58 = tonumber(_0x0954.z or _0x0954.Z)
if _0xEDCD and _0x3403 and _0xFD58 then
_0x2BA6[tostring(mk)] = {
_0x227F = _0xEDCD,
_0xDA42 = _0x3403,
z = _0xFD58,
_0x0B53 = _0x0954.name and tostring(_0x0954.name) or tostring(mk)
}
end
end
end
_0x4919.CustomPlacementAreas = _0x2BA6
else
_0x4919.CustomPlacementAreas = {}
end
_0x4919.UseCustomPlacementArea = (_0x4919.UseCustomPlacementArea ~= false)
_0x4919.WebhookEnabled = (_0x4919.WebhookEnabled == true)
_0x4919.WebhookUrl = tostring(_0x4919.WebhookUrl or"")
_0x4919.WebhookPingSecret = (_0x4919.WebhookPingSecret ~= false)
if type(_0x4919.AutoLoadUrl) ==string.char(115,116,114,105,110,103)and #_0x4919.AutoLoadUrl > 10 then
_0x4919.AutoLoadUrl = _0x4919.AutoLoadUrl
else
_0x4919.AutoLoadUrl =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,97,110,116,105,104,121,112,101,67,77,47,65,65,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,65,74,72,85,66,46,108,117,97)end
if _0x4919.MenuAccent and type(_0x4919.MenuAccent) ==string.char(116,97,98,108,101)then
local _0x1BF7 = tostring(_0x4919.MenuAccent.Hex or""):lower()
if _0x1BF7 ==string.char(102,53,57,101,48,98)or (_0x4919.MenuAccent.R == 245 and _0x4919.MenuAccent.G == 158 and _0x4919.MenuAccent.B == 11) then
_0x4919.MenuAccent = { R = 183, G = 176, B = 205, Hex =string.char(66,55,66,48,67,68)}
end
end
return _0x4919
end
local _0x4595 = nil
local _0x7D78 = nil
_0xFFA3 = function(profileName, forceWrite)
if _0x31CF and _0x31CF.Unloaded then
returnend
pcall(function()
if not writefile then return end
_0x428E()
local _0x3030 = _0xCC4D(profileName)
pcall(function()
if _0xF396 and _0xF396.flags then
if _0xF396.flags[string.char(109,101,110,117,95,97,99,99,101,110,116)] and _0xF396.flags[string.char(109,101,110,117,95,97,99,99,101,110,116)].Color then
local _0x4CAE = _0xF396.flags[string.char(109,101,110,117,95,97,99,99,101,110,116)].Color
_0x6BCA.MenuAccent = {
R = math.floor(_0x4CAE.R * 255),
G = math.floor(_0x4CAE.G * 255),
B = math.floor(_0x4CAE.B * 255),
Hex = _0x4CAE:ToHex()
}
end
if _0xF396.flags[string.char(109,101,110,117,95,98,105,110,100)] then
local _0x37AA = _0xF396.flags[string.char(109,101,110,117,95,98,105,110,100)]
local _0xCF2D =string.char(78,79,78,69)if typeof(_0x37AA.key) ==string.char(69,110,117,109,73,116,101,109)then
_0xCF2D = tostring(_0x37AA.key)
elseif type(_0x37AA.key) ==string.char(115,116,114,105,110,103)then
_0xCF2D = _0x37AA.key
end
_0x6BCA.MenuBind = {
_0x2278 = _0xCF2D,
_0x5A1E = _0x37AA.mode orstring.char(84,111,103,103,108,101),
_0x5C16 = _0x37AA.active ~= false
}
end
end
end)
local _0x1EB4 = {}
pcall(function()
if _0xF396 and _0xF396.flags then
for _0x31C9, _0x22AE in pairs(_0xF396.flags) do
if type(_0x22AE) ==string.char(116,97,98,108,101)and _0x22AE.key then
local _0xCF2D = typeof(_0x22AE.key) ==string.char(69,110,117,109,73,116,101,109)and tostring(_0x22AE.key) or tostring(_0x22AE.key orstring.char(78,79,78,69))
_0x1EB4[_0x31C9] = { _0x5C16 = _0x22AE.active, _0x5A1E = _0x22AE.mode, _0x2278 = _0xCF2D }
elseif type(_0x22AE) ==string.char(116,97,98,108,101)and _0x22AE[string.char(84,114,97,110,115,112,97,114,101,110,99,121)] and _0x22AE[string.char(67,111,108,111,114)] then
local _0x4398 = typeof(_0x22AE[string.char(67,111,108,111,114)]) ==string.char(67,111,108,111,114,51)and _0x22AE[string.char(67,111,108,111,114)]:ToHex() or tostring(_0x22AE[string.char(67,111,108,111,114)])
_0x1EB4[_0x31C9] = { Transparency = _0x22AE[string.char(84,114,97,110,115,112,97,114,101,110,99,121)], Color = _0x4398 }
elseif typeof(_0x22AE) ==string.char(67,111,108,111,114,51)then
_0x1EB4[_0x31C9] = { Color = _0x22AE:ToHex() }
elseif typeof(_0x22AE) ==string.char(69,110,117,109,73,116,101,109)then
_0x1EB4[_0x31C9] = tostring(_0x22AE)
else
_0x1EB4[_0x31C9] = _0x22AE
end
end
end
end)
local _0xD015, _0x8B04, _0xCF95 = _0x5E5D()
local _0xE2D6 = _0x8F1F:JSONEncode({
Profile = profileName orstring.char(68,101,102,97,117,108,116),
_0x6BCA = _0x6BCA,
LibraryFlags = _0x1EB4
})
if not forceWrite and _0x4595 == _0xE2D6 and _0x7D78 == _0x3030 then
return
end
local _0x6C66 = {
Version =string.char(50,46,49),
SavedAt = os.time(),
Account = {
UserId = _0xD015,
Username = _0xCF95,
},
Profile = profileName orstring.char(68,101,102,97,117,108,116),
_0x6BCA = _0x6BCA,
LibraryFlags = _0x1EB4
}
local _0x59CA = _0x8F1F:JSONEncode(_0x6C66)
writefile(_0x3030, _0x59CA)
pcall(writefile,string.char(65,74,95,72,85,66,95,67,111,110,102,105,103,46,106,115,111,110), _0x59CA)
_0x4595 = _0xE2D6
_0x7D78 = _0x3030
if getgenv().AJ_HUB_CONFIG then
getgenv().AJ_HUB_CONFIG = _0x6BCA
end
end)
end
_0xFC75 = function(profileName)
local _0xCA46, _0x8FA6 = pcall(function()
if not readfile or not isfile then return 0 end
_0x428E()
local _0x3030 = _0xCC4D(profileName)
local _0xF112 = nil
if isfile(_0x3030) then
_0xF112 = readfile(_0x3030)
elseif not profileName or profileName ==string.char(68,101,102,97,117,108,116)then
local _0xD015, _0x8B04 = _0x5E5D()
local _0x3797 = {
string.format(string.char(65,74,95,72,85,66,47,97,99,99,111,117,110,116,115,47,37,115,46,106,115,111,110), _0xD015),
string.format(string.char(65,74,95,72,85,66,95,67,111,110,102,105,103,95,37,115,46,106,115,111,110), _0xD015),
string.format(string.char(65,74,95,72,85,66,95,67,111,110,102,105,103,95,37,115,46,106,115,111,110), _0x8B04),
string.format(string.char(65,110,105,109,101,45,65,100,118,101,110,116,117,114,101,115,95,37,115,46,106,115,111,110), _0x8B04),string.char(65,74,95,72,85,66,95,67,111,110,102,105,103,46,106,115,111,110)}
for _0x620A, altPath in ipairs(_0x3797) do
if isfile(altPath) then
local _0x32DD = readfile(altPath)
if _0x32DD and #_0x32DD > 5 then
_0xF112 = _0x32DD
break
end
end
end
end
if not _0xF112 or #_0xF112 < 5 then return 0 end
local _0xC76F = _0x8F1F:JSONDecode(_0xF112)
if not _0xC76F or not _0xC76F.Config then return 0 end
_0x6981 = true
local _0x4919 = _0x22E9(_0xC76F.Config)
local _0x0E34 = 0
for _0x31C9, _0x22AE in pairs(_0x4919) do
_0x6BCA[_0x31C9] = _0x22AE
_0x0E34 = _0x0E34 + 1
end
if _0xC76F.LibraryFlags and type(_0xC76F.LibraryFlags) ==string.char(116,97,98,108,101)and _0xF396 and _0xF396.config_flags then
for flagKey, flagVal in pairs(_0xC76F.LibraryFlags) do
local _0x1488 = _0xF396.config_flags[flagKey]
if _0x1488 and flagKey ~=string.char(99,111,110,102,105,103,95,110,97,109,101,95,116,101,120,116)and flagKey ~=string.char(99,108,111,117,100,95,99,102,103,95,99,111,100,101,95,105,110,112,117,116)then
pcall(function()
if type(flagVal) ==string.char(116,97,98,108,101)and flagVal[string.char(84,114,97,110,115,112,97,114,101,110,99,121)] and flagVal[string.char(67,111,108,111,114)] then
local _0x4398 = tostring(flagVal[string.char(67,111,108,111,114)]):gsub(string.char(35),"")
_0x1488(Color3.fromHex(_0x4398), flagVal[string.char(84,114,97,110,115,112,97,114,101,110,99,121)])
elseif type(flagVal) ==string.char(116,97,98,108,101)and flagVal[string.char(67,111,108,111,114)] and not flagVal[string.char(107,101,121)] then
local _0x4398 = tostring(flagVal[string.char(67,111,108,111,114)]):gsub(string.char(35),"")
_0x1488(Color3.fromHex(_0x4398))
elseif type(flagVal) ==string.char(116,97,98,108,101)and flagVal[string.char(107,101,121)] then
local _0xBB25 = _0xF396:convert_enum(flagVal.key)
_0x1488({
_0x5A1E = flagVal.mode orstring.char(84,111,103,103,108,101),
_0x2278 = _0xBB25 or flagVal.key,
_0x5C16 = flagVal.active ~= false
})
else
_0x1488(flagVal)
end
end)
end
end
end
if _0x31CF then
_0x31CF.CurrentProfile = profileName orstring.char(68,101,102,97,117,108,116)if _0x31CF.TakePriorityUI and _0x31CF.TakePriorityUI.refresh then
pcall(_0x31CF.TakePriorityUI.refresh)
end
if _0x31CF.AvoidPriorityUI and _0x31CF.AvoidPriorityUI.refresh then
pcall(_0x31CF.AvoidPriorityUI.refresh)
end
if _0x31CF.updatePlacementMarker then
pcall(_0x31CF.updatePlacementMarker)
end
end
if getgenv().AJ_HUB_UPDATE_CARDS then
pcall(getgenv().AJ_HUB_UPDATE_CARDS)
end
_0x6981 = false
if not isfile(_0x3030) then
task.delay(0.5, function()
_0xFFA3(profileName)
end)
end
return _0x0E34
end)
_0x6981 = false
return _0xCA46 and _0x8FA6 or 0
end
_0x34D7 = function(profileName)
local _0xCA46, _0x3E8C = pcall(function()
local _0x1EB4 = {}
pcall(function()
if _0xF396 and _0xF396.flags then
for _0x31C9, _0x22AE in pairs(_0xF396.flags) do
if type(_0x22AE) ==string.char(116,97,98,108,101)and _0x22AE.key then
local _0xCF2D = typeof(_0x22AE.key) ==string.char(69,110,117,109,73,116,101,109)and tostring(_0x22AE.key) or tostring(_0x22AE.key orstring.char(78,79,78,69))
_0x1EB4[_0x31C9] = { _0x5C16 = _0x22AE.active, _0x5A1E = _0x22AE.mode, _0x2278 = _0xCF2D }
elseif type(_0x22AE) ==string.char(116,97,98,108,101)and _0x22AE[string.char(84,114,97,110,115,112,97,114,101,110,99,121)] and _0x22AE[string.char(67,111,108,111,114)] then
local _0x4398 = typeof(_0x22AE[string.char(67,111,108,111,114)]) ==string.char(67,111,108,111,114,51)and _0x22AE[string.char(67,111,108,111,114)]:ToHex() or tostring(_0x22AE[string.char(67,111,108,111,114)])
_0x1EB4[_0x31C9] = { Transparency = _0x22AE[string.char(84,114,97,110,115,112,97,114,101,110,99,121)], Color = _0x4398 }
elseif typeof(_0x22AE) ==string.char(67,111,108,111,114,51)then
_0x1EB4[_0x31C9] = { Color = _0x22AE:ToHex() }
elseif typeof(_0x22AE) ==string.char(69,110,117,109,73,116,101,109)then
_0x1EB4[_0x31C9] = tostring(_0x22AE)
else
_0x1EB4[_0x31C9] = _0x22AE
end
end
end
end)
local _0x2F2A = {}
for _0x31C9, _0x22AE in pairs(_0x6BCA) do
_0x2F2A[_0x31C9] = _0x22AE
end_0x2F2A.WebhookUrl =""_0x2F2A.WebhookEnabled = false
_0x2F2A.PartyMainUser =""_0x2F2A.PartyAltUsers =""if _0x1EB4 then
_0x1EB4[string.char(112,97,114,116,121,95,109,97,105,110,95,117,115,101,114)] =""_0x1EB4[string.char(112,97,114,116,121,95,97,108,116,95,117,115,101,114,115)] =""_0x1EB4[string.char(119,101,98,104,111,111,107,95,117,114,108,95,105,110,112,117,116)] =""end
local _0x6C66 = {
Version =string.char(50,46,49),
Type =string.char(65,74,95,72,85,66,95,67,76,79,85,68,95,67,79,78,70,73,71),
SavedAt = os.time(),
Account = {
UserId =string.char(48),
Username =string.char(65,110,111,110,121,109,111,117,115)},
Profile = profileName or (_0x31CF and _0x31CF.CurrentProfile) orstring.char(68,101,102,97,117,108,116),
_0x6BCA = _0x2F2A,
LibraryFlags = _0x1EB4
}
local _0xB025 = _0x8F1F:JSONEncode(_0x6C66)
local _0x7D97 = nil
local _0x238C = request or http_request or (syn and syn.request) or (http and http.request)if _0x238C then
pcall(function()
local _0xBCE6 =string.char(99,111,110,116,101,110,116,61).. _0x8F1F:UrlEncode(_0xB025) ..string.char(38,101,120,112,105,114,121,95,100,97,121,115,61,51,54,53,38,116,105,116,108,101,61,65,74,95,72,85,66)local _0x81D4 = _0x238C({
Url =string.char(104,116,116,112,115,58,47,47,100,112,97,115,116,101,46,99,111,109,47,97,112,105,47,118,50,47),
Method =string.char(80,79,83,84),
Headers = {
[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,120,45,119,119,119,45,102,111,114,109,45,117,114,108,101,110,99,111,100,101,100)},
Body = _0xBCE6
})
if _0x81D4 and type(_0x81D4) ==string.char(116,97,98,108,101)and _0x81D4.Body then
local _0x5C64 = tostring(_0x81D4.Body):gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),"")
local _0xB826 = _0x5C64:match(string.char(100,112,97,115,116,101,37,46,99,111,109,47,40,91,37,119,93,43,41))
if _0xB826 and #_0xB826 >= 3 then
_0x7D97 =string.char(65,74,45).. _0xB826:upper()
end
end
end)
endif not _0x7D97 and _0x238C then
pcall(function()
local _0x81D4 = _0x238C({
Url =string.char(104,116,116,112,115,58,47,47,97,112,105,46,112,97,115,116,101,115,46,100,101,118,47,112,111,115,116),
Method =string.char(80,79,83,84),
Headers = {
[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(116,101,120,116,47,112,108,97,105,110)},
Body = _0xB025
})
if _0x81D4 and type(_0x81D4) ==string.char(116,97,98,108,101)and _0x81D4.Body then
local _0xB826 = tostring(_0x81D4.Body):match(string.char(34,107,101,121,34,37,115,42,58,37,115,42,34,40,91,94,34,93,43,41,34))
if _0xB826 and #_0xB826 >= 3 then
_0x7D97 =string.char(65,74,45).. _0xB826
end
end
end)
endif not _0x7D97 and _0x238C then
pcall(function()
local _0x81D4 = _0x238C({
Url =string.char(104,116,116,112,115,58,47,47,104,97,115,116,101,46,122,110,101,105,120,46,101,117,47,100,111,99,117,109,101,110,116,115),
Method =string.char(80,79,83,84),
Headers = {
[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(116,101,120,116,47,112,108,97,105,110)},
Body = _0xB025
})
if _0x81D4 and type(_0x81D4) ==string.char(116,97,98,108,101)and _0x81D4.Body then
local _0xB826 = tostring(_0x81D4.Body):match(string.char(34,107,101,121,34,37,115,42,58,37,115,42,34,40,91,94,34,93,43,41,34))
if _0xB826 and #_0xB826 >= 3 then
_0x7D97 =string.char(65,74,45,72,45).. _0xB826
end
end
end)
end
if _0x7D97 then
pcall(function()
if setclipboard then
setclipboard(_0x7D97)
elseif toclipboard then
toclipboard(_0x7D97)
end
end)
return _0x7D97
end
error(string.char(67,108,111,117,100,32,117,112,108,111,97,100,32,102,97,105,108,101,100,32,97,99,114,111,115,115,32,97,108,108,32,112,114,111,118,105,100,101,114,115))
end)
if _0xCA46 and _0x3E8C then
return true, _0x3E8C
end
return false, tostring(_0x3E8C orstring.char(85,112,108,111,97,100,32,102,97,105,108,101,100))
end
_0x50EF = function(cloudCode)
if not cloudCode or type(cloudCode) ~=string.char(115,116,114,105,110,103)then
return false,string.char(73,110,118,97,108,105,100,32,99,111,100,101)end
local _0xF112 = cloudCode:gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),"")
if #_0xF112 == 0 then
return false,string.char(69,109,112,116,121,32,99,111,100,101)end
local _0x710C = {}
if _0xF112:find(string.char(100,112,97,115,116,101,37,46,99,111,109)) then
local _0xB826 = _0xF112:match(string.char(100,112,97,115,116,101,37,46,99,111,109,47,40,91,37,119,93,43,41))
if _0xB826 then
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,100,112,97,115,116,101,46,99,111,109,47).. _0xB826 ..string.char(46,116,120,116))
end
elseif _0xF112:find(string.char(112,97,115,116,101,115,37,46,100,101,118)) then
local _0xB826 = _0xF112:match(string.char(112,97,115,116,101,115,37,46,100,101,118,47,40,91,37,119,93,43,41))
if _0xB826 then
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,97,112,105,46,112,97,115,116,101,115,46,100,101,118,47).. _0xB826)
end
elseif _0xF112:find(string.char(104,97,115,116,101)) then
local _0xB826 = _0xF112:match(string.char(47,114,97,119,47,40,91,37,119,93,43,41)) or _0xF112:match(string.char(47,40,91,37,119,93,43,41,36))
if _0xB826 then
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,104,97,115,116,101,46,122,110,101,105,120,46,101,117,47,114,97,119,47).. _0xB826)
end
elseif _0xF112:upper():sub(1, 5) ==string.char(65,74,45,80,45)then
local _0xB826 = _0xF112:sub(6):gsub(string.char(37,115,43),"")
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,97,112,105,46,112,97,115,116,101,115,46,100,101,118,47).. _0xB826)
elseif _0xF112:upper():sub(1, 5) ==string.char(65,74,45,72,45)then
local _0xB826 = _0xF112:sub(6):gsub(string.char(37,115,43),"")
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,104,97,115,116,101,46,122,110,101,105,120,46,101,117,47,114,97,119,47).. _0xB826)
elseif _0xF112:upper():sub(1, 5) ==string.char(65,74,45,68,45)then
local _0xB826 = _0xF112:sub(6):gsub(string.char(37,115,43),"")
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,100,112,97,115,116,101,46,99,111,109,47).. _0xB826 ..string.char(46,116,120,116))
else
local _0x078B = _0xF112
if _0xF112:upper():sub(1, 3) ==string.char(65,74,45)then
_0x078B = _0xF112:sub(4):gsub(string.char(94,37,115,43),""):gsub(string.char(37,115,43,36),"")
end
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,100,112,97,115,116,101,46,99,111,109,47).. _0x078B ..string.char(46,116,120,116))
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,100,112,97,115,116,101,46,99,111,109,47).. _0x078B:upper() ..string.char(46,116,120,116))
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,97,112,105,46,112,97,115,116,101,115,46,100,101,118,47).. _0x078B)
table.insert(_0x710C,string.char(104,116,116,112,115,58,47,47,104,97,115,116,101,46,122,110,101,105,120,46,101,117,47,114,97,119,47).. _0x078B)
end
local _0x379E = nil
local _0x238C = request or http_request or (syn and syn.request) or (http and http.request)
for _0x620A, _0x75D3 in ipairs(_0x710C) do
local _0x2CB8, _0xA8E2 = pcall(function()
return game:HttpGet(_0x75D3)
end)
if _0x2CB8 and type(_0xA8E2) ==string.char(115,116,114,105,110,103)and #_0xA8E2 > 10 and not _0xA8E2:find(string.char(60,33,68,79,67,84,89,80,69)) and not _0xA8E2:find(string.char(80,97,103,101,32,110,111,116,32,102,111,117,110,100)) and not _0xA8E2:find(string.char(73,110,118,97,108,105,100,32,112,97,116,104)) then
_0x379E = _0xA8E2
break
end
if _0x238C then
local _0x0A1D, _0xC135 = pcall(function()
return _0x238C({
Url = _0x75D3,
Method =string.char(71,69,84)})
end)
if _0x0A1D and type(_0xC135) ==string.char(116,97,98,108,101)and (_0xC135.StatusCode == 200 or _0xC135.Status == 200) and type(_0xC135.Body) ==string.char(115,116,114,105,110,103)and #_0xC135.Body > 10 then
if not _0xC135.Body:find(string.char(60,33,68,79,67,84,89,80,69)) and not _0xC135.Body:find(string.char(80,97,103,101,32,110,111,116,32,102,111,117,110,100)) and not _0xC135.Body:find(string.char(73,110,118,97,108,105,100,32,112,97,116,104)) then
_0x379E = _0xC135.Body
break
end
end
end
end
if not _0x379E or #_0x379E < 5 then
return false,string.char(67,111,117,108,100,32,110,111,116,32,102,101,116,99,104,32,99,111,110,102,105,103,117,114,97,116,105,111,110,32,100,97,116,97,32,102,111,114,32,99,111,100,101,58,32).. _0xF112
end
local _0x42FE, _0xB4D8 = pcall(function()
return _0x8F1F:JSONDecode(_0x379E)
end)
if not _0x42FE or type(_0xB4D8) ~=string.char(116,97,98,108,101)then
return false,string.char(70,97,105,108,101,100,32,116,111,32,112,97,114,115,101,32,74,83,79,78,32,99,111,110,102,105,103)end
local _0xFEB1 = _0xB4D8.Config or _0xB4D8
if type(_0xFEB1) ~=string.char(116,97,98,108,101)then
return false,string.char(78,111,32,118,97,108,105,100,32,99,111,110,102,105,103,32,111,98,106,101,99,116,32,102,111,117,110,100)end
_0x6981 = true
local _0xD953 = _0x6BCA.PartyMainUser
local _0xFB3E = _0x6BCA.PartyAltUsers
local _0x8670 = _0x6BCA.WebhookUrl
local _0x30ED = _0x6BCA.WebhookEnabled
local _0x4919 = _0x22E9(_0xFEB1)
local _0x5B92 = 0
for _0x31C9, _0x22AE in pairs(_0x4919) do
_0x6BCA[_0x31C9] = _0x22AE
_0x5B92 = _0x5B92 + 1
endif _0xD953 and #_0xD953 > 0 then
_0x6BCA.PartyMainUser = _0xD953
end
if _0xFB3E and #_0xFB3E > 0 then
_0x6BCA.PartyAltUsers = _0xFB3E
end
if _0x8670 and #_0x8670 > 0 then
_0x6BCA.WebhookUrl = _0x8670
_0x6BCA.WebhookEnabled = _0x30ED
end
if _0xB4D8.LibraryFlags and type(_0xB4D8.LibraryFlags) ==string.char(116,97,98,108,101)and _0xF396 and _0xF396.config_flags then
for flagKey, flagVal in pairs(_0xB4D8.LibraryFlags) do
local _0x1488 = _0xF396.config_flags[flagKey]
if _0x1488 and flagKey ~=string.char(99,111,110,102,105,103,95,110,97,109,101,95,116,101,120,116)and flagKey ~=string.char(99,108,111,117,100,95,99,102,103,95,99,111,100,101,95,105,110,112,117,116)and flagKey ~=string.char(112,97,114,116,121,95,109,97,105,110,95,117,115,101,114)and flagKey ~=string.char(112,97,114,116,121,95,97,108,116,95,117,115,101,114,115)and flagKey ~=string.char(119,101,98,104,111,111,107,95,117,114,108,95,105,110,112,117,116)then
pcall(function()
if type(flagVal) ==string.char(116,97,98,108,101)and flagVal[string.char(84,114,97,110,115,112,97,114,101,110,99,121)] and flagVal[string.char(67,111,108,111,114)] then
local _0x4398 = tostring(flagVal[string.char(67,111,108,111,114)]):gsub(string.char(35),"")
_0x1488(Color3.fromHex(_0x4398), flagVal[string.char(84,114,97,110,115,112,97,114,101,110,99,121)])
elseif type(flagVal) ==string.char(116,97,98,108,101)and flagVal[string.char(67,111,108,111,114)] and not flagVal[string.char(107,101,121)] then
local _0x4398 = tostring(flagVal[string.char(67,111,108,111,114)]):gsub(string.char(35),"")
_0x1488(Color3.fromHex(_0x4398))
elseif type(flagVal) ==string.char(116,97,98,108,101)and flagVal[string.char(107,101,121)] then
local _0xBB25 = _0xF396:convert_enum(flagVal.key)
_0x1488({
_0x5A1E = flagVal.mode orstring.char(84,111,103,103,108,101),
_0x2278 = _0xBB25 or flagVal.key,
_0x5C16 = flagVal.active ~= false
})
else
_0x1488(flagVal)
end
end)
end
end
end
local _0xCDD7 =string.char(67,108,111,117,100,95).. (_0xF112:upper():gsub(string.char(91,94,37,119,95,37,45,93),""))
if _0x31CF then
_0x31CF.CurrentProfile = _0xCDD7
if _0x31CF.TakePriorityUI and _0x31CF.TakePriorityUI.refresh then
pcall(_0x31CF.TakePriorityUI.refresh)
end
if _0x31CF.AvoidPriorityUI and _0x31CF.AvoidPriorityUI.refresh then
pcall(_0x31CF.AvoidPriorityUI.refresh)
end
if _0x31CF.updatePlacementMarker then
pcall(_0x31CF.updatePlacementMarker)
end
end
if getgenv().AJ_HUB_UPDATE_CARDS then
pcall(getgenv().AJ_HUB_UPDATE_CARDS)
end
pcall(function()
_0xFFA3(_0xCDD7, true)
_0xFFA3(nil, true)
end)
_0x6981 = false
return true, _0x5B92, _0xCDD7
end
getgenv().AJ_HUB_SAVE_CONFIG = _0xFFA3
getgenv().AJ_HUB_LOAD_CONFIG = _0xFC75
getgenv().AJ_HUB_SAVE_CLOUD_CONFIG = _0x34D7
getgenv().AJ_HUB_LOAD_CLOUD_CONFIG = _0x50EF
local _0x21A2 = _0xFC75()
if _0x21A2 == 0 then
_0xFFA3()
end
_0x31CF = {
UIInitialized = false,
CurrentProfile =string.char(68,101,102,97,117,108,116),
LastLaunchedPortalItemId = nil,
LastLaunchedPortalName = nil,
CurrentMapKey = nil,
CurrentMapName = nil,
CurrentMapData = nil,
PickingPlacementArea = false,
PlacementPickConn = nil,
PlacementPickMouseConn = nil,
Lanes = {},
Spots = {},
NextSpot = nil,
NextSlot = nil,
NextUnitInfo = nil,
FailedSpots = {},
PhoenixSold = {},
LastPlacementTime = 0,
LastUpgradeTime = 0,
LastAbilityTime = 0,
LastTargetCheckTime = 0,
LastSkipTime = 0,
LastAntiAfkTime = 0,
AntiAfkConnection = nil,
AntiPunishIdx = nil,
AntiPunishForward = true,
AntiPunishWaypointStartTime = 0,
AntiPunishLastMoveTime = 0,
AntiPunishWalking = false,
LastStartVoteTime = 0,
LastMatchActionTime = 0,
GriffinBuffCompleted = false,
GriffinPlacedOnce = false,
LastGriffinAction = 0,
LastGridCompute = 0,
LastLobbyCheck = 0,
WebhookSentForCurrentMatch = false,
WebhookInProgress = false,
MatchStartTime = _0x95D5(),
LastMatchSettings = nil,
LastDroppedItems = nil,
LastDroppedUnits = nil,
MatchSessionDrops = {
items = {},
normalItems = {},
_0x419C = {},
dropMessages = {},
_0x91F8 = false,
},
_clearDropsOnNextMatch = false,
}
getgenv().AJ_HUB_CONFIG = _0x6BCA
getgenv().AJ_HUB_STATE = _0x31CF
local _0x4825 = function()
_0x31CF.MatchSessionDrops = {
items = {},
normalItems = {},
_0x419C = {},
dropMessages = {},
_0x91F8 = false,
}
end
local _0x4CC8 = function()
local _0x13FE = getgenv()._AJ_HUB_WEBHOOK_SINKS
if not _0x13FE then
_0x13FE = {}
getgenv()._AJ_HUB_WEBHOOK_SINKS = _0x13FE
end
_0x13FE.isInMatch = function()
if game.PlaceId == 8304191830 then return false end
return _0x9DDA:FindFirstChild(string.char(95,68,65,84,65)) ~= nil and _0x9DDA:FindFirstChild(string.char(95,66,65,83,69,83)) ~= nil
end
_0x13FE.onGameFinished = function(_0xC76F)
if type(_0xC76F) ==string.char(116,97,98,108,101)then
_0x31CF.LastMatchSettings = _0xC76F
end
end
_0x13FE.onShowUnitAndItemRewards = function(new_items, new_units, opts)
if type(new_items) ==string.char(116,97,98,108,101)then
_0x31CF.LastDroppedItems = new_items
end
if type(new_units) ==string.char(116,97,98,108,101)then
_0x31CF.LastDroppedUnits = new_units
end
if type(opts) ==string.char(116,97,98,108,101)and type(opts.new_resources) ==string.char(116,97,98,108,101)then
_0x31CF.MatchSessionDrops = _0x31CF.MatchSessionDrops or {items = {}, normalItems = {}, _0x419C = {}, dropMessages = {}, _0x91F8 = false}
for _0x620A, nr in ipairs(opts.new_resources) do
if type(nr) ==string.char(116,97,98,108,101)and nr.resource and tonumber(nr.amount) then
table.insert(_0x31CF.MatchSessionDrops.dropMessages, {resource = nr.resource, _0x2FFD = tonumber(nr.amount)})
end
end
end
pcall(function()
local _0xECF6 = getgenv()._AJ_HUB_AUTOSUMMON_ON_REWARDS
if _0xECF6 then
_0xECF6(new_items, new_units)
end
end)
end
_0x13FE.onResetForRematch = function()
if not _0x31CF.WebhookInProgress then
_0x31CF.LastMatchSettings = nil
_0x31CF.LastDroppedItems = nil
_0x31CF.LastDroppedUnits = nil
_0x31CF.WebhookSentForCurrentMatch = false
_0x31CF._clearDropsOnNextMatch = false
_0x4825()
else
_0x31CF._clearDropsOnNextMatch = true
end
end
_0x13FE.onUniqueItemAdded = function(itemObj)
if not _0x13FE.isInMatch() then return end
if type(itemObj) ~=string.char(116,97,98,108,101)then return end
_0x31CF.MatchSessionDrops = _0x31CF.MatchSessionDrops or {items = {}, normalItems = {}, _0x419C = {}, dropMessages = {}, _0x91F8 = false}
table.insert(_0x31CF.MatchSessionDrops.items, itemObj)
end
_0x13FE.onNormalItemAdded = function(_0xA1C3, _0x2FFD)
if not _0x13FE.isInMatch() then return end
local _0x5BDF = tonumber(_0x2FFD) or 1
if not _0xA1C3 or _0x5BDF <= 0 then return end
_0x31CF.MatchSessionDrops = _0x31CF.MatchSessionDrops or {items = {}, normalItems = {}, _0x419C = {}, dropMessages = {}, _0x91F8 = false}
_0x31CF.MatchSessionDrops.normalItems[_0xA1C3] = (_0x31CF.MatchSessionDrops.normalItems[_0xA1C3] or 0) + _0x5BDF
end
_0x13FE.onUnitAdded = function(unitObj)
if not _0x13FE.isInMatch() then return end
if type(unitObj) ~=string.char(116,97,98,108,101)and type(unitObj) ~=string.char(115,116,114,105,110,103)then return end
_0x31CF.MatchSessionDrops = _0x31CF.MatchSessionDrops or {items = {}, normalItems = {}, _0x419C = {}, dropMessages = {}, _0x91F8 = false}
table.insert(_0x31CF.MatchSessionDrops.units, unitObj)
end
_0x13FE.onDropMessage = function(_0xA1C3, _0x2FFD, extra)
if not _0x13FE.isInMatch() then return end
_0x31CF.MatchSessionDrops = _0x31CF.MatchSessionDrops or {items = {}, normalItems = {}, _0x419C = {}, dropMessages = {}, _0x91F8 = false}
if _0xA1C3 ~= nil then
table.insert(_0x31CF.MatchSessionDrops.dropMessages, {
_0xA1C3 = _0xA1C3,
_0x2FFD = tonumber(_0x2FFD) or 1,
extra = type(extra) ==string.char(116,97,98,108,101)and extra or nil,
})
elseif type(extra) ==string.char(116,97,98,108,101)then
table.insert(_0x31CF.MatchSessionDrops.dropMessages, {
_0x2FFD = tonumber(_0x2FFD) or 1,
extra = extra,
})
end
end
pcall(function()
local _0x7D5B = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):FindFirstChild(string.char(101,110,100,112,111,105,110,116,115))
local _0xF173 = _0x7D5B and _0x7D5B:FindFirstChild(string.char(115,101,114,118,101,114,95,116,111,95,99,108,105,101,110,116))
if _0xF173 then
if _0xF173:FindFirstChild(string.char(103,97,109,101,95,102,105,110,105,115,104,101,100)) and not _0xF173.game_finished:GetAttribute(string.char(65,74,72,111,111,107,101,100,86,50)) then
_0xF173.game_finished:SetAttribute(string.char(65,74,72,111,111,107,101,100,86,50), true)
_0xF173.game_finished.OnClientEvent:Connect(function(_0xC76F)
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onGameFinished then _0xB2DF.onGameFinished(_0xC76F) end
end)
end
if _0xF173:FindFirstChild(string.char(115,104,111,119,95,117,110,105,116,95,97,110,100,95,105,116,101,109,95,114,101,119,97,114,100,115)) and not _0xF173.show_unit_and_item_rewards:GetAttribute(string.char(65,74,72,111,111,107,101,100,86,50)) then
_0xF173.show_unit_and_item_rewards:SetAttribute(string.char(65,74,72,111,111,107,101,100,86,50), true)
_0xF173.show_unit_and_item_rewards.OnClientEvent:Connect(function(new_items, new_units, _0x620A, _0x620A, _0x620A, opts)
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onShowUnitAndItemRewards then _0xB2DF.onShowUnitAndItemRewards(new_items, new_units, opts) end
end)
end
if _0xF173:FindFirstChild(string.char(117,110,105,113,117,101,95,105,116,101,109,95,97,100,100,101,100)) and not _0xF173.unique_item_added:GetAttribute(string.char(65,74,72,111,111,107,101,100,86,50)) then
_0xF173.unique_item_added:SetAttribute(string.char(65,74,72,111,111,107,101,100,86,50), true)
_0xF173.unique_item_added.OnClientEvent:Connect(function(itemObj)
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onUniqueItemAdded then _0xB2DF.onUniqueItemAdded(itemObj) end
end)
end
if _0xF173:FindFirstChild(string.char(110,111,114,109,97,108,95,105,116,101,109,95,97,100,100,101,100)) and not _0xF173.normal_item_added:GetAttribute(string.char(65,74,72,111,111,107,101,100,86,50)) then
_0xF173.normal_item_added:SetAttribute(string.char(65,74,72,111,111,107,101,100,86,50), true)
_0xF173.normal_item_added.OnClientEvent:Connect(function(_0xA1C3, _0x2FFD)
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onNormalItemAdded then _0xB2DF.onNormalItemAdded(_0xA1C3, _0x2FFD) end
end)
end
if _0xF173:FindFirstChild(string.char(117,110,105,116,95,97,100,100,101,100)) and not _0xF173.unit_added:GetAttribute(string.char(65,74,72,111,111,107,101,100,86,50)) then
_0xF173.unit_added:SetAttribute(string.char(65,74,72,111,111,107,101,100,86,50), true)
_0xF173.unit_added.OnClientEvent:Connect(function(unitObj)
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onUnitAdded then _0xB2DF.onUnitAdded(unitObj) end
end)
end
if _0xF173:FindFirstChild(string.char(115,104,111,119,95,100,114,111,112,95,109,101,115,115,97,103,101)) and not _0xF173.show_drop_message:GetAttribute(string.char(65,74,72,111,111,107,101,100,86,50)) then
_0xF173.show_drop_message:SetAttribute(string.char(65,74,72,111,111,107,101,100,86,50), true)
_0xF173.show_drop_message.OnClientEvent:Connect(function(_0xA1C3, _0x2FFD, extra)
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onDropMessage then _0xB2DF.onDropMessage(_0xA1C3, _0x2FFD, extra) end
end)
end
end
end)
pcall(function()
local _0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x8E74 = _0x4BD3.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
local _0x9E55 = _0x8E74 and _0x8E74.results_ui
if _0x9E55 then
local _0x2D92 = getmetatable(_0x9E55)
if _0x2D92 and _0x2D92.__index then
if _0x2D92.__index.show_results and not _0x2D92.__index._aj_hooked_v2 then
_0x2D92.__index._aj_hooked_v2 = true
local _0x4CA1 = _0x2D92.__index.show_results
_0x2D92.__index.show_results = function(self, _0xBAAC, ...)
pcall(function()
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onGameFinished then _0xB2DF.onGameFinished(_0xBAAC) end
end)
return _0x4CA1(self, _0xBAAC, ...)
end
end
if _0x2D92.__index.show_unit_and_item_rewards and not _0x2D92.__index._aj_items_hooked_v2 then
_0x2D92.__index._aj_items_hooked_v2 = true
local _0x9D3E = _0x2D92.__index.show_unit_and_item_rewards
_0x2D92.__index.show_unit_and_item_rewards = function(self, ...)
local _0xEB28 = self and self.settings
if _0xEB28 and type(_0xEB28) ==string.char(116,97,98,108,101)then
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onGameFinished then _0xB2DF.onGameFinished(_0xEB28) end
end
return _0x9D3E(self, ...)
end
end
if _0x2D92.__index.reset_for_rematch and not _0x2D92.__index._aj_reset_hooked_v2 then
_0x2D92.__index._aj_reset_hooked_v2 = true
local _0x59BF = _0x2D92.__index.reset_for_rematch
_0x2D92.__index.reset_for_rematch = function(self, ...)
pcall(function()
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onResetForRematch then _0xB2DF.onResetForRematch() end
end)
return _0x59BF(self, ...)
end
end
end
end
local _0x9AB3 = _0x4BD3.load_client_service(nil,string.char(83,117,109,109,111,110,83,101,114,118,105,99,101,67,108,105,101,110,116))
if _0x9AB3 then
local _0x4907 = getmetatable(_0x9AB3) or _0x9AB3
local _0x2FCF = (_0x4907 and _0x4907.__index and type(_0x4907.__index) ==string.char(116,97,98,108,101)) and _0x4907.__index or _0x9AB3
if _0x2FCF.show_unit_and_item_rewards and not _0x2FCF._aj_rewards_hooked_v5 then
_0x2FCF._aj_rewards_hooked_v5 = true
local _0xDCA5 = _0x2FCF.show_unit_and_item_rewards
_0x2FCF.show_unit_and_item_rewards = function(a1, a2, a3, a4, a5, a6, ...)
local _0xF815 = select(1, ...)
pcall(function()
local _0xB2DF = getgenv()._AJ_HUB_WEBHOOK_SINKS
if _0xB2DF and _0xB2DF.onShowUnitAndItemRewards then
if a1 == _0x9AB3 or a1 == _0x2FCF then
_0xB2DF.onShowUnitAndItemRewards(a2, a3, type(_0xF815) ==string.char(116,97,98,108,101)and _0xF815 or a6)
else
_0xB2DF.onShowUnitAndItemRewards(a1, a2, a6)
end
end
end)
pcall(function()
local _0xECF6 = getgenv()._AJ_HUB_AUTOSUMMON_ON_REWARDS
if _0xECF6 then
local _0xBA45 = (a1 == _0x9AB3 or a1 == _0x2FCF) and a2 or a1
local _0xDD46 = (a1 == _0x9AB3 or a1 == _0x2FCF) and a3 or a2
if not _0xDD46 and type(_0xBA45) ==string.char(116,97,98,108,101)and #_0xBA45 > 0 and type(_0xBA45[1]) ==string.char(115,116,114,105,110,103)then
_0xDD46 = _0xBA45
_0xBA45 = nil
end
_0xECF6(_0xBA45, _0xDD46)
end
end)
return _0xDCA5(a1, a2, a3, a4, a5, a6, ...)
end
end
end
end)
end
_0x4CC8()
do
local function _0x9DFA()
pcall(function()
local _0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x4070 = _0x4BD3.load_client_service(nil,string.char(83,117,109,109,111,110,70,88))
if _0x4070 and not _0x4070._aj_open_star_hooked then
_0x4070._aj_open_star_hooked = true
local _0x84FF = _0x4070.open_star_new
_0x4070.open_star_new = function(...)
if _0x6BCA.AutoSummonSkipAnim then
local _0x1FCD = {...}
local _0xD032 = _0x1FCD[5]
if _0xD032 then
task.spawn(_0xD032)
end
pcall(function()
local _0x1284 = _0x4BD3.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
if _0x1284 and _0x1284.summon_ui then
_0x1284.summon_ui.hatching = false
if _0x1284.summon_ui.screenGUI then
_0x1284.summon_ui.screenGUI.Enabled = false
end
end
local _0x0421 = _0x69F1.LocalPlayer
if _0x0421 then
_0x0421.CameraMinZoomDistance = 0.5
end
end)
return
end
return _0x84FF(...)
end
end
local _0x1AD0 = _0x4BD3.load_client_service(nil,string.char(83,117,109,109,111,110,83,101,114,118,105,99,101,67,108,105,101,110,116))
if _0x1AD0 and not _0x1AD0._aj_hatch_fx_hooked then
_0x1AD0._aj_hatch_fx_hooked = true
local _0x1976 = _0x1AD0.on_show_hatch_effect
_0x1AD0.on_show_hatch_effect = function(...)
if _0x6BCA.AutoSummonSkipAnim then
return
end
return _0x1976(...)
end
local _0x6B46 = _0x1AD0.on_show_item_hatch_effect
_0x1AD0.on_show_item_hatch_effect = function(...)
if _0x6BCA.AutoSummonSkipAnim then
return
end
return _0x6B46(...)
end
end
end)
end
_0x9DFA()
end
local _0x733B = function()
if game.PlaceId == 8304191830 then return true end
if not _0x9DDA:FindFirstChild(string.char(95,68,65,84,65)) or not _0x9DDA:FindFirstChild(string.char(95,66,65,83,69,83)) then
return true
end
return false
end
_0x31CF.getLoader = function()
if not _0x31CF._CachedLoader then
pcall(function()
_0x31CF._CachedLoader = require(_0xE13D:WaitForChild(string.char(115,114,99)):WaitForChild(string.char(76,111,97,100,101,114)))
end)
end
return _0x31CF._CachedLoader
end
_0x31CF.getUnitsData = function()
if not _0x31CF._CachedUnitsData then
local _0x4CF6 = _0x31CF.getLoader()
if _0x4CF6 and _0x4CF6.load_data then
pcall(function()
_0x31CF._CachedUnitsData = _0x4CF6.load_data(nil,string.char(85,110,105,116,115))
end)
end
end
return _0x31CF._CachedUnitsData
end
local _0xCAF5 = function() return _0x31CF.getUnitsData() end
local _0x5E4D = function() return _0x31CF.getLoader() end
local _0x60A5 = function(unitInput)
if not unitInput then return false end
local _0x0B53 =""local _0xB826 =""if type(unitInput) ==string.char(116,97,98,108,101)then
_0x0B53 = tostring(unitInput.name or unitInput.Name or""):lower()
_0xB826 = tostring(unitInput.id or unitInput.unitId or unitInput.unit_id or""):lower()
if (_0xB826 ==""or _0x0B53:find(string.char(115,108,111,116))) and unitInput.uuid then
local _0x5718 = _0x67F5()
if _0x5718 and _0x5718.get_equipped_unit_by_uuid then
pcall(function()
local _0x9DD9 = _0x5718.get_equipped_unit_by_uuid(unitInput.uuid)
if _0x9DD9 and _0x9DD9.unit_id then
_0xB826 = tostring(_0x9DD9.unit_id):lower()
end
end)
end
end
if (_0xB826 ==""or _0x0B53:find(string.char(115,108,111,116))) and unitInput.slot then
pcall(function()
local _0x0421 = _0xD5C8 or game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
local _0xCE6A = _0x0421 and _0x0421.PlayerGui and _0x0421.PlayerGui:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
local _0xE8E8 = _0xCE6A and _0xCE6A:FindFirstChild(string.char(76,105,118,101,115)) and _0xCE6A.Lives:FindFirstChild(string.char(70,114,97,109,101)) and _0xCE6A.Lives.Frame:FindFirstChild(string.char(85,110,105,116,115))
local _0x241D = _0xE8E8 and _0xE8E8:FindFirstChild(tostring(unitInput.slot))
local _0x65B2 = _0x241D and _0x241D:FindFirstChild(string.char(110,97,109,101), true)
if _0x65B2 and _0x65B2.Text and #_0x65B2.Text > 0 then
_0x0B53 = _0x65B2.Text:lower()
end
end)
end
elseif type(unitInput) ==string.char(115,116,114,105,110,103)then
_0x0B53 = unitInput:lower()
elseif typeof and typeof(unitInput) ==string.char(73,110,115,116,97,110,99,101)then
_0x0B53 = unitInput.Name:lower()
local _0x3F52 = unitInput:FindFirstChild(string.char(95,115,116,97,116,115))
_0xB826 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and tostring(_0x3F52.id.Value):lower()) or""if _0x3F52 then
local _0xDB86 = _0x3F52:FindFirstChild(string.char(102,97,114,109,95,97,109,111,117,110,116))
if _0xDB86 and type(_0xDB86.Value) ==string.char(110,117,109,98,101,114)and _0xDB86.Value > 0 then
return true
end
local _0x5AA4 = _0x3F52:FindFirstChild(string.char(98,97,115,101,95,102,97,114,109,95,97,109,111,117,110,116))
if _0x5AA4 and type(_0x5AA4.Value) ==string.char(110,117,109,98,101,114)and _0x5AA4.Value > 0 then
return true
end
local _0xD7A8 = _0x3F52:FindFirstChild(string.char(105,115,95,102,97,114,109))
if _0xD7A8 and _0xD7A8.Value == true then
return true
end
end
if unitInput:GetAttribute(string.char(105,115,95,102,97,114,109)) or unitInput:GetAttribute(string.char(102,97,114,109)) then
return true
end
end
local _0xF112 = (_0x0B53 ..string.char(32).. _0xB826):lower()
local _0x4919 = _0xF112:gsub(string.char(91,37,115,37,46,37,45,95,37,42,37,40,37,41,93),"")
if _0xF112:find(string.char(98,117,108,109)) ~= nil
or _0xF112:find(string.char(98,117,108,98)) ~= nil
or _0xF112:find(string.char(99,101,111)) ~= nil
or _0xF112:find(string.char(99,37,46,101,37,46,111)) ~= nil
or _0xF112:find(string.char(115,112,101,101,100,119,97,103,111,110)) ~= nil
or _0xF112:find(string.char(115,112,101,101,100,99,97,114,116)) ~= nil
or _0xF112:find(string.char(115,112,101,101,100,95,99,97,114,116)) ~= nil
or _0xF112:find(string.char(105,100,111,108)) ~= nil
or _0xF112:find(string.char(104,111,115,104,105,110,111)) ~= nil
or _0xF112:find(string.char(111,116,97,107,117)) ~= nil
or _0xF112:find(string.char(102,97,114,109)) ~= nil
or _0xF112:find(string.char(110,97,109,105)) ~= nil
or _0xF112:find(string.char(98,117,114,103,108,97,114)) ~= nil
or _0xF112:find(string.char(119,101,97,116,104,101,114,32,103,105,114,108)) ~= nil
or _0xF112:find(string.char(99,104,105,121,111)) ~= nil
or _0xF112:find(string.char(99,101,108,101,98)) ~= nil
or _0xF112:find(string.char(109,111,110,101,121)) ~= nil
or _0xF112:find(string.char(105,110,99,111,109,101)) ~= nil
or _0x4919:find(string.char(98,117,108,109)) ~= nil
or _0x4919:find(string.char(98,117,108,98)) ~= nil
or _0x4919:find(string.char(99,101,111)) ~= nil
or _0x4919:find(string.char(115,112,101,101,100,119,97,103,111,110)) ~= nil
or _0x4919:find(string.char(115,112,101,101,100,99,97,114,116)) ~= nil
or _0x4919:find(string.char(105,100,111,108)) ~= nil
or _0x4919:find(string.char(104,111,115,104,105,110,111)) ~= nil
or _0x4919:find(string.char(111,116,97,107,117)) ~= nil
or _0x4919:find(string.char(102,97,114,109)) ~= nil then
return true
end
local _0x3FA0 = _0xCAF5()
local _0x6D8C = _0x3FA0 and (_0x3FA0[_0xB826] or _0x3FA0[_0x0B53])
if _0x6D8C then
if _0x6D8C.farm_amount ~= nil or _0x6D8C.is_farm == true or _0x6D8C._show_as_farm_unit == true or _0x6D8C.money ~= nil or _0x6D8C.income ~= nil then
return true
end
if _0x6D8C.tags and type(_0x6D8C.tags) ==string.char(116,97,98,108,101)then
for _0x620A, tg in ipairs(_0x6D8C.tags) do
if tostring(tg):lower():find(string.char(102,97,114,109)) then return true end
end
end
end
return false
end
_0x31CF.isFarmUnit = _0x60A5
local _0x552F = function(unitInput)
if not unitInput then return false end
local _0x0B53 =""local _0xB826 =""if type(unitInput) ==string.char(116,97,98,108,101)then
_0x0B53 = tostring(unitInput.name or unitInput.Name or""):lower()
_0xB826 = tostring(unitInput.id or unitInput.unitId or""):lower()
elseif type(unitInput) ==string.char(115,116,114,105,110,103)then
_0x0B53 = unitInput:lower()
elseif typeof and typeof(unitInput) ==string.char(73,110,115,116,97,110,99,101)then
_0x0B53 = unitInput.Name:lower()
local _0x3F52 = unitInput:FindFirstChild(string.char(95,115,116,97,116,115))
_0xB826 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and tostring(_0x3F52.id.Value):lower()) or""end
local _0x8B04 = _0x0B53:gsub(string.char(91,37,115,37,46,37,45,95,93),"")
local _0x078B = _0xB826:gsub(string.char(91,37,115,37,46,37,45,95,93),"")
return _0x8B04 ==string.char(99,101,111)or _0x8B04:find(string.char(99,101,111)) ~= nil
or _0x8B04:find(string.char(115,112,101,101,100,119,97,103,111,110)) ~= nil
or _0x8B04:find(string.char(115,112,101,101,100,99,97,114,116)) ~= nil
or _0x078B ==string.char(99,101,111)or _0x078B:find(string.char(99,101,111)) ~= nil
or _0x078B:find(string.char(115,112,101,101,100,119,97,103,111,110)) ~= nil
or _0x078B:find(string.char(115,112,101,101,100,99,97,114,116)) ~= nil
end
local _0xC89F = function(unitInput)
if not unitInput then return false end
local _0x0B53 =""local _0xB826 =""if type(unitInput) ==string.char(116,97,98,108,101)then
_0x0B53 = tostring(unitInput.name or unitInput.Name or""):lower()
_0xB826 = tostring(unitInput.id or unitInput.unitId or""):lower()
elseif type(unitInput) ==string.char(115,116,114,105,110,103)then
_0x0B53 = unitInput:lower()
_0xB826 = unitInput:lower()
elseif typeof and typeof(unitInput) ==string.char(73,110,115,116,97,110,99,101)then
_0x0B53 = unitInput.Name:lower()
local _0x3F52 = unitInput:FindFirstChild(string.char(95,115,116,97,116,115))
_0xB826 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and tostring(_0x3F52.id.Value):lower()) or""end
local _0x8B04 = _0x0B53:gsub(string.char(91,37,115,37,46,37,45,95,93),"")
local _0x078B = _0xB826:gsub(string.char(91,37,115,37,46,37,45,95,93),"")
return _0x8B04:find(string.char(115,104,97,100,111,119,103,105,114,108)) ~= nil
or _0x8B04:find(string.char(104,111,109,117,114,97)) ~= nil
or _0x078B:find(string.char(115,104,97,100,111,119,103,105,114,108)) ~= nil
or _0x078B:find(string.char(104,111,109,117,114,97)) ~= nil
end
_0x31CF.isGriffinUnit = function(unitInput)
if not unitInput then return false end
local _0x0B53 =""local _0xB826 =""if type(unitInput) ==string.char(116,97,98,108,101)then
_0x0B53 = tostring(unitInput.name or unitInput.Name or""):lower()
_0xB826 = tostring(unitInput.id or unitInput.unitId or""):lower()
elseif type(unitInput) ==string.char(115,116,114,105,110,103)then
_0x0B53 = unitInput:lower()
_0xB826 = unitInput:lower()
elseif typeof and typeof(unitInput) ==string.char(73,110,115,116,97,110,99,101)then
_0x0B53 = unitInput.Name:lower()
local _0x3F52 = unitInput:FindFirstChild(string.char(95,115,116,97,116,115))
_0xB826 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and tostring(_0x3F52.id.Value):lower()) or""end
local _0x8B04 = _0x0B53:gsub(string.char(91,37,115,37,46,37,45,95,93),"")
local _0x078B = _0xB826:gsub(string.char(91,37,115,37,46,37,45,95,93),"")
return _0x8B04:find(string.char(103,114,105,102,102)) ~= nil
or _0x8B04:find(string.char(102,101,109,116,111)) ~= nil
or _0x078B:find(string.char(103,114,105,102,102)) ~= nil
or _0x078B:find(string.char(102,101,109,116,111)) ~= nil
end
_0x31CF.isBuffFodderUnit = function(unitInput)
if not unitInput then return false end
local _0x0B53 =""local _0xB826 =""if type(unitInput) ==string.char(116,97,98,108,101)then
_0x0B53 = tostring(unitInput.name or unitInput.Name or""):lower()
_0xB826 = tostring(unitInput.id or unitInput.unitId or""):lower()
elseif type(unitInput) ==string.char(115,116,114,105,110,103)then
_0x0B53 = unitInput:lower()
_0xB826 = unitInput:lower()
elseif typeof and typeof(unitInput) ==string.char(73,110,115,116,97,110,99,101)then
_0x0B53 = unitInput.Name:lower()
local _0x3F52 = unitInput:FindFirstChild(string.char(95,115,116,97,116,115))
_0xB826 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and tostring(_0x3F52.id.Value):lower()) or""end
local _0xAB47 = (_0x0B53 ..string.char(32).. _0xB826):lower()
if _0xAB47:find(string.char(119,101,110,100,121)) ~= nil
or _0xAB47:find(string.char(101,114,119,105,110)) ~= nil
or _0xAB47:find(string.char(99,111,109,109,97,110,100,101,114)) ~= nil
or _0xAB47:find(string.char(108,101,97,102,121)) ~= nil
or _0xAB47:find(string.char(98,114,111,111,107)) ~= nil
or _0xAB47:find(string.char(115,111,117,108,107,105,110,103)) ~= nil
or _0xAB47:find(string.char(115,104,117,110,115,117,105)) ~= nil
or _0xAB47:find(string.char(98,117,102,102)) ~= nil then
return true
end
local _0x3FA0 = _0xCAF5 and _0xCAF5()
local _0x6D8C = _0x3FA0 and (_0x3FA0[_0xB826] or _0x3FA0[_0x0B53])
if _0x6D8C and _0x6D8C._show_as_buff_unit == true then
return true
end
return false
end
local _0x490B = function()
local _0xB9A4 = {}
local _0x9627 = _0x9DDA:FindFirstChild(string.char(95,66,65,83,69,83)) and _0x9DDA._BASES:FindFirstChild(string.char(112,118,101))
local _0x4296 = _0x9627 and _0x9627:FindFirstChild(string.char(76,65,78,69,83))
if _0x4296 then
for _0x620A, laneObj in ipairs(_0x4296:GetChildren()) do
local _0x37BC = {}
local _0x6829 = laneObj:FindFirstChild(string.char(115,112,97,119,110))
if _0x6829 and _0x6829:IsA(string.char(66,97,115,101,80,97,114,116)) then
table.insert(_0x37BC, _0x6829.Position)
end
for i = 1, 60 do
local _0x487C = laneObj:FindFirstChild(tostring(i))
if _0x487C and _0x487C:IsA(string.char(66,97,115,101,80,97,114,116)) then
table.insert(_0x37BC, _0x487C.Position)
end
end
local _0xAD4F = laneObj:FindFirstChild(string.char(102,105,110,97,108))
if _0xAD4F and _0xAD4F:IsA(string.char(66,97,115,101,80,97,114,116)) then
table.insert(_0x37BC, _0xAD4F.Position)
end
if #_0x37BC >= 2 then
_0xB9A4[laneObj.Name] = _0x37BC
end
end
end
if next(_0xB9A4) == nil then
local _0x37BC = {}
local _0xE71A = _0xD5C8.Character
if _0xE71A and _0xE71A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) then
local _0xB805 = _0xE71A.HumanoidRootPart.Position
table.insert(_0x37BC, _0xB805)
table.insert(_0x37BC, _0xB805 + _0xE71A.HumanoidRootPart.CFrame.LookVector * 100)
else
table.insert(_0x37BC, Vector3.new(0, 0, 0))
table.insert(_0x37BC, Vector3.new(0, 0, 100))
end
_0xB9A4[string.char(49)] = _0x37BC
end
_0x31CF.Lanes = _0xB9A4
return _0xB9A4
end
local _0xA527 = function(distFromStart, waypoints)
local _0xECFE = 0
for i = 1, #waypoints - 1 do
local _0x16A4 = waypoints[i]
local _0xC04A = waypoints[i + 1]
local _0x6A4B = (_0xC04A - _0x16A4).Magnitude
if distFromStart <= (_0xECFE + _0x6A4B) or i == (#waypoints - 1) then
local _0x1160 = 0
if _0x6A4B > 0 then
_0x1160 = math.clamp((distFromStart - _0xECFE) / _0x6A4B, 0, 1)
end
local _0xB805 = _0x16A4:Lerp(_0xC04A, _0x1160)
local _0x9EBF = Vector3.new(0, 0, -1)
if _0x6A4B > 0 then
_0x9EBF = (_0xC04A - _0x16A4).Unit
end
return _0xB805, _0x9EBF
end
_0xECFE = _0xECFE + _0x6A4B
end
return waypoints[#waypoints], Vector3.new(0, 0, -1)
end
local _0xB367 = nil
local function _0x67F5()
if not _0xB367 then
local _0x4CF6 = _0x5E4D()
if _0x4CF6 and _0x4CF6.load_client_service then
pcall(function()
_0xB367 = _0x4CF6.load_client_service(nil,string.char(85,110,105,116,67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101,67,108,105,101,110,116))
end)
end
end
return _0xB367
end
local _0x0EA7 = nil
local function _0xF5ED()
if not _0x0EA7 then
local _0x4CF6 = _0x5E4D()
if _0x4CF6 and _0x4CF6.load_client_service then
pcall(function()
_0x0EA7 = _0x4CF6.load_client_service(nil,string.char(69,110,100,112,111,105,110,116,115,67,108,105,101,110,116))
end)
end
end
return _0x0EA7
end
local _0xB0A9 = nil
local function _0x33CE()
if not _0xB0A9 then
local _0x4CF6 = _0x5E4D()
if _0x4CF6 and _0x4CF6.load_client_service then
pcall(function()
_0xB0A9 = _0x4CF6.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
end)
end
end
return _0xB0A9
end
local _0x2788 = nil
local function _0x57F5()
if not _0x2788 then
local _0x4CF6 = _0x5E4D()
if _0x4CF6 and _0x4CF6.load_core_service then
pcall(function()
_0x2788 = _0x4CF6.load_core_service(nil,string.char(85,110,105,116,83,101,114,118,105,99,101,67,111,114,101))
end)
end
end
return _0x2788
end
local _0x08B2 = 0
local _0x4091 = {}
local _0xE016 = function(force)
local _0x7D8B = _0x95D5()
if not force and (_0x7D8B - _0x08B2 < 0.15) and #_0x4091 > 0 then
return _0x4091
end
_0x08B2 = _0x7D8B
local _0xE46A = {}
local _0xBB64 = _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83))
if not _0xBB64 then
_0x4091 = _0xE46A
return _0xE46A
end
for _0x620A, unit in ipairs(_0xBB64:GetChildren()) do
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(112,108,97,121,101,114)) and _0x3F52.player.Value == _0xD5C8 then
table.insert(_0xE46A, unit)
end
end
_0x4091 = _0xE46A
return _0xE46A
end
local _0x8688 = 0
local _0x870D = {}
local _0x0A68 = function(force)
local _0x7D8B = _0x95D5()
if not force and (_0x7D8B - _0x8688 < 0.35) and #_0x870D > 0 then
_0x31CF.EquippedUnits = _0x870D
return _0x870D
end
_0x8688 = _0x7D8B
local _0x419C = {}
local _0x3FA0 = _0xCAF5()
local _0xE7C0 = _0x67F5()
local _0xE46A = _0xE016(true)
local _0x06C3 = {}
for _0x620A, _0xB417 in ipairs(_0xE46A) do
local _0x3F52 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) then
local _0xB826 = _0x3F52.id.Value
_0x06C3[_0xB826] = (_0x06C3[_0xB826] or 0) + 1
end
end
local _0x9C2D = _0xD5C8.PlayerGui:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
if _0x9C2D and _0x9C2D:FindFirstChild(string.char(76,105,118,101,115)) and _0x9C2D.Lives:FindFirstChild(string.char(70,114,97,109,101)) then
local _0xE8E8 = _0x9C2D.Lives.Frame:FindFirstChild(string.char(85,110,105,116,115))
if _0xE8E8 then
for slotIndex = 1, 6 do
local _0x241D = _0xE8E8:FindFirstChild(tostring(slotIndex))
if _0x241D and _0x241D:IsA(string.char(71,117,105,79,98,106,101,99,116)) then
local _0x1392 = _0x241D:GetAttribute(string.char(95,101,113,117,105,112,112,101,100,95,102,114,97,109,101,95,117,110,105,116,95,117,117,105,100))
if _0x1392 and _0x1392 ~=""then
local _0xF119 = _0x241D:FindFirstChild(string.char(110,97,109,101), true)
local _0x6256 = _0x241D:FindFirstChild(string.char(116,101,120,116), true)
local _0xCDEB = _0xF119 and _0xF119.Text or (string.char(83,108,111,116,32).. slotIndex)
local _0x86B9 = 500
if _0x6256 and _0x6256.Text then
local _0xBB91 = (string.gsub(_0x6256.Text,string.char(37,68),""))
local _0x8957 = tonumber(_0xBB91)
if _0x8957 and _0x8957 > 0 then
_0x86B9 = _0x8957
end
end
local _0xE7BD = nil
local _0xF160 = false
local _0x60A8 = false
local _0x76E3 = false
local _0x2564 = _0x6BCA.SlotLimits[slotIndex] or 4
if _0xE7C0 then
local _0x9DD9 = _0xE7C0.get_equipped_unit_by_uuid(_0x1392)
if _0x9DD9 then
_0xE7BD = _0x9DD9.unit_id
if _0x9DD9.traits then
for _0x620A, _0x7AAC in ipairs(_0x9DD9.traits) do
if _0x7AAC.trait ==string.char(117,110,105,113,117,101)then
_0x76E3 = true
break
end
end
end
if _0x3FA0 and _0x3FA0[_0xE7BD] then
local _0x6D8C = _0x3FA0[_0xE7BD]
if _0x6D8C.cost and _0x86B9 == 500 then
_0x86B9 = _0x6D8C.cost
end
if _0x6D8C.spawn_cap then
_0x2564 = _0x6D8C.spawn_cap
end
_0xF160 = (_0x6D8C.hill_unit == true)
_0x60A8 = (_0x6D8C.hybrid_placement == true)
end
end
end
local _0x350F = _0x76E3 and 1 or math.min(_0x6BCA.SlotLimits[slotIndex] or 6, _0x2564)
local _0x3B51 = (_0xE7BD and _0x06C3[_0xE7BD]) or 0
table.insert(_0x419C, {
_0x311E = slotIndex,
_0x1392 = _0x1392,
_0x0B53 = _0xCDEB,
_0xE7BD = _0xE7BD,
_0x86B9 = _0x86B9,
_0x14F0 = _0x3B51,
max = _0x350F,
spawnCap = _0x2564,
canPlaceMore = (_0x3B51 < _0x350F),
_0x0782 = _0xF160,
_0x60A8 = _0x60A8
})
end
end
end
end
end
_0x870D = _0x419C
_0x31CF.EquippedUnits = _0x419C
return _0x419C
end
local _0x9166 = function(unit, _0x4BBD)
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if not _0x3F52 then return nil end
local _0x3175 = _0x3F52:FindFirstChild(string.char(117,117,105,100)) and _0x3F52.uuid.Value
if not _0x3175 then return nil end
local _0xE7BD = _0x3F52:FindFirstChild(string.char(105,100)) and _0x3F52.id.Value
for _0x620A, _0x8F48 in ipairs(_0x4BBD) do
if _0x8F48.uuid == _0x3175 and (not _0xE7BD or not _0x8F48.unitId or _0x8F48.unitId == _0xE7BD) then
return _0x8F48.slot, _0x8F48.name
end
end
return nil, unit.Name
end
local _0x58D4 = function()
local _0x265A = _0xD5C8.PlayerGui:FindFirstChild(string.char(87,97,118,101,115)) or _0xD5C8.PlayerGui:FindFirstChild(string.char(119,97,118,101,95,103,117,105))
if _0x265A then
local _0xFD11 = _0x265A:FindFirstChild(string.char(87,97,118,101,78,117,109,98,101,114), true)
if _0xFD11 and _0xFD11:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
local _0x27ED = tonumber(_0xFD11.Text:match(string.char(37,100,43)))
if _0x27ED then return _0x27ED end
end
local _0x49BE = _0x265A:FindFirstChild(string.char(87,97,118,101), true)
if _0x49BE and _0x49BE:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
local _0x27ED = tonumber(_0x49BE.Text:match(string.char(37,100,43)))
if _0x27ED then return _0x27ED end
end
end
local _0xDD18 = _0x9DDA:FindFirstChild(string.char(95,115,116,97,116,115))
if _0xDD18 and _0xDD18:FindFirstChild(string.char(119,97,118,101)) then
return _0xDD18.wave.Value
end
return 1
end_0x31CF.SlotWaveReady = function(slotIndex)
local _0xBAAC = _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[slotIndex]
local _0xB28F = _0xBAAC and tonumber(_0xBAAC.PlaceWave) or 1
if _0xB28F <= 1 then
return true
end
local _0x347C = tonumber(_0x58D4()) or 0
return _0x347C >= _0xB28F
end
local _0x7DD5 = function()
local _0x1724 = _0xD5C8:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x1724 and _0x1724:FindFirstChild(string.char(114,101,115,111,117,114,99,101)) then
return _0x1724.resource.Value
end
return 0
end
local _0x80DD, _0x63E3
_0x31CF.getUnitRealRadius = function(unitOrInfo)
if not unitOrInfo then return 1.55 end
if not _0x31CF.UnitRadiusCache then
_0x31CF.UnitRadiusCache = setmetatable({}, { __mode =string.char(107)})
end
if typeof(unitOrInfo) ==string.char(73,110,115,116,97,110,99,101)then
if _0x31CF.UnitRadiusCache[unitOrInfo] then
return _0x31CF.UnitRadiusCache[unitOrInfo]
end
local _0x3F52 = unitOrInfo:FindFirstChild(string.char(95,115,116,97,116,115))
local _0xB826 = _0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and _0x3F52.id.Value
if _0xB826 and _0x31CF.UnitRadiusCache[_0xB826] then
_0x31CF.UnitRadiusCache[unitOrInfo] = _0x31CF.UnitRadiusCache[_0xB826]
return _0x31CF.UnitRadiusCache[_0xB826]
end
local _0x47AC = unitOrInfo:FindFirstChild(string.char(95,104,105,116,98,111,120))
if _0x47AC and _0x47AC:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0xE920 = math.max(_0x47AC.Size.X, _0x47AC.Size.Z) * 0.5
_0xE920 = math.clamp(_0xE920, 1.15, 3.2)
if _0xB826 then _0x31CF.UnitRadiusCache[_0xB826] = _0xE920 end
_0x31CF.UnitRadiusCache[unitOrInfo] = _0xE920
return _0xE920
end
local _0x2157 = (unitOrInfo:IsA(string.char(77,111,100,101,108)) and unitOrInfo.PrimaryPart) or unitOrInfo:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x2157 and _0x2157:IsA(string.char(66,97,115,101,80,97,114,116)) then
local _0xE920 = math.max(_0x2157.Size.X, _0x2157.Size.Z) * 0.5
_0xE920 = math.clamp(_0xE920, 1.15, 3.2)
if _0xB826 then _0x31CF.UnitRadiusCache[_0xB826] = _0xE920 end
_0x31CF.UnitRadiusCache[unitOrInfo] = _0xE920
return _0xE920
end
_0x31CF.UnitRadiusCache[unitOrInfo] = 1.55
return 1.55
end
local _0xE7BD = unitOrInfo.unitId
local _0xCDEB = (unitOrInfo.name or""):lower()
if _0xE7BD and _0x31CF.UnitRadiusCache[_0xE7BD] then
return _0x31CF.UnitRadiusCache[_0xE7BD]
end
local _0xBB64 = _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83))
if _0xBB64 then
for _0x620A, _0xB417 in ipairs(_0xBB64:GetChildren()) do
local _0x3F52 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and (_0x3F52.id.Value == _0xE7BD or _0xB417.Name:lower():find(_0xCDEB, 1, true)) then
local _0xE920 = _0x31CF.getUnitRealRadius(_0xB417)
if _0xE7BD then _0x31CF.UnitRadiusCache[_0xE7BD] = _0xE920 end
return _0xE920
end
end
end
if _0xCDEB:find(string.char(101,114,119,105,110)) or _0xCDEB:find(string.char(98,117,100,100,104,97)) or _0xCDEB:find(string.char(98,114,111,108,121)) or _0xCDEB:find(string.char(116,105,116,97,110)) or _0xCDEB:find(string.char(119,104,105,116,101,98,101,97,114,100)) or _0xCDEB:find(string.char(101,100,119,97,114,100)) or _0xCDEB:find(string.char(115,117,115,97,110,111,111)) then
return 2.35
elseif _0xCDEB:find(string.char(115,112,101,101,100,119,97,103,111,110)) or _0xCDEB:find(string.char(98,117,108,109,97)) or _0xCDEB:find(string.char(105,100,111,108)) or _0xCDEB:find(string.char(102,97,114,109)) or _0xCDEB:find(string.char(116,111,100,111,114,111,107,105)) or _0xCDEB:find(string.char(108,117,102,102,121)) or _0xCDEB:find(string.char(122,111,114,111)) then
return 1.25
elseif unitOrInfo.isHill then
return 1.35
end
return 1.55
end
_0x31CF.isSummonUnit = function(unit, _0x3F52, _0x3FA0)
if not unit then return true end
if not _0x3F52 and typeof and typeof(unit) ==string.char(73,110,115,116,97,110,99,101)then
_0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
end
if not _0x3F52 then return true end
local _0x11AD = _0x3F52:FindFirstChild(string.char(117,117,105,100))
if not _0x11AD or _0x11AD.Value == nil or _0x11AD.Value ==""then return true end
for _0x620A, _0x2A98 in ipairs({string.char(105,115,95,115,117,109,109,111,110),string.char(115,117,109,109,111,110,101,100),string.char(115,117,109,109,111,110),string.char(112,97,114,101,110,116,95,117,110,105,116),string.char(115,117,109,109,111,110,101,114),string.char(111,119,110,101,114,95,117,110,105,116),string.char(115,112,97,119,110,101,100,95,98,121)}) do
local _0x22AE = _0x3F52:FindFirstChild(_0x2A98) or unit:FindFirstChild(_0x2A98)
if _0x22AE and (not _0x22AE:IsA(string.char(86,97,108,117,101,66,97,115,101)) or (_0x22AE.Value ~= nil and _0x22AE.Value ~= false and _0x22AE.Value ~="")) then
return true
end
if unit:GetAttribute(_0x2A98) then return true end
end
local _0x9143 = _0x3F52:FindFirstChild(string.char(105,100))
local _0xB826 = _0x9143 and tostring(_0x9143.Value) or""local _0x6D8C = _0x3FA0 and _0x3FA0[_0xB826]
if _0x6D8C and (_0x6D8C.is_summon or _0x6D8C.summon or _0x6D8C.summoned_unit or _0x6D8C.spawn_script or _0x6D8C.not_humanoid_rig or _0x6D8C.cost == 0) then return true end
local _0x5309 = (unit.Name ..string.char(32).. _0xB826):lower()
return _0x5309:find(string.char(115,117,109,109,111,110)) ~= nil or _0x5309:find(string.char(109,105,110,105,111,110)) ~= nil or _0x5309:find(string.char(99,108,111,110,101)) ~= nil
or _0x5309:find(string.char(106,101,108,108,121,102,105,115,104)) ~= nil or _0x5309:find(string.char(97,98,121,115,115,97,108)) ~= nil or _0x5309:find(string.char(101,101,108)) ~= nil
or _0x5309:find(string.char(114,105,100,101,114)) ~= nil or _0x5309:find(string.char(115,99,111,117,116,32,99,111,114,112,115)) ~= nil or _0x5309:find(string.char(103,101,110,101,114,105,99)) ~= nil
or _0x5309:find(string.char(115,117,109,109,101,114,50,95)) ~= nil
end
_0x31CF.getOtherPlayersAnchors = function()
if _0x733B() then
_0x31CF.StickClusterCenter = nil
_0x31CF.PlayerAnchors = {}
return _0x31CF.PlayerAnchors
end
if _0x31CF.StickClusterCenter then
_0x31CF.PlayerAnchors = { _0x31CF.StickClusterCenter }
_0x31CF.PlayerAnchorsTime = _0x95D5()
return _0x31CF.PlayerAnchors
end
local _0xCE18 = (_0x31CF.PlayerAnchors and #_0x31CF.PlayerAnchors > 0) and 2.5 or 1.2
if _0x31CF.PlayerAnchors and _0x95D5() - (_0x31CF.PlayerAnchorsTime or 0) < _0xCE18 then
return _0x31CF.PlayerAnchors
end
if not _0x31CF.CachedMapSpawns or #_0x31CF.CachedMapSpawns == 0 then
local _0x0EC8 = {}
local _0x9627 = _0x9DDA:FindFirstChild(string.char(95,66,65,83,69,83)) and _0x9DDA._BASES:FindFirstChild(string.char(112,118,101))
local _0x4296 = _0x9627 and _0x9627:FindFirstChild(string.char(76,65,78,69,83))
if _0x4296 then
for _0x620A, laneObj in ipairs(_0x4296:GetChildren()) do
local _0x6829 = laneObj:FindFirstChild(string.char(115,112,97,119,110))
if _0x6829 and _0x6829:IsA(string.char(66,97,115,101,80,97,114,116)) then
table.insert(_0x0EC8, _0x6829.Position)
else
local _0xEA48 = laneObj:FindFirstChild(string.char(49))
if _0xEA48 and _0xEA48:IsA(string.char(66,97,115,101,80,97,114,116)) then
table.insert(_0x0EC8, _0xEA48.Position)
end
end
end
end
if #_0x0EC8 == 0 and _0x31CF.Lanes then
for _0x620A, _0x37BC in pairs(_0x31CF.Lanes) do
if _0x37BC and #_0x37BC > 0 then
table.insert(_0x0EC8, _0x37BC[1])
end
end
end
_0x31CF.CachedMapSpawns = _0x0EC8
end
local _0x0EC8 = _0x31CF.CachedMapSpawns or {}
local _0x1893 = {}
local _0x35B7 = {}
local _0x936C = _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83))
local _0x3FA0 = _0xCAF5()
if _0x936C then
for _0x620A, unit in ipairs(_0x936C:GetChildren()) do
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x5B5E = _0x3F52 and _0x3F52:FindFirstChild(string.char(112,108,97,121,101,114))
local _0x3DF7 = _0x5B5E and _0x5B5E.Value
if _0x3DF7 and _0x3DF7:IsA(string.char(80,108,97,121,101,114)) then
local _0xC30D = _0x60A5(unit)
if not _0xC30D and _0x3F52 then
local _0xDB86 = _0x3F52:FindFirstChild(string.char(102,97,114,109,95,97,109,111,117,110,116))
local _0x5AA4 = _0x3F52:FindFirstChild(string.char(98,97,115,101,95,102,97,114,109,95,97,109,111,117,110,116))
if (_0xDB86 and type(_0xDB86.Value) ==string.char(110,117,109,98,101,114)and _0xDB86.Value > 0) or (_0x5AA4 and type(_0x5AA4.Value) ==string.char(110,117,109,98,101,114)and _0x5AA4.Value > 0) then
_0xC30D = true
end
local _0xD7A8 = _0x3F52:FindFirstChild(string.char(105,115,95,102,97,114,109))
if _0xD7A8 and _0xD7A8.Value == true then
_0xC30D = true
end
end
local _0x9143 = _0x3F52 and _0x3F52:FindFirstChild(string.char(105,100))
local _0xB826 = _0x9143 and _0x9143.Value
local _0x6D8C = _0x3FA0 and _0xB826 and _0x3FA0[_0xB826]
if not _0xC30D and _0x6D8C then
if _0x6D8C.farm_amount ~= nil or _0x6D8C.is_farm == true or _0x6D8C._show_as_farm_unit == true or _0x6D8C.money ~= nil or _0x6D8C.income ~= nil then
_0xC30D = true
end
end
if not _0xC30D and not _0x31CF.isSummonUnit(unit, _0x3F52, _0x3FA0) then
local _0x2157 = unit.PrimaryPart or unit:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) or unit:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
local _0xB805 = _0x2157 and _0x2157.Position
if _0xB805 then
local _0x8B5A = math.huge
for _0x620A, sPos in ipairs(_0x0EC8) do
local _0x840D = (_0xB805 - sPos).Magnitude
if _0x840D < _0x8B5A then _0x8B5A = _0x840D end
end
local _0x0245 = { _0xB805 = _0xB805, distToSpawn = _0x8B5A }
if _0x3DF7 == _0xD5C8 then
table.insert(_0x35B7, _0x0245)
else
table.insert(_0x1893, _0x0245)
end
end
end
end
end
end
if #_0x1893 > 1 then
table.sort(_0x1893, function(_0x3C0B, _0x37AA)
return _0x3C0B.distToSpawn < _0x37AA.distToSpawn
end)
end
local _0xB8E7 = nil
if #_0x1893 > 0 then
_0xB8E7 = _0x1893[1].pos
_0x31CF.StickClusterCenter = _0xB8E7
_0x31CF.LastGridCompute = 0
if not _0x31CF._computingGrid then
task.spawn(_0x80DD)
end
end
local _0x73B9 = {}
if _0xB8E7 then
table.insert(_0x73B9, _0xB8E7)
end
_0x31CF.PlayerAnchors = _0x73B9
_0x31CF.PlayerAnchorsTime = _0x95D5()
return _0x73B9
end
_0x31CF.getMapKey = function()
if _0x733B() then return nil end
if _0x31CF.CurrentMapKey and _0x31CF.CurrentMapKey ~=""then
return _0x31CF.CurrentMapKey
end
local _0x76DC = _0x9DDA:FindFirstChild(string.char(95,77,65,80,95,67,79,78,70,73,71))
if _0x76DC then
local _0x0F50 = _0x76DC:FindFirstChild(string.char(71,101,116,76,101,118,101,108,68,97,116,97))
if _0x0F50 and _0x0F50:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
local _0xCA46, _0xC76F = pcall(function() return _0x0F50:InvokeServer() end)
if _0xCA46 and type(_0xC76F) ==string.char(116,97,98,108,101)then
_0x31CF.CurrentMapData = _0xC76F
local _0x31C9 = _0xC76F.id or _0xC76F.map or _0xC76F.name or _0xC76F._location_name
if _0x31C9 and tostring(_0x31C9) ~=""then
_0x31CF.CurrentMapKey = tostring(_0x31C9)
_0x31CF.CurrentMapName = tostring(_0xC76F.name or _0xC76F._location_name or _0xC76F.map or _0x31C9)
return _0x31CF.CurrentMapKey
end
end
end
if _0x76DC:FindFirstChild(string.char(77,97,112,78,97,109,101)) and _0x76DC.MapName.Value and _0x76DC.MapName.Value ~=""then
local _0x2D08 = _0x76DC:FindFirstChild(string.char(68,105,102,102,105,99,117,108,116,121)) and (string.char(95).. _0x76DC.Difficulty.Value) or""_0x31CF.CurrentMapKey = tostring(_0x76DC.MapName.Value) .. _0x2D08
_0x31CF.CurrentMapName = tostring(_0x76DC.MapName.Value)
return _0x31CF.CurrentMapKey
end
if _0x76DC:FindFirstChild(string.char(76,101,118,101,108)) and _0x76DC.Level.Value and _0x76DC.Level.Value ~=""then
_0x31CF.CurrentMapKey = tostring(_0x76DC.Level.Value)
_0x31CF.CurrentMapName = _0x31CF.CurrentMapKey
return _0x31CF.CurrentMapKey
end
if _0x76DC:FindFirstChild(string.char(65,114,101,97)) and _0x76DC.Area.Value and _0x76DC.Area.Value ~=""then
_0x31CF.CurrentMapKey = tostring(_0x76DC.Area.Value)
_0x31CF.CurrentMapName = _0x31CF.CurrentMapKey
return _0x31CF.CurrentMapKey
end
end
if _0x31CF.CurrentMatchLevel and tostring(_0x31CF.CurrentMatchLevel) ~=""then
_0x31CF.CurrentMapKey = tostring(_0x31CF.CurrentMatchLevel)
_0x31CF.CurrentMapName = _0x31CF.CurrentMapKey
return _0x31CF.CurrentMapKey
end
_0x31CF.CurrentMapKey =string.char(80,108,97,99,101,95).. tostring(game.PlaceId)
_0x31CF.CurrentMapName = _0x31CF.CurrentMapKey
return _0x31CF.CurrentMapKey
end
_0x31CF.getCustomPlacementArea = function()
if _0x733B() then return nil end
if not _0x6BCA.UseCustomPlacementArea then return nil end
if not _0x6BCA.CustomPlacementAreas then return nil end
local _0x5F53 = _0x31CF.getMapKey()
if _0x5F53 and _0x6BCA.CustomPlacementAreas[_0x5F53] then
local _0x0245 = _0x6BCA.CustomPlacementAreas[_0x5F53]
local _0xEDCD = tonumber(_0x0245.x or _0x0245.X)
local _0x3403 = tonumber(_0x0245.y or _0x0245.Y)
local _0xFD58 = tonumber(_0x0245.z or _0x0245.Z)
if _0xEDCD and _0x3403 and _0xFD58 then return Vector3.new(_0xEDCD, _0x3403, _0xFD58) end
end
if _0x31CF.CurrentMapData and type(_0x31CF.CurrentMapData) ==string.char(116,97,98,108,101)then
local _0xD4E7 = { _0x31CF.CurrentMapData.id, _0x31CF.CurrentMapData.map, _0x31CF.CurrentMapData._location_name, _0x31CF.CurrentMapData.name }
for _0x620A, altKey in ipairs(_0xD4E7) do
if altKey and _0x6BCA.CustomPlacementAreas[tostring(altKey)] then
local _0x0245 = _0x6BCA.CustomPlacementAreas[tostring(altKey)]
local _0xEDCD = tonumber(_0x0245.x or _0x0245.X)
local _0x3403 = tonumber(_0x0245.y or _0x0245.Y)
local _0xFD58 = tonumber(_0x0245.z or _0x0245.Z)
if _0xEDCD and _0x3403 and _0xFD58 then return Vector3.new(_0xEDCD, _0x3403, _0xFD58) end
end
end
end
return nil
end
_0x31CF.findClosestLanePoint = function(_0xB805)
local _0x4355 = nil
local _0x5A9D = math.huge
if _0x31CF.Lanes then
for _0x620A, waypoints in pairs(_0x31CF.Lanes) do
for _0x620A, wp in ipairs(waypoints) do
local _0x840D = (wp - _0xB805).Magnitude
if _0x840D < _0x5A9D then
_0x5A9D = _0x840D
_0x4355 = wp
end
end
end
end
return _0x4355 or (_0xB805 + Vector3.new(0, 0, 10))
end
_0x31CF.updatePlacementMarker = function()
local _0x1AEA = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114))
if _0x733B() or not _0x6BCA.UseCustomPlacementArea then
if _0x1AEA then _0x1AEA:Destroy() end
return
end
local _0x4503 = _0x31CF.getCustomPlacementArea()
if not _0x4503 then
if _0x1AEA then _0x1AEA:Destroy() end
return
end
if not _0x1AEA then
_0x1AEA = Instance.new(string.char(70,111,108,100,101,114))
_0x1AEA.Name =string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)_0x1AEA.Parent = _0x6009
end
local _0xC2ED = 0
local _0x222E = 0
if _0x31CF.Spots then
for _0x620A, _0xB2DF in ipairs(_0x31CF.Spots) do
if _0xB2DF.isCustomArea and not _0xB2DF.occupied and not _0x31CF.FailedSpots[_0xB2DF.index] then
if _0xB2DF.isHill then
_0x222E = _0x222E + 1
else
_0xC2ED = _0xC2ED + 1
end
end
end
end
local _0x33C4 = _0x1AEA:FindFirstChild(string.char(67,101,110,116,101,114,80,105,108,108,97,114))
if _0x33C4 then _0x33C4:Destroy() end
local _0x1780 = _0x1AEA:FindFirstChild(string.char(65,114,101,97,68,105,115,99))
if _0x1780 then _0x1780:Destroy() end
local _0xCEA9 = _0x1AEA:FindFirstChild(string.char(67,117,115,116,111,109,65,114,101,97,95,82,105,110,103))
if not _0xCEA9 then
_0xCEA9 = Instance.new(string.char(80,97,114,116))
_0xCEA9.Name =string.char(67,117,115,116,111,109,65,114,101,97,95,82,105,110,103)_0xCEA9.Size = Vector3.new(36, 0.08, 36)
_0xCEA9.CFrame = CFrame.new(_0x4503 + Vector3.new(0, 0.04, 0))
_0xCEA9.Anchored = true
_0xCEA9.CanCollide = false
_0xCEA9.CanQuery = false
_0xCEA9.CanTouch = false
_0xCEA9.Transparency = 1
_0xCEA9.Parent = _0x1AEA
local _0x6674 = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
_0x6674.Face = Enum.NormalId.Top
_0x6674.CanvasSize = Vector2.new(256, 256)
_0x6674.AlwaysOnTop = false
_0x6674.Parent = _0xCEA9
local _0x9FC8 = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x9FC8.Name =string.char(82,105,110,103,73,109,97,103,101)_0x9FC8.Size = UDim2.new(1, 0, 1, 0)
_0x9FC8.BackgroundTransparency = 1
_0x9FC8.Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,49,50,54,50,52,54,57,49,53,48,51,49,50,49,50)_0x9FC8.ImageColor3 = Color3.fromRGB(245, 158, 11)
_0x9FC8.ImageTransparency = 0.35
_0x9FC8.Parent = _0x6674
else
_0xCEA9.CFrame = CFrame.new(_0x4503 + Vector3.new(0, 0.04, 0))
end
local _0x7346 = _0x1AEA:FindFirstChild(string.char(67,117,115,116,111,109,65,114,101,97,95,84,97,103,80,97,114,116))
if not _0x7346 then
_0x7346 = Instance.new(string.char(80,97,114,116))
_0x7346.Name =string.char(67,117,115,116,111,109,65,114,101,97,95,84,97,103,80,97,114,116)_0x7346.Size = Vector3.new(0.1, 0.1, 0.1)
_0x7346.Position = _0x4503
_0x7346.Anchored = true
_0x7346.CanCollide = false
_0x7346.CanQuery = false
_0x7346.CanTouch = false
_0x7346.Transparency = 1
_0x7346.Parent = _0x1AEA
local _0xD546 = Instance.new(string.char(66,105,108,108,98,111,97,114,100,71,117,105))
_0xD546.Name =string.char(77,97,114,107,101,114,66,105,108,108,98,111,97,114,100)_0xD546.Size = UDim2.new(0, 240, 0, 26)
_0xD546.StudsOffset = Vector3.new(0, 5.5, 0)
_0xD546.AlwaysOnTop = true
_0xD546.Adornee = _0x7346
_0xD546.Parent = _0x7346
local _0x6777 = Instance.new(string.char(70,114,97,109,101))
_0x6777.Name =string.char(67,97,114,100)_0x6777.Size = UDim2.new(1, 0, 1, 0)
_0x6777.BackgroundColor3 = Color3.fromRGB(20, 20, 21)
_0x6777.BackgroundTransparency = 0.15
_0x6777.Parent = _0xD546
local _0x09DE = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x09DE.CornerRadius = UDim.new(0, 6)
_0x09DE.Parent = _0x6777
local _0xF44A = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xF44A.Name =string.char(83,116,114,111,107,101)_0xF44A.Color = Color3.fromRGB(245, 158, 11)
_0xF44A.Thickness = 1.2
_0xF44A.Transparency = 0.10
_0xF44A.Parent = _0x6777
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Name =string.char(76,97,98,101,108)_0xA9E2.Size = UDim2.new(1, 0, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.TextColor3 = Color3.fromRGB(251, 191, 36)
_0xA9E2.TextSize = 11
_0xA9E2.Font = Enum.Font.GothamMedium
_0xA9E2.Text = string.format(string.char(67,117,115,116,111,109,32,65,114,101,97,32,32,194,183,32,32,83,97,118,101,100,32,32,194,183,32,32,37,100,32,103,114,111,117,110,100,32,32,194,183,32,32,37,100,32,104,105,108,108), _0xC2ED, _0x222E)
_0xA9E2.Parent = _0x6777
else
_0x7346.Position = _0x4503
local _0xD546 = _0x7346:FindFirstChild(string.char(77,97,114,107,101,114,66,105,108,108,98,111,97,114,100))
local _0x6777 = _0xD546 and _0xD546:FindFirstChild(string.char(67,97,114,100))
local _0xA9E2 = _0x6777 and _0x6777:FindFirstChild(string.char(76,97,98,101,108))
if _0xA9E2 then
_0xA9E2.Text = string.format(string.char(67,117,115,116,111,109,32,65,114,101,97,32,32,194,183,32,32,83,97,118,101,100,32,32,194,183,32,32,37,100,32,103,114,111,117,110,100,32,32,194,183,32,32,37,100,32,104,105,108,108), _0xC2ED, _0x222E)
end
end
end
_0x31CF.startPickingPlacementArea = function()
if _0x733B() then
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(69,110,116,101,114,32,97,32,109,97,116,99,104,32,102,105,114,115,116,32,116,111,32,99,108,105,99,107,32,97,110,100,32,115,101,116,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,32,102,111,114,32,116,104,97,116,32,109,97,112,33)})
end
return
end
if _0x31CF.PickingPlacementArea then
_0x31CF.PickingPlacementArea = false
if _0x31CF.PlacementPickConn then
_0x31CF.PlacementPickConn:Disconnect()
_0x31CF.PlacementPickConn = nil
end
if _0x31CF.PlacementPickMouseConn then
_0x31CF.PlacementPickMouseConn:Disconnect()
_0x31CF.PlacementPickMouseConn = nil
end
local _0xB6D3 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114))
if _0xB6D3 then _0xB6D3:Destroy() end
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(67,97,110,99,101,108,108,101,100,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,32,112,105,99,107,101,114,46)})
end
return
end
_0x31CF.PickingPlacementArea = true
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(67,108,105,99,107,32,111,110,32,116,104,101,32,109,97,112,32,116,111,32,115,101,116,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,33,32,40,82,105,103,104,116,45,99,108,105,99,107,32,111,114,32,69,83,67,32,116,111,32,99,97,110,99,101,108,41)})
end
local _0x85D5 = _0x31CF.HubWindow
local _0x2880 = _0x85D5 and _0x85D5.items and _0x85D5.items[string.char(109,97,105,110)] and _0x85D5.items[string.char(109,97,105,110)].Visible
if _0x85D5 and _0x85D5.toggle_menu then
pcall(function() _0x85D5.toggle_menu(false) end)
elseif _0x85D5 and _0x85D5.items and _0x85D5.items[string.char(109,97,105,110)] then
pcall(function() _0x85D5.items[string.char(109,97,105,110)].Visible = false end)
end
local function _0xF682()
if _0x2880 and _0x85D5 then
if _0x85D5.toggle_menu then
pcall(function() _0x85D5.toggle_menu(true) end)
elseif _0x85D5.items and _0x85D5.items[string.char(109,97,105,110)] then
pcall(function() _0x85D5.items[string.char(109,97,105,110)].Visible = true end)
end
end
end
local _0xB6D3 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114))
if not _0xB6D3 then
_0xB6D3 = Instance.new(string.char(70,111,108,100,101,114))
_0xB6D3.Name =string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114)_0xB6D3.Parent = _0x6009
end
_0xB6D3:ClearAllChildren()
local _0x4D0C = Instance.new(string.char(80,97,114,116))
_0x4D0C.Name =string.char(72,111,118,101,114,82,105,110,103)_0x4D0C.Size = Vector3.new(36, 0.08, 36)
_0x4D0C.Anchored = true
_0x4D0C.CanCollide = false
_0x4D0C.CanQuery = false
_0x4D0C.CanTouch = false
_0x4D0C.Transparency = 1
_0x4D0C.Parent = _0xB6D3
local _0x6674 = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
_0x6674.Face = Enum.NormalId.Top
_0x6674.CanvasSize = Vector2.new(256, 256)
_0x6674.AlwaysOnTop = false
_0x6674.Parent = _0x4D0C
local _0x9FC8 = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x9FC8.Size = UDim2.new(1, 0, 1, 0)
_0x9FC8.BackgroundTransparency = 1
_0x9FC8.Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,49,50,54,50,52,54,57,49,53,48,51,49,50,49,50)_0x9FC8.ImageColor3 = Color3.fromRGB(76, 195, 138)
_0x9FC8.ImageTransparency = 0.25
_0x9FC8.Parent = _0x6674
local _0xF7CB = Instance.new(string.char(80,97,114,116))
_0xF7CB.Name =string.char(72,111,118,101,114,84,97,103)_0xF7CB.Size = Vector3.new(0.1, 0.1, 0.1)
_0xF7CB.Anchored = true
_0xF7CB.CanCollide = false
_0xF7CB.CanQuery = false
_0xF7CB.CanTouch = false
_0xF7CB.Transparency = 1
_0xF7CB.Parent = _0xB6D3
local _0xD546 = Instance.new(string.char(66,105,108,108,98,111,97,114,100,71,117,105))
_0xD546.Size = UDim2.new(0, 240, 0, 26)
_0xD546.StudsOffset = Vector3.new(0, 5.5, 0)
_0xD546.AlwaysOnTop = true
_0xD546.Adornee = _0xF7CB
_0xD546.Parent = _0xF7CB
local _0x6777 = Instance.new(string.char(70,114,97,109,101))
_0x6777.Size = UDim2.new(1, 0, 1, 0)
_0x6777.BackgroundColor3 = Color3.fromRGB(20, 20, 21)
_0x6777.BackgroundTransparency = 0.15
_0x6777.Parent = _0xD546
local _0x09DE = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x09DE.CornerRadius = UDim.new(0, 6)
_0x09DE.Parent = _0x6777
local _0xF44A = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xF44A.Color = Color3.fromRGB(76, 195, 138)
_0xF44A.Thickness = 1.2
_0xF44A.Transparency = 0.10
_0xF44A.Parent = _0x6777
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Size = UDim2.new(1, 0, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.Text =string.char(67,108,105,99,107,32,71,114,111,117,110,100,32,116,111,32,83,101,116,32,80,108,97,99,101,109,101,110,116,32,32,194,183,32,32,69,83,67,32,116,111,32,67,97,110,99,101,108)_0xA9E2.TextColor3 = Color3.fromRGB(76, 195, 138)
_0xA9E2.TextSize = 11
_0xA9E2.Font = Enum.Font.GothamMedium
_0xA9E2.Parent = _0x6777
local _0x0D07 = nil
local function _0x2B2B(screenPos)
local _0xA433 = _0xD5C8:GetMouse()
if _0xA433 and _0xA433.Hit and _0xA433.Target then
local _0x7AAC = _0xA433.Target
local _0x925F = _0x7AAC:IsDescendantOf(_0x6009)
or (_0xB6D3 and _0x7AAC:IsDescendantOf(_0xB6D3))
or (_0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)) and _0x7AAC:IsDescendantOf(_0x9DDA._AJ_HUB_PlacementMarker))
or (_0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) and _0x7AAC:IsDescendantOf(_0x9DDA._AJ_HUB_VisualGrid))
if not _0x925F then
return _0xA433.Hit.Position
end
end
local _0xF430 = _0x6009:ViewportPointToRay(screenPos.X, screenPos.Y)
local _0x6804 = RaycastParams.new()
_0x6804.FilterType = Enum.RaycastFilterType.Exclude
_0x6804.RespectCanCollide = false
local _0x03E3 = {}
if _0xD5C8.Character then table.insert(_0x03E3, _0xD5C8.Character) end
if _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83)) then table.insert(_0x03E3, _0x9DDA._UNITS) end
if _0x9DDA:FindFirstChild(string.char(95,69,78,69,77,73,69,83)) then table.insert(_0x03E3, _0x9DDA._ENEMIES) end
if _0x9DDA:FindFirstChild(string.char(95,69,70,70,69,67,84,83)) then table.insert(_0x03E3, _0x9DDA._EFFECTS) end
if _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) then table.insert(_0x03E3, _0x9DDA._AJ_HUB_VisualGrid) end
if _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)) then table.insert(_0x03E3, _0x9DDA._AJ_HUB_PlacementMarker) end
if _0xB6D3 then table.insert(_0x03E3, _0xB6D3) end
_0x6804.FilterDescendantsInstances = _0x03E3
local _0xD9A4 = _0x9DDA:Raycast(_0xF430.Origin, _0xF430.Direction * 2000, _0x6804)
if _0xD9A4 and _0xD9A4.Position then
return _0xD9A4.Position
end
if _0xA433 and _0xA433.Hit then
return _0xA433.Hit.Position
end
return nil
end
local _0xD593
_0xD593 = _0xDF71.RenderStepped:Connect(function()
if not _0x31CF.PickingPlacementArea or not _0xB6D3 or not _0xB6D3.Parent then
if _0xD593 then _0xD593:Disconnect(); _0xD593 = nil end
return
end
local _0xA02A = _0xD885:GetMouseLocation()
local _0xB805 = _0x2B2B(_0xA02A)
if _0xB805 then
_0x0D07 = _0xB805
_0x4D0C.CFrame = CFrame.new(_0xB805 + Vector3.new(0, 0.06, 0))
_0xF7CB.Position = _0xB805
_0x9FC8.ImageTransparency = 0.25
_0x6777.BackgroundTransparency = 0.15
_0xA9E2.TextTransparency = 0
_0xF44A.Transparency = 0.10
else
_0x9FC8.ImageTransparency = 1
_0x6777.BackgroundTransparency = 1
_0xA9E2.TextTransparency = 1
_0xF44A.Transparency = 1
end
end)
if _0x31CF.PlacementPickConn then
_0x31CF.PlacementPickConn:Disconnect()
_0x31CF.PlacementPickConn = nil
end
if _0x31CF.PlacementPickMouseConn then
_0x31CF.PlacementPickMouseConn:Disconnect()
_0x31CF.PlacementPickMouseConn = nil
end
local _0x4615 = _0x95D5()
local function _0xB44A()
_0x31CF.PickingPlacementArea = false
if _0x31CF.PlacementPickConn then _0x31CF.PlacementPickConn:Disconnect(); _0x31CF.PlacementPickConn = nil end
if _0x31CF.PlacementPickMouseConn then _0x31CF.PlacementPickMouseConn:Disconnect(); _0x31CF.PlacementPickMouseConn = nil end
if _0xD593 then _0xD593:Disconnect(); _0xD593 = nil end
if _0xB6D3 then _0xB6D3:Destroy() end
_0xF682()
end
local function _0x31C7()
if _0x95D5() - _0x4615 < 0.25 then return end
local _0xA02A = _0xD885:GetMouseLocation()
local _0xA433 = _0xD5C8:GetMouse()
local _0xEE8C = _0x2B2B(_0xA02A) or _0x0D07 or (_0x4D0C and _0x4D0C.Position) or (_0xA433 and _0xA433.Hit and _0xA433.Hit.Position)
if _0xEE8C then
_0xB44A()
local _0x5F53 = _0x31CF.getMapKey() orstring.char(67,117,114,114,101,110,116,77,97,112)_0x6BCA.CustomPlacementAreas = _0x6BCA.CustomPlacementAreas or {}
_0x6BCA.CustomPlacementAreas[_0x5F53] = {
_0x227F = math.floor(_0xEE8C.X * 10) / 10,
_0xDA42 = math.floor(_0xEE8C.Y * 10) / 10,
z = math.floor(_0xEE8C.Z * 10) / 10,
_0x0B53 = _0x31CF.CurrentMapName or _0x5F53
}
_0x6BCA.UseCustomPlacementArea = true
pcall(_0xFFA3)
pcall(_0x80DD)
pcall(_0x31CF.updatePlacementMarker)
pcall(_0x63E3)
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 = string.format(string.char(80,108,97,99,101,109,101,110,116,32,97,114,101,97,32,115,97,118,101,100,32,102,111,114,32,91,37,115,93,33,32,40,37,46,49,102,44,32,37,46,49,102,44,32,37,46,49,102,41), _0x5F53, _0xEE8C.X, _0xEE8C.Y, _0xEE8C.Z)
})
end
end
end
pcall(function()
local _0xA433 = _0xD5C8:GetMouse()
_0x31CF.PlacementPickMouseConn = _0xA433.Button1Down:Connect(_0x31C7)
end)
_0x31CF.PlacementPickConn = _0xD885.InputBegan:Connect(function(input, gameProcessed)
if not _0x31CF.PickingPlacementArea then
_0xB44A()
return
end
if input.UserInputType == Enum.UserInputType.MouseButton2 or input.KeyCode == Enum.KeyCode.Escape then
_0xB44A()
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(67,97,110,99,101,108,108,101,100,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,32,112,105,99,107,101,114,46)})
end
return
end
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0x31C7()
end
end)
end
_0x31CF.clearPlacementArea = function()
if _0x733B() then
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(69,110,116,101,114,32,97,32,109,97,116,99,104,32,116,111,32,99,108,101,97,114,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,32,102,111,114,32,116,104,97,116,32,109,97,112,46)})
end
return
end
local _0x5F53 = _0x31CF.getMapKey()
if _0x5F53 and _0x6BCA.CustomPlacementAreas and _0x6BCA.CustomPlacementAreas[_0x5F53] then
_0x6BCA.CustomPlacementAreas[_0x5F53] = nil
_0xFFA3()
_0x31CF.updatePlacementMarker()
_0x80DD()
_0x63E3()
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 = string.format(string.char(67,108,101,97,114,101,100,32,99,117,115,116,111,109,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,32,102,111,114,32,91,37,115,93,33), _0x5F53)
})
end
else
if _0xF396 and _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(78,111,32,99,117,115,116,111,109,32,112,108,97,99,101,109,101,110,116,32,97,114,101,97,32,115,101,116,32,102,111,114,32,116,104,105,115,32,109,97,112,46)})
end
end
end
_0x80DD = function()
if _0x95D5() - (_0x31CF.LastGridCompute or 0) < 2.5 and #_0x31CF.Spots > 0 then
return _0x31CF.Spots
end
if _0x733B() then
_0x31CF.Spots = {}
_0x31CF.FailedSpots = {}
_0x31CF.NextSpot = nil
_0x31CF.NextSlot = nil
_0x31CF.NextUnitInfo = nil
_0x31CF.WebhookSentForCurrentMatch = false
_0x31CF.MatchStartTime = _0x95D5()
_0x31CF.CurrentMapKey = nil
_0x31CF.CurrentMapName = nil
_0x31CF.CurrentMapData = nil
_0x31CF.AntiPunishIdx = nil
_0x31CF.AntiPunishWalking = false
_0x31CF.PlayerAnchors = nil
_0x31CF.StickClusterCenter = nil
_0x31CF.GriffinBuffCompleted = false
_0x31CF.GriffinPlacedOnce = false
local _0x22AE = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if _0x22AE then _0x22AE:Destroy() end
local _0x2995 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119))
if _0x2995 then _0x2995:Destroy() end
local _0xA342 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114))
if _0xA342 then _0xA342:Destroy() end
local _0xD349 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114))
if _0xD349 then _0xD349:Destroy() end
return
end
_0x490B()
local _0x6804 = RaycastParams.new()
_0x6804.FilterType = Enum.RaycastFilterType.Exclude
local _0x03E3 = {}
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x6B3F.Character then
table.insert(_0x03E3, _0x6B3F.Character)
end
end
if _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83)) then
table.insert(_0x03E3, _0x9DDA._UNITS)
end
if _0x9DDA:FindFirstChild(string.char(95,69,78,69,77,73,69,83)) then
table.insert(_0x03E3, _0x9DDA._ENEMIES)
end
if _0x9DDA:FindFirstChild(string.char(95,69,70,70,69,67,84,83)) then
table.insert(_0x03E3, _0x9DDA._EFFECTS)
end
if _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) then
table.insert(_0x03E3, _0x6009._AJ_HUB_VisualGrid)
end
if _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) then
table.insert(_0x03E3, _0x6009._AJ_HUB_GhostPreview)
end
_0x6804.FilterDescendantsInstances = _0x03E3
local _0x38D9 = {}
local _0xDCB1 = 1
local _0x24CB = 25.0local _0xC5FC = math.clamp(tonumber(_0x6BCA.PlacementSpacing) or 2.0, 1.5, 10)
local _0xDCED = _0xC5FC
local _0x673E = _0xC5FC
local _0xB937 = {}
local _0x193F = _0x9DDA:FindFirstChild(string.char(95,114,111,97,100))
local _0x3AFB = {
[_0x6BCA.PathPercentage] = true,
[_0x6BCA.FarmPathPercentage or 85] = true,
[95] = true
}
local _0x4BBD = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x4BBD) do
local _0x423B = _0x8F48.slot and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x8F48.slot]
if _0x552F(_0x8F48) and (not _0x423B or not _0x423B.CustomPath or _0x423B.CustomPath == 0) then
_0x3AFB[95] = true
elseif _0x60A5(_0x8F48) and (not _0x423B or not _0x423B.CustomPath or _0x423B.CustomPath == 0) then
_0x3AFB[_0x6BCA.FarmPathPercentage or 85] = true
end
end
if _0x31CF.hasAutoGriffithConfigured and _0x31CF.hasAutoGriffithConfigured() then
_0x3AFB[60] = true
end
if _0x6BCA.UnitCustomSettings then
for _0xB2DF = 1, 6 do
local _0x4CAE = _0x6BCA.UnitCustomSettings[_0xB2DF]
if _0x4CAE and _0x4CAE.CustomPath and _0x4CAE.CustomPath > 0 then
_0x3AFB[_0x4CAE.CustomPath] = true
end
end
end
if _0x31CF._computingGrid then
return _0x31CF.Spots
end
_0x31CF._computingGrid = true
local function _0x002C(resSpots)
_0x31CF._computingGrid = false
return resSpots
end
local _0xD8D4 = OverlapParams.new()
_0xD8D4.FilterType = Enum.RaycastFilterType.Exclude
_0xD8D4.FilterDescendantsInstances = _0x03E3
local _0x7F74 = _0x9DDA:FindFirstChild(string.char(95,116,101,114,114,97,105,110))
local _0x9EA0 = _0x9DDA:FindFirstChild(string.char(95,109,97,112))
local _0xC971 = _0x9DDA:FindFirstChild(string.char(95,66,65,83,69,83))
local _0x2BCF = _0xD885.TouchEnabled and 40 or 120
local _0x3D5E = 0
local _0x9DD0 = function(_0xBFC1, pY, _0xB600)
if not _0xBFC1 or not _0xBFC1.Instance then return false end
local _0x0873 = _0xBFC1.Instance
if _0x0873.CanCollide == false or (_0x0873.Transparency and _0x0873.Transparency > 0.8) then
return false
end
local _0x655A = _0xB600 and 0.70 or 0.80
if _0xBFC1.Normal and _0xBFC1.Normal.Y < _0x655A then
return false
end
if not _0xB600 then
local _0xEF93 = _0xBFC1.Position.Y - pY
if _0xEF93 < -1.8 then
return false
end
end
local _0x6B3F = _0xBFC1.Position
local _0x4363 = _0x9DDA:Raycast(_0x6B3F + Vector3.new(0, 0.2, 0), Vector3.new(0, 4.2, 0), _0x6804)
if _0x4363 then
return false
end
local _0x36B2 = _0x9DDA:GetPartBoundsInRadius(_0x6B3F + Vector3.new(0, 1.6, 0), 1.05, _0xD8D4)
if _0x36B2 and #_0x36B2 > 0 then
for _0x620A, bPart in ipairs(_0x36B2) do
if bPart.CanCollide
and bPart ~= _0x0873
and not (_0x7F74 and bPart:IsDescendantOf(_0x7F74))
and not (_0x9EA0 and bPart:IsDescendantOf(_0x9EA0))
and not (_0xC971 and bPart:IsDescendantOf(_0xC971))
and not (_0x193F and bPart:IsDescendantOf(_0x193F)) then
return false
end
end
end
return true
end
local _0x7495 = {}
local _0xDF34 = 17.5 + _0xC5FC
local _0x218B = function(_0xB805)
for _0x620A, _0x4CAE in ipairs(_0x7495) do
local _0x3FC3, _0xD4A4 = _0xB805.X - _0x4CAE.X, _0xB805.Z - _0x4CAE.Z
if _0x3FC3 * _0x3FC3 + _0xD4A4 * _0xD4A4 <= _0xDF34 * _0xDF34 then
return true
end
end
return false
end
local _0xFE29 = (_0xC5FC * 0.72) * (_0xC5FC * 0.72)
local _0x6E8B = function(_0xB805)
for _0x620A, _0xB2DF in ipairs(_0x38D9) do
local _0x3FC3, _0xD4A4 = _0xB2DF.position.X - _0xB805.X, _0xB2DF.position.Z - _0xB805.Z
if _0x3FC3 * _0x3FC3 + _0xD4A4 * _0xD4A4 < _0xFE29 then
return true
end
end
return false
end
for laneName, waypoints in pairs(_0x31CF.Lanes) do
if #waypoints >= 2 then
local _0x31CA = 0
for i = 1, #waypoints - 1 do
_0x31CA = _0x31CA + (waypoints[i + 1] - waypoints[i]).Magnitude
end
local _0x8B3A = {}
if _0x3AFB[_0x6BCA.PathPercentage] then
table.insert(_0x8B3A, _0x6BCA.PathPercentage)
end
for _0x740C in pairs(_0x3AFB) do
if _0x740C ~= _0x6BCA.PathPercentage then
table.insert(_0x8B3A, _0x740C)
end
end
for _0x620A, _0x740C in ipairs(_0x8B3A) do
local _0x944D = 17.5
local _0x103E = math.clamp(_0x740C / 100, 0, 1) * _0x31CA
local _0xA2C6, _0xD872 = _0xA527(_0x103E, waypoints)
table.insert(_0x7495, _0xA2C6)
local _0xD44F = math.floor(_0x944D / _0xC5FC)
for gz = -_0xD44F, _0xD44F do
local _0xD4A4 = gz * _0xC5FC
for gx = -_0xD44F, _0xD44F do
local _0x2FC2 = gx * _0xC5FC
if (_0x2FC2 * _0x2FC2 + _0xD4A4 * _0xD4A4) <= (_0x944D * _0x944D) then
_0x3D5E = _0x3D5E + 1
if _0x3D5E % _0x2BCF == 0 then
task.wait()
if _0x733B() then
return _0x002C(_0x31CF.Spots)
end
end
local _0xEEC5 = _0xA2C6 + Vector3.new(_0x2FC2, 0, _0xD4A4)
local _0xF591 = _0x9DDA:Raycast(_0xEEC5 + Vector3.new(0, 25, 0), Vector3.new(0, -50, 0), _0x6804)
if _0xF591 and _0x9DD0(_0xF591, _0xA2C6.Y) then
local _0x26E8 = _0xF591.Instance
local _0xA95E = _0xF591.Position.Y - _0xA2C6.Y
local _0x387A = (_0x193F and _0x26E8:IsDescendantOf(_0x193F)) or _0x26E8.Name:lower():find(string.char(114,111,97,100)) ~= nil
if _0x6BCA.PlaceAnywhere or not _0x387A then
local _0x0782 = _0xA95E > 2.0 or _0x26E8.Name:lower():find(string.char(104,105,108,108)) ~= nil
local _0xE557 = math.floor(_0xF591.Position.X / 1.45) ..string.char(95).. math.floor(_0xF591.Position.Z / 1.45)
if not _0xB937[_0xE557] and not _0x6E8B(_0xF591.Position) then
_0xB937[_0xE557] = true
table.insert(_0x38D9, {
_0x27C9 = _0xDCB1,
lane = laneName,
pathPercent = _0x740C,
_0x7726 = _0xF591.Position,
_0xE1D6 = _0xA2C6,
_0x0782 = _0x0782,
_0x387A = _0x387A,
_0x103E = (_0xF591.Position - _0xA2C6).Magnitude,
occupied = false,
unit = nil
})
_0xDCB1 = _0xDCB1 + 1
end
end
end
end
end
end
end
local _0xF4C5 = {-25, -20, -15, -10, -5, 5, 10, 15, 20, 25}
for _0x840D = 5, _0x31CA - 5, 6.0 do
local _0x33C9, _0xA528 = _0xA527(_0x840D, waypoints)
local _0xF6BA = math.clamp(math.floor((_0x840D / _0x31CA) * 100), 1, 99)
local _0x283C = Vector3.new(_0xA528.X, 0, _0xA528.Z)
local _0xBEA8 = Vector3.new(1, 0, 0)
if _0x283C.Magnitude > 0.01 then
_0xBEA8 = Vector3.new(-_0x283C.Z, 0, _0x283C.X).Unit
end
for _0x620A, lat in ipairs(_0xF4C5) do
_0x3D5E = _0x3D5E + 1
if _0x3D5E % _0x2BCF == 0 then
task.wait()
if _0x733B() then
return _0x002C(_0x31CF.Spots)
end
end
local _0xAE2E = _0x33C9 + _0xBEA8 * lat
local _0xF591 = _0x9DDA:Raycast(_0xAE2E + Vector3.new(0, 25, 0), Vector3.new(0, -50, 0), _0x6804)
if _0xF591 and not _0x218B(_0xAE2E) and _0x9DD0(_0xF591, _0x33C9.Y) then
local _0x26E8 = _0xF591.Instance
local _0xA95E = _0xF591.Position.Y - _0x33C9.Y
local _0x387A = (_0x193F and _0x26E8:IsDescendantOf(_0x193F)) or _0x26E8.Name:lower():find(string.char(114,111,97,100)) ~= nil
if _0x6BCA.PlaceAnywhere or not _0x387A then
local _0x0782 = _0xA95E > 2.0 or _0x26E8.Name:lower():find(string.char(104,105,108,108)) ~= nil
local _0xE557 = math.floor(_0xF591.Position.X / 1.45) ..string.char(95).. math.floor(_0xF591.Position.Z / 1.45)
if not _0xB937[_0xE557] and not _0x6E8B(_0xF591.Position) then
_0xB937[_0xE557] = true
table.insert(_0x38D9, {
_0x27C9 = _0xDCB1,
lane = laneName,
pathPercent = _0xF6BA,
_0x7726 = _0xF591.Position,
_0xE1D6 = _0x33C9,
_0x0782 = _0x0782,
_0x387A = _0x387A,
_0x103E = 60 + math.abs(lat),
occupied = false,
unit = nil
})
_0xDCB1 = _0xDCB1 + 1
end
end
end
end
end
end
end
local _0x957E = _0x31CF.getCustomPlacementArea()
if _0x957E then
local _0xC50F = 26.0
local _0xE1D6 = _0x31CF.findClosestLanePoint(_0x957E)
local _0xF1D5 = _0x957E.Y
local _0x160C = _0x9DDA:Raycast(_0x957E + Vector3.new(0, 15, 0), Vector3.new(0, -35, 0), _0x6804)
if _0x160C and _0x9DD0(_0x160C, _0x957E.Y, true) then
_0xF1D5 = _0x160C.Position.Y
local _0x26E8 = _0x160C.Instance
local _0x387A = (_0x193F and _0x26E8:IsDescendantOf(_0x193F)) or _0x26E8.Name:lower():find(string.char(114,111,97,100)) ~= nil
if _0x6BCA.PlaceAnywhere or not _0x387A then
local _0x0782 = (_0x160C.Position.Y - _0x957E.Y) > 2.0 or _0x26E8.Name:lower():find(string.char(104,105,108,108)) ~= nil
local _0xE557 = math.floor(_0x160C.Position.X / 1.5) ..string.char(95).. math.floor(_0x160C.Position.Z / 1.5)
_0xB937[_0xE557] = true
table.insert(_0x38D9, {
_0x27C9 = _0xDCB1,
lane =string.char(99,117,115,116,111,109),
pathPercent = _0x6BCA.PathPercentage,
_0x7726 = _0x160C.Position,
_0xE1D6 = _0xE1D6,
_0x0782 = _0x0782,
_0x387A = _0x387A,
_0x103E = 0,
occupied = false,
unit = nil,
isCustomArea = true
})
_0xDCB1 = _0xDCB1 + 1
end
end
local _0xD44F = math.floor(_0xC50F / _0xC5FC)
for gz = -_0xD44F, _0xD44F do
local _0xD4A4 = gz * _0xC5FC
for gx = -_0xD44F, _0xD44F do
local _0x2FC2 = gx * _0xC5FC
local _0x170B = math.sqrt(_0x2FC2 * _0x2FC2 + _0xD4A4 * _0xD4A4)
if _0x170B <= _0xC50F and _0x170B > 0.5 then
_0x3D5E = _0x3D5E + 1
if _0x3D5E % _0x2BCF == 0 then
task.wait()
if _0x733B() then
return _0x002C(_0x31CF.Spots)
end
end
local _0xEEC5 = _0x957E + Vector3.new(_0x2FC2, 0, _0xD4A4)
local _0xF591 = _0x9DDA:Raycast(_0xEEC5 + Vector3.new(0, 25, 0), Vector3.new(0, -50, 0), _0x6804)
if _0xF591 and _0x9DD0(_0xF591, _0xF1D5, true) then
local _0x26E8 = _0xF591.Instance
local _0xA95E = _0xF591.Position.Y - _0xF1D5
local _0x387A = (_0x193F and _0x26E8:IsDescendantOf(_0x193F)) or _0x26E8.Name:lower():find(string.char(114,111,97,100)) ~= nil
if _0x6BCA.PlaceAnywhere or not _0x387A then
local _0x0782 = _0xA95E > 2.0 or _0x26E8.Name:lower():find(string.char(104,105,108,108)) ~= nil
local _0xE557 = math.floor(_0xF591.Position.X / 1.5) ..string.char(95).. math.floor(_0xF591.Position.Z / 1.5)
if not _0xB937[_0xE557] and not _0x6E8B(_0xF591.Position) then
_0xB937[_0xE557] = true
table.insert(_0x38D9, {
_0x27C9 = _0xDCB1,
lane =string.char(99,117,115,116,111,109),
pathPercent = _0x6BCA.PathPercentage,
_0x7726 = _0xF591.Position,
_0xE1D6 = _0xE1D6,
_0x0782 = _0x0782,
_0x387A = _0x387A,
_0x103E = (_0xF591.Position - _0x957E).Magnitude,
occupied = false,
unit = nil,
isCustomArea = true
})
_0xDCB1 = _0xDCB1 + 1
end
end
end
end
end
end
end
local _0xCD6A = nil
if _0x6BCA.PlaceStickToPlayers then
local _0x3C0B = _0x31CF.getOtherPlayersAnchors()
if #_0x3C0B > 0 then _0xCD6A = _0x3C0B end
end
if _0xCD6A and #_0xCD6A > 0 then
local _0x5551 = 16.0
local _0xEC6D = _0xCD6A[1]
local _0xE1D6 = _0x31CF.findClosestLanePoint(_0xEC6D) or _0xEC6D
local _0xF1D5 = _0xEC6D.Y
local _0xD44F = math.floor(_0x5551 / _0xC5FC)
for gz = -_0xD44F, _0xD44F do
local _0xD4A4 = gz * _0xC5FC
for gx = -_0xD44F, _0xD44F do
local _0x2FC2 = gx * _0xC5FC
local _0xE7D2 = math.sqrt(_0x2FC2 * _0x2FC2 + _0xD4A4 * _0xD4A4)
if _0xE7D2 <= _0x5551 and _0xE7D2 >= 1.2 then
_0x3D5E = _0x3D5E + 1
if _0x3D5E % _0x2BCF == 0 then
task.wait()
if _0x733B() then return _0x002C(_0x31CF.Spots) end
end
local _0xAE2E = _0xEC6D + Vector3.new(_0x2FC2, 0, _0xD4A4)
local _0xF591 = _0x9DDA:Raycast(_0xAE2E + Vector3.new(0, 25, 0), Vector3.new(0, -50, 0), _0x6804)
if _0xF591 and _0x9DD0(_0xF591, _0xF1D5, true) then
local _0x26E8 = _0xF591.Instance
local _0xA95E = _0xF591.Position.Y - _0xF1D5
local _0x387A = (_0x193F and _0x26E8:IsDescendantOf(_0x193F)) or _0x26E8.Name:lower():find(string.char(114,111,97,100)) ~= nil
if _0x6BCA.PlaceAnywhere or not _0x387A then
local _0x0782 = _0xA95E > 2.0 or _0x26E8.Name:lower():find(string.char(104,105,108,108)) ~= nil
local _0xE557 = math.floor(_0xF591.Position.X / 1.45) ..string.char(95).. math.floor(_0xF591.Position.Z / 1.45)
if not _0xB937[_0xE557] and not _0x6E8B(_0xF591.Position) then
_0xB937[_0xE557] = true
table.insert(_0x38D9, {
_0x27C9 = _0xDCB1,
lane =string.char(97,110,99,104,111,114),
pathPercent = _0x6BCA.PathPercentage,
_0x7726 = _0xF591.Position,
_0xE1D6 = _0xE1D6,
_0x0782 = _0x0782,
_0x387A = _0x387A,
_0x103E = _0xE7D2,
occupied = false,
unit = nil,
isPlayerAnchorSpot = true,
anchorDist = _0xE7D2
})
_0xDCB1 = _0xDCB1 + 1
end
end
end
end
end
end
end
_0x31CF.Spots = _0x38D9
_0x31CF.LastGridCompute = _0x95D5()
task.spawn(_0x31CF.updatePlacementMarker)
return _0x002C(_0x38D9)
end
local _0xC38C = 0
local _0x0DE7 = -1
local _0xDC86 = function(force)
local _0x7D8B = _0x95D5()
local _0xBB64 = _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83))
if not _0xBB64 or #_0x31CF.Spots == 0 then return end
local _0xBBFA = 0
for _0x620A, _0xB417 in ipairs(_0xBB64:GetChildren()) do
local _0xEB28 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
if _0xEB28 and _0xEB28:FindFirstChild(string.char(112,108,97,121,101,114)) and _0xEB28.player.Value then
_0xBBFA = _0xBBFA + 1
end
end
if not force and ((_0x7D8B - _0xC38C < 0.75) or ((_0xBBFA == _0x0DE7) and (_0x7D8B - _0xC38C < 3.0))) then
return
end
_0xC38C = _0x7D8B
_0x0DE7 = _0xBBFA
_0x31CF.refreshGridOccupancy = _0xDC86
local _0x0AD9 = {}
for _0x620A, unit in ipairs(_0xBB64:GetChildren()) do
local _0xEB28 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0xEB28 and _0xEB28:FindFirstChild(string.char(112,108,97,121,101,114)) and _0xEB28.player.Value then
local _0x2157 = unit.PrimaryPart or unit:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) or unit:FindFirstChild(string.char(95,104,105,116,98,111,120)) or unit:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
if _0x2157 then
local _0x6B3F = _0x2157.Position
local _0xE920 = _0x31CF.getUnitRealRadius(unit)
local _0x5C7F = (_0xE920 or 1.55) + 0.30
table.insert(_0x0AD9, {
_0x227F = _0x6B3F.X,
_0xDA42 = _0x6B3F.Y,
z = _0x6B3F.Z,
_0x5C7F = _0x5C7F,
safeDistSq = _0x5C7F * _0x5C7F,
unit = unit
})
end
end
end
local _0xEB3A = #_0x0AD9
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
_0x66B4.occupied = false
_0x66B4.unit = nil
if _0xEB3A > 0 then
local _0x71CD, _0xB4C3, _0x795E = _0x66B4.position.X, _0x66B4.position.Y, _0x66B4.position.Z
for i = 1, _0xEB3A do
local _0xB417 = _0x0AD9[i]
local _0x3FC3 = math.abs(_0xB417.x - _0x71CD)
if _0x3FC3 <= _0xB417.safeDist then
local _0xD4A4 = math.abs(_0xB417.z - _0x795E)
if _0xD4A4 <= _0xB417.safeDist and math.abs(_0xB417.y - _0xB4C3) <= 4.0 then
if (_0x3FC3 * _0x3FC3 + _0xD4A4 * _0xD4A4) <= _0xB417.safeDistSq then
_0x66B4.occupied = true
_0x66B4.unit = _0xB417.unit
break
end
end
end
end
end
end
end
_0x31CF.refreshGridOccupancy = _0xDC86
local _0x4802 = 0
_0x63E3 = function()
_0x4802 = _0x4802 + 1
local _0xC1B5 = _0x4802
local _0x936C = _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if _0x733B() or not _0x6BCA.ShowPlaceArea then
if _0x936C then _0x936C:Destroy() end
return
end
if not _0x936C then
_0x936C = Instance.new(string.char(70,111,108,100,101,114))
_0x936C.Name =string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)_0x936C.Parent = _0x9DDA
elseif _0x936C.Parent ~= _0x9DDA then
_0x936C.Parent = _0x9DDA
end
_0x936C:ClearAllChildren()
local _0xC2ED = 0
local _0x222E = 0
for _0x620A, _0xB2DF in ipairs(_0x31CF.Spots) do
if not _0xB2DF.occupied then
if _0xB2DF.isHill then
_0x222E = _0x222E + 1
else
_0xC2ED = _0xC2ED + 1
end
end
end
local _0x1263 = _0x0A68()
local _0x7F2C = _0x6BCA.PathPercentage
for laneName, waypoints in pairs(_0x31CF.Lanes) do
if #waypoints >= 2 then
local _0x31CA = 0
for i = 1, #waypoints - 1 do
_0x31CA = _0x31CA + (waypoints[i + 1] - waypoints[i]).Magnitude
end
local _0x103E = math.clamp(_0x7F2C / 100, 0, 1) * _0x31CA
local _0xA2C6, _0x620A = _0xA527(_0x103E, waypoints)
local _0xC2ED = 0
local _0x222E = 0
for _0x620A, _0xB2DF in ipairs(_0x31CF.Spots) do
if _0xB2DF.lane == laneName and not _0xB2DF.occupied and not _0x31CF.FailedSpots[_0xB2DF.index] and (_0xB2DF.position - _0xA2C6).Magnitude <= 18.0 then
if _0xB2DF.isHill then
_0x222E = _0x222E + 1
else
_0xC2ED = _0xC2ED + 1
end
end
end
local _0xCEA9 = Instance.new(string.char(80,97,114,116))
_0xCEA9.Name =string.char(82,105,110,103,95).. laneName ..string.char(95).. _0x7F2C
_0xCEA9.Size = Vector3.new(36, 0.08, 36)
_0xCEA9.CFrame = CFrame.new(_0xA2C6 + Vector3.new(0, 0.04, 0))
_0xCEA9.Anchored = true
_0xCEA9.CanCollide = false
_0xCEA9.CanQuery = false
_0xCEA9.CanTouch = false
_0xCEA9.Transparency = 1
_0xCEA9.Parent = _0x936C
local _0x6674 = Instance.new(string.char(83,117,114,102,97,99,101,71,117,105))
_0x6674.Face = Enum.NormalId.Top
_0x6674.CanvasSize = Vector2.new(256, 256)
_0x6674.AlwaysOnTop = false
_0x6674.Parent = _0xCEA9
local _0x9FC8 = Instance.new(string.char(73,109,97,103,101,76,97,98,101,108))
_0x9FC8.Size = UDim2.new(1, 0, 1, 0)
_0x9FC8.BackgroundTransparency = 1
_0x9FC8.Image =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,49,50,54,50,52,54,57,49,53,48,51,49,50,49,50)_0x9FC8.ImageColor3 = Color3.fromRGB(148, 163, 184)
_0x9FC8.ImageTransparency = 0.75
_0x9FC8.Parent = _0x6674
local _0x7346 = Instance.new(string.char(80,97,114,116))
_0x7346.Name =string.char(84,97,103,80,97,114,116,95).. laneName ..string.char(95).. _0x7F2C
_0x7346.Size = Vector3.new(0.1, 0.1, 0.1)
_0x7346.Position = _0xA2C6
_0x7346.Anchored = true
_0x7346.CanCollide = false
_0x7346.CanQuery = false
_0x7346.CanTouch = false
_0x7346.Transparency = 1
_0x7346.Parent = _0x936C
local _0xD546 = Instance.new(string.char(66,105,108,108,98,111,97,114,100,71,117,105))
_0xD546.Size = UDim2.new(0, 240, 0, 26)
_0xD546.StudsOffset = Vector3.new(0, 5.5, 0)
_0xD546.AlwaysOnTop = true
_0xD546.Adornee = _0x7346
_0xD546.Parent = _0x7346
local _0x6777 = Instance.new(string.char(70,114,97,109,101))
_0x6777.Size = UDim2.new(1, 0, 1, 0)
_0x6777.BackgroundColor3 = Color3.fromRGB(20, 20, 21)
_0x6777.BackgroundTransparency = 0.15
_0x6777.Parent = _0xD546
local _0x09DE = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x09DE.CornerRadius = UDim.new(0, 6)
_0x09DE.Parent = _0x6777
local _0xF44A = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xF44A.Color = Color3.fromRGB(48, 48, 54)
_0xF44A.Thickness = 1.0
_0xF44A.Transparency = 0.20
_0xF44A.Parent = _0x6777
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Size = UDim2.new(1, 0, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.Text = string.format(string.char(76,97,110,101,32,37,115,32,32,194,183,32,32,37,100,37,37,32,109,97,114,107,32,32,194,183,32,32,37,100,32,103,114,111,117,110,100,32,32,194,183,32,32,37,100,32,104,105,108,108), laneName, _0x7F2C, _0xC2ED, _0x222E)
_0xA9E2.TextColor3 = Color3.fromRGB(226, 232, 240)
_0xA9E2.TextSize = 11
_0xA9E2.Font = Enum.Font.GothamMedium
_0xA9E2.Parent = _0x6777
end
end
local _0xFB30 = {}
local _0x2426 = {}
for _0x620A, _0x8F48 in ipairs(_0x1263) do
local _0xE1CF = _0x31CF.hasAutoGriffithConfigured and _0x31CF.hasAutoGriffithConfigured()
local _0x9E5E = _0x31CF.GriffinBuffCompleted or (_0x31CF.isGriffinBuffCompleted and _0x31CF.isGriffinBuffCompleted())
local _0x346E = _0x31CF.isGriffinUnit(_0x8F48) and (_0xE1CF or _0x9E5E or _0x31CF.GriffinPlacedOnce)
if not _0x346E then
local _0x423B = _0x8F48.slot and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x8F48.slot]
local _0x1086 = _0x552F(_0x8F48)
local _0xC30D = _0x60A5(_0x8F48)
local _0x8FC9
if _0x423B and _0x423B.CustomPath and _0x423B.CustomPath > 0 then
_0x8FC9 = _0x423B.CustomPath
elseif _0x1086 then
_0x8FC9 = 95
elseif _0xC30D then
_0x8FC9 = _0x6BCA.FarmPathPercentage or 85
else
_0x8FC9 = _0x6BCA.PathPercentage
end
local _0x80F8 = 2
if _0x423B and _0x423B.Amount and _0x423B.Amount > 0 then
_0x80F8 = _0x423B.Amount
elseif _0x6BCA.SlotLimits and _0x6BCA.SlotLimits[_0x8F48.slot] and _0x6BCA.SlotLimits[_0x8F48.slot] > 0 then
_0x80F8 = _0x6BCA.SlotLimits[_0x8F48.slot]
elseif _0x8F48.max then
_0x80F8 = _0x8F48.max
end
local _0xB600 = (_0x423B and _0x423B.CustomPath and _0x423B.CustomPath > 0) or _0xC30D
local _0x4A56 = {}
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] and not _0x2426[_0x66B4.index] then
if not (_0xC30D and _0x66B4.isCustomArea) then
local _0x04B8 = false
if _0x8F48.isHybrid then
_0x04B8 = true
elseif _0x8F48.isHill then
_0x04B8 = _0x66B4.isHill
else
_0x04B8 = not _0x66B4.isHill
end
if _0x04B8 then
table.insert(_0x4A56, _0x66B4)
end
end
end
end
if #_0x4A56 == 0 and _0xC30D then
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] and not _0x2426[_0x66B4.index] and not _0x66B4.isCustomArea then
local _0x04B8 = false
if _0x8F48.isHybrid then
_0x04B8 = true
elseif _0x8F48.isHill then
_0x04B8 = _0x66B4.isHill
else
_0x04B8 = not _0x66B4.isHill
end
if _0x04B8 then
table.insert(_0x4A56, _0x66B4)
end
end
end
end
local _0xCD6A = _0x6BCA.PlaceStickToPlayers and _0x31CF.getOtherPlayersAnchors()
if _0x6BCA.PlaceStickToPlayers and (not _0xCD6A or #_0xCD6A == 0) then
_0x4A56 = {}
elseif _0xCD6A and #_0xCD6A > 0 and not _0xC30D then
local _0x1ACB = _0xCD6A[1]
table.sort(_0x4A56, function(_0x3C0B, _0x37AA)
local _0x533C = (_0x3C0B.position - _0x1ACB).Magnitude
local _0x5C22 = (_0x37AA.position - _0x1ACB).Magnitude
local _0x8052 = _0x533C <= 22.0
local _0x5C38 = _0x5C22 <= 22.0
if _0x8052 ~= _0x5C38 then
return _0x8052
end
return _0x533C < _0x5C22
end)
else
local _0x5D6F = nil
local _0x957E = (not _0xC30D) and _0x31CF.getCustomPlacementArea() or nil
if _0x957E then
_0x5D6F = _0x957E
elseif _0x31CF.Lanes then
local _0xA6AE = _0x31CF.Lanes[string.char(49)] or select(2, next(_0x31CF.Lanes))
if _0xA6AE and #_0xA6AE >= 2 then
local _0x31CA = 0
for i = 1, #_0xA6AE - 1 do
_0x31CA = _0x31CA + (_0xA6AE[i + 1] - _0xA6AE[i]).Magnitude
end
local _0x840D = math.clamp(_0x8FC9 / 100, 0, 1) * _0x31CA
_0x5D6F, _0x620A = _0xA527(_0x840D, _0xA6AE)
end
end
table.sort(_0x4A56, function(_0x3C0B, _0x37AA)
local _0x533C = _0x5D6F and (_0x3C0B.position - _0x5D6F).Magnitude or _0x3C0B.centerDistance
local _0x5C22 = _0x5D6F and (_0x37AA.position - _0x5D6F).Magnitude or _0x37AA.centerDistance
local _0x8052 = _0x533C <= 18.0
local _0x5C38 = _0x5C22 <= 18.0
if _0x8052 ~= _0x5C38 then
return _0x8052
end
return _0x533C < _0x5C22
end)
end
local _0x6915 = _0x31CF.getUnitRealRadius(_0x8F48)
local _0xBD25 = math.max(_0x6915 * 1.85, 2.1)
local _0xAB09 = _0xBD25 * _0xBD25
local _0x87B4 = {}
for _0x620A, _0x66B4 in ipairs(_0x4A56) do
if #_0x87B4 >= _0x80F8 then break end
local _0x1D3E = false
for _0x620A, prev in ipairs(_0x87B4) do
local _0x3FC3 = _0x66B4.position.X - prev.position.X
local _0xD4A4 = _0x66B4.position.Z - prev.position.Z
if (_0x3FC3 * _0x3FC3 + _0xD4A4 * _0xD4A4) < _0xAB09 then
_0x1D3E = true
break
end
end
if not _0x1D3E then
table.insert(_0x87B4, _0x66B4)
end
end
local _0x8FA6 = #_0x87B4
for i = 1, _0x8FA6 do
local _0x66B4 = _0x87B4[i]
_0x2426[_0x66B4.index] = true
_0xFB30[_0x66B4.index] = {
_0x66B4 = _0x66B4,
_0xB600 = _0xB600,
_0xCDEB = _0x8F48.name,
spotNum = i,
totalNeed = _0x8FA6,
_0xF840 = true
}
end
end
end
if _0x31CF.NextSpot and not _0xFB30[_0x31CF.NextSpot.index] then
_0xFB30[_0x31CF.NextSpot.index] = {
_0x66B4 = _0x31CF.NextSpot,
_0xB600 = true,
_0xCDEB = _0x31CF.NextUnitInfo and _0x31CF.NextUnitInfo.name orstring.char(78,101,120,116),
spotNum = 1,
totalNeed = 1,
_0xF840 = true
}
end
local _0x65BF = _0x31CF.Lanes[string.char(49)] or select(2, next(_0x31CF.Lanes))
local _0x50AE = nil
if _0x65BF and #_0x65BF >= 2 then
local _0x31CA = 0
for i = 1, #_0x65BF - 1 do
_0x31CA = _0x31CA + (_0x65BF[i + 1] - _0x65BF[i]).Magnitude
end
local _0x840D = math.clamp(_0x6BCA.PathPercentage / 100, 0, 1) * _0x31CA
_0x50AE, _0x620A = _0xA527(_0x840D, _0x65BF)
end
if _0x50AE then
local _0x4C48 = {}
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0xFB30[_0x66B4.index] and not _0x31CF.FailedSpots[_0x66B4.index] and _0x66B4.lane ~=string.char(99,117,115,116,111,109)and _0x66B4.lane ~=string.char(97,110,99,104,111,114)then
local _0xDF60 = (_0x66B4.position - _0x50AE).Magnitude
if _0xDF60 <= 18.0 then
table.insert(_0x4C48, { _0x66B4 = _0x66B4, _0xDF60 = _0xDF60 })
end
end
end
table.sort(_0x4C48, function(_0x3C0B, _0x37AA)
return _0x3C0B.dist < _0x37AA.dist
end)
for _0x620A, _0x376C in ipairs(_0x4C48) do
_0xFB30[_0x376C.spot.index] = {
_0x66B4 = _0x376C.spot,
_0xB600 = false,
_0xF840 = false
}
end
end
if _0x6BCA.PlaceStickToPlayers then
local _0x6F53 = 0
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if _0x6F53 >= 30 then break end
if not _0xFB30[_0x66B4.index] and not _0x31CF.FailedSpots[_0x66B4.index] and _0x66B4.lane ==string.char(97,110,99,104,111,114)then
_0xFB30[_0x66B4.index] = {
_0x66B4 = _0x66B4,
_0xB600 = true,
_0xF840 = false
}
_0x6F53 = _0x6F53 + 1
end
end
end
if _0x6BCA.UseCustomPlacementArea then
local _0x6F53 = 0
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if _0x6F53 >= 40 then break end
if not _0xFB30[_0x66B4.index] and not _0x31CF.FailedSpots[_0x66B4.index] and _0x66B4.lane ==string.char(99,117,115,116,111,109)then
_0xFB30[_0x66B4.index] = {
_0x66B4 = _0x66B4,
_0xB600 = true,
_0xF840 = false
}
_0x6F53 = _0x6F53 + 1
end
end
end
local _0x18F4 = 0
local _0x9FD4 = _0xD885.TouchEnabled and 60 or 500
local _0xF97F = 0
for _0xDCB1, _0xCC16 in pairs(_0xFB30) do
if _0x4802 ~= _0xC1B5 or _0x733B() or not _0x6BCA.ShowPlaceArea or not _0x936C.Parent then
return
end
local _0x66B4 = _0xCC16.spot
local _0x0CB4 = (_0x31CF.NextSpot and _0x31CF.NextSpot.index == _0x66B4.index)
local _0xF840 = _0x0CB4 or _0xCC16.isTarget
if _0xF840 or _0x18F4 < _0x9FD4 then
_0x18F4 = _0x18F4 + 1
_0xF97F = _0xF97F + 1
if _0xF97F % 10 == 0 then
task.wait()
if _0x4802 ~= _0xC1B5 or _0x733B() or not _0x6BCA.ShowPlaceArea or not _0x936C.Parent then
return
end
end
local _0xB600 = _0xCC16.isCustom
local _0xEBC2 = Instance.new(string.char(80,97,114,116))
_0xEBC2.Name =string.char(83,112,111,116,95).. _0xDCB1
_0xEBC2.Size = Vector3.new(1, 1, 1)
_0xEBC2.CFrame = CFrame.new(_0x66B4.position + Vector3.new(0, 0.5, 0))
_0xEBC2.Anchored = true
_0xEBC2.CanCollide = false
_0xEBC2.CanQuery = false
_0xEBC2.CanTouch = false
_0xEBC2.CastShadow = false
_0xEBC2.Material = Enum.Material.Plastic
_0xEBC2.TopSurface = Enum.SurfaceType.Studs
_0xEBC2.BottomSurface = Enum.SurfaceType.Inlet
local _0x1963
if _0x0CB4 then
_0x1963 = Color3.fromRGB(245, 158, 11)
elseif _0xF840 then
_0x1963 = Color3.fromRGB(234, 179, 8)
elseif _0x66B4.isHill then
_0x1963 = Color3.fromRGB(80, 120, 180)
elseif _0xB600 then
_0x1963 = Color3.fromRGB(168, 85, 247)
else
_0x1963 = Color3.fromRGB(115, 170, 215)
end
_0xEBC2.Color = _0x1963
_0xEBC2.Transparency = _0x66B4.occupied and 0.85 or (_0x0CB4 and 0.10 or (_0xF840 and 0.20 or 0.35))
_0xEBC2.Parent = _0x936C
if _0xF840 then
local _0xDD99 = Instance.new(string.char(83,101,108,101,99,116,105,111,110,66,111,120))
_0xDD99.Name =string.char(84,97,114,103,101,116,79,117,116,108,105,110,101)_0xDD99.Adornee = _0xEBC2
_0xDD99.Color3 = _0x0CB4 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(245, 158, 11)
_0xDD99.LineThickness = 0.03
_0xDD99.Transparency = 0.2
_0xDD99.Parent = _0xEBC2
end
end
end
getgenv().AJ_HUB_RENDER_GRID = _0x63E3
getgenv().AJ_HUB_COMPUTE_GRID = _0x80DD
end
local _0xDF11 = function(_0xDCB1)
if _0x733B() or not _0x6BCA.ShowPlaceArea then return end
local _0x936C = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if not _0x936C then
task.spawn(_0x63E3)
return
end
local _0xEBC2 = _0x936C:FindFirstChild(string.char(83,112,111,116,95).. tostring(_0xDCB1))
if _0xEBC2 then
_0xEBC2.Transparency = 0.90
local _0xDD99 = _0xEBC2:FindFirstChildOfClass(string.char(83,101,108,101,99,116,105,111,110,66,111,120))
if _0xDD99 then
_0xDD99:Destroy()
end
end
end
local _0x86C0 = function()
local _0x0AF9 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119))
if _0x733B() or not _0x6BCA.ShowNextPlacement or not _0x31CF.NextSpot or not _0x31CF.NextUnitInfo then
if _0x0AF9 then _0x0AF9:Destroy() end
return
end
if not _0x0AF9 then
_0x0AF9 = Instance.new(string.char(70,111,108,100,101,114))
_0x0AF9.Name =string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)_0x0AF9.Parent = _0x6009
end
local _0x66B4 = _0x31CF.NextSpot
local _0x0352 = _0x31CF.NextUnitInfo
local _0x4403 = _0x7DD5()
local _0x7764 = _0x4403 >= _0x0352.cost
local _0x4973 = _0x0AF9:FindFirstChild(string.char(71,104,111,115,116,65,118,97,116,97,114))
if not _0x4973 then
_0x4973 = Instance.new(string.char(80,97,114,116))
_0x4973.Name =string.char(71,104,111,115,116,65,118,97,116,97,114)_0x4973.Size = Vector3.new(2.2, 5.0, 2.2)
_0x4973.Anchored = true
_0x4973.CanCollide = false
_0x4973.Material = Enum.Material.SmoothPlastic
_0x4973.Transparency = 0.70
_0x4973.Color = _0x7764 and Color3.fromRGB(76, 195, 138) or Color3.fromRGB(183, 176, 205)
_0x4973.Parent = _0x0AF9
local _0x377B = Instance.new(string.char(72,105,103,104,108,105,103,104,116))
_0x377B.Name =string.char(71,104,111,115,116,72,105,103,104,108,105,103,104,116)_0x377B.Adornee = _0x4973
_0x377B.FillColor = _0x7764 and Color3.fromRGB(76, 195, 138) or Color3.fromRGB(183, 176, 205)
_0x377B.OutlineColor = _0x7764 and Color3.fromRGB(76, 195, 138) or Color3.fromRGB(183, 176, 205)
_0x377B.FillTransparency = 0.82
_0x377B.OutlineTransparency = 0.40
_0x377B.Parent = _0x4973
local _0xD546 = Instance.new(string.char(66,105,108,108,98,111,97,114,100,71,117,105))
_0xD546.Name =string.char(71,104,111,115,116,79,118,101,114,104,101,97,100)_0xD546.Size = UDim2.new(0, 210, 0, 48)
_0xD546.StudsOffset = Vector3.new(0, 3.8, 0)
_0xD546.AlwaysOnTop = true
_0xD546.Parent = _0x4973
local _0x7490 = Instance.new(string.char(70,114,97,109,101))
_0x7490.Name =string.char(67,111,110,116,101,110,116,70,114,97,109,101)_0x7490.Size = UDim2.new(1, 0, 1, 0)
_0x7490.BackgroundColor3 = Color3.fromRGB(20, 20, 22)
_0x7490.BackgroundTransparency = 0.12
_0x7490.Parent = _0xD546
local _0x4CAE = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x4CAE.CornerRadius = UDim.new(0, 6)
_0x4CAE.Parent = _0x7490
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x63E0.Name =string.char(83,116,114,111,107,101)_0x63E0.Thickness = 1.0
_0x63E0.Color = Color3.fromRGB(48, 48, 54)
_0x63E0.Parent = _0x7490
local _0x3E7E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x3E7E.Name =string.char(85,110,105,116,84,105,116,108,101)_0x3E7E.Size = UDim2.new(1, -16, 0.5, 0)
_0x3E7E.Position = UDim2.new(0, 8, 0, 2)
_0x3E7E.BackgroundTransparency = 1
_0x3E7E.Font = Enum.Font.GothamMedium
_0x3E7E.TextSize = 12
_0x3E7E.TextXAlignment = Enum.TextXAlignment.Left
_0x3E7E.TextColor3 = Color3.fromRGB(237, 237, 237)
_0x3E7E.Parent = _0x7490
local _0x8E4D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x8E4D.Name =string.char(83,116,97,116,117,115)_0x8E4D.Size = UDim2.new(1, -16, 0.5, -2)
_0x8E4D.Position = UDim2.new(0, 8, 0.5, 0)
_0x8E4D.BackgroundTransparency = 1
_0x8E4D.Font = Enum.Font.Gotham
_0x8E4D.TextSize = 11
_0x8E4D.TextXAlignment = Enum.TextXAlignment.Left
_0x8E4D.Parent = _0x7490
end
_0x4973.Position = _0x66B4.position + Vector3.new(0, 2.5, 0)
_0x4973.Color = _0x7764 and Color3.fromRGB(76, 195, 138) or Color3.fromRGB(183, 176, 205)
local _0xC731 = _0x4973:FindFirstChild(string.char(71,104,111,115,116,72,105,103,104,108,105,103,104,116))
if _0xC731 then
_0xC731.FillColor = _0x4973.Color
_0xC731.OutlineColor = _0x4973.Color
end
local _0xD546 = _0x4973:FindFirstChild(string.char(71,104,111,115,116,79,118,101,114,104,101,97,100))
if _0xD546 and _0xD546:FindFirstChild(string.char(67,111,110,116,101,110,116,70,114,97,109,101)) then
local _0x7490 = _0xD546.ContentFrame
local _0x3E7E = _0x7490:FindFirstChild(string.char(85,110,105,116,84,105,116,108,101))
if _0x3E7E then
_0x3E7E.Text = string.format(string.char(83,108,111,116,32,37,100,32,32,194,183,32,32,37,115), _0x0352.slot, _0x0352.name)
end
local _0xEB28 = _0x7490:FindFirstChild(string.char(83,116,97,116,117,115))
if _0xEB28 then
if _0x7764 then
_0xEB28.Text = string.format(string.char(82,101,97,100,121,32,32,194,183,32,32,36,37,100,32,47,32,36,37,100), _0x4403, _0x0352.cost)
_0xEB28.TextColor3 = Color3.fromRGB(76, 195, 138)
else
local _0x740C = math.clamp(math.floor((_0x4403 / _0x0352.cost) * 100), 0, 99)
_0xEB28.Text = string.format(string.char(83,97,118,105,110,103,32,32,194,183,32,32,36,37,100,32,47,32,36,37,100,32,40,37,100,37,37,41), _0x4403, _0x0352.cost, _0x740C)
_0xEB28.TextColor3 = Color3.fromRGB(161, 161, 166)
end
end
end
end
_0x31CF.getPlacedGriffin = function()
local _0xE46A = _0xE016()
for _0x620A, _0xB417 in ipairs(_0xE46A) do
if _0x31CF.isGriffinUnit(_0xB417) then
return _0xB417
end
end
return nil
end
_0x31CF.getEquippedGriffinInfo = function()
local _0x1263 = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x31CF.isGriffinUnit(_0x8F48) then
local _0x423B = _0x8F48.slot and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x8F48.slot]
return _0x8F48, _0x423B
end
end
return nil, nil
end
_0x31CF.hasAutoGriffithConfigured = function()
local _0x825A, _0x423B = _0x31CF.getEquippedGriffinInfo()
return (_0x825A ~= nil and _0x31CF.isGriffinUnit(_0x825A) and _0x423B ~= nil and _0x423B.AutoGriffith == true)
end
_0x31CF.isGriffinBuffCompleted = function()
if _0x31CF.GriffinBuffCompleted then return true end
local _0xB4BA = _0x31CF.getPlacedGriffin()
if _0xB4BA then
local _0x658B = _0xB4BA:FindFirstChild(string.char(95,115,116,97,116,115))
local _0xE5CE = _0x658B and _0x658B:FindFirstChild(string.char(105,100)) and tostring(_0x658B.id.Value):lower() or""if (_0xE5CE ==string.char(102,101,109,116,111)or _0xE5CE ==string.char(103,114,105,102,102,105,116,104,95,114,101,105,110,99,97,114,110,97,116,105,111,110)or (_0xE5CE:find(string.char(102,101,109,116,111)) and not _0xE5CE:find(string.char(101,103,103)))) then
_0x31CF.GriffinBuffCompleted = true
return true
end
local _0x4FD4 = _0xB4BA.Name:lower()
if (_0x4FD4:find(string.char(102,101,109,116,111)) and not _0x4FD4:find(string.char(101,103,103))) or _0x4FD4:find(string.char(114,101,105,110,99,97,114,110,97,116,105,111,110)) then
_0x31CF.GriffinBuffCompleted = true
return true
end
if _0xB4BA:GetAttribute(string.char(98,117,102,102,95,99,111,109,112,108,101,116,101,100)) or _0xB4BA:GetAttribute(string.char(116,114,97,110,115,102,111,114,109,101,100)) or _0xB4BA:GetAttribute(string.char(115,97,99,114,105,102,105,99,101,95,99,111,109,112,108,101,116,101,100)) then
_0x31CF.GriffinBuffCompleted = true
return true
end
end
local _0xE46A = _0xE016()
for _0x620A, _0xB417 in ipairs(_0xE46A) do
local _0x3F52 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 then
if _0x3F52:FindFirstChild(string.char(100,97,109,97,103,101,95,98,117,102,102,95,95,103,114,105,102,102,105,116,104))
or _0x3F52:FindFirstChild(string.char(98,117,102,102,95,100,97,109,97,103,101,95,98,117,102,102,95,95,103,114,105,102,102,105,116,104))
or _0x3F52:FindFirstChild(string.char(103,114,105,102,102,105,116,104,95,98,117,102,102)) then
_0x31CF.GriffinBuffCompleted = true
return true
end
for _0x620A, ch in ipairs(_0x3F52:GetChildren()) do
local _0x5309 = ch.Name:lower()
if (_0x5309:find(string.char(103,114,105,102,102)) or _0x5309:find(string.char(102,101,109,116,111))) and _0x5309:find(string.char(98,117,102,102)) then
_0x31CF.GriffinBuffCompleted = true
return true
end
end
end
if _0xB417:GetAttribute(string.char(100,97,109,97,103,101,95,98,117,102,102,95,95,103,114,105,102,102,105,116,104)) or _0xB417:GetAttribute(string.char(103,114,105,102,102,105,116,104,95,98,117,102,102)) then
_0x31CF.GriffinBuffCompleted = true
return true
end
end
return false
end
_0x31CF.isAutoGriffithActive = function()
if _0x733B() then return false end
if _0x31CF.GriffinBuffCompleted or (_0x31CF.isGriffinBuffCompleted and _0x31CF.isGriffinBuffCompleted()) then
return false
end
local _0x825A, _0x423B = _0x31CF.getEquippedGriffinInfo()
if not _0x825A or not _0x423B or not _0x423B.AutoGriffith then
return false
end
local _0xFEEA = _0x58D4()
local _0xB28F = tonumber(_0x423B.AutoGriffithWave) or 1
if _0xFEEA < _0xB28F then
return false
end
return true
end
_0x31CF.isGriffinSacrifice100 = function(_0xB4BA)
if not _0xB4BA or not _0xB4BA.Parent then return false end
if _0x31CF.isGriffinBuffCompleted() then return true endfor _0x620A, desc in ipairs(_0xB4BA:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) and desc.Text then
local _0x18F0 = desc.Text:lower()
if _0x18F0:find(string.char(49,48,48,37,37)) or _0x18F0:find(string.char(49,48,48,37,46,48,37,37)) or _0x18F0:find(string.char(49,48,48,37,115,42,47,37,115,42,49,48,48)) then
return true
end
local _0x740C = tonumber(_0x18F0:match(string.char(40,37,100,43,41,37,115,42,37,37)))
if _0x740C and _0x740C >= 100 then
return true
end
end
endlocal _0x5999 = _0xD5C8 and _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x7BDC = _0x5999 and _0x5999:FindFirstChild(string.char(85,110,105,116,85,112,103,114,97,100,101,50))
if _0x7BDC and _0x7BDC.Enabled then
local _0x830E = _0x7BDC:FindFirstChild(string.char(65,99,116,105,118,101,66,117,116,116,111,110), true)
if _0x830E and _0x830E.Visible and _0x830E:FindFirstChild(string.char(66,108,97,99,107,101,100,79,117,116)) and not _0x830E.BlackedOut.Visible then
local _0xCF8A = _0x830E:FindFirstChild(string.char(76,101,118,101,108), true)
if _0xCF8A and _0xCF8A.Text:lower():find(string.char(115,97,99,114,105,102,105,99,101)) then
return true
end
end
endlocal _0x8345, _0x81D4 = pcall(function()
local _0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x4450 = _0x4BD3.load_client_service(script,string.char(65,116,116,97,99,107,115,82,101,112,108,105,99,97,116,101))
if _0x4450 and _0x4450.get_current_active_attack_cooldown then
local _0x620A, _0x9D21 = _0x4450.get_current_active_attack_cooldown(_0xB4BA,string.char(102,101,109,116,111,95,101,103,103,58,115,97,99,114,105,102,105,99,101))
return _0x9D21 == true
end
end)
if _0x8345 and _0x81D4 == true then
return true
endfor _0x620A, attr in ipairs({string.char(115,97,99,114,105,102,105,99,101),string.char(115,97,99,114,105,102,105,99,101,95,112,101,114,99,101,110,116),string.char(115,97,99,114,105,102,105,99,101,95,112,114,111,103,114,101,115,115),string.char(112,114,111,103,114,101,115,115)}) do
local _0x3B49 = _0xB4BA:GetAttribute(attr)
if _0x3B49 and type(_0x3B49) ==string.char(110,117,109,98,101,114)and _0x3B49 >= 100 then
return true
end
endlocal _0x3F52 = _0xB4BA:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 then
for _0x620A, _0x0B53 in ipairs({string.char(115,97,99,114,105,102,105,99,101),string.char(115,97,99,114,105,102,105,99,101,95,112,101,114,99,101,110,116),string.char(115,97,99,114,105,102,105,99,101,95,112,114,111,103,114,101,115,115),string.char(115,97,99,114,105,102,105,99,101,95,112,99,116),string.char(112,114,111,103,114,101,115,115),string.char(98,101,104,101,108,105,116)}) do
local _0x3A18 = _0x3F52:FindFirstChild(_0x0B53)
if _0x3A18 and _0x3A18.Value then
if _0x3A18.Value >= 100 or (_0x3A18.Value >= 1 and _0x3A18.Value <= 1.05 and _0x3A18.Value > 0.99) then
return true
end
end
end
local _0x0F64 = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107,95,114,101,97,100,121)) or _0x3F52:FindFirstChild(string.char(99,97,110,95,117,115,101,95,97,99,116,105,118,101))
if _0x0F64 and _0x0F64.Value == true then
return true
end
end
return false
end
local _0xEADF = function(unit)
local _0x387F = _0x33CE()
local _0x7301 = _0x57F5()
if _0x387F and _0x387F.get_next_upgrade_info then
local _0x026E, _0xAAEB, _0x1E7A = pcall(function()
return _0x387F.get_next_upgrade_info(unit)
end)
if not _0x026E or _0x1E7A or not _0xAAEB then
return nil, true
end
local _0x2EA0 = _0xAAEB.cost or 0
local _0x83A9 = 1
if _0x7301 and _0x7301.calculate_upgrade_cost_multiplier and _0x387F.session then
pcall(function()
_0x83A9 = _0x7301.calculate_upgrade_cost_multiplier(unit, _0x387F.session) or 1
end)
end
return math.floor(_0x2EA0 * _0x83A9), false
end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 then
local _0xC5EA = _0x3F52:FindFirstChild(string.char(117,112,103,114,97,100,101,95,99,111,115,116)) and _0x3F52.upgrade_cost.Value
if _0xC5EA and _0xC5EA > 0 then
return _0xC5EA, false
end
end
return 500, false
end
_0x31CF.getUnitUpgradeCost = _0xEADF
_0x31CF.processAutoGriffith = function()
if _0x31CF.GriffinBuffCompleted or (_0x31CF.isGriffinBuffCompleted and _0x31CF.isGriffinBuffCompleted()) then return end
if not _0x31CF.isAutoGriffithActive() then return end
if _0x95D5() - (_0x31CF.LastGriffinAction or 0) < 0.25 then return end
_0x31CF.LastGriffinAction = _0x95D5()
local _0xB4BA = _0x31CF.getPlacedGriffin()
local _0x825A, _0x423B = _0x31CF.getEquippedGriffinInfo()
local _0x4403 = _0x7DD5()
if _0xB4BA then
_0x31CF.GriffinPlacedOnce = true
end
if not _0xB4BA then
if _0x31CF.GriffinBuffCompleted or _0x31CF.GriffinPlacedOnce then return end
if not _0x825A or (_0x825A.cur and _0x825A.cur >= 1) then return end
if _0x4403 < _0x825A.cost then return end
if _0x31CF.IsPlacingUnit and (_0x95D5() - (_0x31CF.PlacingStartTime or 0)) < 4.0 then return end
local _0xA6AE = _0x31CF.Lanes and (_0x31CF.Lanes[string.char(49)] or select(2, next(_0x31CF.Lanes)))
local _0x8D16 = nil
local _0x31CA = 0
if _0xA6AE and #_0xA6AE >= 2 then
for i = 1, #_0xA6AE - 1 do
_0x31CA = _0x31CA + (_0xA6AE[i + 1] - _0xA6AE[i]).Magnitude
end
local _0x840D = 0.60 * _0x31CA
_0x8D16 = _0xA527(_0x840D, _0xA6AE)
end
local function _0xF0F4(_0xB805, lane)
if not lane or #lane < 2 then return 0 end
local _0x70ED = math.huge
local _0x4D81 = Vector3.new(_0xB805.X, 0, _0xB805.Z)
for i = 1, #lane - 1 do
local _0x3C0B = Vector3.new(lane[i].X, 0, lane[i].Z)
local _0x37AA = Vector3.new(lane[i + 1].X, 0, lane[i + 1].Z)
local _0x830E = _0x37AA - _0x3C0B
local _0x1E4A = _0x830E.Magnitude
if _0x1E4A > 0.001 then
local _0x7AAC = math.clamp((_0x4D81 - _0x3C0B):Dot(_0x830E) / (_0x1E4A * _0x1E4A), 0, 1)
local _0xC36B = _0x3C0B + _0x830E * _0x7AAC
local _0x840D = (_0x4D81 - _0xC36B).Magnitude
if _0x840D < _0x70ED then _0x70ED = _0x840D end
end
end
return _0x70ED
end
local _0x952E = nil
local _0xEC54 = math.huge
local _0x0782 = (_0x825A.isHill == true)for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] then
local _0x04B8 = _0x825A.isHybrid or (_0x66B4.isHill == _0x0782)
if _0x04B8 and not _0x66B4.isHill and not _0x66B4.isRoad then
local _0x78D1 = _0xF0F4(_0x66B4.position, _0xA6AE)
local _0x1167 = _0x8D16 and (Vector3.new(_0x66B4.position.X, 0, _0x66B4.position.Z) - Vector3.new(_0x8D16.X, 0, _0x8D16.Z)).Magnitude or 0
if _0x78D1 >= 7.5 and _0x78D1 <= 35 and _0x1167 <= 45 then
local _0xE686 = _0x1167 + math.abs(_0x78D1 - 13) * 1.2
if _0xE686 < _0xEC54 then
_0xEC54 = _0xE686
_0x952E = _0x66B4
end
end
end
end
endif not _0x952E then
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] then
local _0x04B8 = _0x825A.isHybrid or (_0x66B4.isHill == _0x0782)
if _0x04B8 and not _0x66B4.isHill and not _0x66B4.isRoad then
local _0x78D1 = _0xF0F4(_0x66B4.position, _0xA6AE)
local _0x1167 = _0x8D16 and (Vector3.new(_0x66B4.position.X, 0, _0x66B4.position.Z) - Vector3.new(_0x8D16.X, 0, _0x8D16.Z)).Magnitude or 0
if _0x78D1 >= 6.0 and _0x1167 <= 65 then
local _0xE686 = _0x1167 + math.abs(_0x78D1 - 13) * 1.5
if _0xE686 < _0xEC54 then
_0xEC54 = _0xE686
_0x952E = _0x66B4
end
end
end
end
end
endif not _0x952E and _0x8D16 and _0xA6AE then
local _0x620A, _0x744E = _0xA527(0.60 * _0x31CA, _0xA6AE)
local _0x283C = Vector3.new(_0x744E.X, 0, _0x744E.Z)
local _0xBEA8 = (_0x283C.Magnitude > 0.01) and Vector3.new(-_0x283C.Z, 0, _0x283C.X).Unit or Vector3.new(1, 0, 0)
local _0x6804 = RaycastParams.new()
_0x6804.FilterType = Enum.RaycastFilterType.Exclude
_0x6804.FilterDescendantsInstances = {_0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83)), _0xD5C8.Character}
for _0x620A, _0xA31A in ipairs({1, -1}) do
for _0xDF60 = 12, 24, 3 do
local _0xAE2E = _0x8D16 + (_0xBEA8 * _0xA31A * _0xDF60)
local _0xBFC1 = _0x9DDA:Raycast(_0xAE2E + Vector3.new(0, 25, 0), Vector3.new(0, -50, 0), _0x6804)
if _0xBFC1 and _0xBFC1.Instance and _0xBFC1.Instance.CanCollide then
local _0x26E8 = _0xBFC1.Instance
local _0x387A = (_0x9DDA:FindFirstChild(string.char(95,114,111,97,100)) and _0x26E8:IsDescendantOf(_0x9DDA._road)) or _0x26E8.Name:lower():find(string.char(114,111,97,100)) ~= nil
if not _0x387A then
local _0x36B2 = _0x9DDA:GetPartBoundsInRadius(_0xBFC1.Position + Vector3.new(0, 1.2, 0), 1.2)
local _0xD069 = true
for _0x620A, _0x37AA in ipairs(_0x36B2) do
if _0x37AA.CanCollide and _0x37AA:IsDescendantOf(_0x9DDA._UNITS) then
_0xD069 = false
break
end
end
if _0xD069 then
_0x952E = { _0x7726 = _0xBFC1.Position, _0x27C9 = -999 }
break
end
end
end
end
if _0x952E then break end
end
end
if _0x952E then
_0x31CF.IsPlacingUnit = true
_0x31CF.PlacingStartTime = _0x95D5()
_0x31CF.LastPlacementTime = _0x95D5()
local _0x44AD = CFrame.new(_0x952E.position)
local _0x1A11 = _0xF5ED()
task.spawn(function()
local _0xCA46, _0x81D4 = pcall(function()
if _0x1A11 and _0x1A11.invoke_server then
return _0x1A11.invoke_server(string.char(115,112,97,119,110,95,117,110,105,116), _0x825A.uuid, _0x44AD)
else
return _0x35A6.spawn_unit:InvokeServer(_0x825A.uuid, _0x44AD)
end
end)
if _0xCA46 and _0x81D4 == true then
_0x31CF.GriffinPlacedOnce = true
if _0x952E.index and _0x952E.index > 0 then
_0x952E.occupied = true
_0xDF11(_0x952E.index)
end
_0x825A.cur = (_0x825A.cur or 0) + 1
_0x825A.canPlaceMore = (_0x825A.cur < _0x825A.max)
else
if _0x952E.index and _0x952E.index > 0 then
_0x952E.occupied = true
_0x31CF.FailedSpots[_0x952E.index] = _0x95D5() + 180.0
end
end
_0x31CF.IsPlacingUnit = false
end)
end
return
endif _0x31CF.isGriffinBuffCompleted() then
return
end
local _0x8A22 = (_0xB4BA.PrimaryPart and _0xB4BA.PrimaryPart.Position) or _0xB4BA:GetPivot().Position
local _0x658B = _0xB4BA:FindFirstChild(string.char(95,115,116,97,116,115))
local _0xD31F = (_0x658B and _0x658B:FindFirstChild(string.char(114,97,110,103,101)) and _0x658B.range.Value) or 20if type(_0x31CF.refreshGridOccupancy) ==string.char(102,117,110,99,116,105,111,110)then pcall(_0x31CF.refreshGridOccupancy) endlocal _0x5B97 = (_0x658B and _0x658B:FindFirstChild(string.char(117,117,105,100)) and _0x658B.uuid.Value) or tostring(_0xB4BA)
if _0x31CF._AutoGriffithLastTargetUuid ~= _0x5B97 then
_0x31CF._AutoGriffithLastTargetUuid = _0x5B97
_0x31CF.GriffinAccumulatedSacrifice = 0
end
local _0x48F2 = 100000
local _0x3FA0 = _0xCAF5 and _0xCAF5()local _0xDC1E = _0xB4BA:GetAttribute(string.char(116,111,116,97,108,95,115,112,101,110,116,95,98,117,102,102))
or _0xB4BA:GetAttribute(string.char(115,97,99,114,105,102,105,99,101,95,97,109,111,117,110,116))
or (_0x658B and _0x658B:FindFirstChild(string.char(116,111,116,97,108,95,115,112,101,110,116,95,98,117,102,102)) and _0x658B.total_spent_buff.Value)
or 0
local _0xA139 = math.max(_0x31CF.GriffinAccumulatedSacrifice or 0, _0xDC1E)local _0xE46A = _0xE016()
local _0xFB46 = {}
local _0xDDCD = {}
local _0x2E17 = 0
local _0x765F = 0
for _0x620A, _0xB417 in ipairs(_0xE46A) do
if _0x31CF.isBuffFodderUnit(_0xB417) and _0xB417.PrimaryPart then
local _0xDF60 = (_0xB417.PrimaryPart.Position - _0x8A22).Magnitude
if _0xDF60 <= (_0xD31F + 2.0) then
table.insert(_0xFB46, _0xB417)
local _0x3F52 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x78C6 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(116,111,116,97,108,95,115,112,101,110,116)) and _0x3F52.total_spent.Value) or 0
_0x2E17 = _0x2E17 + _0x78C6
local _0xA774 = _0x3F52 and _0x3F52:FindFirstChild(string.char(117,112,103,114,97,100,101)) and _0x3F52.upgrade.Value or 0
local _0xA895 = _0x3F52 and _0x3F52:FindFirstChild(string.char(109,97,120,95,117,112,103,114,97,100,101)) and _0x3F52.max_upgrade.Value or 15
local _0xE7BD = _0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and _0x3F52.id.Value
local _0x6D8C = _0x3FA0 and _0xE7BD and _0x3FA0[_0xE7BD]local _0xEDF2 = 0
if _0x6D8C and _0x6D8C.upgrade then
for stage = _0xA774 + 1, math.min(#_0x6D8C.upgrade, _0xA895) do
local _0xE632 = _0x6D8C.upgrade[stage] and _0x6D8C.upgrade[stage].cost or 0
_0xEDF2 = _0xEDF2 + _0xE632
end
end
_0x765F = _0x765F + _0xEDF2if _0xA774 < _0xA895 then
local _0x86B9, _0x1E7A = _0xEADF(_0xB417)
if not _0x1E7A and _0x86B9 and _0x86B9 > 0 then
table.insert(_0xDDCD, {
unit = _0xB417,
_0x86B9 = _0x86B9,
upgrade = _0xA774,
_0xE7BD = _0xE7BD
})
if _0xEDF2 == 0 then
_0x765F = _0x765F + _0x86B9
end
end
end
end
end
end
local _0xCF05 = _0xA139 + _0x2E17
local _0x9C3E = math.max(0, _0x48F2 - _0xCF05)local function _0x176C()
if #_0xFB46 == 0 then return false end
local _0x7D8B = _0x95D5()
local _0x2546 = (_0x7D8B - (_0x31CF.LastSacrificeTime or 0) >= 5.0)
local _0x8345, _0x9D21 = pcall(function()
local _0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x4450 = _0x4BD3.load_client_service(script,string.char(65,116,116,97,99,107,115,82,101,112,108,105,99,97,116,101))
if _0x4450 and _0x4450.get_current_active_attack_cooldown then
local _0x620A, _0xC05A = _0x4450.get_current_active_attack_cooldown(_0xB4BA,string.char(102,101,109,116,111,95,101,103,103,58,115,97,99,114,105,102,105,99,101))
return _0xC05A == true
end
end)
if _0x8345 and _0x9D21 ~= nil then
_0x2546 = _0x9D21
end
if _0x2546 then
_0x31CF.LastSacrificeTime = _0x7D8B_0x31CF.GriffinAccumulatedSacrifice = (_0x31CF.GriffinAccumulatedSacrifice or 0) + _0x2E17
pcall(function()
local _0x8BAA = _0xF5ED()
if _0x8BAA and _0x8BAA.invoke_server then
_0x8BAA.invoke_server(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107), _0xB4BA)
end
if _0x35A6:FindFirstChild(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107)) then
_0x35A6.use_active_attack:InvokeServer(_0xB4BA)
end
end)
if _0x9C3E <= 0 or (_0x31CF.isGriffinSacrifice100 and _0x31CF.isGriffinSacrifice100(_0xB4BA)) then
_0x31CF.GriffinBuffCompleted = true
return true
end
task.wait(0.5)
if _0x31CF.isGriffinBuffCompleted() then
return true
end
return true
end
return false
endif _0x9C3E <= 0 or (_0x31CF.isGriffinSacrifice100 and _0x31CF.isGriffinSacrifice100(_0xB4BA)) then
_0x176C()
return
endlocal _0x1263 = _0x0A68(true)
local _0xB5A1 = nil
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x31CF.isBuffFodderUnit(_0x8F48) then
local _0x14F0 = _0x8F48.cur or 0
local _0xE140 = _0x8F48.spawnCap or (_0x3FA0 and _0x8F48.unitId and _0x3FA0[_0x8F48.unitId] and _0x3FA0[_0x8F48.unitId].spawn_cap) or 6
if _0x14F0 < _0xE140 then
_0xB5A1 = _0x8F48
break
end
end
endlocal _0x5424 = (_0x9C3E > _0x765F)
if _0x5424 and _0xB5A1 and _0x4403 >= _0xB5A1.cost then
if not (_0x31CF.IsPlacingUnit and (_0x95D5() - (_0x31CF.PlacingStartTime or 0)) < 4.0) then
local _0x7985 = nil
local _0x8389 = math.huge
local _0x0782 = _0xB5A1.isHill == true
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] then
local _0x04B8 = _0xB5A1.isHybrid or (_0x66B4.isHill == _0x0782)
if _0x04B8 and not _0x66B4.isHill and not _0x66B4.isRoad then
local _0x840D = (_0x66B4.position - _0x8A22).Magnitude
if _0x840D <= (_0xD31F - 2.0) and _0x840D >= 2.5 then
if _0x840D < _0x8389 then
_0x8389 = _0x840D
_0x7985 = _0x66B4
end
end
end
end
end
local _0x1E85 = nil
if _0x7985 then
_0x1E85 = CFrame.new(_0x7985.position)
else
local _0x6804 = RaycastParams.new()
_0x6804.FilterType = Enum.RaycastFilterType.Exclude
_0x6804.FilterDescendantsInstances = {_0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83)), _0xD5C8.Character}
local _0x6843 = {4.0, 7.0, 10.5, 14.0, 17.0}
local _0xE2DE = {0, 45, 90, 135, 180, 225, 270, 315}
for _0x620A, _0xE920 in ipairs(_0x6843) do
if _0xE920 > (_0xD31F - 2.0) then break end
for _0x620A, deg in ipairs(_0xE2DE) do
local _0xF449 = math.rad(deg)
local _0x784D = _0x8A22 + Vector3.new(math.cos(_0xF449) * _0xE920, 0, math.sin(_0xF449) * _0xE920)
local _0xBFC1 = _0x9DDA:Raycast(_0x784D + Vector3.new(0, 15, 0), Vector3.new(0, -35, 0), _0x6804)
if _0xBFC1 and _0xBFC1.Instance and _0xBFC1.Instance.CanCollide then
local _0x36B2 = _0x9DDA:GetPartBoundsInRadius(_0xBFC1.Position + Vector3.new(0, 1.2, 0), 1.2)
local _0xD069 = true
for _0x620A, _0x37AA in ipairs(_0x36B2) do
if _0x37AA.CanCollide and _0x37AA:IsDescendantOf(_0x9DDA._UNITS) then
_0xD069 = false
break
end
end
if _0xD069 then
_0x1E85 = CFrame.new(_0xBFC1.Position)
break
end
end
end
if _0x1E85 then break end
end
end
if _0x1E85 then
_0x31CF.IsPlacingUnit = true
_0x31CF.PlacingStartTime = _0x95D5()
_0x31CF.LastPlacementTime = _0x95D5()
local _0x1A11 = _0xF5ED()
task.spawn(function()
local _0xCA46, _0x81D4 = pcall(function()
if _0x1A11 and _0x1A11.invoke_server then
return _0x1A11.invoke_server(string.char(115,112,97,119,110,95,117,110,105,116), _0xB5A1.uuid, _0x1E85)
else
return _0x35A6.spawn_unit:InvokeServer(_0xB5A1.uuid, _0x1E85)
end
end)
if _0xCA46 and _0x81D4 == true then
if _0x7985 and _0x7985.index and _0x7985.index > 0 then
_0x7985.occupied = true
_0xDF11(_0x7985.index)
end
_0xB5A1.cur = (_0xB5A1.cur or 0) + 1
_0xB5A1.canPlaceMore = (_0xB5A1.cur < (_0xB5A1.spawnCap or 6))
end
_0x31CF.IsPlacingUnit = false
end)
return
end
end
endlocal _0x3D2A = {}
for _0x620A, _0x784D in ipairs(_0xDDCD) do
if _0x4403 >= _0x784D.cost thenlocal _0xE686 = 0
if _0x784D.cost <= _0x9C3E then
_0xE686 = (_0x9C3E - _0x784D.cost)
else
_0xE686 = 1000000 + (_0x784D.cost - _0x9C3E)
end
table.insert(_0x3D2A, {_0x784D = _0x784D, _0xE686 = _0xE686, _0x86B9 = _0x784D.cost})
end
end
if #_0x3D2A > 0 then
table.sort(_0x3D2A, function(_0x3C0B, _0x37AA) return _0x3C0B.score < _0x37AA.score end)
local _0xC6AD = _0x3D2A[1].cand
if not _0x31CF.IsUpgradingUnit or (_0x95D5() - (_0x31CF.UpgradingStartTime or 0)) >= 3.0 then
_0x31CF.IsUpgradingUnit = true
_0x31CF.UpgradingStartTime = _0x95D5()
_0x31CF.LastUpgradeTime = _0x95D5()
task.spawn(function()
pcall(function()
_0x35A6.upgrade_unit_ingame:InvokeServer(_0xC6AD.unit)
end)
_0x31CF.IsUpgradingUnit = false
end)
return
end
endif #_0xFB46 > 0 then
local _0xD75A = (#_0x3D2A == 0)
local _0x3CB6 = (not _0xB5A1) or (_0x4403 < _0xB5A1.cost) or (not _0x5424)
if _0xD75A and _0x3CB6 then
_0x176C()
end
end
end
local _0xAEBC = 0
local _0xB814 = function()
if _0x733B() or not _0x6BCA.AutoPlaceEnabled then return end
if _0x31CF.isAutoGriffithActive and _0x31CF.isAutoGriffithActive() then return end
if _0x31CF.IsPlacingUnit and (_0x95D5() - (_0x31CF.PlacingStartTime or 0)) < 4.0 then return end
local _0x7D8B = _0x95D5()
if (_0x7D8B - _0xAEBC) < 0.15 then return end
_0xAEBC = _0x7D8B
if (_0x7D8B - _0x31CF.LastPlacementTime) < _0x6BCA.PlacementInterval then return end
local _0xCD6A = nil
if _0x6BCA.PlaceStickToPlayers then
_0xCD6A = _0x31CF.getOtherPlayersAnchors()
if not _0xCD6A or #_0xCD6A == 0 then
_0x31CF.NextSpot = nil
_0x31CF.NextSlot = nil
_0x31CF.NextUnitInfo = nil
_0x86C0()
return
end
end
if _0x31CF.FailedSpots then
for _0x31C9, exp in pairs(_0x31CF.FailedSpots) do
if _0x7D8B > exp then
_0x31CF.FailedSpots[_0x31C9] = nil
end
end
else
_0x31CF.FailedSpots = {}
end
local _0x1263 = _0x0A68()
if #_0x1263 == 0 then return end
if #_0x31CF.Spots == 0 then
if not _0x31CF._computingGrid then
task.spawn(_0x80DD)
end
return
end
_0xDC86()
local _0xE46A = _0xE016()
local _0x5DFE = {}
for laneName, _0x620A in pairs(_0x31CF.Lanes) do
_0x5DFE[laneName] = 0
end
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if _0x66B4.occupied and _0x5DFE[_0x66B4.lane] then
_0x5DFE[_0x66B4.lane] = _0x5DFE[_0x66B4.lane] + 1
end
end
local _0xBB5A = nil
local _0xBA7F = _0x6BCA.UseCustomPlacementOrder and _0x6BCA.PlacementOrder or {1, 2, 3, 4, 5, 6}
local _0xE1CF = _0x31CF.hasAutoGriffithConfigured and _0x31CF.hasAutoGriffithConfigured()
local _0x9E5E = _0x31CF.GriffinBuffCompleted or (_0x31CF.isGriffinBuffCompleted and _0x31CF.isGriffinBuffCompleted())
for _0x620A, slotIndex in ipairs(_0xBA7F) do
if _0x6BCA.SlotPlacement[slotIndex] ~= false and (_0x6BCA.SlotLimits[slotIndex] or 6) > 0 and _0x31CF.SlotWaveReady(slotIndex) then
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x8F48.slot == slotIndex and _0x8F48.canPlaceMore then
if _0x31CF.isGriffinUnit(_0x8F48) then
if _0xE1CF or _0x9E5E or _0x31CF.GriffinPlacedOnce thenelse
_0xBB5A = _0x8F48
break
end
elseif _0xE1CF and not _0x9E5E and _0x31CF.isBuffFodderUnit(_0x8F48) thenelse
_0xBB5A = _0x8F48
break
end
end
end
if _0xBB5A then break end
end
end
_0x31CF.NextUnitInfo = _0xBB5A
_0x31CF.NextSlot = _0xBB5A and _0xBB5A.slot or nil
if not _0xBB5A then
_0x31CF.NextSpot = nil
_0x86C0()
return
end
local _0x952E = nil
local _0xEC54 = math.huge
local _0x423B = _0xBB5A.slot and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0xBB5A.slot]
local _0x1086 = _0x552F(_0xBB5A)
local _0xC30D = _0x60A5(_0xBB5A)
local _0xEA76
if _0x423B and _0x423B.CustomPath and _0x423B.CustomPath > 0 then
_0xEA76 = _0x423B.CustomPath
elseif _0x1086 then
_0xEA76 = 95
elseif _0xC30D then
_0xEA76 = _0x6BCA.FarmPathPercentage or 85
else
_0xEA76 = _0x6BCA.PathPercentage
end
local _0x957E = (not _0xC30D) and _0x31CF.getCustomPlacementArea() or nil
local _0xF030 = nil
if _0x957E then
_0xF030 = _0x957E
elseif _0x31CF.Lanes then
local _0xA6AE = _0x31CF.Lanes[string.char(49)] or select(2, next(_0x31CF.Lanes))
if _0xA6AE and #_0xA6AE >= 2 then
local _0x31CA = 0
for i = 1, #_0xA6AE - 1 do
_0x31CA = _0x31CA + (_0xA6AE[i + 1] - _0xA6AE[i]).Magnitude
end
local _0x840D = math.clamp(_0xEA76 / 100, 0, 1) * _0x31CA
_0xF030, _0x620A = _0xA527(_0x840D, _0xA6AE)
end
endlocal _0xD592 = nil
if _0x6BCA.PlaceStickToPlayers and _0xCD6A and #_0xCD6A > 0 and not _0xC30D then
_0xD592 = _0xCD6A
end
local _0xC4FE = function(_0x66B4)
if _0xC30D and _0x66B4.isCustomArea then
return math.huge
end
if _0xD592 and #_0xD592 > 0 then
local _0x1ACB = _0xD592[1]
local _0xDF60 = (_0x66B4.position - _0x1ACB).Magnitude
local _0x7B35 = (_0xDF60 <= 22.0)
if _0x7B35 or _0x66B4.isPlayerAnchorSpot then
return _0xDF60
else
return 10000 + _0xDF60
end
end
if _0xF030 then
local _0xDF60 = (_0x66B4.position - _0xF030).Magnitude
local _0x7B35 = (_0xDF60 <= 18.0)
local _0x25F2 = _0x5DFE[_0x66B4.lane] or 0
if _0x7B35 then
return _0xDF60 + (_0x25F2 * 0.05) + (_0x66B4.index * 0.00001)
else
local _0x56F3 = math.abs((_0x66B4.pathPercent or _0x6BCA.PathPercentage) - _0xEA76)
return 2000 + (_0x56F3 * 100) + _0xDF60 + (_0x25F2 * 0.05)
end
end
local _0x25F2 = _0x5DFE[_0x66B4.lane] or 0
local _0x56F3 = math.abs((_0x66B4.pathPercent or _0x6BCA.PathPercentage) - _0xEA76)
return (_0x56F3 * 1000) + (_0x25F2 * 100) + _0x66B4.centerDistance
end
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] then
if not (_0xC30D and _0x66B4.isCustomArea) then
local _0x04B8 = false
if _0xBB5A.isHybrid then
local _0xB37A = _0xBB5A.name or""local _0x99A3 = (_0x6BCA.HybridGround == _0xB37A or _0x6BCA.HybridGround ==string.char(65,108,108,32,72,121,98,114,105,100)or (type(_0x6BCA.HybridGround) ==string.char(116,97,98,108,101)and table.find(_0x6BCA.HybridGround, _0xB37A)))
local _0x90E9 = (_0x6BCA.HybridHill == _0xB37A or _0x6BCA.HybridHill ==string.char(65,108,108,32,72,121,98,114,105,100)or (type(_0x6BCA.HybridHill) ==string.char(116,97,98,108,101)and table.find(_0x6BCA.HybridHill, _0xB37A)))
if _0x99A3 and not _0x90E9 then
_0x04B8 = not _0x66B4.isHill
elseif _0x90E9 and not _0x99A3 then
_0x04B8 = _0x66B4.isHill
else
_0x04B8 = true
end
elseif _0xBB5A.isHill then
_0x04B8 = _0x66B4.isHill
else
_0x04B8 = not _0x66B4.isHill
end
if _0x04B8 then
local _0xE686 = _0xC4FE(_0x66B4)
if _0xE686 < _0xEC54 then
_0xEC54 = _0xE686
_0x952E = _0x66B4
end
end
end
end
end
if not _0x952E and _0xC30D then
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] and not _0x66B4.isCustomArea then
local _0x04B8 = false
if _0xBB5A.isHybrid then
_0x04B8 = true
elseif _0xBB5A.isHill then
_0x04B8 = _0x66B4.isHill
else
_0x04B8 = not _0x66B4.isHill
end
if _0x04B8 then
local _0xE686 = _0xC4FE(_0x66B4)
if _0xE686 < _0xEC54 then
_0xEC54 = _0xE686
_0x952E = _0x66B4
end
end
end
end
end
if not _0x952E and _0xBB5A and _0xBB5A.isHybrid then
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] and not (_0xC30D and _0x66B4.isCustomArea) then
local _0xE686 = _0xC4FE(_0x66B4)
if _0xE686 < _0xEC54 then
_0xEC54 = _0xE686
_0x952E = _0x66B4
end
end
end
end
if not _0x952E and _0xC30D then
for _0x620A, _0x66B4 in ipairs(_0x31CF.Spots) do
if not _0x66B4.occupied and not _0x31CF.FailedSpots[_0x66B4.index] and not _0x66B4.isCustomArea then
local _0x04B8 = _0xBB5A.isHybrid or (_0xBB5A.isHill and _0x66B4.isHill) or (not _0xBB5A.isHill and not _0x66B4.isHill)
if _0x04B8 then
local _0x56F3 = math.abs((_0x66B4.pathPercent or 50) - _0xEA76)
local _0xE686 = 10000 + (_0x56F3 * 10)
if _0xE686 < _0xEC54 then
_0xEC54 = _0xE686
_0x952E = _0x66B4
end
end
end
end
end
_0x31CF.NextSpot = _0x952E
_0x86C0()
if _0x952E then
local _0x4403 = _0x7DD5()
if _0x4403 < _0xBB5A.cost then
_0x31CF.LastPlacementTime = _0x95D5() - (_0x6BCA.PlacementInterval or 0.3) + 0.8
return
end
_0x31CF.IsPlacingUnit = true
_0x31CF.PlacingStartTime = _0x95D5()
_0x31CF.LastPlacementTime = _0x95D5()
local _0x6F30 = (_0x952E.lookTarget - _0x952E.position)
local _0x179E = Vector3.new(_0x6F30.X, 0, _0x6F30.Z)
local _0x44AD = CFrame.new(_0x952E.position)
if _0x179E.Magnitude > 0.1 then
_0x44AD = CFrame.new(_0x952E.position, _0x952E.position + _0x179E)
end
local _0x3175 = _0xBB5A.uuid
local _0xCD7F = _0x952E
local _0x50DF = _0xBB5A
local _0x1A11 = _0xF5ED()
task.spawn(function()
local _0x026E, _0x81D4 = pcall(function()
if _0x1A11 and _0x1A11.invoke_server then
return _0x1A11.invoke_server(string.char(115,112,97,119,110,95,117,110,105,116), _0x3175, _0x44AD)
else
return _0x35A6.spawn_unit:InvokeServer(_0x3175, _0x44AD)
end
end)
if _0x026E and _0x81D4 == true then
_0xCD7F.occupied = true
_0x50DF.cur = _0x50DF.cur + 1
_0x50DF.canPlaceMore = (_0x50DF.cur < _0x50DF.max)
_0xDF11(_0xCD7F.index)
_0x86C0()
else
_0xCD7F.occupied = true
_0x31CF.FailedSpots[_0xCD7F.index] = _0x95D5() + 300.0
local _0xC2B1 = _0xCD7F.position
local _0x4A56 = {}
local _0x60A8 = _0x50DF.isHybrid
local _0x0782 = _0x50DF.isHill
local _0xB37A = _0x50DF.name or""local _0x99A3 = _0x60A8 and (_0x6BCA.HybridGround == _0xB37A or _0x6BCA.HybridGround ==string.char(65,108,108,32,72,121,98,114,105,100)or (type(_0x6BCA.HybridGround) ==string.char(116,97,98,108,101)and table.find(_0x6BCA.HybridGround, _0xB37A)))
local _0x90E9 = _0x60A8 and (_0x6BCA.HybridHill == _0xB37A or _0x6BCA.HybridHill ==string.char(65,108,108,32,72,121,98,114,105,100)or (type(_0x6BCA.HybridHill) ==string.char(116,97,98,108,101)and table.find(_0x6BCA.HybridHill, _0xB37A)))
for _0x620A, _0x784D in ipairs(_0x31CF.Spots) do
if _0x784D.index ~= _0xCD7F.index and not _0x784D.occupied and not _0x31CF.FailedSpots[_0x784D.index] then
local _0x04B8 = false
if _0x60A8 then
if _0x99A3 and not _0x90E9 then
_0x04B8 = not _0x784D.isHill
elseif _0x90E9 and not _0x99A3 then
_0x04B8 = _0x784D.isHill
else
_0x04B8 = true
end
elseif _0x0782 then
_0x04B8 = _0x784D.isHill
else
_0x04B8 = not _0x784D.isHill
end
if _0x04B8 then
local _0xDF60 = (_0x784D.position - _0xC2B1).Magnitude
if _0xDF60 <= 50.0 then
table.insert(_0x4A56, { _0x66B4 = _0x784D, _0xDF60 = _0xDF60 })
end
end
end
end
if #_0x4A56 == 0 and _0x60A8 then
for _0x620A, _0x784D in ipairs(_0x31CF.Spots) do
if _0x784D.index ~= _0xCD7F.index and not _0x784D.occupied and not _0x31CF.FailedSpots[_0x784D.index] then
local _0xDF60 = (_0x784D.position - _0xC2B1).Magnitude
if _0xDF60 <= 50.0 then
table.insert(_0x4A56, { _0x66B4 = _0x784D, _0xDF60 = _0xDF60 })
end
end
end
end
table.sort(_0x4A56, function(_0x3C0B, _0x37AA) return _0x3C0B.dist < _0x37AA.dist end)
for cIdx = 1, math.min(5, #_0x4A56) do
local _0x784D = _0x4A56[cIdx].spot
local _0x31EB = (_0x784D.lookTarget - _0x784D.position)
local _0x5B06 = Vector3.new(_0x31EB.X, 0, _0x31EB.Z)
local _0xFC00 = CFrame.new(_0x784D.position)
if _0x5B06.Magnitude > 0.1 then
_0xFC00 = CFrame.new(_0x784D.position, _0x784D.position + _0x5B06)
end
task.wait(0.12)
local _0x0798, _0x04AF = pcall(function()
if _0x1A11 and _0x1A11.invoke_server then
return _0x1A11.invoke_server(string.char(115,112,97,119,110,95,117,110,105,116), _0x3175, _0xFC00)
else
return _0x35A6.spawn_unit:InvokeServer(_0x3175, _0xFC00)
end
end)
if _0x0798 and _0x04AF == true then
_0x784D.occupied = true
_0x50DF.cur = _0x50DF.cur + 1
_0x50DF.canPlaceMore = (_0x50DF.cur < _0x50DF.max)
_0xDF11(_0x784D.index)
_0x86C0()
break
else
_0x784D.occupied = true
_0x31CF.FailedSpots[_0x784D.index] = _0x95D5() + 300.0
end
end
end
_0x31CF.IsPlacingUnit = false
end)
end
end
local _0x4B3E = function()
local _0x9C2D = _0xD5C8.PlayerGui:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
local _0xE8E8 = _0x9C2D and _0x9C2D:FindFirstChild(string.char(76,105,118,101,115)) and _0x9C2D.Lives:FindFirstChild(string.char(70,114,97,109,101)) and _0x9C2D.Lives.Frame:FindFirstChild(string.char(85,110,105,116,115))
if not _0xE8E8 then return nil end
local _0x11B7 = {}
for _0xB2DF = 1, 6 do
local _0x3C30 = _0xE8E8:FindFirstChild(tostring(_0xB2DF))
local _0x1392 = _0x3C30 and _0x3C30:GetAttribute(string.char(95,101,113,117,105,112,112,101,100,95,102,114,97,109,101,95,117,110,105,116,95,117,117,105,100))
if _0x1392 and _0x1392 ~=""then
local _0xCF44 = _0x3C30:FindFirstChild(string.char(110,97,109,101), true)
table.insert(_0x11B7, {_0x311E = _0xB2DF, _0x1392 = _0x1392, _0x0B53 = (_0xCF44 and _0xCF44.Text ~=""and _0xCF44.Text) or (string.char(83,108,111,116,32).. _0xB2DF)})
end
end
return _0x11B7
end
saveTeamToPreset = function()
local _0x11B7 = _0x4B3E()
if not _0x11B7 or #_0x11B7 == 0 then return 0 end
_0x6BCA.TeamPreset = _0x11B7
_0x31CF.PresetEquipAttempts = 0
_0x40FA()
return #_0x11B7
end
local _0x71B7 = function(_0x11B7, _0x50A8)
if #_0x11B7 ~= #_0x50A8 then return false end
local _0xB5CE = {}
for _0x620A, _0xB417 in ipairs(_0x11B7) do _0xB5CE[_0xB417.uuid] = true end
for _0x620A, _0xB417 in ipairs(_0x50A8) do
if not _0xB5CE[_0xB417.uuid] then return false end
end
return true
end
local _0xB8F2 = function(_0x0B53, ...)
local _0x0337 = _0x35A6:FindFirstChild(_0x0B53)
if not _0x0337 then return false end
local _0x1FCD = {...}
return (pcall(function()
_0x0337:InvokeServer(unpack(_0x1FCD))
end))
endlocal _0xF241 = function()
if not _0x6BCA.AutoEquipPreset then return false end
local _0x50A8 = _0x6BCA.TeamPreset
if type(_0x50A8) ~=string.char(116,97,98,108,101)or #_0x50A8 == 0 then return false end
if _0x31CF.EquippingPreset then return true end
local _0xB816 = _0x733B()
if not _0xB816 then
local _0xC76F = _0x9DDA:FindFirstChild(string.char(95,68,65,84,65))
local _0xFE5C = _0xC76F and _0xC76F:FindFirstChild(string.char(71,97,109,101,83,116,97,114,116,101,100))
if not _0xFE5C or _0xFE5C.Value then return false end
endlocal _0xC6AC = _0x31CF.PresetEquipAttempts or 0
if _0xC6AC >= 3 then return false end
local _0x11B7 = _0x4B3E()
if not _0x11B7 then return false end
if _0x71B7(_0x11B7, _0x50A8) then return false end
if _0x95D5() - (_0x31CF.LastPresetEquipTime or 0) < 4 then return _0xB816 end
_0x31CF.EquippingPreset = true
_0x31CF.PresetEquipAttempts = _0xC6AC + 1
_0x31CF.LastPresetEquipTime = _0x95D5()
task.spawn(function()
local _0x6519 = {}
for _0x620A, _0xB417 in ipairs(_0x50A8) do _0x6519[_0xB417.uuid] = true end
if _0x35A6:FindFirstChild(string.char(117,110,101,113,117,105,112,95,97,108,108)) then
_0xB8F2(string.char(117,110,101,113,117,105,112,95,97,108,108))
task.wait(0.3)
else
for _0x620A, _0xB417 in ipairs(_0x11B7) do
if not _0x6519[_0xB417.uuid] then
_0xB8F2(string.char(117,110,101,113,117,105,112,95,117,110,105,116), _0xB417.uuid)
task.wait(0.25)
end
end
end
local _0xB5CE = {}
for _0x620A, _0xB417 in ipairs(_0x4B3E() or {}) do _0xB5CE[_0xB417.uuid] = true end
local _0x739F = {}
for _0x620A, _0xB417 in ipairs(_0x50A8) do table.insert(_0x739F, _0xB417) end
table.sort(_0x739F, function(_0x3C0B, _0x37AA) return (tonumber(_0x3C0B.slot) or 0) < (tonumber(_0x37AA.slot) or 0) end)
for _0x620A, _0xB417 in ipairs(_0x739F) do
if not _0xB5CE[_0xB417.uuid] then
_0xB8F2(string.char(101,113,117,105,112,95,117,110,105,116), _0xB417.uuid)
task.wait(0.3)
end
end
task.wait(0.5)
pcall(_0x0A68, true)
_0x31CF.LastPresetEquipTime = _0x95D5()
_0x31CF.EquippingPreset = false
end)
return true
end_0x31CF.SetUnitAutoUpgrade = function(unit, _0xCC12)
local _0x899D = _0x35A6:FindFirstChild(string.char(115,101,116,95,97,117,116,111,95,117,112,103,114,97,100,101))
if not _0x899D then
return false
end
local _0xCA46 = pcall(function()
_0x899D:InvokeServer(unit, _0xCC12)
end)
return _0xCA46
end
_0x31CF.DisableAllAutoUpgrades = function()
local _0x419C = _0x31CF.AutoUpgradeUnits
if not _0x419C then
return
end
for unit, _0xCC12 in pairs(_0x419C) do
if _0xCC12 then
task.spawn(_0x31CF.SetUnitAutoUpgrade, unit, nil)
end
end
table.clear(_0x419C)
end
_0x31CF.GetUpgradePriority = function(_0x311E)
local _0xCDF2 = _0x6BCA.SlotUpgradePriority and tonumber(_0x6BCA.SlotUpgradePriority[_0x311E])
return math.clamp(_0xCDF2 or math.min(_0x311E or 3, 3), 1, 3)
end_0x31CF.AllUnitsPlaced = function(_0x1263)
if not _0x6BCA.AutoPlaceEnabled then
_0x31CF.NoSpotSince = nil
return true
end
local _0xFF3A = _0x6BCA.UseCustomPlacementOrder and _0x6BCA.PlacementOrder or {1, 2, 3, 4, 5, 6}
local _0xE1CF = _0x31CF.hasAutoGriffithConfigured and _0x31CF.hasAutoGriffithConfigured()
local _0x9E5E = _0x31CF.GriffinBuffCompleted or (_0x31CF.isGriffinBuffCompleted and _0x31CF.isGriffinBuffCompleted())
local _0xD5F0 = false
for _0x620A, slotIndex in ipairs(_0xFF3A) do
if _0x6BCA.SlotPlacement[slotIndex] ~= false and (_0x6BCA.SlotLimits[slotIndex] or 6) > 0 and _0x31CF.SlotWaveReady(slotIndex) then
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x8F48.slot == slotIndex and _0x8F48.canPlaceMore then
local _0x417A = _0x31CF.isGriffinUnit(_0x8F48) and (_0xE1CF or _0x9E5E or _0x31CF.GriffinPlacedOnce)
local _0xBB28 = _0xE1CF and not _0x9E5E and _0x31CF.isBuffFodderUnit(_0x8F48)
if not (_0x417A or _0xBB28) then
_0xD5F0 = true
end
end
end
end
end
if not _0xD5F0 then
_0x31CF.NoSpotSince = nil
return true
endif _0x31CF.NextUnitInfo and not _0x31CF.NextSpot then
_0x31CF.NoSpotSince = _0x31CF.NoSpotSince or _0x95D5()
if _0x95D5() - _0x31CF.NoSpotSince > 8 then
return true
end
else
_0x31CF.NoSpotSince = nil
end
return false
end
local _0x455A = function()
if _0x733B() then return end
_0x31CF.AutoUpgradeUnits = _0x31CF.AutoUpgradeUnits or setmetatable({}, {__mode =string.char(107)})
if not _0x6BCA.AutoUpgradeEnabled thenif next(_0x31CF.AutoUpgradeUnits) ~= nil then
_0x31CF.DisableAllAutoUpgrades()
end
return
end
if _0x31CF.isAutoGriffithActive and _0x31CF.isAutoGriffithActive() then return end
if _0x95D5() - (_0x31CF.LastAutoUpgradeSync or 0) < 0.25 then return end
_0x31CF.LastAutoUpgradeSync = _0x95D5()
local _0x1263 = _0x0A68()
local _0xE46A = _0xE016()
if #_0xE46A == 0 then return end
if _0x6BCA.PhoenixReincarnate then
for _0x620A, unit in ipairs(_0xE46A) do
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(117,112,103,114,97,100,101)) and not _0x31CF.PhoenixSold[unit] then
local _0xEBFC = _0x3F52.upgrade.Value
local _0x0B0E = _0x3F52:FindFirstChild(string.char(109,97,120,95,117,112,103,114,97,100,101)) and _0x3F52.max_upgrade.Value or 15
local _0xB37A = unit.Name:lower()
if _0xB37A:find(string.char(112,104,111,101,110,105,120)) ~= nil and _0xEBFC >= _0x0B0E then
_0x31CF.PhoenixSold[unit] = true
_0x31CF.LastUpgradeTime = _0x95D5()
pcall(function()
if _0x35A6:FindFirstChild(string.char(115,101,108,108,95,117,110,105,116,95,105,110,103,97,109,101)) then
_0x35A6.sell_unit_ingame:InvokeServer(unit)
end
end)
return
end
end
end
endif not _0x31CF.AllUnitsPlaced(_0x1263) then
return
end
local _0x5C16 = _0x31CF.AutoUpgradeUnits
local _0xA944 = 0
for _0x620A, unit in ipairs(_0xE46A) do
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x311E = _0x9166(unit, _0x1263)
if _0x3F52 and _0x3F52:FindFirstChild(string.char(117,112,103,114,97,100,101)) and _0x311E then
local _0xCC12 = _0x31CF.GetUpgradePriority(_0x311E)
local _0x3AA6 = _0x3F52.upgrade.Value
local _0x2405 = _0x3F52:FindFirstChild(string.char(109,97,120,95,117,112,103,114,97,100,101)) and _0x3F52.max_upgrade.Value or 15
local _0x786D = math.min(_0x6BCA.SlotMaxUpgrades[_0x311E] or _0x6BCA.GlobalMaxUpgrades, _0x2405)
local _0x5528 = _0x5C16[unit]
if _0x3AA6 >= _0x786D thenif _0x5528 and _0x786D < _0x2405 then
_0x5C16[unit] = false
task.spawn(_0x31CF.SetUnitAutoUpgrade, unit, nil)
end
elseif _0x5528 ~= _0xCC12 and _0xA944 < 1 and _0x95D5() - (_0x31CF.LastAutoUpgradeToggle or 0) >= 1 then_0xA944 = _0xA944 + 1
_0x31CF.LastAutoUpgradeToggle = _0x95D5()
_0x5C16[unit] = _0xCC12
task.spawn(function()
if not _0x31CF.SetUnitAutoUpgrade(unit, _0xCC12) then
_0x5C16[unit] = nilend
end)
end
end
end
end
local _0x54F0 = function(unit)
if not unit then return false end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x7A17 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and tostring(_0x3F52.id.Value):lower()) or""local _0xB37A = unit.Name:lower()
if _0x7A17:find(string.char(119,101,110,100,121)) or _0xB37A:find(string.char(119,101,110,100,121)) then return true end
if _0x7A17:find(string.char(101,114,119,105,110)) or _0x7A17:find(string.char(99,111,109,109,97,110,100,101,114)) or _0xB37A:find(string.char(101,114,119,105,110)) or _0xB37A:find(string.char(99,111,109,109,97,110,100,101,114)) then return true end
if _0x7A17:find(string.char(108,101,97,102,121)) or _0xB37A:find(string.char(108,101,97,102,121)) then return true end
return false
end
local _0xBED9 = function(unit, _0x1263)
if not _0xC89F(unit) then return false end
_0x1263 = _0x1263 or _0x0A68()
local _0x311E = _0x9166(unit, _0x1263)
local _0x423B = _0x311E and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x311E]
if _0x423B and (_0x423B.IdealLoop == true or _0x423B.Ability ==string.char(73,100,101,97,108,32,76,111,111,112)) then
return true
end
return false
end
local _0x74B1 = function()
if _0x733B() or not _0x6BCA.AutoAbilitiesEnabled then return end
if _0x95D5() - _0x31CF.LastAbilityTime < _0x6BCA.AbilityInterval then return end
_0x31CF.LastAbilityTime = _0x95D5()
local _0xFEEA = _0x58D4()
local _0x1263 = _0x0A68()
local _0xE46A = _0xE016()
local _0x8B56 = _0x95D5()
for _0x620A, unit in ipairs(_0xE46A) do
local _0xB37A = (unit.Name or""):lower()
local _0x7A17 = (unit:GetAttribute(string.char(117,110,105,116,95,105,100)) or""):lower()
if not _0x54F0(unit) and not _0xBED9(unit, _0x1263) and not _0xB37A:find(string.char(109,97,104,111,114,97,103,97)) and not _0x7A17:find(string.char(109,97,104,111,114,97,103,97)) then
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107)) and _0x3F52.active_attack.Value ~=""and _0x3F52.active_attack.Value ~=string.char(110,105,108)then
local _0x3AA5 = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107,95,99,111,111,108,100,111,119,110)) and _0x3F52.active_attack_cooldown.Value or 0
local _0x2A14 = _0x3F52:FindFirstChild(string.char(108,97,115,116,95,97,99,116,105,118,101,95,99,97,115,116)) and _0x3F52.last_active_cast.Value or -100000000
local _0x8985 = 0
if _0x2A14 > 0 then
_0x8985 = _0x3AA5 - (_0x8B56 - _0x2A14)
end
if _0x8985 <= 0 then
local _0x311E = _0x9166(unit, _0x1263)
local _0x423B = _0x311E and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x311E]
local _0x5A1E = (_0x423B and _0x423B.Ability ~=string.char(68,101,102,97,117,108,116)and _0x423B.Ability) or _0x6BCA.AbilityMode
local _0xB28F = (_0x423B and _0x423B.AbilityWave) or _0x6BCA.AbilityStartWave
if _0x5A1E ~=string.char(68,105,115,97,98,108,101,100)and _0x5A1E ~=string.char(78,101,118,101,114)then
local _0x77A3 = false
if _0x5A1E ==string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121)or _0x5A1E ==string.char(87,104,101,110,32,82,101,97,100,121)or _0x5A1E ==string.char(87,104,101,110,32,114,101,97,100,121)then
_0x77A3 = true
elseif _0x5A1E ==string.char(70,114,111,109,32,87,97,118,101)or _0x5A1E ==string.char(70,114,111,109,32,119,97,118,101)then
_0x77A3 = (_0xFEEA >= _0xB28F)
elseif _0x5A1E ==string.char(87,104,101,110,32,66,111,115,115,32,73,115,32,78,101,97,114)or _0x5A1E ==string.char(87,104,101,110,32,98,111,115,115,32,105,115,32,110,101,97,114)or _0x5A1E ==string.char(66,111,115,115,32,78,101,97,114)or _0x5A1E ==string.char(66,111,115,115,32,110,101,97,114)then
local _0x3B09 = _0x054E:GetTagged(string.char(98,111,115,115,101,115))
local _0xB164 = unit.PrimaryPart and unit.PrimaryPart.Position
if _0xB164 then
for _0x620A, boss in ipairs(_0x3B09) do
local _0x52F2 = boss.PrimaryPart and boss.PrimaryPart.Position
if _0x52F2 and (_0x52F2 - _0xB164).Magnitude <= _0x6BCA.BossDetectionRange then
_0x77A3 = true
break
end
end
end
end
if _0x77A3 then
_0x31CF.LastAbilityTime = _0x95D5()
pcall(function()
if _0x35A6:FindFirstChild(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107)) then
_0x35A6.use_active_attack:InvokeServer(unit)
end
end)
return
end
end
end
end
end
end
end
local _0xDB83 = function()
if _0x95D5() - _0x31CF.LastTargetCheckTime < 1.0 then return end
_0x31CF.LastTargetCheckTime = _0x95D5()
local _0x1263 = _0x0A68()
local _0xE46A = _0xE016()
for _0x620A, unit in ipairs(_0xE46A) do
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(112,114,105,111,114,105,116,121)) then
local _0x311E = _0x9166(unit, _0x1263)
local _0x423B = _0x311E and _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x311E]
local _0xED45 = (_0x423B and _0x423B.Target ~=string.char(68,101,102,97,117,108,116)and _0x423B.Target) or _0x6BCA.GlobalTargetPriority
if _0xED45 and _0xED45 ~=string.char(65,117,116,111)and _0xED45 ~=string.char(68,101,102,97,117,108,116)then
local _0x14F0 = _0x3F52.priority.Value
if string.lower(_0x14F0) ~= string.lower(_0xED45) then
pcall(function()
if _0x35A6:FindFirstChild(string.char(99,104,97,110,103,101,95,112,114,105,111,114,105,116,121)) then
_0x35A6.change_priority:InvokeServer(unit, string.lower(_0xED45))
end
end)
end
end
end
end
end
local _0xD958 = queue_on_teleport
or queueonteleport
or (syn and syn.queue_on_teleport)
or (fluxus and fluxus.queue_on_teleport)
or syn_queue_on_teleport
local _0x38D8 = false
local function _0x1C02(_0xD65D)
local _0x590C = string.format(string.char(37,113), tostring(_0xD65D orstring.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,97,110,116,105,104,121,112,101,67,77,47,65,65,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,65,74,72,85,66,46,108,117,97)))
return table.concat({string.char(116,97,115,107,46,115,112,97,119,110,40,102,117,110,99,116,105,111,110,40,41),string.char(32,105,102,32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,66,79,79,84,73,78,71,32,111,114,32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,76,79,65,68,69,68,32,116,104,101,110,32,114,101,116,117,114,110,32,101,110,100),string.char(32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,66,79,79,84,73,78,71,32,61,32,116,114,117,101),string.char(32,108,111,99,97,108,32,97,108,108,111,119,32,61,32,116,114,117,101),string.char(32,112,99,97,108,108,40,102,117,110,99,116,105,111,110,40,41),string.char(32,32,105,102,32,114,101,97,100,102,105,108,101,32,97,110,100,32,105,115,102,105,108,101,32,97,110,100,32,105,115,102,105,108,101,40,39,65,74,95,72,85,66,95,67,111,110,102,105,103,46,106,115,111,110,39,41,32,116,104,101,110),string.char(32,32,32,108,111,99,97,108,32,100,32,61,32,103,97,109,101,58,71,101,116,83,101,114,118,105,99,101,40,39,72,116,116,112,83,101,114,118,105,99,101,39,41,58,74,83,79,78,68,101,99,111,100,101,40,114,101,97,100,102,105,108,101,40,39,65,74,95,72,85,66,95,67,111,110,102,105,103,46,106,115,111,110,39,41,41),string.char(32,32,32,105,102,32,100,32,97,110,100,32,100,46,67,111,110,102,105,103,32,97,110,100,32,100,46,67,111,110,102,105,103,46,65,117,116,111,76,111,97,100,32,61,61,32,102,97,108,115,101,32,116,104,101,110,32,97,108,108,111,119,32,61,32,102,97,108,115,101,32,101,110,100),string.char(32,32,101,110,100),string.char(32,101,110,100,41),string.char(32,105,102,32,110,111,116,32,97,108,108,111,119,32,116,104,101,110,32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,66,79,79,84,73,78,71,32,61,32,110,105,108,32,114,101,116,117,114,110,32,101,110,100),string.char(32,105,102,32,110,111,116,32,103,97,109,101,58,73,115,76,111,97,100,101,100,40,41,32,116,104,101,110,32,103,97,109,101,46,76,111,97,100,101,100,58,87,97,105,116,40,41,32,101,110,100),string.char(32,108,111,99,97,108,32,112,108,114,115,32,61,32,103,97,109,101,58,71,101,116,83,101,114,118,105,99,101,40,39,80,108,97,121,101,114,115,39,41),string.char(32,108,111,99,97,108,32,108,112,32,61,32,112,108,114,115,46,76,111,99,97,108,80,108,97,121,101,114,32,111,114,32,112,108,114,115,46,80,108,97,121,101,114,65,100,100,101,100,58,87,97,105,116,40,41),string.char(32,108,111,99,97,108,32,100,108,32,61,32,116,105,99,107,40,41,32,43,32,49,48),string.char(32,119,104,105,108,101,32,110,111,116,32,108,112,46,67,104,97,114,97,99,116,101,114,32,97,110,100,32,116,105,99,107,40,41,32,60,32,100,108,32,100,111,32,116,97,115,107,46,119,97,105,116,40,48,46,49,53,41,32,101,110,100),string.char(32,116,97,115,107,46,119,97,105,116,40,48,46,54,41),string.char(32,105,102,32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,76,79,65,68,69,68,32,116,104,101,110,32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,66,79,79,84,73,78,71,32,61,32,110,105,108,32,114,101,116,117,114,110,32,101,110,100),string.char(32,108,111,99,97,108,32,117,114,108,32,61,32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,85,82,76,32,111,114,32).. _0x590C,string.char(32,108,111,99,97,108,32,115,114,99,32,61,32,110,105,108),string.char(32,102,111,114,32,105,32,61,32,49,44,32,52,32,100,111),string.char(32,32,108,111,99,97,108,32,111,107,44,32,98,111,100,121,32,61,32,112,99,97,108,108,40,102,117,110,99,116,105,111,110,40,41,32,114,101,116,117,114,110,32,103,97,109,101,58,72,116,116,112,71,101,116,40,117,114,108,41,32,101,110,100,41),string.char(32,32,105,102,32,111,107,32,97,110,100,32,116,121,112,101,40,98,111,100,121,41,32,61,61,32,39,115,116,114,105,110,103,39,32,97,110,100,32,35,98,111,100,121,32,62,32,49,48,48,48,32,116,104,101,110),string.char(32,32,32,115,114,99,32,61,32,98,111,100,121),string.char(32,32,32,112,99,97,108,108,40,102,117,110,99,116,105,111,110,40,41),string.char(32,32,32,32,105,102,32,109,97,107,101,102,111,108,100,101,114,32,97,110,100,32,105,115,102,111,108,100,101,114,32,97,110,100,32,110,111,116,32,105,115,102,111,108,100,101,114,40,39,65,74,95,72,85,66,39,41,32,116,104,101,110,32,109,97,107,101,102,111,108,100,101,114,40,39,65,74,95,72,85,66,39,41,32,101,110,100),string.char(32,32,32,32,105,102,32,119,114,105,116,101,102,105,108,101,32,116,104,101,110,32,119,114,105,116,101,102,105,108,101,40,39,65,74,95,72,85,66,47,97,117,116,111,108,111,97,100,46,108,117,97,39,44,32,98,111,100,121,41,32,101,110,100),string.char(32,32,32,101,110,100,41),string.char(32,32,32,98,114,101,97,107),string.char(32,32,101,110,100),string.char(32,32,116,97,115,107,46,119,97,105,116,40,48,46,54,41),string.char(32,101,110,100),string.char(32,105,102,32,110,111,116,32,115,114,99,32,97,110,100,32,114,101,97,100,102,105,108,101,32,97,110,100,32,105,115,102,105,108,101,32,116,104,101,110),string.char(32,32,102,111,114,32,95,44,32,112,32,105,110,32,105,112,97,105,114,115,40,123,39,65,74,95,72,85,66,47,97,117,116,111,108,111,97,100,46,108,117,97,39,44,32,39,49,50,51,46,108,117,97,39,125,41,32,100,111),string.char(32,32,32,105,102,32,105,115,102,105,108,101,40,112,41,32,116,104,101,110),string.char(32,32,32,32,108,111,99,97,108,32,111,107,82,44,32,100,97,116,97,32,61,32,112,99,97,108,108,40,114,101,97,100,102,105,108,101,44,32,112,41),string.char(32,32,32,32,105,102,32,111,107,82,32,97,110,100,32,116,121,112,101,40,100,97,116,97,41,32,61,61,32,39,115,116,114,105,110,103,39,32,97,110,100,32,35,100,97,116,97,32,62,32,49,48,48,48,32,116,104,101,110,32,115,114,99,32,61,32,100,97,116,97,32,98,114,101,97,107,32,101,110,100),string.char(32,32,32,101,110,100),string.char(32,32,101,110,100),string.char(32,101,110,100),string.char(32,105,102,32,115,114,99,32,116,104,101,110,32,108,111,99,97,108,32,102,110,32,61,32,108,111,97,100,115,116,114,105,110,103,40,115,114,99,41,32,105,102,32,102,110,32,116,104,101,110,32,112,99,97,108,108,40,102,110,41,32,101,110,100,32,101,110,100),string.char(32,103,101,116,103,101,110,118,40,41,46,65,74,95,72,85,66,95,66,79,79,84,73,78,71,32,61,32,110,105,108),string.char(101,110,100,41)})
end
local _0xDC92 = function(force)
if not _0x6BCA.AutoLoad or not _0xD958 then return end
if _0x38D8 and not force then return end
_0x38D8 = true
local _0x75D3 = getgenv().AJ_HUB_URL or _0x6BCA.AutoLoadUrl orstring.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,97,110,116,105,104,121,112,101,67,77,47,65,65,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,65,74,72,85,66,46,108,117,97)pcall(function()
_0xD958(_0x1C02(_0x75D3))
end)
end
if _0x6BCA.AutoLoad then
_0xDC92(false)
end
pcall(function()
if _0xD5C8 then
_0xD5C8.OnTeleport:Connect(function(_0x5528)
if _0x6BCA.AutoLoad and (_0x5528 == nil or _0x5528 == Enum.TeleportState.Started or _0x5528 == Enum.TeleportState.InProgress) then
_0xDC92(false)
end
end)
end
end)
local _0x0168 = function()
if _0x6BCA.AntiPunishments or _0x6BCA.AntiPunishment then
if not _0x31CF.AntiAfkConnection and _0x6439 then
pcall(function()
_0x31CF.AntiAfkConnection = _0xD5C8.Idled:Connect(function()
if not _0x6439 then return end
pcall(function()
_0x6439:CaptureController()
_0x6439:ClickButton2(Vector2.new())
end)
end)
end)
end
else
if _0x31CF.AntiAfkConnection then
pcall(function()
_0x31CF.AntiAfkConnection:Disconnect()
end)
_0x31CF.AntiAfkConnection = nil
end
end
end
_0x0168()
local _0xF19A = function()
_0x0168()
if (_0x6BCA.AntiPunishments or _0x6BCA.AntiPunishment) and _0x6439 then
if _0x95D5() - (_0x31CF.LastAntiAfkTime or 0) >= 25.0 then
_0x31CF.LastAntiAfkTime = _0x95D5()
pcall(function()
_0x6439:CaptureController()
_0x6439:ClickButton2(Vector2.new())
end)
end
end
if not _0x6BCA.AntiPunishment or _0x733B() then
if _0x31CF.AntiPunishWalking then
_0x31CF.AntiPunishWalking = false
pcall(function()
local _0xE71A = _0xD5C8.Character
local _0xB303 = _0xE71A and _0xE71A:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0xFB27 = _0xE71A and _0xE71A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xB303 and _0xFB27 then
_0xB303:MoveTo(_0xFB27.Position)
end
end)
end
return
end
local _0xE71A = _0xD5C8.Character
if not _0xE71A then return end
local _0xB303 = _0xE71A:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0xFB27 = _0xE71A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xB303 or not _0xFB27 or _0xB303.Health <= 0 then return end
local _0xB9A4 = _0x31CF.Lanes
if not _0xB9A4 or next(_0xB9A4) == nil then
_0xB9A4 = _0x490B()
end
if not _0xB9A4 or next(_0xB9A4) == nil then return end
local _0x37BC = _0xB9A4[string.char(49)]
if not _0x37BC or #_0x37BC < 2 then
for _0x620A, _0x0421 in pairs(_0xB9A4) do
if _0x0421 and #_0x0421 >= 2 then
_0x37BC = _0x0421
break
end
end
end
if not _0x37BC or #_0x37BC < 2 then return end
_0x31CF.AntiPunishWalking = true
if not _0x31CF.AntiPunishIdx or _0x31CF.AntiPunishIdx < 1 or _0x31CF.AntiPunishIdx > #_0x37BC then
local _0x3257 = 1
local _0xBC77 = math.huge
for i, _0x487C in ipairs(_0x37BC) do
local _0x840D = (_0xFB27.Position - _0x487C).Magnitude
if _0x840D < _0xBC77 then
_0xBC77 = _0x840D
_0x3257 = i
end
end
_0x31CF.AntiPunishIdx = _0x3257
_0x31CF.AntiPunishForward = (_0x3257 < #_0x37BC)
_0x31CF.AntiPunishWaypointStartTime = _0x95D5()
end
local _0x9017 = _0x37BC[_0x31CF.AntiPunishIdx]
if not _0x9017 then return end
local _0x8D9F = Vector2.new(_0xFB27.Position.X - _0x9017.X, _0xFB27.Position.Z - _0x9017.Z).Magnitude
local _0x7B59 = _0x95D5() - (_0x31CF.AntiPunishWaypointStartTime or _0x95D5())
if _0x8D9F <= 6.0 or _0x7B59 > 5.0 then
if _0x8D9F > 6.0 and _0x7B59 > 2.0 and _0xB303.FloorMaterial ~= Enum.Material.Air then
_0xB303.Jump = true
end
if _0x31CF.AntiPunishForward then
if _0x31CF.AntiPunishIdx >= #_0x37BC then
_0x31CF.AntiPunishForward = false
_0x31CF.AntiPunishIdx = math.max(1, #_0x37BC - 1)
else
_0x31CF.AntiPunishIdx = _0x31CF.AntiPunishIdx + 1
end
else
if _0x31CF.AntiPunishIdx <= 1 then
_0x31CF.AntiPunishForward = true
_0x31CF.AntiPunishIdx = math.min(#_0x37BC, 2)
else
_0x31CF.AntiPunishIdx = _0x31CF.AntiPunishIdx - 1
end
end
_0x31CF.AntiPunishWaypointStartTime = _0x95D5()
_0x9017 = _0x37BC[_0x31CF.AntiPunishIdx]
end
if _0x95D5() - (_0x31CF.AntiPunishLastMoveTime or 0) >= 0.4 then
_0x31CF.AntiPunishLastMoveTime = _0x95D5()
pcall(function()
_0xB303:MoveTo(_0x9017)
end)
end
end
local _0xDEB6 = function()
if not _0x6BCA.AutoWaveSkip then return end
if game.PlaceId == 8304191830 or not workspace:FindFirstChild(string.char(95,68,65,84,65)) then return end
if _0x95D5() - _0x31CF.LastSkipTime < 1.0 then return end
_0x31CF.LastSkipTime = _0x95D5()
pcall(function()
if _0x35A6:FindFirstChild(string.char(118,111,116,101,95,119,97,118,101,95,115,107,105,112)) then
_0x35A6.vote_wave_skip:InvokeServer()
end
end)
end
local _0xD11E = function()
if not _0x6BCA.AutoStart then return end
if game.PlaceId == 8304191830 then return end
local _0x129B = workspace:FindFirstChild(string.char(95,68,65,84,65))
if not _0x129B then return end
if _0x95D5() - (_0x31CF.LastStartVoteTime or 0) < 1.0 then return end
local _0x8CA8 = false
if _0x129B and _0x129B:FindFirstChild(string.char(71,97,109,101,83,116,97,114,116,101,100)) then
_0x8CA8 = _0x129B.GameStarted.Value
end
if not _0x8CA8 then
_0x31CF.LastStartVoteTime = _0x95D5()
pcall(function()
if _0x35A6:FindFirstChild(string.char(118,111,116,101,95,115,116,97,114,116)) then
_0x35A6.vote_start:InvokeServer()
end
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer()
end
end)
end
end
local _0xA9E0 = function()
if game.PlaceId == 8304191830 then return false end
local _0x840D = workspace:FindFirstChild(string.char(95,68,65,84,65))
if _0x840D and _0x840D:FindFirstChild(string.char(71,97,109,101,70,105,110,105,115,104,101,100)) and _0x840D.GameFinished.Value == true then
return true
end
local _0xE920 = _0xD5C8.PlayerGui:FindFirstChild(string.char(82,101,115,117,108,116,115,85,73))
if _0xE920 and _0xE920.Enabled then
local _0x6D46 = _0xE920:FindFirstChild(string.char(72,111,108,100,101,114))
local _0xD582 = _0xE920:FindFirstChild(string.char(70,105,110,105,115,104,101,100))
if (_0x6D46 and _0x6D46.Visible) or (_0xD582 and _0xD582.Visible) then
return true
end
for _0x620A, ch in ipairs(_0xE920:GetChildren()) do
if ch:IsA(string.char(71,117,105,79,98,106,101,99,116)) and ch.Visible then
return true
end
end
end
return false
end
local _0x8404 = function(_0x2FFD)
local _0x9324 = tostring(math.floor(math.abs(tonumber(_0x2FFD) or 0)))
local _0x31C9
while true do
_0x9324, _0x31C9 = string.gsub(_0x9324,string.char(94,40,45,63,37,100,43,41,40,37,100,37,100,37,100,41),string.char(37,49,44,37,50))
if _0x31C9 == 0 then break end
end
return _0x9324
end
local _0x4F95 = function()
local _0xA230 = {}
local _0x91F8 = false
local _0x1601 = {}
local _0x8A31 = {}
local _0x417F = function(_0x0245)
local _0x31C9 = tostring(_0x0245 or"")
:gsub(string.char(37,91,32,84,111,116,97,108,58,91,94,37,93,93,42,37,93),"")
:gsub(string.char(37,40,37,115,42,84,105,101,114,37,115,42,91,37,119,95,93,43,37,115,42,37,41),"")
:gsub(string.char(44),"")
:gsub(string.char(37,43),"")
:gsub(string.char(91,37,99,37,115,93,43),string.char(32))
:lower()
:match(string.char(94,37,115,42,40,46,45,41,37,115,42,36))
return _0x31C9
end
local _0x3C44 = function(_0x0245, isSecret)
if not _0x0245 or #_0x0245 == 0 then return end
local _0xB480 = _0x417F(_0x0245)
if not _0xB480 or #_0xB480 == 0 then return end
if isSecret then
_0x91F8 = true
end
if _0x1601[_0xB480] then
local _0xFB8C = _0x8A31[_0xB480]
if _0xFB8C and #_0x0245 > #(_0xA230[_0xFB8C] or"") then
_0xA230[_0xFB8C] = _0x0245
end
return
end
_0x1601[_0xB480] = true
table.insert(_0xA230, _0x0245)
_0x8A31[_0xB480] = #_0xA230
end
local _0xF46D = function(tbl, _0x8388, _0x2AEA)
if type(tbl) ==string.char(116,97,98,108,101)then
local _0xE920 = tostring(tbl.rarity or tbl.Rarity or""):lower()
if _0xE920:find(string.char(115,101,99,114,101,116)) then return true end
if tbl.is_secret == true or tbl.secret == true then return true end
end
if _0x8388 and tostring(_0x8388):lower():find(string.char(115,101,99,114,101,116)) then return true end
if _0x2AEA and tostring(_0x2AEA):lower():find(string.char(115,101,99,114,101,116)) then return true end
return false
end
local _0x745E = function(rName)
local _0x8FA3 = tostring(rName)
if _0x8FA3 ==string.char(83,117,109,109,101,114,80,101,97,114,108,115)or _0x8FA3:lower() ==string.char(115,117,109,109,101,114,95,112,101,97,114,108,115)then
returnstring.char(83,117,109,109,101,114,32,80,101,97,114,108,115)elseif _0x8FA3 ==string.char(67,97,110,100,105,101,115)or _0x8FA3:lower() ==string.char(99,97,110,100,105,101,115)then
returnstring.char(67,97,110,100,105,101,115)elseif _0x8FA3 ==string.char(71,101,109,115)or _0x8FA3:lower() ==string.char(103,101,109,115)then
returnstring.char(71,101,109,115)elseif _0x8FA3 ==string.char(71,111,108,100)or _0x8FA3:lower() ==string.char(103,111,108,100)then
returnstring.char(71,111,108,100)elseif _0x8FA3 ==string.char(71,101,109,115,76,101,103,97,99,121)then
returnstring.char(76,101,103,97,99,121,32,71,101,109,115)elseif _0x8FA3 ==string.char(65,112,114,105,108,67,111,105,110,115)then
returnstring.char(65,112,114,105,108,32,67,111,105,110,115)elseif _0x8FA3 ==string.char(72,111,108,105,100,97,121,83,116,97,114,115)then
returnstring.char(72,111,108,105,100,97,121,32,83,116,97,114,115)end
return _0x8FA3:gsub(string.char(94,95,43),""):gsub(string.char(40,91,97,45,122,93,41,40,91,65,45,90,93,41),string.char(37,49,32,37,50)):gsub(string.char(95),string.char(32))
end
local _0xDA80 = nil
pcall(function()
_0xDA80 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Data.Items)
end)
local _0x3FA0 = _0xCAF5()
local _0x4BD3 = nil
pcall(function()
_0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
end)
local _0x8E74 = _0x4BD3 and _0x4BD3.load_client_service and _0x4BD3.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
local _0x9E55 = _0x8E74 and _0x8E74.results_ui
local _0x8F11 = _0x67F5()
local _0xD1AC = _0x4BD3 and _0x4BD3.load_client_service and _0x4BD3.load_client_service(nil,string.char(73,116,101,109,73,110,118,101,110,116,111,114,121,83,101,114,118,105,99,101,67,108,105,101,110,116))
local _0xB2DF = _0x31CF.LastMatchSettings or (_0x9E55 and _0x9E55.settings)
local _0x0DB8 = function(_0xA1C3)
local _0x3312 = 0
pcall(function()
local _0xCBFC = _0xD1AC and _0xD1AC.session and _0xD1AC.session.inventory
if _0xCBFC and _0xCBFC.item_uuid_cache then
for _0x620A, it in pairs(_0xCBFC.item_uuid_cache) do
if type(it) ==string.char(116,97,98,108,101)and (it.item_id == _0xA1C3 or it._item_id == _0xA1C3) then
_0x3312 = _0x3312 + 1
end
end
end
if _0x3312 == 0 and _0xCBFC and _0xCBFC.inventory_profile_data and _0xCBFC.inventory_profile_data.normal_items and _0xCBFC.inventory_profile_data.normal_items[_0xA1C3] then
_0x3312 = tonumber(_0xCBFC.inventory_profile_data.normal_items[_0xA1C3]) or 0
elseif _0x3312 == 0 and _0xCBFC and _0xCBFC.normal_items and _0xCBFC.normal_items[_0xA1C3] then
_0x3312 = tonumber(_0xCBFC.normal_items[_0xA1C3]) or 0
end
end)
return _0x3312
end
local _0xEBAD = function(_0xA1C3, _0x2FFD, _0x9B03, itemObj)
if not _0xA1C3 and not (type(itemObj) ==string.char(116,97,98,108,101)and itemObj._mock_resource) then return end
if _0xA1C3 ==string.char(95,109,111,99,107,95,114,101,115,111,117,114,99,101,95,105,116,101,109)or (type(itemObj) ==string.char(116,97,98,108,101)and itemObj._mock_resource) then
local _0xA46C = (type(itemObj) ==string.char(116,97,98,108,101)and itemObj._mock_resource) or _0xA1C3
_0x3C44(string.char(43).. _0x8404(_0x2FFD or 1) ..string.char(32).. _0x745E(_0xA46C))
return
end
local _0x826C = (_0xDA80 and _0xA1C3 and _0xDA80[_0xA1C3]) or nil
local _0x0189 = (_0x826C and (_0x826C.name or _0x826C.title)) or tostring(_0xA1C3)
if _0x9B03 == nil and type(itemObj) ==string.char(116,97,98,108,101)then
local _0x5F1E = itemObj._unique_item_data
if type(_0x5F1E) ==string.char(116,97,98,108,101)then
_0x9B03 = _0x5F1E.portal_depth or _0x5F1E.tier or (type(_0x5F1E._unique_portal_data) ==string.char(116,97,98,108,101)and (_0x5F1E._unique_portal_data.portal_depth or _0x5F1E._unique_portal_data.tier))
end
end
if _0x9B03 == nil and _0x826C and _0x826C.tier then
_0x9B03 = _0x826C.tier
end
local _0x19C6 = _0xF46D(_0x826C, _0xA1C3, _0x0189)
local _0x3F30 = tonumber(_0x2FFD) or 1
local _0x0245 =string.char(43).. tostring(_0x3F30) ..string.char(32).. _0x0189
if _0x9B03 ~= nil then
local _0x3312 = _0x0DB8(_0xA1C3)
local _0x5B01 = _0x3312 > 0 and string.format(string.char(32,91,32,84,111,116,97,108,58,32,37,100,32,93), _0x3312) or""_0x0245 = _0x0245 .. string.format(string.char(10,40,84,105,101,114,32,37,115,41,37,115), tostring(_0x9B03), _0x5B01)
elseif _0x3F30 > 1 then
local _0x3312 = _0x0DB8(_0xA1C3)
local _0x5B01 = _0x3312 > 0 and string.format(string.char(32,91,32,84,111,116,97,108,58,32,37,100,32,93), _0x3312) or""_0x0245 = _0x0245 .. _0x5B01
else
local _0x3312 = _0x0DB8(_0xA1C3)
if _0x3312 > 0 and _0x826C and (_0x826C.item_group ==string.char(80,111,114,116,97,108,115)or _0x19C6) then
_0x0245 = _0x0245 .. string.format(string.char(32,91,32,84,111,116,97,108,58,32,37,100,32,93), _0x3312)
end
end
_0x3C44(_0x0245, _0x19C6)
end
local _0xFC5B = function(_0x6AD3)
local _0xA038 = nil
local _0x7A17 = nil
local _0x5E42 = false
if type(_0x6AD3) ==string.char(115,116,114,105,110,103)then
_0xA038 = _0x6AD3
elseif type(_0x6AD3) ==string.char(116,97,98,108,101)then
_0xA038 = _0x6AD3.uuid
_0x7A17 = _0x6AD3.unit_id or _0x6AD3.id
_0x5E42 = _0x6AD3.shiny == true
end
if _0xA038 and _0x8F11 and _0x8F11.session and _0x8F11.session.collection and _0x8F11.session.collection.get_unit_by_uuid then
local _0x19AB, _0x7737 = pcall(function()
return _0x8F11.session.collection:get_unit_by_uuid(_0xA038)
end)
if _0x19AB and type(_0x7737) ==string.char(116,97,98,108,101)then
_0x7A17 = _0x7A17 or _0x7737.unit_id or _0x7737.id
if _0x7737.shiny ~= nil then
_0x5E42 = _0x7737.shiny == true
end
end
end
if not _0x7A17 and _0xA038 and _0x8F11 and _0x8F11.get_equipped_unit_by_uuid then
local _0xEAB1, _0xB6D6 = pcall(_0x8F11.get_equipped_unit_by_uuid, _0xA038)
if _0xEAB1 and type(_0xB6D6) ==string.char(116,97,98,108,101)then
_0x7A17 = _0xB6D6.unit_id or _0xB6D6.id
if _0xB6D6.shiny ~= nil then
_0x5E42 = _0xB6D6.shiny == true
end
end
end
if not _0x7A17 and _0xA038 then
if _0x3FA0 and _0x3FA0[_0xA038] then
_0x7A17 = _0xA038
end
end
local _0x9DD9 = (_0x3FA0 and _0x7A17 and _0x3FA0[_0x7A17]) or nil
if not _0x9DD9 and _0x7A17 and _0x3FA0 then
local _0xBB91 = tostring(_0x7A17):match(string.char(94,40,91,94,58,93,43,41))
if _0xBB91 and _0x3FA0[_0xBB91] then
_0x9DD9 = _0x3FA0[_0xBB91]
end
end
local _0xB37A = (_0x9DD9 and _0x9DD9.name) or _0x7A17 or _0xA038 orstring.char(85,110,105,116)local _0x4E91 = _0xF46D(_0x9DD9, _0x7A17, _0xB37A)
local _0x0245 =string.char(43,49,32).. tostring(_0xB37A)
if _0x5E42 then
_0x0245 = _0x0245 ..string.char(32,40,83,104,105,110,121,41)end
_0x3C44(_0x0245 ..string.char(32,91,85,110,105,116,93), _0x4E91)
end
local _0x8D67 = function(tbl)
if type(tbl) ~=string.char(116,97,98,108,101)then return end
for _0x31C9, itemObj in pairs(tbl) do
if type(itemObj) ==string.char(110,117,109,98,101,114)and type(_0x31C9) ==string.char(115,116,114,105,110,103)then
_0xEBAD(_0x31C9, itemObj, nil, nil)
elseif type(itemObj) ==string.char(115,116,114,105,110,103)then
_0xEBAD(itemObj, 1, nil, nil)
elseif type(itemObj) ==string.char(116,97,98,108,101)then
local _0xA1C3 = itemObj.item_id or itemObj._item_id or itemObj.id or itemObj.name
local _0x2FFD = itemObj.amount or itemObj.count or 1
local _0x9B03 = itemObj.tier or itemObj.item_tier
_0xEBAD(_0xA1C3, _0x2FFD, _0x9B03, itemObj)
end
end
end
if _0xB2DF and type(_0xB2DF) ==string.char(116,97,98,108,101)then
if _0xB2DF.xp_reward and tonumber(_0xB2DF.xp_reward) and tonumber(_0xB2DF.xp_reward) > 0 then
_0x3C44(string.char(43).. _0x8404(_0xB2DF.xp_reward) ..string.char(32,88,80))
end
if _0xB2DF.resource_reward and type(_0xB2DF.resource_reward) ==string.char(116,97,98,108,101)then
for rName, rAmt in pairs(_0xB2DF.resource_reward) do
local _0x5BDF = tonumber(rAmt) or 0
if _0x5BDF > 0 then
_0x3C44(string.char(43).. _0x8404(_0x5BDF) ..string.char(32).. _0x745E(rName))
end
end
end
if _0xB2DF.gem_reward and tonumber(_0xB2DF.gem_reward) and tonumber(_0xB2DF.gem_reward) > 0 then
_0x3C44(string.char(43).. _0x8404(_0xB2DF.gem_reward) ..string.char(32,71,101,109,115))
end
if _0xB2DF.gold_reward and tonumber(_0xB2DF.gold_reward) and tonumber(_0xB2DF.gold_reward) > 0 then
_0x3C44(string.char(43).. _0x8404(_0xB2DF.gold_reward) ..string.char(32,71,111,108,100))
end
if _0xB2DF.trophy_reward and tonumber(_0xB2DF.trophy_reward) and tonumber(_0xB2DF.trophy_reward) > 0 then
_0x3C44(string.char(43).. _0x8404(_0xB2DF.trophy_reward) ..string.char(32,84,114,111,112,104,105,101,115))
end
if _0xB2DF.first_completion_gems and tonumber(_0xB2DF.first_completion_gems) and tonumber(_0xB2DF.first_completion_gems) > 0 then
_0x3C44(string.char(43).. _0x8404(_0xB2DF.first_completion_gems) ..string.char(32,71,101,109,115,32,40,70,105,114,115,116,32,67,108,101,97,114,41))
end
if _0xB2DF.first_completion_trophies and tonumber(_0xB2DF.first_completion_trophies) and tonumber(_0xB2DF.first_completion_trophies) > 0 then
_0x3C44(string.char(43).. _0x8404(_0xB2DF.first_completion_trophies) ..string.char(32,84,114,111,112,104,105,101,115,32,40,70,105,114,115,116,32,67,108,101,97,114,41))
end
_0x8D67(_0xB2DF.new_items)
if type(_0xB2DF.new_units) ==string.char(116,97,98,108,101)then
for _0x620A, _0x6AD3 in pairs(_0xB2DF.new_units) do
_0xFC5B(_0x6AD3)
end
end
end
_0x8D67(_0x31CF.LastDroppedItems)
if type(_0x31CF.LastDroppedUnits) ==string.char(116,97,98,108,101)then
for _0x620A, _0x6AD3 in pairs(_0x31CF.LastDroppedUnits) do
_0xFC5B(_0x6AD3)
end
end
if _0x31CF.MatchSessionDrops then
if _0x31CF.MatchSessionDrops.hasSecret then
_0x91F8 = true
end
_0x8D67(_0x31CF.MatchSessionDrops.items)
if type(_0x31CF.MatchSessionDrops.normalItems) ==string.char(116,97,98,108,101)then
for _0xA1C3, _0x5BDF in pairs(_0x31CF.MatchSessionDrops.normalItems) do
_0xEBAD(_0xA1C3, _0x5BDF, nil, nil)
end
end
if type(_0x31CF.MatchSessionDrops.units) ==string.char(116,97,98,108,101)then
for _0x620A, _0x6AD3 in ipairs(_0x31CF.MatchSessionDrops.units) do
_0xFC5B(_0x6AD3)
end
end
if type(_0x31CF.MatchSessionDrops.dropMessages) ==string.char(116,97,98,108,101)then
for _0x620A, dm in ipairs(_0x31CF.MatchSessionDrops.dropMessages) do
if dm.resource then
_0x3C44(string.char(43).. _0x8404(dm.amount or 1) ..string.char(32).. _0x745E(dm.resource))
elseif dm.itemId then
if _0xDA80 and _0xDA80[dm.itemId] then
_0xEBAD(dm.itemId, dm.amount or 1, nil, nil)
elseif dm.extra and dm.extra.resource then
_0x3C44(string.char(43).. _0x8404(dm.amount or 1) ..string.char(32).. _0x745E(dm.extra.resource))
elseif dm.extra and dm.extra.override_name_text then
_0x3C44(string.char(43).. tostring(dm.amount or 1) ..string.char(32).. tostring(dm.extra.override_name_text), tostring(dm.extra.override_name_text):lower():find(string.char(115,101,99,114,101,116)) ~= nil)
end
elseif dm.extra and dm.extra.text then
local _0x18F0 = tostring(dm.extra.text)
_0x3C44(_0x18F0, _0x18F0:lower():find(string.char(115,101,99,114,101,116)) ~= nil)
end
end
end
end
local _0xF42E = _0xD5C8.PlayerGui:FindFirstChild(string.char(82,101,115,117,108,116,115,85,73))
if _0xF42E then
local _0xE3F4 = _0xF42E:FindFirstChild(string.char(76,101,118,101,108,82,101,119,97,114,100,115), true)
local _0x7880 = _0xE3F4 and _0xE3F4:FindFirstChild(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101), true)
if _0x7880 then
for _0x620A, _0x7490 in ipairs(_0x7880:GetChildren()) do
if _0x7490:IsA(string.char(71,117,105,79,98,106,101,99,116)) and _0x7490.Visible then
local _0x54B7 = _0x7490.Name
local _0x916C = _0x7490:FindFirstChild(string.char(65,109,111,117,110,116), true)
local _0xF665 = _0x916C and _0x916C.Text
if _0xF665 and #_0xF665 > 0 and _0xF665 ~=string.char(57,57,57,57)and _0xF665 ~=string.char(43,57,57,57,57)and _0xF665 ~=string.char(43,57,57,57,57,32,88,80)then
if _0x54B7 ==string.char(71,111,108,100,82,101,119,97,114,100)then
_0x3C44(_0xF665 ..string.char(32,71,111,108,100))
elseif _0x54B7 ==string.char(71,101,109,82,101,119,97,114,100)then
_0x3C44(_0xF665 ..string.char(32,71,101,109,115))
elseif _0x54B7 ==string.char(88,80,82,101,119,97,114,100)then
_0x3C44(_0xF665 .. (_0xF665:find(string.char(88,80)) and""orstring.char(32,88,80)))
elseif _0x54B7 ==string.char(84,114,111,112,104,121,82,101,119,97,114,100)then
_0x3C44(_0xF665 ..string.char(32,84,114,111,112,104,105,101,115))
elseif _0x54B7 ==string.char(82,101,115,111,117,114,99,101,82,101,119,97,114,100)and not (_0xB2DF and _0xB2DF.resource_reward and next(_0xB2DF.resource_reward) ~= nil) then
_0x3C44(_0xF665 ..string.char(32,69,118,101,110,116,32,67,117,114,114,101,110,99,121))
elseif _0x54B7 ~=string.char(85,73,76,105,115,116,76,97,121,111,117,116)and _0x54B7 ~=string.char(67,111,110,102,105,103,117,114,97,116,105,111,110)and _0x54B7 ~=string.char(82,101,115,111,117,114,99,101,82,101,119,97,114,100)then
local _0x4919 = _0x54B7:gsub(string.char(40,91,97,45,122,93,41,40,91,65,45,90,93,41),string.char(37,49,32,37,50)):gsub(string.char(95),string.char(32))
_0x3C44(_0xF665 ..string.char(32).. _0x4919)
end
end
end
end
end
for _0x620A, desc in ipairs(_0xF42E:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) and desc.Visible and desc.Text and #desc.Text > 0 then
local _0x7AAC = desc.Text:lower()
if _0x7AAC:find(string.char(115,101,99,114,101,116)) and desc.Text ~=string.char(57,57,57,57)then
_0x91F8 = true
end
end
end
end
return _0xA230, _0x91F8
end
local _0xAE62 = function(_0xB417, _0x3F52, eqFallback)
local _0xCF95 = _0xB417 and _0xB417.Name or (_0x3F52 and _0x3F52:FindFirstChild(string.char(110,97,109,101)) and _0x3F52.name.Value) or (eqFallback and eqFallback.unitId) or""local _0x3175 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(117,117,105,100)) and _0x3F52.uuid.Value) or (eqFallback and eqFallback.uuid)
local _0xE7BD = (_0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and _0x3F52.id.Value) or (eqFallback and eqFallback.unitId)
local _0x9FDE = (_0xE7BD or _0xCF95):match(string.char(94,40,91,94,58,93,43,41)) or (_0xE7BD or _0xCF95)
local _0xB7F9 = (_0xE7BD or _0xCF95):match(string.char(58,40,46,43,41,36))
if not _0xB7F9 and _0xB417 and _0xB417.Name and _0xB417.Name:find(string.char(58)) then
_0xB7F9 = _0xB417.Name:match(string.char(58,40,46,43,41,36))
end
if not _0xB7F9 and eqFallback and eqFallback.unitId and eqFallback.unitId:find(string.char(58)) then
_0xB7F9 = eqFallback.unitId:match(string.char(58,40,46,43,41,36))
end
local _0x8B04 = nil
local _0x0C23 = nil
local _0x1263 = _0x0A68()
if _0x3175 then
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x8F48.uuid == _0x3175 then
_0x8B04 = _0x8F48.name
break
end
end
end
if not _0x8B04 and _0x9FDE then
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x8F48.unitId and (_0x8F48.unitId == _0x9FDE or _0x8F48.unitId:match(string.char(94,40,91,94,58,93,43,41)) == _0x9FDE) then
_0x8B04 = _0x8F48.name
break
end
end
end
if not _0x8B04 and _0x3175 then
local _0xBE1D = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x9C2D = _0xBE1D and _0xBE1D:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
if _0x9C2D then
for i = 1, 6 do
local _0x241D = _0x9C2D:FindFirstChild(tostring(i), true)
if _0x241D and _0x241D:GetAttribute(string.char(95,101,113,117,105,112,112,101,100,95,102,114,97,109,101,95,117,110,105,116,95,117,117,105,100)) == _0x3175 then
local _0x65B2 = _0x241D:FindFirstChild(string.char(110,97,109,101), true)
if _0x65B2 and _0x65B2.Text and #_0x65B2.Text > 0 then
_0x8B04 = _0x65B2.Text
break
end
end
end
end
end
local _0x3FA0 = _0xCAF5()
if not _0x8B04 and _0x3FA0 then
if _0xE7BD and _0x3FA0[_0xE7BD] and _0x3FA0[_0xE7BD].name then
_0x8B04 = _0x3FA0[_0xE7BD].name
elseif _0x9FDE and _0x3FA0[_0x9FDE] and _0x3FA0[_0x9FDE].name then
_0x8B04 = _0x3FA0[_0x9FDE].name
else
local _0x1998 = _0x9FDE:gsub(string.char(95,115,117,109,109,101,114,46,42,36),""):gsub(string.char(95,104,97,108,108,111,119,101,101,110,46,42,36),""):gsub(string.char(95,99,104,114,105,115,116,109,97,115,46,42,36),""):gsub(string.char(95,119,105,110,116,101,114,46,42,36),""):gsub(string.char(95,115,107,105,110,46,42,36),""):gsub(string.char(95,115,104,105,110,121,46,42,36),""):gsub(string.char(95,101,118,111,108,118,101,100,46,42,36),"")
if _0x3FA0[_0x1998] and _0x3FA0[_0x1998].name then
_0x8B04 = _0x3FA0[_0x1998].name
end
end
end
if not _0x8B04 and eqFallback and eqFallback.name then
_0x8B04 = eqFallback.name
end
local _0xE7C0 = _0x67F5()
if _0xE7C0 and _0x3175 then
local _0x026E, _0x9DD9 = pcall(function()
return _0xE7C0.get_equipped_unit_by_uuid(_0x3175)
end)
if _0x026E and _0x9DD9 and _0x9DD9.traits and #_0x9DD9.traits > 0 then
local _0x7AAC = _0x9DD9.traits[1]
local _0x09A5 = type(_0x7AAC) ==string.char(116,97,98,108,101)and (_0x7AAC.trait or _0x7AAC.name) or tostring(_0x7AAC)
if _0x09A5 and #_0x09A5 > 0 and _0x09A5:lower() ~=string.char(110,111,110,101)then
_0x0C23 = _0x09A5:sub(1,1):upper() .. _0x09A5:sub(2):lower()
end
end
end
if not _0x0C23 and _0xB7F9 and #_0xB7F9 > 0 then
_0x0C23 = _0xB7F9:sub(1,1):upper() .. _0xB7F9:sub(2):lower()
end
if not _0x8B04 or _0x8B04 ==""or _0x8B04:find(string.char(94,83,108,111,116,32)) then
local _0xBB91 = _0x9FDE:gsub(string.char(95),string.char(32))
_0x8B04 = _0xBB91:gsub(string.char(40,37,97,41,40,91,37,119,95,39,93,42,41), function(first, rest)
return first:upper() .. rest:lower()
end)
end
if _0x0C23 and #_0x0C23 > 0 and not _0x8B04:find(string.char(37,40).. _0x0C23 ..string.char(37,41)) then
return _0x8B04 ..string.char(32,40).. _0x0C23 ..string.char(41)end
return _0x8B04
end
getUnitsMatchSummary = function()
local _0xC72C = {}
local _0xE46A = _0xE016()
for _0x620A, _0xB417 in ipairs(_0xE46A) do
local _0x3F52 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
local _0xB37A = _0xAE62(_0xB417, _0x3F52, nil)
local _0xE727 = (_0x3F52 and _0x3F52:FindFirstChild(string.char(107,105,108,108,115)) and _0x3F52.kills.Value)
or (_0x3F52 and _0x3F52:FindFirstChild(string.char(107,105,108,108,95,99,111,117,110,116)) and _0x3F52.kill_count.Value)
or (_0x3F52 and _0x3F52:FindFirstChild(string.char(116,111,116,97,108,95,107,105,108,108,115)) and _0x3F52.total_kills.Value)
or 0
local _0xA774 = _0x3F52 and _0x3F52:FindFirstChild(string.char(117,112,103,114,97,100,101)) and _0x3F52.upgrade.Value or 0
local _0xA895 = _0x3F52 and _0x3F52:FindFirstChild(string.char(109,97,120,95,117,112,103,114,97,100,101)) and _0x3F52.max_upgrade.Value or 0
if not _0xC72C[_0xB37A] then
_0xC72C[_0xB37A] = { _0x8FA6 = 0, _0xE727 = 0, _0xA774 = _0xA774, _0xA895 = _0xA895 }
end
_0xC72C[_0xB37A].count = _0xC72C[_0xB37A].count + 1
_0xC72C[_0xB37A].kills = _0xC72C[_0xB37A].kills + _0xE727
_0xC72C[_0xB37A].curUpg = math.max(_0xC72C[_0xB37A].curUpg, _0xA774)
_0xC72C[_0xB37A].maxUpg = math.max(_0xC72C[_0xB37A].maxUpg, _0xA895)
end
local _0x673C = {}
for _0x0B53, _0xC76F in pairs(_0xC72C) do
table.insert(_0x673C, string.format(string.char(91,32,37,100,32,93,32,37,115,32,61,32,37,115,32,226,154,148,239,184,143,32,45,32,91,85,112,103,32,37,100,47,37,100,93), _0xC76F.count, _0x0B53, _0x8404(_0xC76F.kills), _0xC76F.curUpg, _0xC76F.maxUpg))
end
if #_0x673C == 0 then
local _0x1263 = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x1263) do
local _0xF7B8 = _0xAE62(nil, nil, _0x8F48)
table.insert(_0x673C, string.format(string.char(91,32,37,100,32,93,32,37,115,32,61,32,48,32,226,154,148,239,184,143,32,45,32,91,85,112,103,32,48,47,37,100,93), _0x8F48.cur or 0, _0xF7B8, _0x8F48.max or 0))
end
end
if #_0x673C == 0 then
returnstring.char(78,111,110,101)end
return table.concat(_0x673C,string.char(10))
end
local _0x90A6 = function(isTest)
local _0xD65D = _0x6BCA.WebhookUrl
if not _0xD65D or #_0xD65D < 10 then
if isTest and _0xF396 and _0xF396.notifications then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,87,101,98,104,111,111,107),
_0xCC16 =string.char(80,108,101,97,115,101,32,101,110,116,101,114,32,97,32,118,97,108,105,100,32,87,101,98,104,111,111,107,32,85,82,76,33)})
end
return
end
local _0x238C = request or http_request or (syn and syn.request) or (http and http.request)
if not _0x238C then return end
local _0xF42E = _0xD5C8.PlayerGui:FindFirstChild(string.char(82,101,115,117,108,116,115,85,73))
local _0x4BD3 = nil
pcall(function()
_0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
end)
local _0x1FCA = _0x4BD3 and _0x4BD3.load_client_service and _0x4BD3.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
local _0xDE7D = _0x31CF.LastMatchSettings or (_0x1FCA and _0x1FCA.results_ui and _0x1FCA.results_ui.settings)
local _0x38A8 = false
if isTest then
_0x38A8 = true
else
local _0xA220 = false
local _0xBB4F = falselocal _0xB2DF = _0xDE7D
if _0xB2DF and type(_0xB2DF) ==string.char(116,97,98,108,101)then
if _0xB2DF.win == false or _0xB2DF.won == false or _0xB2DF.victory == false or _0xB2DF.defeat == true or _0xB2DF.failed == true then
_0xBB4F = true
elseif _0xB2DF.win == true or _0xB2DF.won == true or _0xB2DF.victory == true or _0xB2DF.success == true then
_0xA220 = true
end
endif _0xF42E and _0xF42E.Enabled then
local _0x6D46 = _0xF42E:FindFirstChild(string.char(72,111,108,100,101,114))
local _0x83DA = _0x6D46 and _0x6D46:FindFirstChild(string.char(84,105,116,108,101))
if _0x83DA and _0x83DA:IsA(string.char(84,101,120,116,76,97,98,101,108)) and _0x83DA.Text and #_0x83DA.Text > 0 then
local _0x7AAC = _0x83DA.Text:upper()
if _0x7AAC:find(string.char(68,69,70,69,65,84)) or _0x7AAC:find(string.char(71,65,77,69,32,79,86,69,82)) or _0x7AAC:find(string.char(70,65,73,76,69,68)) or _0x7AAC:find(string.char(76,79,83,84)) then
_0xBB4F = true
_0xA220 = false
elseif _0x7AAC:find(string.char(86,73,67,84,79,82,89)) or _0x7AAC:find(string.char(83,84,65,71,69,32,67,76,69,65,82)) or _0x7AAC:find(string.char(67,79,77,80,76,69,84,69)) or _0x7AAC:find(string.char(67,76,69,65,82,69,68)) then
_0xA220 = true
end
endif not _0xBB4F and not _0xA220 then
for _0x620A, desc in ipairs(_0xF42E:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) and desc.Visible and desc.Text and #desc.Text > 0 then
local _0x18F0 = desc.Text:upper()
if _0x18F0 ==string.char(68,69,70,69,65,84)or _0x18F0:find(string.char(71,65,77,69,32,79,86,69,82)) or _0x18F0:find(string.char(68,69,70,69,65,84,69,68)) or _0x18F0 ==string.char(70,65,73,76,69,68)then
_0xBB4F = true
break
elseif _0x18F0 ==string.char(86,73,67,84,79,82,89)or _0x18F0:find(string.char(83,84,65,71,69,32,67,76,69,65,82)) or _0x18F0:find(string.char(76,69,86,69,76,32,67,79,77,80,76,69,84,69)) then
_0xA220 = true
end
end
end
end
end
if _0xBB4F then
_0x38A8 = false
elseif _0xA220 then
_0x38A8 = true
else
_0x38A8 = false
end
end
local _0xFC27 = _0x38A8 and 3066993 or 15158332
local _0xBD30 = _0x38A8 andstring.char(240,159,143,134,32,86,105,99,116,111,114,121)orstring.char(240,159,146,128,32,68,101,102,101,97,116)local _0xCF8A, _0x177F, _0x63A7, _0xF509, _0x0BB3, _0x615D = 0, 0, 0, 0, 0, 0
local _0x9893 = _0xD5C8:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x7424 = _0x4BD3 and _0x4BD3.load_client_service and _0x4BD3.load_client_service(nil,string.char(73,116,101,109,73,110,118,101,110,116,111,114,121,83,101,114,118,105,99,101,67,108,105,101,110,116))
local _0x840D = _0x7424 and _0x7424.session and _0x7424.session.profile_data
_0x63A7 = (_0x9893 and _0x9893:FindFirstChild(string.char(103,101,109,95,97,109,111,117,110,116)) and _0x9893.gem_amount.Value)
or (_0x840D and _0x840D.gem_amount)
or (_0x9893 and _0x9893:FindFirstChild(string.char(103,101,109)) and _0x9893.gem.Value)
or (_0x9893 and _0x9893:FindFirstChild(string.char(103,101,109,115)) and _0x9893.gems.Value)
or 0
_0xF509 = (_0x9893 and _0x9893:FindFirstChild(string.char(103,111,108,100,95,97,109,111,117,110,116)) and _0x9893.gold_amount.Value)
or (_0x840D and _0x840D.gold_amount)
or (_0x9893 and _0x9893:FindFirstChild(string.char(103,111,108,100)) and _0x9893.gold.Value)
or 0
_0x0BB3 = (_0x9893 and _0x9893:FindFirstChild(string.char(95,114,101,115,111,117,114,99,101,83,117,109,109,101,114,80,101,97,114,108,115)) and _0x9893._resourceSummerPearls.Value)
or (_0x840D and _0x840D.resources and (_0x840D.resources.SummerPearls or _0x840D.resources.summer_pearls))
or (_0x9893 and _0x9893:FindFirstChild(string.char(115,117,109,109,101,114,95,112,101,97,114,108,115)) and _0x9893.summer_pearls.Value)
or 0
_0x615D = (_0x840D and _0x840D.trait_reroll_tokens)
or (_0x9893 and _0x9893:FindFirstChild(string.char(114,101,114,111,108,108,95,116,111,107,101,110,115)) and _0x9893.reroll_tokens.Value)
or 0
_0x177F = (_0x9893 and _0x9893:FindFirstChild(string.char(112,108,97,121,101,114,95,120,112)) and _0x9893.player_xp.Value)
or (_0x840D and _0x840D.player_xp)
or (_0x9893 and _0x9893:FindFirstChild(string.char(120,112)) and _0x9893.xp.Value)
or (_0x9893 and _0x9893:FindFirstChild(string.char(69,120,112)) and _0x9893.Exp.Value)
or 0
local _0xBE1D = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0xAEF2 = _0xBE1D and _0xBE1D:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
and _0xBE1D.spawn_units:FindFirstChild(string.char(76,105,118,101,115))
and _0xBE1D.spawn_units.Lives:FindFirstChild(string.char(77,97,105,110))
and _0xBE1D.spawn_units.Lives.Main:FindFirstChild(string.char(68,101,115,99))
and _0xBE1D.spawn_units.Lives.Main.Desc:FindFirstChild(string.char(76,101,118,101,108))
if _0xAEF2 and _0xAEF2.Text then
_0xCF8A = tonumber(_0xAEF2.Text:match(string.char(76,101,118,101,108,37,115,42,40,37,100,43,41))) or _0xCF8A
end
if _0xCF8A == 0 and _0xBE1D and _0xBE1D:FindFirstChild(string.char(80,97,114,116,121,85,73)) then
for _0x620A, desc in ipairs(_0xBE1D.PartyUI:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) and desc.Name ==string.char(76,101,118,101,108)and tonumber(desc.Text) then
_0xCF8A = tonumber(desc.Text)
break
end
end
end
if _0xCF8A == 0 and _0x9893 and _0x9893:FindFirstChild(string.char(76,101,118,101,108)) then
_0xCF8A = _0x9893.Level.Value
end
if _0xCF8A == 0 and _0x4BD3 and _0x4BD3.load_core_service then
pcall(function()
local _0xE29F = _0x4BD3.load_core_service(nil,string.char(76,101,118,101,108,83,101,114,118,105,99,101,67,111,114,101))
if _0xE29F and _0xE29F.calculate_level and _0x177F > 0 then
_0xCF8A = _0xE29F.calculate_level(nil, _0x177F) or _0xCF8A
end
end)
end
if _0xCF8A == 0 then
_0xCF8A = 378
end
local _0x2C95 = (type(_0xDE7D) ==string.char(116,97,98,108,101)and type(_0xDE7D.stats) ==string.char(116,97,98,108,101)) and _0xDE7D.stats or nil
local _0x2DAE = _0x2C95 and tonumber(_0x2C95.time_taken)
local _0xEBE2 = _0x2DAE
and math.max(0, math.ceil(_0x2DAE))
or math.max(0, math.floor(_0x95D5() - (_0x31CF.MatchStartTime or _0x95D5())))
local _0x311D = string.format(string.char(37,48,50,100,58,37,48,50,100,58,37,48,50,100), math.floor(_0xEBE2 / 3600), math.floor((_0xEBE2 % 3600) / 60), _0xEBE2 % 60)
local _0xFD11 = _0x58D4()
if (not _0xFD11 or _0xFD11 == 0) and _0x2C95 and tonumber(_0x2C95.waves_completed) then
_0xFD11 = tonumber(_0x2C95.waves_completed)
end
local _0xD669 =string.char(79,116,104,101,114,119,111,114,108,100,121,32,80,108,97,110,101,32,83,117,109,109,101,114,32,72,117,110,116,32,45,32,72,97,114,100)local _0x76DC = _0x9DDA:FindFirstChild(string.char(95,77,65,80,95,67,79,78,70,73,71))
if _0x76DC and _0x76DC:FindFirstChild(string.char(77,97,112,78,97,109,101)) then
local _0x2D08 = _0x76DC:FindFirstChild(string.char(68,105,102,102,105,99,117,108,116,121)) and (string.char(32,45,32).. _0x76DC.Difficulty.Value) or""_0xD669 = _0x76DC.MapName.Value .. _0x2D08
elseif type(_0xDE7D) ==string.char(116,97,98,108,101)and type(_0xDE7D.title) ==string.char(115,116,114,105,110,103)and #_0xDE7D.title > 0 then
_0xD669 = _0xDE7D.title
elseif _0x31CF.CurrentMatchLevel then
_0xD669 = tostring(_0x31CF.CurrentMatchLevel)
end
local _0xAAB1 =""pcall(function()
local _0x1E52 = 0
local _0xA15D = 500
local _0x5B2B = _0x4BD3 and _0x4BD3.load_client_service and _0x4BD3.load_client_service(nil,string.char(85,110,105,116,73,110,118,101,110,116,111,114,121,83,101,114,118,105,99,101,67,108,105,101,110,116))
local _0xB2DF = _0x5B2B and _0x5B2B.session
if _0xB2DF and _0xB2DF.collection then
for _0x620A in pairs(_0xB2DF.collection) do _0x1E52 = _0x1E52 + 1 end
end
if _0xB2DF and _0xB2DF.collection_profile_data and _0xB2DF.collection_profile_data.capacity then
_0xA15D = _0xB2DF.collection_profile_data.capacity
end
if _0x1E52 > 0 then
_0xAAB1 = string.format(string.char(32,91,37,100,47,37,100,93), _0x1E52, _0xA15D)
end
end)
local _0xDDDA, _0x91F8 = _0x4F95()
if isTest then
_0x63A7 = 1395
_0xF509 = 68009
_0x615D = 31
_0x0BB3 = 170525
_0xCF8A = 106
_0xAAB1 =string.char(32,91,52,55,56,47,53,48,48,93)_0xDDDA = {string.char(43,49,32,69,120,112,108,111,115,105,111,110,32,77,97,103,101,39,115,32,80,111,114,116,97,108,10,40,84,105,101,114,32,48,41,32,91,32,84,111,116,97,108,58,32,49,32,93),string.char(43,49,51,55,48,56,32,83,117,109,109,101,114,32,80,101,97,114,108,115)}
_0x91F8 = true
_0xD669 =string.char(78,97,118,121,32,66,97,121,32,45,32,83,117,109,109,101,114,32,91,72,97,114,100,93)_0xFD11 = 50
_0x311D =string.char(48,48,58,50,49,58,50,57)_0x38A8 = true
end
local _0xA25E = #_0xDDDA > 0 and table.concat(_0xDDDA,string.char(10)) orstring.char(78,111,110,101)if #_0xA25E > 1000 then
_0xA25E = _0xA25E:sub(1, 990) ..string.char(10,46,46,46)end
if not _0x91F8 and _0xA25E:lower():find(string.char(115,101,99,114,101,116)) then
_0x91F8 = true
end
local _0x4EA1 = _0x38A8 and 5763719 or 15548997
local _0x50B2 = (_0x91F8 == true and _0x6BCA.WebhookPingSecret ~= false)
local _0x6C66 = {
_0x379E = _0x50B2 andstring.char(64,101,118,101,114,121,111,110,101)or nil,
allowed_mentions = _0x50B2 and {
parse = {string.char(101,118,101,114,121,111,110,101)}
} or nil,
embeds = {
{
_0x3E7E =string.char(65,110,105,109,101,32,65,100,118,101,110,116,117,114,101,115),
_0xFC27 = _0x4EA1,
_0xC314 = string.format(string.char(85,115,101,114,32,58,32,124,124,37,115,124,124,10,76,101,118,101,108,32,58,32,37,115), _0xD5C8.Name, tostring(_0xCF8A)),
thumbnail = {
_0xD65D =string.char(104,116,116,112,115,58,47,47,99,100,110,46,100,105,115,99,111,114,100,97,112,112,46,99,111,109,47,97,116,116,97,99,104,109,101,110,116,115,47,49,53,48,57,57,51,52,52,56,53,50,56,56,57,49,49,48,49,49,47,49,53,54,56,51,48,54,50,51,48,54,52,55,48,54,54,54,51,52,47,105,109,97,103,101,46,112,110,103,63,101,120,61,54,97,102,51,52,97,102,102,38,105,115,61,54,97,102,49,102,57,55,102,38,104,109,61,57,54,49,48,55,100,98,100,48,99,51,48,102,52,101,53,55,102,52,51,56,50,98,100,100,98,50,54,48,55,49,48,52,50,48,50,57,97,56,54,97,54,98,57,57,52,51,97,51,101,52,51,100,53,54,97,53,99,49,49,55,53,101,52,38)},
fields = {
{
_0x0B53 =string.char(80,108,97,121,101,114,32,83,116,97,116,115),
_0xA714 = string.format(string.char(240,159,146,142,32,37,115,10,240,159,170,153,32,37,115,10,240,159,140,184,32,37,115), _0x8404(_0x63A7), _0x8404(_0xF509), _0x8404(_0x0BB3)),
inline = false
},
{
_0x0B53 =string.char(82,101,119,97,114,100,115),
_0xA714 = _0xA25E,
inline = false
},
{
_0x0B53 =string.char(77,97,116,99,104,32,82,101,115,117,108,116),
_0xA714 = string.format(string.char(37,115,32,45,32,87,97,118,101,32,37,100,10,37,115), _0x311D, _0xFD11, _0xD669),
inline = false
},
{
_0x0B53 = _0x38A8 andstring.char(226,128,162,32,86,73,67,84,79,82,89)orstring.char(226,128,162,32,68,69,70,69,65,84),
_0xA714 =string.char(226,128,139),
inline = false
}
},
footer = {
text =string.char(104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,103,103,47,106,116,114,52,89,65,121,52,71,57,32,40).. os.date(string.char(37,72,58,37,77,58,37,83)) ..string.char(41)}
}
}
}
local _0xC751 = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101)):JSONEncode(_0x6C66)
local _0x013D, _0xAEEC = pcall(function()
return _0x238C({
Url = _0xD65D,
Method =string.char(80,79,83,84),
Headers = {
[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110)},
Body = _0xC751
})
end)
if _0x013D and type(_0xAEEC) ==string.char(116,97,98,108,101)and tonumber(_0xAEEC.StatusCode) == 429 then
local _0x6A8D = 1.5
pcall(function()
if type(_0xAEEC.Body) ==string.char(115,116,114,105,110,103)then
local _0xB4D8 = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101)):JSONDecode(_0xAEEC.Body)
local _0xD08F = type(_0xB4D8) ==string.char(116,97,98,108,101)and tonumber(_0xB4D8.retry_after) or nil
if _0xD08F then
_0x6A8D = math.clamp(_0xD08F + 0.15, 0.5, 4.0)
end
end
end)
task.wait(_0x6A8D)
pcall(function()
_0x238C({
Url = _0xD65D,
Method =string.char(80,79,83,84),
Headers = {
[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110)},
Body = _0xC751
})
end)
end
if isTest and _0xF396 and _0xF396.notifications then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,87,101,98,104,111,111,107),
_0xCC16 =string.char(84,101,115,116,32,119,101,98,104,111,111,107,32,115,101,110,116,32,115,117,99,99,101,115,115,102,117,108,108,121,33)})
end
end
getgenv().AJ_HUB_SEND_WEBHOOK = _0x90A6
local _0x97F8
local _0x6CD7
local _0x531F
local _0xBF1D
local _0x4304
local _0xFFCE
_0x97F8 = function(_0xA1C3)
if not _0xA1C3 or _0xA1C3 ==""then return end
if _0x31CF then
_0x31CF.LastLaunchedPortalItemId = _0xA1C3
end
if _0x6BCA then
_0x6BCA.LastPortalItemId = _0xA1C3
end
pcall(function()
local _0x4CF6 = _0x5E4D()
local _0x773E = _0x4CF6 and _0x4CF6.load_data and _0x4CF6.load_data(script,string.char(73,116,101,109,115))
if _0x773E and _0x773E[_0xA1C3] and _0x773E[_0xA1C3].name then
if _0x31CF then _0x31CF.LastLaunchedPortalName = _0x773E[_0xA1C3].name end
if _0x6BCA then _0x6BCA.LastPortalName = _0x773E[_0xA1C3].name end
end
end)
_0x40FA()
end
_0x6CD7 = function(_0x1392)
if not _0x1392 then return end
pcall(function()
local _0x4CF6 = _0x5E4D()
local _0xD1AC = _0x4CF6 and _0x4CF6.load_client_service and _0x4CF6.load_client_service(nil,string.char(73,116,101,109,73,110,118,101,110,116,111,114,121,83,101,114,118,105,99,101,67,108,105,101,110,116))
local _0x3FC5 = _0xD1AC and _0xD1AC.session and _0xD1AC.session.inventory
local _0x376C = _0x3FC5 and _0x3FC5.get_item_by_uuid and _0x3FC5:get_item_by_uuid(_0x1392)
if not _0x376C and _0x3FC5 and _0x3FC5.item_uuid_cache then
_0x376C = _0x3FC5.item_uuid_cache[_0x1392]
end
if not _0x376C and _0x3FC5 and _0x3FC5.inventory_profile_data and _0x3FC5.inventory_profile_data.unique_items then
for _0x620A, it in pairs(_0x3FC5.inventory_profile_data.unique_items) do
if type(it) ==string.char(116,97,98,108,101)and it.uuid == _0x1392 then
_0x376C = it
break
end
end
end
if _0x376C and (_0x376C.item_id or _0x376C._item_id) then
local _0xA1C3 = _0x376C.item_id or _0x376C._item_id
_0x97F8(_0xA1C3)
end
end)
end
_0x531F = function(_0xEC1C)
if not _0xEC1C then return nil end
local _0x4CF6 = _0x5E4D()
local _0x773E = nil
pcall(function()
_0x773E = _0x4CF6 and _0x4CF6.load_data and _0x4CF6.load_data(script,string.char(73,116,101,109,115))
end)
if not _0x773E then return nil end
local _0xE616 = nil
local _0xEC54 = 0
for _0xA1C3, _0x376C in pairs(_0x773E) do
if _0x376C.item_group ==string.char(80,111,114,116,97,108,115)or (_0x376C.usage and _0x376C.usage.type ==string.char(111,112,101,110,95,112,111,114,116,97,108)) or (_0xA1C3 and string.find(string.lower(tostring(_0xA1C3)),string.char(112,111,114,116,97,108))) then
local _0xE686 = 0
local _0xBCE7 = _0x376C._override_portal_model or (_0x376C.static_portal_copy_to_level_params and _0x376C.static_portal_copy_to_level_params.override_portal)
if _0xEC1C.override_portal and _0xBCE7 and _0xBCE7 == _0xEC1C.override_portal then
_0xE686 = _0xE686 + 20
end
if _0xEC1C.id and (_0x376C.usage and _0x376C.usage.level_id == _0xEC1C.id) then
_0xE686 = _0xE686 + 25
end
if _0xEC1C.id and (type(_0x376C._unique_portal_levels) ==string.char(116,97,98,108,101)and _0x376C._unique_portal_levels[_0xEC1C.id]) then
_0xE686 = _0xE686 + 25
end
local _0xA59B = (_0x376C.static_portal_copy_to_level_params and _0x376C.static_portal_copy_to_level_params.portal_group) or _0x376C.portal_group
if _0xEC1C.portal_group and _0xA59B and _0xA59B == _0xEC1C.portal_group then
_0xE686 = _0xE686 + 10
end
local _0x1794 = (_0x376C.static_portal_copy_to_level_params and _0x376C.static_portal_copy_to_level_params.name) or _0x376C.name
if _0xEC1C.name and _0x1794 and (_0xEC1C.name == _0x1794 or string.find(_0xEC1C.name, _0x1794, 1, true)) then
_0xE686 = _0xE686 + 15
end
if _0xE686 > _0xEC54 then
_0xEC54 = _0xE686
_0xE616 = _0xA1C3
end
end
end
if _0xEC54 >= 15 then
return _0xE616
end
return nil
end
_0xBF1D = function(_0x8EAB, _0x40B3)
local _0x4A56 = {}
pcall(function()
local _0x4CF6 = _0x5E4D()
local _0xD1AC = _0x4CF6 and _0x4CF6.load_client_service and _0x4CF6.load_client_service(nil,string.char(73,116,101,109,73,110,118,101,110,116,111,114,121,83,101,114,118,105,99,101,67,108,105,101,110,116))
local _0x3FC5 = _0xD1AC and _0xD1AC.session and _0xD1AC.session.inventory
if not _0x3FC5 then return end
local _0x773E = nil
pcall(function()
_0x773E = _0x4CF6.load_data(script,string.char(73,116,101,109,115))
end)
local _0xF7E2 = {}
local _0x8590 = {}
if _0x3FC5.inventory_profile_data and _0x3FC5.inventory_profile_data.unique_items then
for _0x620A, it in pairs(_0x3FC5.inventory_profile_data.unique_items) do
if type(it) ==string.char(116,97,98,108,101)and it.uuid then
table.insert(_0x8590, it)
_0xF7E2[it.uuid] = true
end
end
end
if _0x3FC5.item_uuid_cache then
for _0x1392, it in pairs(_0x3FC5.item_uuid_cache) do
if type(it) ==string.char(116,97,98,108,101)and _0x1392 and not _0xF7E2[_0x1392] then
it.uuid = it.uuid or _0x1392
table.insert(_0x8590, it)
_0xF7E2[_0x1392] = true
end
end
end
for _0x620A, _0x376C in ipairs(_0x8590) do
local _0xA1C3 = _0x376C.item_id or _0x376C._item_id
local _0x7392 = _0x773E and _0xA1C3 and _0x773E[_0xA1C3]
local _0xEF64 = false
if _0x7392 and (_0x7392.item_group ==string.char(80,111,114,116,97,108,115)or (_0x7392.usage and _0x7392.usage.type ==string.char(111,112,101,110,95,112,111,114,116,97,108))) then
_0xEF64 = true
elseif _0xA1C3 and string.find(string.lower(tostring(_0xA1C3)),string.char(112,111,114,116,97,108)) then
_0xEF64 = true
end
if _0xEF64 then
local _0x9DD9 = _0x376C._unique_item_data or {}
local _0x6955 = tonumber(_0x9DD9._portal_tries) or 0
local _0x07B4 = tonumber(_0x9DD9._portal_max_tries) or (_0x7392 and tonumber(_0x7392._portal_max_tries)) or 1
local _0xBC1C = (_0x9DD9._portal_infinite_lives == true) or (_0x7392 and _0x7392._portal_infinite_lives == true)
local _0xA7B5 = _0xBC1C or (_0x6955 < _0x07B4)
if _0xA7B5 then
local _0x0954 = _0x9DD9._unique_portal_data or {}
local _0x9B03 = tonumber(_0x0954.portal_depth) or tonumber(_0x9DD9.portal_depth) or (_0x7392 and tonumber(_0x7392.tier)) or 0
local _0x7AB5 = (_0x7392 and _0x7392.static_portal_copy_to_level_params and _0x7392.static_portal_copy_to_level_params.portal_group)
or (_0x7392 and _0x7392.portal_group)
local _0x4FBD = (_0x8EAB and _0x8EAB ~=""and (_0xA1C3 == _0x8EAB))
local _0xCC29 = (_0x40B3 and _0x40B3 ~=""and (_0x7AB5 == _0x40B3))
table.insert(_0x4A56, {
_0x1392 = _0x376C.uuid,
item_id = _0xA1C3,
_0x9B03 = _0x9B03,
_0x6955 = _0x6955,
_0x07B4 = _0x07B4,
_0x0B53 = (_0x7392 and _0x7392.name) or tostring(_0xA1C3),
_0x4FBD = _0x4FBD,
_0xCC29 = _0xCC29
})
end
end
end
end)
return _0x4A56
end
_0x4304 = function()
local _0x8EAB = (_0x31CF and _0x31CF.LastLaunchedPortalItemId) or (_0x6BCA and _0x6BCA.LastPortalItemId)
local _0x4CF6 = _0x5E4D()
local _0xEC1C = _0x4CF6 and _0x4CF6.LevelData
if (not _0x8EAB or _0x8EAB =="") and _0xEC1C then
_0x8EAB = _0x531F(_0xEC1C)
if _0x8EAB then
_0x97F8(_0x8EAB)
end
end
local _0x40B3 = _0xEC1C and _0xEC1C.portal_group
local _0x4A56 = _0xBF1D(_0x8EAB, _0x40B3)
if #_0x4A56 == 0 then
return nil
end
local _0x2625 = {}
if _0x8EAB and _0x8EAB ~=""then
for _0x620A, _0x4CAE in ipairs(_0x4A56) do
if _0x4CAE.matchesType then
table.insert(_0x2625, _0x4CAE)
end
end
end
local _0x5ACE = _0x2625
if #_0x5ACE == 0 and _0x40B3 then
local _0x2515 = {}
for _0x620A, _0x4CAE in ipairs(_0x4A56) do
if _0x4CAE.matchesGroup then
table.insert(_0x2515, _0x4CAE)
end
end
if #_0x2515 > 0 then
_0x5ACE = _0x2515
end
end
if #_0x5ACE == 0 then
return nil
end
table.sort(_0x5ACE, function(_0x3C0B, _0x37AA)
if _0x3C0B.tier ~= _0x37AA.tier then
return _0x3C0B.tier < _0x37AA.tier
end
return _0x3C0B.tries > _0x37AA.tries
end)
return _0x5ACE[1]
end
_0xFFCE = function()
pcall(function()
local _0x8BAA = _0xF5ED()
if _0x8BAA and _0x8BAA.invoke_server and not _0x8BAA._aj_portal_hooked then
_0x8BAA._aj_portal_hooked = true
local _0x9A3A = _0x8BAA.invoke_server
_0x8BAA.invoke_server = function(endpointName, ...)
local _0x1FCD = {...}
if endpointName ==string.char(117,115,101,95,112,111,114,116,97,108)then
local _0x1392 = _0x1FCD[1]
pcall(function()
_0x6CD7(_0x1392)
end)
elseif endpointName ==string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)and _0x1FCD[1] ==string.char(114,101,112,108,97,121)and type(_0x1FCD[2]) ==string.char(116,97,98,108,101)and _0x1FCD[2].item_uuid then
pcall(function()
_0x6CD7(_0x1FCD[2].item_uuid)
end)
end
return _0x9A3A(endpointName, ...)
end
end
end)
end
local _0xEE56 = function()
_0xFFCE()
if not _0xA9E0() then
pcall(function()
local _0x4CF6 = _0x5E4D()
local _0xEC1C = _0x4CF6 and _0x4CF6.LevelData
if _0xEC1C and (_0xEC1C._is_map_or_portal_level or _0xEC1C.portal_group or _0xEC1C._portal_depth or _0xEC1C.override_portal) then
if not (_0x31CF and _0x31CF.LastLaunchedPortalItemId) or _0x31CF.LastLaunchedPortalItemId ==""then
local _0x9B92 = _0x531F(_0xEC1C)
if _0x9B92 then
_0x97F8(_0x9B92)
end
end
end
end)
if _0x31CF._clearDropsOnNextMatch then
_0x31CF.LastMatchSettings = nil
_0x31CF.LastDroppedItems = nil
_0x31CF.LastDroppedUnits = nil
_0x31CF._clearDropsOnNextMatch = false
_0x4825()
end
_0x31CF.WebhookSentForCurrentMatch = false
_0x31CF.WebhookInProgress = false
return
end
local _0xF42E = _0xD5C8.PlayerGui:FindFirstChild(string.char(82,101,115,117,108,116,115,85,73))
if _0x6BCA.WebhookEnabled and _0x6BCA.WebhookUrl and #_0x6BCA.WebhookUrl > 10 and not _0x31CF.WebhookSentForCurrentMatch and not _0x31CF.WebhookInProgress then
_0x31CF.WebhookInProgress = true
task.spawn(function()
local _0x14BD = _0x95D5()
while _0x95D5() - _0x14BD < 8.0 do
_0xF42E = _0xD5C8.PlayerGui:FindFirstChild(string.char(82,101,115,117,108,116,115,85,73))
if _0xF42E and _0xF42E.Enabled then
break
end
task.wait(0.2)
end
local _0xB4D7 = _0x95D5()
while _0x95D5() - _0xB4D7 < 2.5 do
local _0x32EF = nil
pcall(function()
local _0x7946 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
_0x32EF = _0x7946 and _0x7946.load_client_service and _0x7946.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
end)
local _0x9BA4 = _0x31CF.LastMatchSettings ~= nil or (_0x32EF and _0x32EF.results_ui and _0x32EF.results_ui.settings ~= nil)
if _0x9BA4 then
break
end
task.wait(0.15)
end
task.wait(0.6)
_0x90A6(false)
_0x31CF.WebhookSentForCurrentMatch = true
_0x31CF._clearDropsOnNextMatch = true
task.wait(0.4)
if _0x6BCA.AutoDismissResults and _0xF42E and _0xF42E:FindFirstChild(string.char(72,111,108,100,101,114)) and _0xF42E.Holder.Visible then
local _0x255D = _0xF42E.Holder:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0xF42E.Holder.Buttons:FindFirstChild(string.char(78,101,120,116))
if _0x255D and firesignal then
firesignal(_0x255D.Activated)
end
end
_0x31CF.WebhookInProgress = false
end)
end
if _0x31CF.WebhookInProgress then return end
if _0x95D5() - (_0x31CF.LastMatchActionTime or 0) < 1.5 then return end
_0x31CF.LastMatchActionTime = _0x95D5()
pcall(function()
if _0x6BCA.AutoDismissResults and _0xF42E and _0xF42E:FindFirstChild(string.char(72,111,108,100,101,114)) and _0xF42E.Holder.Visible then
local _0x255D = _0xF42E.Holder:FindFirstChild(string.char(66,117,116,116,111,110,115)) and _0xF42E.Holder.Buttons:FindFirstChild(string.char(78,101,120,116))
if _0x255D and firesignal then
firesignal(_0x255D.Activated)
end
end
if _0x6BCA.AutoLeave then
if _0x35A6:FindFirstChild(string.char(116,101,108,101,112,111,114,116,95,98,97,99,107,95,116,111,95,108,111,98,98,121)) then
_0x35A6.teleport_back_to_lobby:InvokeServer()
end
return
end
if _0x6BCA.AutoNextStory then
if _0x35A6:FindFirstChild(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)) then
_0x35A6.set_game_finished_vote:InvokeServer(string.char(110,101,120,116,95,115,116,111,114,121))
end
return
end
if _0x6BCA.AutoNextRoom then
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,105,110,102,105,110,105,116,101,95,116,111,119,101,114,95,102,114,111,109,95,103,97,109,101)) then
_0x35A6.request_start_infinite_tower_from_game:InvokeServer()
end
if _0x35A6:FindFirstChild(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)) then
_0x35A6.set_game_finished_vote:InvokeServer(string.char(114,101,112,108,97,121))
end
return
end
if _0x6BCA.AutoNextPortal then
local _0xF905 = false
local _0x4CF6 = _0x5E4D()
local _0xEC1C = _0x4CF6 and _0x4CF6.LevelData
if _0xEC1C and (_0xEC1C._is_map_or_portal_level or _0xEC1C.portal_group or _0xEC1C._portal_depth or _0xEC1C.override_portal) then
_0xF905 = true
elseif _0xF42E and _0xF42E:FindFirstChild(string.char(70,105,110,105,115,104,101,100)) and _0xF42E.Finished:FindFirstChild(string.char(78,101,120,116,82,101,116,114,121)) then
local _0x65D7 = _0xF42E.Finished.NextRetry
local _0x0FC7 = _0x65D7:FindFirstChild(string.char(77,97,105,110)) and _0x65D7.Main:FindFirstChild(string.char(116,101,120,116)) and _0x65D7.Main.text.Text
if _0x0FC7 and string.find(_0x0FC7,string.char(80,111,114,116,97,108)) then
_0xF905 = true
end
end
if _0xF905 then
local _0x201B = true
if _0xEC1C and _0xEC1C._owner_player_userid then
_0x201B = (_0xEC1C._owner_player_userid == _0xD5C8.UserId)
end
local _0x9C5A = _0xF5ED()
if not _0x201B then
if _0x9C5A and _0x9C5A.invoke_server then
pcall(function() _0x9C5A.invoke_server(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101),string.char(114,101,112,108,97,121)) end)
elseif _0x35A6:FindFirstChild(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)) then
pcall(function() _0x35A6.set_game_finished_vote:InvokeServer(string.char(114,101,112,108,97,121)) end)
end
return
end
local _0x3CF0 = _0x4304()
if _0x3CF0 and _0x3CF0.uuid then
if _0x9C5A and _0x9C5A.invoke_server then
pcall(function()
_0x9C5A.invoke_server(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101),string.char(114,101,112,108,97,121), {item_uuid = _0x3CF0.uuid})
end)
elseif _0x35A6:FindFirstChild(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)) then
pcall(function()
_0x35A6.set_game_finished_vote:InvokeServer(string.char(114,101,112,108,97,121), {item_uuid = _0x3CF0.uuid})
end)
end
_0x97F8(_0x3CF0.item_id)
pcall(function()
local _0x8E74 = _0x33CE()
if _0x8E74 and _0x8E74.inventory_ui and _0x8E74.inventory_ui.IsOpen then
_0x8E74.inventory_ui:toggle()
end
end)
else
if _0x6BCA.AutoLeave then
if _0x35A6:FindFirstChild(string.char(116,101,108,101,112,111,114,116,95,98,97,99,107,95,116,111,95,108,111,98,98,121)) then
_0x35A6.teleport_back_to_lobby:InvokeServer()
end
end
end
return
else
if _0x35A6:FindFirstChild(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)) then
_0x35A6.set_game_finished_vote:InvokeServer(string.char(114,101,112,108,97,121))
end
return
end
end
if _0x6BCA.AutoReplay then
if _0x35A6:FindFirstChild(string.char(115,101,116,95,103,97,109,101,95,102,105,110,105,115,104,101,100,95,118,111,116,101)) then
_0x35A6.set_game_finished_vote:InvokeServer(string.char(114,101,112,108,97,121))
end
return
end
end)
end
local _0xA8D2 = {
[string.char(80,108,97,110,101,116,32,71,114,101,101,110,105,101)] =string.char(110,97,109,101,107),
[string.char(87,97,108,108,101,100,32,67,105,116,121)] =string.char(97,111,116),
[string.char(83,110,111,119,121,32,84,111,119,110)] =string.char(100,101,109,111,110,115,108,97,121,101,114),
[string.char(68,101,109,111,110,32,83,108,97,121,101,114)] =string.char(100,101,109,111,110,115,108,97,121,101,114),
[string.char(83,97,110,100,32,86,105,108,108,97,103,101)] =string.char(110,97,114,117,116,111),
[string.char(72,105,100,100,101,110,32,83,97,110,100,32,86,105,108,108,97,103,101)] =string.char(110,97,114,117,116,111),
[string.char(78,97,118,121,32,66,97,121)] =string.char(109,97,114,105,110,101,102,111,114,100),
[string.char(70,105,101,110,100,32,67,105,116,121)] =string.char(116,111,107,121,111,103,104,111,117,108),
[string.char(71,104,111,117,108,32,67,105,116,121)] =string.char(116,111,107,121,111,103,104,111,117,108),
[string.char(83,112,105,114,105,116,32,87,111,114,108,100)] =string.char(104,117,101,99,111),
[string.char(72,111,108,108,111,119,32,87,111,114,108,100)] =string.char(104,117,101,99,111),
[string.char(65,110,116,32,75,105,110,103,100,111,109)] =string.char(104,120,104,97,110,116),
[string.char(77,97,103,105,99,32,84,111,119,110)] =string.char(109,97,103,110,111,108,105,97),
[string.char(72,97,117,110,116,101,100,32,65,99,97,100,101,109,121)] =string.char(106,106,107),
[string.char(67,117,114,115,101,100,32,65,99,97,100,101,109,121)] =string.char(106,106,107),
[string.char(77,97,103,105,99,32,72,105,108,108,115)] =string.char(99,108,111,118,101,114),
[string.char(83,112,97,99,101,32,67,101,110,116,101,114)] =string.char(106,111,106,111),
[string.char(67,97,112,101,32,67,97,110,97,118,101,114,97,108)] =string.char(106,111,106,111),
[string.char(65,108,105,101,110,32,83,112,97,99,101,115,104,105,112)] =string.char(111,112,109),
[string.char(70,97,98,108,101,100,32,75,105,110,103,100,111,109)] =string.char(55,100,115),
[string.char(82,117,105,110,101,100,32,67,105,116,121)] =string.char(109,104,97),
[string.char(72,101,114,111,32,67,105,116,121)] =string.char(109,104,97),
[string.char(80,117,112,112,101,116,32,73,115,108,97,110,100)] =string.char(100,114,101,115,115,114,111,115,97),
[string.char(86,105,114,116,117,97,108,32,68,117,110,103,101,111,110)] =string.char(115,97,111),
[string.char(86,105,114,116,117,97,108,32,82,101,97,108,105,116,121)] =string.char(115,97,111),
[string.char(83,110,111,119,121,32,75,105,110,103,100,111,109)] =string.char(98,101,114,115,101,114,107),
[string.char(69,99,108,105,112,115,101)] =string.char(98,101,114,115,101,114,107),
[string.char(68,117,110,103,101,111,110,32,84,104,114,111,110,101)] =string.char(111,118,101,114,108,111,114,100),
[string.char(77,111,117,110,116,97,105,110,32,84,101,109,112,108,101)] =string.char(102,97,116,101),
[string.char(70,117,121,117,107,105,32,67,105,116,121)] =string.char(102,97,116,101),
[string.char(82,97,105,110,32,86,105,108,108,97,103,101)] =string.char(97,109,101,103,97,107,117,114,101),
[string.char(83,104,105,98,117,121,97,32,68,105,115,116,114,105,99,116)] =string.char(115,104,105,98,117,121,97),
[string.char(77,105,116,97,107,105,104,97,114,97,32,67,105,116,121)] =string.char(109,97,100,111,107,97),
}
local _0xF734 = {
[string.char(77,97,103,105,99,32,72,105,108,108,115,32,40,69,108,102,32,73,110,118,97,115,105,111,110,41)] =string.char(99,108,111,118,101,114,95,108,101,103,101,110,100),
[string.char(83,112,105,114,105,116,32,73,110,118,97,115,105,111,110)] =string.char(98,108,101,97,99,104,95,108,101,103,101,110,100),
[string.char(83,112,97,99,101,32,67,101,110,116,101,114)] =string.char(106,111,106,111,95,108,101,103,101,110,100),
[string.char(70,97,98,108,101,100,32,75,105,110,103,100,111,109,32,40,71,101,110,101,114,97,108,115,41)] =string.char(55,100,115,95,108,101,103,101,110,100),
[string.char(82,117,105,110,101,100,32,67,105,116,121,32,40,77,105,100,110,105,103,104,116,41)] =string.char(109,104,97,95,108,101,103,101,110,100),
[string.char(86,105,114,116,117,97,108,32,68,117,110,103,101,111,110,32,40,66,111,115,115,101,115,41)] =string.char(115,97,111,95,108,101,103,101,110,100),
[string.char(68,117,110,103,101,111,110,32,84,104,114,111,110,101)] =string.char(111,118,101,114,108,111,114,100,95,108,101,103,101,110,100),
[string.char(82,97,105,110,32,86,105,108,108,97,103,101)] =string.char(97,109,101,103,97,107,117,114,101,95,108,101,103,101,110,100),
}
local _0x93E8 = {
[string.char(67,117,114,114,101,110,116,32,82,97,105,100)] =string.char(99,117,114,114,101,110,116,95,114,97,105,100),
[string.char(78,105,103,104,116,109,97,114,101,32,84,114,97,105,110)] =string.char(100,101,109,111,110,115,108,97,121,101,114,95,114,97,105,100,95,49),
[string.char(87,97,108,108,101,100,32,67,105,116,121)] =string.char(97,111,116,95,114,97,105,100,95,49),
[string.char(83,97,110,100,32,86,105,108,108,97,103,101)] =string.char(110,97,114,117,116,111,95,114,97,105,100,95,49),
[string.char(70,117,116,117,114,101,32,67,105,116,121)] =string.char(119,101,115,116,95,99,105,116,121,95,114,97,105,100),
[string.char(70,117,116,117,114,101,32,67,105,116,121,32,40,84,121,114,97,110,116,39,115,32,73,110,118,97,115,105,111,110,41)]=string.char(119,101,115,116,95,99,105,116,121,95,102,114,105,101,122,97),
[string.char(67,117,114,115,101,100,32,70,101,115,116,105,118,97,108)] =string.char(101,110,116,101,114,116,97,105,110,109,101,110,116,95,100,105,115,116,114,105,99,116),
[string.char(83,97,99,114,101,100,32,80,108,97,110,101,116)] =string.char(107,97,105,95,112,108,97,110,101,116),
[string.char(83,116,114,97,110,103,101,32,84,111,119,110)] =string.char(109,111,114,105,111,104),
[string.char(83,116,111,114,109,32,72,105,100,101,111,117,116)] =string.char(117,99,104,105,104,97),
[string.char(65,110,116,32,75,105,110,103,100,111,109,32,40,77,105,100,110,105,103,104,116,41)] =string.char(104,120,104,95,102,101,105,116,97,110),
[string.char(82,117,105,110,101,100,32,67,105,116,121,32,40,84,104,101,32,77,101,110,97,99,101,41)] =string.char(109,104,97,95,115,116,97,105,110),
}
local _0x7355 = setmetatable({}, {
__index = function(_0x620A, _0x31C9)
return _0xA8D2[_0x31C9] or _0xF734[_0x31C9] or _0x93E8[_0x31C9]
end
})
_0x5C78 = function()
local _0xABF2 = getgenv().XT_AnimeAdventures
local _0x7E18 = _0xABF2 and _0xABF2.Lobby
if not _0x7E18 then return end
pcall(function()
_0x7E18.AutoJoin = _0x6BCA.AutoJoinStory
_0x7E18.World = _0x7355[_0x6BCA.StoryWorld] or _0x6BCA.StoryWorld:lower()
_0x7E18.Act = tonumber(string.match(_0x6BCA.StoryAct,string.char(37,100,43))) or (_0x6BCA.StoryAct ==string.char(73,110,102,105,110,105,116,101)andstring.char(105,110,102,105,110,105,116,101)or 1)
_0x7E18.Difficulty = (_0x6BCA.StoryAct ==string.char(73,110,102,105,110,105,116,101)) andstring.char(72,97,114,100)or _0x6BCA.StoryDifficulty
_0x7E18.FriendsOnly = _0x6BCA.StoryFriendsOnly
_0x7E18.LastAct = _0x6BCA.JoinLastAct
_0x7E18.AutoLegend = _0x6BCA.AutoJoinLegend
_0x7E18.LegendWorld = _0x7355[_0x6BCA.LegendStage] orstring.char(99,108,111,118,101,114,95,108,101,103,101,110,100)_0x7E18.LegendAct = tonumber(string.match(_0x6BCA.LegendAct,string.char(37,100,43))) or 1
_0x7E18.AutoRaid = _0x6BCA.AutoJoinRaid
_0x7E18.RaidWorld = _0x6BCA.RaidWorld
_0x7E18.RaidAct = tonumber(string.match(_0x6BCA.RaidAct,string.char(37,100,43))) or 1
_0x7E18.AutoMansion = _0x6BCA.AutoJoinMansion
_0x7E18.MansionRoom = tonumber(_0x6BCA.MansionRoom) or 1
_0x7E18.MansionDifficulty = _0x6BCA.MansionDifficulty
_0x7E18.MansionLast = _0x6BCA.JoinLastMansionRoom
_0x7E18.AutoSummer = _0x6BCA.AutoJoinSummer
if type(_0x6BCA.SummerSkipMaps) ==string.char(116,97,98,108,101)then
_0x7E18.SummerSkipMaps = _0x6BCA.SummerSkipMaps
end
if type(_0x6BCA.SummerSkipWeather) ==string.char(116,97,98,108,101)then
_0x7E18.SummerSkipWeather = _0x6BCA.SummerSkipWeather
end
_0x7E18.AutoChallenge = _0x6BCA.AutoJoinChallenge
_0x7E18.AutoDaily = _0x6BCA.AutoJoinDailyChallenge
end)
end
local _0x3B1C = function()
pcall(function()
local _0x0421 = game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
local _0x9C5A = _0xF5ED()
for _0x620A, _0x936C in ipairs({
workspace:FindFirstChild(string.char(95,80,79,82,84,65,76,83)),
workspace:FindFirstChild(string.char(95,76,79,66,66,73,69,83)),
workspace:FindFirstChild(string.char(95,67,72,65,76,76,69,78,71,69,83)),
workspace:FindFirstChild(string.char(95,82,65,73,68)),
workspace:FindFirstChild(string.char(95,69,86,69,78,84,95,67,72,65,76,76,69,78,71,69,83)),
workspace:FindFirstChild(string.char(95,83,85,77,77,69,82)),
workspace:FindFirstChild(string.char(95,69,86,69,78,84,95,65,82,69,65))
}) do
if _0x936C then
for _0x620A, _0x71ED in ipairs(_0x936C:GetDescendants()) do
if _0x71ED:FindFirstChild(string.char(79,119,110,101,114)) and _0x71ED.Owner.Value == _0x0421 then
if _0x9C5A and _0x9C5A.invoke_server then
pcall(function() _0x9C5A.invoke_server(string.char(114,101,113,117,101,115,116,95,108,101,97,118,101,95,108,111,98,98,121), _0x71ED.Name) end)
elseif _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,101,97,118,101,95,108,111,98,98,121)) then
_0x35A6.request_leave_lobby:InvokeServer(_0x71ED.Name)
end
end
end
end
end
local _0xF962 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x8DBC = _0xF962.load_client_service(nil,string.char(76,111,98,98,121,83,101,114,118,105,99,101,67,108,105,101,110,116))
if _0x8DBC and _0x8DBC.cancel_selections then
_0x8DBC.cancel_selections()
end
end)
end
local function _0xE285()
task.spawn(function()
local _0xBE1D = _0xD5C8:WaitForChild(string.char(80,108,97,121,101,114,71,117,105), 10)
if not _0xBE1D then return end
local _0x2715 = _0xBE1D:WaitForChild(string.char(78,111,116,105,102,105,99,97,116,105,111,110,87,105,110,100,111,119,115), 10)
local _0xAA8E = _0x2715 and _0x2715:WaitForChild(string.char(80,111,112,117,112,115), 10)
if not _0xAA8E then return end
local function _0xEEBA(child)
if not child or not child.Parent then return end
if child.Name ==string.char(77,97,116,99,104,109,97,107,105,110,103,80,114,111,109,112,116)then
local _0x8EB1 = _0x6BCA.AutoFindMatchStory or
_0x6BCA.AutoFindMatchLegend or
_0x6BCA.AutoFindMatchRaid or
_0x6BCA.AutoFindMatchMansion or
_0x6BCA.AutoFindMatchChallenge or
_0x6BCA.AutoFindMatchDailyChallenge or
_0x6BCA.AutoFindMatchSummer or
(_0x6BCA.AutoJoinArtifact and _0x6BCA.ArtifactJoinMode ==string.char(70,105,110,100,32,77,97,116,99,104))
if _0x8EB1 then
task.spawn(function()
task.wait(0.04)
pcall(function()
local _0x61BE = child:FindFirstChild(string.char(77,97,105,110)) and child.Main:FindFirstChild(string.char(66,117,116,116,111,110,115))
local _0x2644 = _0x61BE and _0x61BE:FindFirstChild(string.char(77,97,116,99,104,109,97,107,105,110,103))
if _0x2644 then
if typeof(getconnections) ==string.char(102,117,110,99,116,105,111,110)then
for _0x620A, _0x22CB in ipairs(getconnections(_0x2644.Activated)) do
pcall(function() _0x22CB:Fire() end)
end
for _0x620A, _0x22CB in ipairs(getconnections(_0x2644.MouseButton1Click)) do
pcall(function() _0x22CB:Fire() end)
end
end
if typeof(firesignal) ==string.char(102,117,110,99,116,105,111,110)then
firesignal(_0x2644.Activated)
pcall(function() firesignal(_0x2644.MouseButton1Click) end)
end
end
end)
end)
elseif _0x6BCA.AutoJoinSummer then
task.spawn(function()
task.wait(0.04)
pcall(function()
local _0x61BE = child:FindFirstChild(string.char(77,97,105,110)) and child.Main:FindFirstChild(string.char(66,117,116,116,111,110,115))
local _0x4531 = _0x61BE and _0x61BE:FindFirstChild(string.char(80,108,97,121,83,111,108,111))
if _0x4531 then
if typeof(getconnections) ==string.char(102,117,110,99,116,105,111,110)then
for _0x620A, _0x22CB in ipairs(getconnections(_0x4531.Activated)) do
pcall(function() _0x22CB:Fire() end)
end
for _0x620A, _0x22CB in ipairs(getconnections(_0x4531.MouseButton1Click)) do
pcall(function() _0x22CB:Fire() end)
end
end
if typeof(firesignal) ==string.char(102,117,110,99,116,105,111,110)then
firesignal(_0x4531.Activated)
pcall(function() firesignal(_0x4531.MouseButton1Click) end)
end
end
end)
end)
end
elseif child.Name:find(string.char(80,97,114,116,121)) or child.Name:find(string.char(73,110,118,105,116,101)) then
if _0x6BCA.AutoPartyEnabled and _0x6BCA.PartyAutoAccept then
task.spawn(function()
task.wait(0.05)
pcall(function()
local _0xB604 = child:FindFirstChild(string.char(65,99,99,101,112,116), true)
or child:FindFirstChild(string.char(65,99,99,101,112,116,66,117,116,116,111,110), true)
or child:FindFirstChild(string.char(89,101,115), true)
or child:FindFirstChild(string.char(67,111,110,102,105,114,109), true)
or child:FindFirstChild(string.char(74,111,105,110), true)
if _0xB604 then
if typeof(getconnections) ==string.char(102,117,110,99,116,105,111,110)then
for _0x620A, _0x22CB in ipairs(getconnections(_0xB604.Activated)) do
pcall(function() _0x22CB:Fire() end)
end
for _0x620A, _0x22CB in ipairs(getconnections(_0xB604.MouseButton1Click)) do
pcall(function() _0x22CB:Fire() end)
end
end
if typeof(firesignal) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() firesignal(_0xB604.Activated) end)
pcall(function() firesignal(_0xB604.MouseButton1Click) end)
end
end
end)
end)
end
end
end
_0xAA8E.ChildAdded:Connect(_0xEEBA)
for _0x620A, child in ipairs(_0xAA8E:GetChildren()) do
_0xEEBA(child)
end
end)
end
_0xE285()
local _0x1AAC = function()
local _0xBE1D = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0xA0D4 = _0xBE1D and _0xBE1D:FindFirstChild(string.char(77,97,116,99,104,109,97,107,105,110,103,85,73))
local _0xFB1E = (_0xA0D4 and _0xA0D4.Enabled and _0xA0D4:FindFirstChild(string.char(70,114,97,109,101)) and _0xA0D4.Frame.Visible) == true
if _0x31CF.MatchmakingActive and (_0x95D5() - (_0x31CF.LastMatchmakingAttempt or 0) > 30.0) then
_0x31CF.MatchmakingActive = false
end
if _0x31CF.MatchFoundTime and (_0x95D5() - _0x31CF.MatchFoundTime > 35.0) then
_0x31CF.MatchFound = false
_0x31CF.MatchFoundTime = nil
end
return _0xFB1E or _0x31CF.MatchmakingActive == true
end
task.spawn(function()
pcall(function()
local _0xF173 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)):WaitForChild(string.char(101,110,100,112,111,105,110,116,115), 10)
and game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).endpoints:WaitForChild(string.char(115,101,114,118,101,114,95,116,111,95,99,108,105,101,110,116), 10)
if not _0xF173 then return end
local _0xBCCC = _0xF173:WaitForChild(string.char(109,97,116,99,104,109,97,107,105,110,103,95,115,116,97,114,116,101,100), 10)
if _0xBCCC then
_0xBCCC.OnClientEvent:Connect(function(_0xCF8A)
_0x31CF.MatchmakingActive = true
_0x31CF.MatchFound = false
_0x31CF.MatchFoundTime = nil
_0x31CF.CurrentMatchLevel = _0xCF8A
end)
end
local _0xC414 = _0xF173:WaitForChild(string.char(109,97,116,99,104,109,97,107,105,110,103,95,101,110,100,101,100), 10)
if _0xC414 then
_0xC414.OnClientEvent:Connect(function(wasFound)
_0x31CF.MatchmakingActive = false
if wasFound then
_0x31CF.MatchFound = true
_0x31CF.MatchFoundTime = _0x95D5()
end
end)
end
local _0x378F = _0xF173:WaitForChild(string.char(115,101,116,95,116,101,108,101,112,111,114,116,95,108,111,99,97,116,105,111,110), 10)
if _0x378F then
_0x378F.OnClientEvent:Connect(function()
_0x31CF.MatchFound = true
_0x31CF.MatchFoundTime = _0x95D5()
end)
end
end)
end)
local _0x8188 = function()
if _0x31CF.MatchFound or (_0x31CF.MatchFoundTime and (_0x95D5() - _0x31CF.MatchFoundTime < 35)) then
return
end
_0x31CF.MatchmakingActive = false
pcall(function()
local _0x9C5A = _0xF5ED()
if _0x9C5A and _0x9C5A.invoke_server then
pcall(function() _0x9C5A.invoke_server(string.char(108,101,97,118,101,95,109,97,116,99,104,109,97,107,105,110,103)) end)
end
if _0x35A6:FindFirstChild(string.char(108,101,97,118,101,95,109,97,116,99,104,109,97,107,105,110,103)) then
_0x35A6.leave_matchmaking:InvokeServer()
end
local _0xF962 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x8E74 = _0xF962.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
if _0x8E74 and _0x8E74.matchmaking_ui then
_0x8E74.matchmaking_ui:hide()
end
end)
end
local _0xB5A5 = function()
local _0x8EB1 = _0x6BCA.AutoFindMatchStory or
_0x6BCA.AutoFindMatchLegend or
_0x6BCA.AutoFindMatchRaid or
_0x6BCA.AutoFindMatchMansion or
_0x6BCA.AutoFindMatchChallenge or
_0x6BCA.AutoFindMatchDailyChallenge or
_0x6BCA.AutoFindMatchSummer or
(_0x6BCA.AutoJoinArtifact and _0x6BCA.ArtifactJoinMode ==string.char(70,105,110,100,32,77,97,116,99,104))
if not _0x8EB1 and _0x1AAC() then
_0x8188()
end
endlocal _0xBD79 =string.char(65,74,95,72,85,66,95,80,97,114,116,121,46,106,115,111,110)local function _0x3F67(_0xE4BA, altUsers)
if not writefile then return end
pcall(function()
local _0x3AA6 = _0x997B() or {}
local _0xA342 = (_0xE4BA and #tostring(_0xE4BA):gsub(string.char(37,115,43),"") > 0) and tostring(_0xE4BA):gsub(string.char(37,115,43),"") or (_0x3AA6.Main and #_0x3AA6.Main > 0 and _0x3AA6.Main) or""local _0xFAE0 = {}
if _0x3AA6.Alts and #_0x3AA6.Alts > 0 then
for _0xB417 in string.gmatch(_0x3AA6.Alts,string.char(91,94,44,59,37,115,93,43)) do
_0xFAE0[_0xB417:lower()] = _0xB417
end
end
if altUsers and #tostring(altUsers):gsub(string.char(37,115,43),"") > 0 then
for _0xB417 in string.gmatch(tostring(altUsers),string.char(91,94,44,59,37,115,93,43)) do
_0xFAE0[_0xB417:lower()] = _0xB417
end
end
local _0xC341 = {}
for _0x620A, _0xB417 in pairs(_0xFAE0) do
table.insert(_0xC341, _0xB417)
end
table.sort(_0xC341)
local _0x3C0B = table.concat(_0xC341,string.char(44,32))
local _0xC76F = {
Main = _0xA342,
Alts = _0x3C0B
}
_0x32DC = _0xC76F
_0xCBD6 = _0x95D5()
writefile(_0xBD79, _0x8F1F:JSONEncode(_0xC76F))
end)
end
local _0xCBD6 = 0
local _0x32DC = nil
local function _0x997B(force)
if not readfile or not isfile then return nil end
local _0x7D8B = _0x95D5()
if not force and _0x32DC and (_0x7D8B - _0xCBD6 < 4.0) then
return _0x32DC
end
_0xCBD6 = _0x7D8B
local _0xCC16 = nil
pcall(function()
if isfile(_0xBD79) then
local _0xF112 = readfile(_0xBD79)
if _0xF112 and #_0xF112 > 2 then
local _0xC76F = _0x8F1F:JSONDecode(_0xF112)
if type(_0xC76F) ==string.char(116,97,98,108,101)then
_0xCC16 = _0xC76F
end
end
end
end)
_0x32DC = _0xCC16
return _0xCC16
end
local _0xC30E = nil
local _0x319B = nil
local _0x19F9 = nil
pcall(function()
local _0xD4AC = _0xE13D:WaitForChild(string.char(101,110,100,112,111,105,110,116,115), 30)
if _0xD4AC then
local _0xDEFF = _0xD4AC:WaitForChild(string.char(99,108,105,101,110,116,95,116,111,95,115,101,114,118,101,114), 30)
local _0xF173 = _0xD4AC:WaitForChild(string.char(115,101,114,118,101,114,95,116,111,95,99,108,105,101,110,116), 30)
if _0xDEFF then
_0xC30E = _0xDEFF:WaitForChild(string.char(112,97,114,116,121,95,105,110,118,105,116,101), 30)
_0x319B = _0xDEFF:WaitForChild(string.char(112,97,114,116,121,95,114,101,115,112,111,110,100,95,105,110,118,105,116,101), 30)
end
if _0xF173 then
_0x19F9 = _0xF173:WaitForChild(string.char(112,97,114,116,121,95,105,110,118,105,116,101,95,114,101,99,101,105,118,101,100), 30)
end
end
end)
local function _0xDF02(_0xAC13)
if not _0xAC13 then return nil end
local _0xE71A = _0xAC13.Character or _0xAC13.CharacterAdded:Wait()
pcall(function()
_0xE71A:WaitForChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116), 60)
_0xE71A:WaitForChild(string.char(72,117,109,97,110,111,105,100), 60)
end)
return _0xE71A
end
local function _0x2307(targetPlayer)
if not targetPlayer then return end
pcall(function()
if _0xC30E then
_0xC30E:InvokeServer(targetPlayer)
elseif _0x35A6 and _0x35A6:FindFirstChild(string.char(112,97,114,116,121,95,105,110,118,105,116,101)) then
_0x35A6.party_invite:InvokeServer(targetPlayer)
elseif _0xE13D:FindFirstChild(string.char(101,110,100,112,111,105,110,116,115)) and _0xE13D.endpoints:FindFirstChild(string.char(99,108,105,101,110,116,95,116,111,95,115,101,114,118,101,114)) and _0xE13D.endpoints.client_to_server:FindFirstChild(string.char(112,97,114,116,121,95,105,110,118,105,116,101)) then
_0xE13D.endpoints.client_to_server.party_invite:InvokeServer(targetPlayer)
end
end)
end
local function _0x81FF(targetPlayer, accept)
if not targetPlayer then return end
pcall(function()
if _0x319B then
_0x319B:InvokeServer(targetPlayer, accept ~= false)
elseif _0x35A6 and _0x35A6:FindFirstChild(string.char(112,97,114,116,121,95,114,101,115,112,111,110,100,95,105,110,118,105,116,101)) then
_0x35A6.party_respond_invite:InvokeServer(targetPlayer, accept ~= false)
elseif _0xE13D:FindFirstChild(string.char(101,110,100,112,111,105,110,116,115)) and _0xE13D.endpoints:FindFirstChild(string.char(99,108,105,101,110,116,95,116,111,95,115,101,114,118,101,114)) and _0xE13D.endpoints.client_to_server:FindFirstChild(string.char(112,97,114,116,121,95,114,101,115,112,111,110,100,95,105,110,118,105,116,101)) then
_0xE13D.endpoints.client_to_server.party_respond_invite:InvokeServer(targetPlayer, accept ~= false)
end
end)
end
local function _0x5F93(_0xAC13, identifier)
if not _0xAC13 or not identifier then return false end
if type(identifier) ==string.char(110,117,109,98,101,114)then
return _0xAC13.UserId == identifier
end
local _0x9E2D = string.lower(tostring(identifier)):gsub(string.char(37,115,43),"")
if #_0x9E2D == 0 then return false end
if string.lower(_0xAC13.Name) == _0x9E2D then return true end
if _0xAC13.DisplayName and string.lower(_0xAC13.DisplayName) == _0x9E2D then return true end
return false
end
local function _0xC0CC(_0xAC13, _0x1008)
if not _0xAC13 or not _0x1008 then return false end
for _0x620A, _0xB826 in ipairs(_0x1008) do
if _0x5F93(_0xAC13, _0xB826) then
return true
end
end
return false
end
local function _0x9A8F()
local _0x1008 = {}
local _0x1601 = {}
local function _0xD1CB(_0x0B53)
if not _0x0B53 then return end
local _0xB417 = tostring(_0x0B53):gsub(string.char(37,115,43),"")
if #_0xB417 > 0 and not _0x1601[_0xB417:lower()] then
_0x1601[_0xB417:lower()] = true
table.insert(_0x1008, _0xB417)
end
end
local _0xF112 = _0x6BCA.PartyAltUsers or""for user in string.gmatch(_0xF112,string.char(91,94,44,59,37,115,93,43)) do
_0xD1CB(user)
end
local _0x0E17 = _0x997B()
if _0x0E17 and _0x0E17.Alts and #_0x0E17.Alts > 0 then
for user in string.gmatch(_0x0E17.Alts,string.char(91,94,44,59,37,115,93,43)) do
_0xD1CB(user)
end
end
return _0x1008
end
local function _0x631B()
local _0xA342 = _0x6BCA.PartyMainUser or""_0xA342 = _0xA342:gsub(string.char(37,115,43),"")
if #_0xA342 == 0 then
local _0x0E17 = _0x997B()
if _0x0E17 and _0x0E17.Main and #_0x0E17.Main > 0 then
_0xA342 = _0x0E17.Main:gsub(string.char(37,115,43),"")
end
end
return _0xA342
end
local function _0xFEBE(_0x0B53)
if not _0x0B53 or #_0x0B53 == 0 then return false end
local _0x4919 = tostring(_0x0B53):lower():gsub(string.char(37,115,43),"")
if _0x4919 == _0xD5C8.Name:lower() then return true end
local _0xD3AA = _0x631B():lower()
if #_0xD3AA > 0 and _0x4919 == _0xD3AA then return true end
for _0x620A, alt in ipairs(_0x9A8F()) do
if _0x4919 == tostring(alt):lower():gsub(string.char(37,115,43),"") then return true end
end
return false
end
local function _0x5E63()
local _0xE4BA = _0x631B()
if #_0xE4BA > 0 and _0x5F93(_0xD5C8, _0xE4BA) then
returnstring.char(77,97,105,110)end
local _0x4DC5 = _0x9A8F()
if #_0x4DC5 > 0 and _0xC0CC(_0xD5C8, _0x4DC5) then
returnstring.char(65,108,116)end
if _0x6BCA.PartyMainUser and #_0x6BCA.PartyMainUser > 0 and _0x5F93(_0xD5C8, _0x6BCA.PartyMainUser) then
returnstring.char(77,97,105,110)end
for user in string.gmatch(_0x6BCA.PartyAltUsers or"",string.char(91,94,44,59,37,115,93,43)) do
if _0x5F93(_0xD5C8, user) then
returnstring.char(65,108,116)end
end
returnstring.char(83,111,108,111)end
local function _0x6AF6()
if not _0x6BCA.PartyWaitForMembers then
return true,string.char(71,97,116,101,32,100,105,115,97,98,108,101,100)end
local _0xB17E = _0x5E63()
local _0x3B25 = _0xD5C8:GetAttribute(string.char(80,97,114,116,121,73,100))
local _0x79B1 = {}
if _0xB17E ==string.char(77,97,105,110)then
_0x79B1 = _0x9A8F()
if #_0x79B1 == 0 then
return true,string.char(78,111,32,97,108,116,115,32,99,111,110,102,105,103,117,114,101,100)end
elseif _0xB17E ==string.char(65,108,116)then
local _0xD3AA = _0x631B()
if #_0xD3AA > 0 then
table.insert(_0x79B1, _0xD3AA)
else
return true,string.char(78,111,32,109,97,105,110,32,99,111,110,102,105,103,117,114,101,100)end
else
return false,string.char(83,101,116,32,77,97,105,110,47,65,108,116,32,85,115,101,114,110,97,109,101)end
local _0x1E14 = {}
local _0x2286 = {}
for _0x620A, _0x0DED in ipairs(_0x79B1) do
local _0x212F = nil
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x5F93(_0x6B3F, _0x0DED) then
_0x212F = _0x6B3F
break
end
end
if not _0x212F then
table.insert(_0x1E14, tostring(_0x0DED))
else
local _0x76BF = _0x212F:GetAttribute(string.char(80,97,114,116,121,73,100))
if not _0x3B25 or not _0x76BF or _0x3B25 ~= _0x76BF then
table.insert(_0x2286, _0x212F.Name)
end
end
end
if #_0x1E14 > 0 then
return false,string.char(87,97,105,116,105,110,103,32,102,111,114,32,115,101,114,118,101,114,58,32).. table.concat(_0x1E14,string.char(44,32))
end
if #_0x2286 > 0 then
return false,string.char(87,97,105,116,105,110,103,32,102,111,114,32,112,97,114,116,121,58,32).. table.concat(_0x2286,string.char(44,32))
end
return true,string.char(80,97,114,116,121,32,82,101,97,100,121)end
local function _0x4405()
local _0x4DC5 = _0x9A8F()
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x6B3F ~= _0xD5C8 and _0xC0CC(_0x6B3F, _0x4DC5) then
_0x2307(_0x6B3F)
end
end
end
local function _0x0507()
local _0xD3AA = _0x631B()
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x5F93(_0x6B3F, _0xD3AA) then
_0x81FF(_0x6B3F, true)
break
end
end
end
local function _0xEDDC()
pcall(function()
for _0x620A, _0x0B53 in ipairs({string.char(112,97,114,116,121,95,108,101,97,118,101),string.char(108,101,97,118,101,95,112,97,114,116,121),string.char(112,97,114,116,121,95,100,105,115,98,97,110,100),string.char(100,105,115,98,97,110,100,95,112,97,114,116,121)}) do
if _0x35A6 and _0x35A6:FindFirstChild(_0x0B53) then
pcall(function() _0x35A6[_0x0B53]:InvokeServer() end)
return
end
end
end)
end
local function _0x587E(_0x71ED)
if not _0x6BCA.PartyWaitForMembers or not _0x71ED then return end
local _0x75AE = _0x71ED:FindFirstChild(string.char(80,108,97,121,101,114,115))
if not _0x75AE then return end
local _0x4DC5 = _0x9A8F()
if #_0x4DC5 == 0 then return end
local _0xCDF6 = _0x95D5()
while (_0x95D5() - _0xCDF6 < 5.0) do
local _0x92A3 = true
for _0x620A, altName in ipairs(_0x4DC5) do
local _0xCE00 = false
for _0x620A, ch in ipairs(_0x75AE:GetChildren()) do
if _0x5F93(ch, altName) or (ch:IsA(string.char(79,98,106,101,99,116,86,97,108,117,101)) and ch.Value and _0x5F93(ch.Value, altName)) then
_0xCE00 = true
break
end
end
if not _0xCE00 then
local _0x4C90 = false
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x5F93(_0x6B3F, altName) then
_0x4C90 = true
break
end
end
if _0x4C90 then
_0x92A3 = false
break
end
end
end
if _0x92A3 then break end
task.wait(0.25)
end
end
task.spawn(function()
pcall(function()
local _0xD4AC = _0xE13D:WaitForChild(string.char(101,110,100,112,111,105,110,116,115), 30)
local _0xF173 = _0xD4AC and _0xD4AC:WaitForChild(string.char(115,101,114,118,101,114,95,116,111,95,99,108,105,101,110,116), 30)
local _0xAAC5 = _0xF173 and _0xF173:WaitForChild(string.char(112,97,114,116,121,95,105,110,118,105,116,101,95,114,101,99,101,105,118,101,100), 30)
if _0xAAC5 then
_0xAAC5.OnClientEvent:Connect(function(sender)
if not _0x6BCA.AutoPartyEnabled or not _0x6BCA.PartyAutoAccept then return end
if not sender then return end
local _0xB17E = _0x5E63()
if _0xB17E ==string.char(65,108,116)then
local _0xD3AA = _0x631B()
if #_0xD3AA == 0 or _0x5F93(sender, _0xD3AA) then
_0x81FF(sender, true)
if #_0xD3AA == 0 then
_0x6BCA.PartyMainUser = sender.Name
_0x3F67(sender.Name, _0xD5C8.Name)
_0x40FA()
end
end
end
end)
end
end)
end)
task.spawn(function()
while true do
task.wait(1.5)
pcall(function()
if not _0x6BCA.AutoPartyEnabled then return end
_0xDF02(_0xD5C8)
local _0xB17E = _0x5E63()
local _0x3B25 = _0xD5C8:GetAttribute(string.char(80,97,114,116,121,73,100))if _0xB17E ==string.char(77,97,105,110)then
_0x3F67(_0xD5C8.Name, _0x6BCA.PartyAltUsers)
elseif _0xB17E ==string.char(65,108,116)then
_0x3F67(_0x6BCA.PartyMainUser, _0xD5C8.Name)
endif _0xB17E ==string.char(65,108,116)and _0x6BCA.PartyAutoAccept then
if not _0x3B25 then
local _0xD3AA = _0x631B()
if #_0xD3AA > 0 then
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x5F93(_0x6B3F, _0xD3AA) then
_0x81FF(_0x6B3F, true)
break
end
end
end
end
endif _0xB17E ==string.char(77,97,105,110)and _0x6BCA.PartyAutoInvite then
local _0x4DC5 = _0x9A8F()
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x6B3F ~= _0xD5C8 and _0xC0CC(_0x6B3F, _0x4DC5) then
local _0x6892 = _0x6B3F:GetAttribute(string.char(80,97,114,116,121,73,100))
local _0xFFA6 = (_0x3B25 ~= nil and _0x6892 ~= nil and _0x3B25 == _0x6892)
if not _0xFFA6 then
if not _0x6B3F.Character or _0x6B3F.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)) then
_0x2307(_0x6B3F)
end
end
end
end
end
end)
end
end)
local _0xBA98 = function(levelId)
if not levelId or _0x31CF.LobbyJoining then return end
if _0x1AAC() or _0x31CF.MatchFound then return end
if _0x31CF.MatchFoundTime and (_0x95D5() - _0x31CF.MatchFoundTime < 35) then return end
if _0x95D5() - (_0x31CF.LastMatchmakingAttempt or 0) < 6.0 then return end
if _0x6BCA.PartyWaitForMembers then
local _0xC05A, _0x958C = _0x6AF6()
if not _0xC05A then
_0x31CF.PartyWaitReason = _0x958C
return
end
end
_0x31CF.LastMatchmakingAttempt = _0x95D5()
_0x31CF.MatchmakingActive = true
_0x31CF.MatchFound = false
_0x31CF.CurrentMatchLevel = levelId
pcall(function()
_0x3B1C()
task.wait(0.15)
local _0xF962 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0xFCEE = _0xF962.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101)).notification_windows_ui
local _0x8E74 = _0xF962.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
local _0x9C5A = _0xF5ED()
if _0x9C5A and _0x9C5A.invoke_server then
pcall(function() _0x9C5A.invoke_server(string.char(114,101,113,117,101,115,116,95,109,97,116,99,104,109,97,107,105,110,103), levelId) end)
end
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,109,97,116,99,104,109,97,107,105,110,103)) then
pcall(function() _0x35A6.request_matchmaking:InvokeServer(levelId) end)
end
if _0x8E74 and _0x8E74.matchmaking_ui then
_0x8E74.matchmaking_ui:show(levelId)
end
end)
end
local _0x45A6 = function()
_0xFFCE()
if not _0x733B() or _0x31CF.LobbyJoining then return end
if _0x1AAC() or _0x31CF.MatchFound then return end
if _0x31CF.MatchFoundTime and (_0x95D5() - _0x31CF.MatchFoundTime < 35) then return end
local _0x0421 = game:GetService(string.char(80,108,97,121,101,114,115)).LocalPlayer
if _0x0421 and _0x0421:FindFirstChild(string.char(84,101,108,101,112,111,114,116,105,110,103,76,111,99,107)) and _0x0421.TeleportingLock.Value > 0 then return end
if _0x95D5() - (_0x31CF.LastLobbyCheck or 0) < 1.0 then return end
_0x31CF.LastLobbyCheck = _0x95D5()
_0x5C78()
local _0xE71A = _0xD5C8.Character
local _0xFB27 = _0xE71A and _0xE71A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0xFB27 then return end
if _0x6BCA.PartyWaitForMembers then
local _0xC05A, _0x958C = _0x6AF6()
if not _0xC05A then
_0x31CF.PartyWaitReason = _0x958C
return
end
_0x31CF.PartyWaitReason = nil
end
local function _0xD943(_0x6119)
if not _0x6119 then return nil end
for _0x620A, _0x71ED in ipairs(_0x6119:GetChildren()) do
local _0x3DF7 = _0x71ED:FindFirstChild(string.char(79,119,110,101,114))
local _0x5C16 = _0x71ED:FindFirstChild(string.char(65,99,116,105,118,101))
local _0xB95B = _0x71ED:FindFirstChild(string.char(76,111,99,107,101,100))
local _0x3550 = _0x71ED:FindFirstChild(string.char(84,101,108,101,112,111,114,116,105,110,103))
local _0x592A = _0x71ED:FindFirstChild(string.char(80,108,97,121,101,114,115))
local _0x3184 = (not _0x3DF7 or _0x3DF7.Value == nil or _0x3DF7.Value == _0xD5C8)
local _0x9BC0 = (not _0x5C16 or _0x5C16.Value == false)
local _0xBD40 = (not _0xB95B or _0xB95B.Value == false or (_0x3DF7 and _0x3DF7.Value == _0xD5C8))
local _0x5213 = (not _0x3550 or _0x3550.Value == false)
local _0x0222 = false
if _0x592A then
for _0x620A, _0x6B3F in ipairs(_0x592A:GetChildren()) do
if _0x6B3F.Name ~= _0xD5C8.Name and not _0xFEBE(_0x6B3F.Name) then
_0x0222 = true
break
end
end
end
if _0x3184 and _0x9BC0 and _0xBD40 and _0x5213 and not _0x0222 then
return _0x71ED
end
end
return nil
end
if _0x6BCA.AutoClaimArtifactRewards and _0x35A6:FindFirstChild(string.char(99,108,97,105,109,95,102,105,114,115,116,95,99,108,101,97,114,95,114,101,119,97,114,100,115)) then
pcall(function() _0x35A6.claim_first_clear_rewards:InvokeServer(string.char(97,114,116,105,102,97,99,116)) end)
end
if (_0x6BCA.AutoJoinSummer or _0x6BCA.AutoFindMatchSummer) and not _0x31CF.LobbyJoining then
local _0x0CF8 = false
pcall(function()
local _0xABF2 = getgenv().XT_AnimeAdventures
if _0xABF2 and _0xABF2.Lobby and _0xABF2.Lobby.SummerNow then
local _0xE36B = _0xABF2.Lobby.SummerNow()
if _0xE36B and typeof(_0xE36B) ==string.char(116,97,98,108,101)then
local _0x59E5 = _0xE36B.Map or _0xE36B.map
local _0x36A0 = _0xE36B.Weather or _0xE36B.weather
if _0x59E5 and _0x6BCA.SummerSkipMaps and (_0x6BCA.SummerSkipMaps[_0x59E5] or table.find(_0x6BCA.SummerSkipMaps, _0x59E5)) then
_0x0CF8 = true
end
if _0x36A0 and _0x6BCA.SummerSkipWeather and (_0x6BCA.SummerSkipWeather[_0x36A0] or table.find(_0x6BCA.SummerSkipWeather, _0x36A0)) then
_0x0CF8 = true
end
end
end
end)
if _0x0CF8 then
if _0x1AAC() then
_0x8188()
end
else
if _0x6BCA.AutoFindMatchSummer then
_0xBA98(string.char(115,117,109,109,101,114,50,95,101,118,101,110,116))
return
end
if _0x6BCA.AutoJoinSummer then
if _0x1AAC() then
_0x8188()
end
local function _0xC848(_0x71ED)
if not _0x71ED then return nil end
return _0x71ED.PrimaryPart
or _0x71ED:FindFirstChild(string.char(112,114,105,109,97,114,121))
or _0x71ED:FindFirstChild(string.char(68,111,111,114))
or _0x71ED:FindFirstChild(string.char(79,117,116))
or _0x71ED:FindFirstChild(string.char(83,104,105,110,121,80,111,114,116,97,108,80,97,114,116))
or _0x71ED:FindFirstChild(string.char(78,101,111,110,80,108,97,116,102,111,114,109))
or _0x71ED:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
end
local function _0x6861()
local _0xBA96 = {}
local _0xD3A9 = _0x9DDA:FindFirstChild(string.char(95,69,86,69,78,84,95,67,72,65,76,76,69,78,71,69,83))
if _0xD3A9 then
local _0x1E63 = _0xD3A9:FindFirstChild(string.char(76,111,98,98,105,101,115))
if _0x1E63 then table.insert(_0xBA96, _0x1E63) end
table.insert(_0xBA96, _0xD3A9)
end
local _0xBA70 = _0x9DDA:FindFirstChild(string.char(95,76,79,66,66,73,69,83))
if _0xBA70 then
for _0x620A, subName in ipairs({string.char(69,118,101,110,116),string.char(83,117,109,109,101,114),string.char(83,117,109,109,101,114,72,117,110,116),string.char(83,117,109,109,101,114,50)}) do
local _0xD700 = _0xBA70:FindFirstChild(subName)
if _0xD700 then table.insert(_0xBA96, _0xD700) end
end
end
local _0x61A1 = _0x9DDA:FindFirstChild(string.char(95,69,86,69,78,84,95,65,82,69,65))
if _0x61A1 then
local _0xA164 = _0x61A1:FindFirstChild(string.char(76,111,98,98,105,101,115))
if _0xA164 then table.insert(_0xBA96, _0xA164) end
table.insert(_0xBA96, _0x61A1)
end
local _0x2B33 = _0x9DDA:FindFirstChild(string.char(95,83,85,77,77,69,82))
if _0x2B33 then
local _0x958A = _0x2B33:FindFirstChild(string.char(76,111,98,98,105,101,115))
if _0x958A then table.insert(_0xBA96, _0x958A) end
table.insert(_0xBA96, _0x2B33)
end
for _0x620A, _0x6119 in ipairs(_0xBA96) do
for _0x620A, _0x71ED in ipairs(_0x6119:GetChildren()) do
if _0x71ED:IsA(string.char(77,111,100,101,108)) then
local _0x0B0F = _0xC848(_0x71ED)
if _0x0B0F then
local _0xB2DD = _0x71ED:FindFirstChild(string.char(76,101,118,101,108))
local _0x03FE = (_0x71ED.Name:lower():find(string.char(101,118,101,110,116)) or _0x71ED.Name:lower():find(string.char(115,117,109,109,101,114)) or (_0xB2DD and tostring(_0xB2DD.Value):lower():find(string.char(115,117,109,109,101,114))))
if _0x03FE then
local _0x3DF7 = _0x71ED:FindFirstChild(string.char(79,119,110,101,114))
local _0x5C16 = _0x71ED:FindFirstChild(string.char(65,99,116,105,118,101))
local _0xB95B = _0x71ED:FindFirstChild(string.char(76,111,99,107,101,100))
local _0x3550 = _0x71ED:FindFirstChild(string.char(84,101,108,101,112,111,114,116,105,110,103))
local _0x592A = _0x71ED:FindFirstChild(string.char(80,108,97,121,101,114,115))
local _0x3184 = (not _0x3DF7 or _0x3DF7.Value == nil or _0x3DF7.Value == _0xD5C8)
local _0x9BC0 = (not _0x5C16 or _0x5C16.Value == false)
local _0xBD40 = (not _0xB95B or _0xB95B.Value == false or (_0x3DF7 and _0x3DF7.Value == _0xD5C8))
local _0x5213 = (not _0x3550 or _0x3550.Value == false)
local _0x0222 = false
if _0x592A then
for _0x620A, _0x6B3F in ipairs(_0x592A:GetChildren()) do
if _0x6B3F.Name ~= _0xD5C8.Name then
_0x0222 = true
break
end
end
end
if _0x3184 and _0x9BC0 and _0xBD40 and _0x5213 and not _0x0222 then
local _0xD669 =""local _0xB7E8 =""pcall(function()
local _0x208D = _0x71ED:FindFirstChild(string.char(77,97,112,78,97,109,101), true)
if _0x208D and _0x208D:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0xD669 = _0x208D.Text
end
local _0x54DD = _0x71ED:FindFirstChild(string.char(87,101,97,116,104,101,114))
if _0x54DD and _0x54DD:IsA(string.char(83,116,114,105,110,103,86,97,108,117,101)) then
_0xB7E8 = _0x54DD.Value
end
local _0xF319 = _0x71ED:FindFirstChild(string.char(68,105,102,102,105,99,117,108,116,121), true)
if _0xF319 and _0xF319:IsA(string.char(84,101,120,116,76,97,98,101,108)) and _0xB7E8 ==""then
_0xB7E8 = _0xF319.Text
end
end)
local _0x193B = false
if type(_0x6BCA.SummerSkipMaps) ==string.char(116,97,98,108,101)and #_0x6BCA.SummerSkipMaps > 0 and _0xD669 ~=""then
for _0x620A, sm in ipairs(_0x6BCA.SummerSkipMaps) do
if _0xD669:lower():find(sm:lower()) or sm:lower():find(_0xD669:lower()) then
_0x193B = true
break
end
end
end
local _0x7821 = false
if type(_0x6BCA.SummerSkipWeather) ==string.char(116,97,98,108,101)and #_0x6BCA.SummerSkipWeather > 0 and _0xB7E8 ~=""then
local _0xEAA2 = {
[string.char(117,110,100,101,114,119,97,116,101,114)] =string.char(102,108,111,111,100,101,100),
[string.char(102,108,111,111,100,101,100)] =string.char(102,108,111,111,100,101,100),
[string.char(98,108,105,122,122,97,114,100)] =string.char(98,108,105,122,122,97,114,100),
[string.char(99,108,101,97,114)] =string.char(99,108,101,97,114),
[string.char(105,110,102,101,114,110,111)] =string.char(105,110,102,101,114,110,111),
[string.char(109,97,103,105,99,97,108)] =string.char(109,97,103,105,99,97,108)}
local _0x1796 = _0xEAA2[_0xB7E8:lower()] or _0xB7E8:lower()
for _0x620A, sw in ipairs(_0x6BCA.SummerSkipWeather) do
local _0xB7F8 = _0xEAA2[sw:lower()] or sw:lower()
if _0x1796:find(_0xB7F8) or _0xB7F8:find(_0x1796) then
_0x7821 = true
break
end
end
end
if not _0x193B and not _0x7821 then
return _0x71ED, _0x0B0F
end
end
end
end
end
end
end
return nil, nil
end
local _0x71ED, _0x0B0F = _0x6861()
if _0x71ED and _0x0B0F then
_0x31CF.LobbyJoining = true
task.spawn(function()
if (_0xFB27.Position - _0x0B0F.Position).Magnitude > 12 then
_0xFB27.CFrame = _0x0B0F.CFrame + Vector3.new(0, 3, 0)
task.wait(0.35)
end
pcall(function()
local _0x9C5A = _0xF5ED()
if _0x9C5A and _0x9C5A.invoke_server then
_0x9C5A.invoke_server(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121), _0x71ED.Name)
elseif _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121)) then
_0x35A6.request_join_lobby:InvokeServer(_0x71ED.Name)
end
task.wait(0.3)
_0x587E(_0x71ED)
if _0x9C5A and _0x9C5A.invoke_server then
_0x9C5A.invoke_server(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101), _0x71ED.Name)
elseif _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer(_0x71ED.Name)
end
end)
task.wait(2.5)
_0x31CF.LobbyJoining = false
end)
return
end
end
end
end
if _0x6BCA.AutoJoinStory or _0x6BCA.AutoFindMatchStory or _0x6BCA.JoinLastAct then
local _0x909C = _0xA8D2[_0x6BCA.StoryWorld] orstring.char(110,97,109,101,107)local _0xD8E0 = _0x6BCA.StoryDifficulty orstring.char(78,111,114,109,97,108)local _0x150F = (_0x6BCA.StoryFriendsOnly == true)
local _0xBE66
if _0x6BCA.StoryAct ==string.char(73,110,102,105,110,105,116,101)then
_0xBE66 = _0x909C ..string.char(95,105,110,102,105,110,105,116,101)_0xD8E0 =string.char(72,97,114,100)elseif _0x6BCA.JoinLastAct then
_0xBE66 = _0x909C ..string.char(95,108,101,118,101,108,95,54)_0xD8E0 = _0x6BCA.StoryDifficulty orstring.char(78,111,114,109,97,108)else
local _0x885E = tonumber(string.match(_0x6BCA.StoryAct orstring.char(49),string.char(37,100,43))) or 1
_0xBE66 = _0x909C ..string.char(95,108,101,118,101,108,95).. tostring(_0x885E)
end
if _0x6BCA.AutoFindMatchStory then
_0xBA98(_0xBE66)
return
end
local _0xBA70 = _0x9DDA:FindFirstChild(string.char(95,76,79,66,66,73,69,83))
local _0x2D51 = _0xBA70 and _0xBA70:FindFirstChild(string.char(83,116,111,114,121))
local _0x71ED = _0xD943(_0x2D51)
if _0x71ED and _0x71ED:FindFirstChild(string.char(112,114,105,109,97,114,121)) then
_0x31CF.LobbyJoining = true
task.spawn(function()
if (_0xFB27.Position - _0x71ED.primary.Position).Magnitude > 12 then
_0xFB27.CFrame = _0x71ED.primary.CFrame + Vector3.new(0, 3, 0)
task.wait(0.35)
end
pcall(function()
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121)) then
_0x35A6.request_join_lobby:InvokeServer(_0x71ED.Name)
end
task.wait(0.25)
local _0x56BF = false
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,111,99,107,95,108,101,118,101,108)) then
local _0x81D4 = _0x35A6.request_lock_level:InvokeServer(_0x71ED.Name, _0xBE66, _0x150F, _0xD8E0)
if _0x81D4 == true or _0x81D4 ==string.char(115,117,99,99,101,115,115)then
_0x56BF = true
elseif type(_0x81D4) ==string.char(116,97,98,108,101)then
if _0x81D4.lock == true or _0x81D4.success == true then
_0x56BF = true
elseif _0x81D4.lock ~= false and not _0x81D4.messages and not _0x81D4.error then
_0x56BF = true
end
end
if not _0x56BF and _0x71ED and _0x71ED:FindFirstChild(string.char(76,101,118,101,108)) and _0x71ED.Level.Value == _0xBE66 then
_0x56BF = true
end
end
if _0x56BF then
if _0x6BCA.WorldSkip and _0x6BCA.StoryAct ~=string.char(73,110,102,105,110,105,116,101)and _0x35A6:FindFirstChild(string.char(108,111,98,98,121,95,119,111,114,108,100,95,115,107,105,112)) then
task.wait(0.2)
_0x35A6.lobby_world_skip:InvokeServer(_0x71ED.Name)
end
task.wait(0.35)
_0x587E(_0x71ED)
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer(_0x71ED.Name)
end
else
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,101,97,118,101,95,108,111,98,98,121)) then
_0x35A6.request_leave_lobby:InvokeServer(_0x71ED.Name)
end
end
end)
task.wait(2.0)
_0x31CF.LobbyJoining = false
end)
return
end
end
if _0x6BCA.AutoJoinDailyChallenge or _0x6BCA.AutoFindMatchDailyChallenge then
if _0x6BCA.AutoFindMatchDailyChallenge then
_0xBA98(string.char(95,95,68,65,73,76,89,95,67,72,65,76,76,69,78,71,69))
return
end
local _0x7765 = _0x9DDA:FindFirstChild(string.char(95,67,72,65,76,76,69,78,71,69,83))
local _0x0E21 = _0x7765 and _0x7765:FindFirstChild(string.char(68,97,105,108,121,67,104,97,108,108,101,110,103,101))
local _0x71ED = _0xD943(_0x0E21)
if _0x71ED and _0x71ED:FindFirstChild(string.char(112,114,105,109,97,114,121)) then
_0x31CF.LobbyJoining = true
task.spawn(function()
if (_0xFB27.Position - _0x71ED.primary.Position).Magnitude > 12 then
_0xFB27.CFrame = _0x71ED.primary.CFrame + Vector3.new(0, 3, 0)
task.wait(0.4)
end
pcall(function()
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121)) then
_0x35A6.request_join_lobby:InvokeServer(_0x71ED.Name)
end
task.wait(0.3)
_0x587E(_0x71ED)
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer(_0x71ED.Name)
end
end)
task.wait(2.5)
_0x31CF.LobbyJoining = false
end)
return
end
end
if _0x6BCA.AutoJoinChallenge or _0x6BCA.AutoFindMatchChallenge then
if _0x6BCA.AutoFindMatchChallenge then
_0xBA98(string.char(95,95,78,79,82,77,65,76,95,67,72,65,76,76,69,78,71,69))
return
end
local _0x7765 = _0x9DDA:FindFirstChild(string.char(95,67,72,65,76,76,69,78,71,69,83))
local _0xD12A = _0x7765 and _0x7765:FindFirstChild(string.char(67,104,97,108,108,101,110,103,101,115))
local _0x71ED = _0xD943(_0xD12A)
if _0x71ED and _0x71ED:FindFirstChild(string.char(112,114,105,109,97,114,121)) then
_0x31CF.LobbyJoining = true
task.spawn(function()
if (_0xFB27.Position - _0x71ED.primary.Position).Magnitude > 12 then
_0xFB27.CFrame = _0x71ED.primary.CFrame + Vector3.new(0, 3, 0)
task.wait(0.4)
end
pcall(function()
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121)) then
_0x35A6.request_join_lobby:InvokeServer(_0x71ED.Name)
end
task.wait(0.3)
_0x587E(_0x71ED)
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer(_0x71ED.Name)
end
end)
task.wait(2.5)
_0x31CF.LobbyJoining = false
end)
return
end
end
if _0x6BCA.AutoJoinRaid or _0x6BCA.AutoFindMatchRaid then
local _0xA140 = _0x7355[_0x6BCA.RaidWorld] orstring.char(99,117,114,114,101,110,116,95,114,97,105,100)if _0xA140 ==string.char(99,117,114,114,101,110,116,95,114,97,105,100)then
pcall(function()
local _0x56E4 = _0x9DDA:FindFirstChild(string.char(95,82,65,73,68)) and _0x9DDA._RAID:FindFirstChild(string.char(95,68,65,84,65)) and _0x9DDA._RAID._DATA:FindFirstChild(string.char(99,117,114,114,101,110,116,95,114,97,105,100))
if _0x56E4 and _0x56E4.Value ~=""then
_0xA140 = _0x56E4.Value
else
_0xA140 =string.char(100,101,109,111,110,115,108,97,121,101,114,95,114,97,105,100,95,49)end
end)
end
local _0x885E = tonumber(string.match(_0x6BCA.RaidAct,string.char(37,100,43))) or 1
local _0x88FC = {
[string.char(119,101,115,116,95,99,105,116,121,95,102,114,105,101,122,97)] = true,
[string.char(101,110,116,101,114,116,97,105,110,109,101,110,116,95,100,105,115,116,114,105,99,116)] = true,
[string.char(107,97,105,95,112,108,97,110,101,116)] = true,
[string.char(109,111,114,105,111,104)] = true,
[string.char(117,99,104,105,104,97)] = true
}
local _0xA4C5 = _0xA140
if _0x88FC[_0xA140] then
_0xA4C5 = _0xA140 ..string.char(95,108,101,118,101,108,95).. tostring(_0x885E)
end
if _0x6BCA.AutoFindMatchRaid then
_0xBA98(_0xA4C5)
return
end
local _0x2700 = _0x9DDA:FindFirstChild(string.char(95,82,65,73,68)) and _0x9DDA._RAID:FindFirstChild(string.char(82,97,105,100))
local _0x71ED = _0xD943(_0x2700)
if _0x71ED and _0x71ED:FindFirstChild(string.char(112,114,105,109,97,114,121)) then
_0x31CF.LobbyJoining = true
task.spawn(function()
if (_0xFB27.Position - _0x71ED.primary.Position).Magnitude > 12 then
_0xFB27.CFrame = _0x71ED.primary.CFrame + Vector3.new(0, 3, 0)
task.wait(0.4)
end
pcall(function()
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121)) then
_0x35A6.request_join_lobby:InvokeServer(_0x71ED.Name)
end
task.wait(0.3)
local _0x56BF = false
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,111,99,107,95,108,101,118,101,108)) then
local _0x81D4 = _0x35A6.request_lock_level:InvokeServer(_0x71ED.Name, _0xA4C5, false,string.char(78,111,114,109,97,108))
_0x56BF = (_0x81D4 == true or _0x81D4 ==string.char(115,117,99,99,101,115,115)or (_0x71ED and _0x71ED:FindFirstChild(string.char(76,101,118,101,108)) and _0x71ED.Level.Value == _0xBE66))
end
if _0x56BF then
task.wait(0.25)
_0x587E(_0x71ED)
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer(_0x71ED.Name)
end
else
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,101,97,118,101,95,108,111,98,98,121)) then
_0x35A6.request_leave_lobby:InvokeServer(_0x71ED.Name)
end
end
end)
task.wait(2.5)
_0x31CF.LobbyJoining = false
end)
return
end
end
if _0x6BCA.AutoJoinMansion or _0x6BCA.AutoFindMatchMansion then
local _0x9007 = _0x6BCA.JoinLastMansionRoom and 100 or (tonumber(_0x6BCA.MansionRoom) or 1)
_0x9007 = math.clamp(_0x9007, 1, 100)
local _0x2D08 = _0x6BCA.MansionDifficulty orstring.char(72,97,114,100)if _0x6BCA.AutoFindMatchMansion then
_0xBA98(string.char(95,95,73,78,70,73,78,73,84,69,95,84,79,87,69,82,58).. tostring(_0x9007) ..string.char(58).. tostring(_0x2D08))
return
end
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,105,110,102,105,110,105,116,101,95,116,111,119,101,114)) then
pcall(function()
_0x35A6.request_start_infinite_tower:InvokeServer(_0x9007, _0x2D08)
end)
return
end
end
if _0x6BCA.AutoJoinArtifact and _0x6BCA.ArtifactJoinMode ==string.char(70,105,110,100,32,77,97,116,99,104)then
local _0xEA2E =string.char(97,114,116,105,102,97,99,116,95,117,115,111,112,112,95,116,115)pcall(function()
local _0xF962 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0xE78D = _0xF962.load_data(script,string.char(76,101,118,101,108,115))
if _0xE78D and _0xE78D[string.char(97,114,116,105,102,97,99,116,95,116,101,110,103,101,110,95,50)] and (_0xE78D[string.char(97,114,116,105,102,97,99,116,95,116,101,110,103,101,110,95,50)]._MATCHMAKING or _0xE78D[string.char(97,114,116,105,102,97,99,116,95,116,101,110,103,101,110,95,50)].Matchmaking) then
_0xEA2E =string.char(97,114,116,105,102,97,99,116,95,116,101,110,103,101,110,95,50)end
end)
_0xBA98(_0xEA2E)
return
end
if _0x6BCA.AutoJoinLegend or _0x6BCA.AutoFindMatchLegend then
local _0x1620 = _0xF734[_0x6BCA.LegendStage] orstring.char(99,108,111,118,101,114,95,108,101,103,101,110,100)local _0x885E = tonumber(string.match(_0x6BCA.LegendAct orstring.char(49),string.char(37,100,43))) or 1
local _0x22A2 = _0x1620 ..string.char(95).. tostring(_0x885E)
if _0x6BCA.AutoFindMatchLegend then
_0xBA98(_0x22A2)
return
end
local _0xBA70 = _0x9DDA:FindFirstChild(string.char(95,76,79,66,66,73,69,83))
local _0x2D51 = _0xBA70 and _0xBA70:FindFirstChild(string.char(83,116,111,114,121))
local _0x71ED = _0xD943(_0x2D51)
if _0x71ED and _0x71ED:FindFirstChild(string.char(112,114,105,109,97,114,121)) then
_0x31CF.LobbyJoining = true
task.spawn(function()
if (_0xFB27.Position - _0x71ED.primary.Position).Magnitude > 12 then
_0xFB27.CFrame = _0x71ED.primary.CFrame + Vector3.new(0, 3, 0)
task.wait(0.35)
end
pcall(function()
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,106,111,105,110,95,108,111,98,98,121)) then
_0x35A6.request_join_lobby:InvokeServer(_0x71ED.Name)
end
task.wait(0.25)
local _0x56BF = false
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,111,99,107,95,108,101,118,101,108)) then
local _0x81D4 = _0x35A6.request_lock_level:InvokeServer(_0x71ED.Name, _0x22A2, false,string.char(78,111,114,109,97,108))
_0x56BF = (_0x81D4 == true or _0x81D4 ==string.char(115,117,99,99,101,115,115))
end
if _0x56BF then
task.wait(0.25)
_0x587E(_0x71ED)
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,115,116,97,114,116,95,103,97,109,101)) then
_0x35A6.request_start_game:InvokeServer(_0x71ED.Name)
end
else
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,108,101,97,118,101,95,108,111,98,98,121)) then
_0x35A6.request_leave_lobby:InvokeServer(_0x71ED.Name)
end
end
end)
task.wait(2.0)
_0x31CF.LobbyJoining = false
end)
return
end
end
end
local _0x230E = function()
if not _0x733B() then return end
local _0x7D8B = _0x95D5()
if _0x6BCA.AutoClaimMapBoard and (_0x7D8B - (_0x31CF.LastMapBoardCheck or 0) > 4.0) then
_0x31CF.LastMapBoardCheck = _0x7D8B
pcall(function()
if _0x35A6:FindFirstChild(string.char(99,108,97,105,109,95,115,117,109,109,101,114,50,95,109,97,112,95,98,111,97,114,100,95,108,105,110,101,115)) then
_0x35A6.claim_summer2_map_board_lines:InvokeServer()
end
local _0x5999 = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if _0x5999 and _0x5999:FindFirstChild(string.char(83,117,109,109,101,114,72,117,110,116,77,97,112,115)) and _0x5999.SummerHuntMaps.Main:FindFirstChild(string.char(67,108,97,105,109)) then
if _0x5999.SummerHuntMaps.Main.Claim.Visible then
firesignal(_0x5999.SummerHuntMaps.Main.Claim.Activated)
pcall(function() firesignal(_0x5999.SummerHuntMaps.Main.Claim.MouseButton1Click) end)
end
end
end)
end
if _0x6BCA.AutoEventQuests and (_0x7D8B - (_0x31CF.LastEventQuestCheck or 0) > 4.0) then
_0x31CF.LastEventQuestCheck = _0x7D8B
pcall(function()
if _0x35A6:FindFirstChild(string.char(97,99,99,101,112,116,95,110,112,99,95,113,117,101,115,116)) then
_0x35A6.accept_npc_quest:InvokeServer(string.char(119,101,97,116,104,101,114,95,103,105,114,108))
_0x35A6.accept_npc_quest:InvokeServer(string.char(119,97,116,101,114,95,103,111,100,100,101,115,115))
_0x35A6.accept_npc_quest:InvokeServer(string.char(115,117,109,109,101,114,95,101,118,101,110,116))
end
if _0x35A6:FindFirstChild(string.char(114,101,100,101,101,109,95,113,117,101,115,116)) then
_0x35A6.redeem_quest:InvokeServer(string.char(115,117,109,109,101,114,95,101,118,101,110,116,95,49))
_0x35A6.redeem_quest:InvokeServer(string.char(115,117,109,109,101,114,95,101,118,101,110,116,95,50))
end
if _0x35A6:FindFirstChild(string.char(99,108,97,105,109,95,98,97,116,116,108,101,112,97,115,115,95,114,101,119,97,114,100,115)) then
_0x35A6.claim_battlepass_rewards:InvokeServer()
end
end)
end
if _0x6BCA.AutoBuyMerchant and (_0x7D8B - (_0x31CF.LastMerchantCheck or 0) > 5.0) then
_0x31CF.LastMerchantCheck = _0x7D8B
pcall(function()
local _0x77DC = nil
if _0x35A6:FindFirstChild(string.char(114,101,113,117,101,115,116,95,99,117,114,114,101,110,116,95,98,115,100,95,115,104,111,112)) then
_0x77DC = _0x35A6.request_current_bsd_shop:InvokeServer()
end
if _0x77DC and typeof(_0x77DC) ==string.char(116,97,98,108,101)then
local _0x0BB3 = 999999
local _0x63A7 = 999999
pcall(function()
local _0x5999 = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if _0x5999 and _0x5999:FindFirstChild(string.char(66,83,68,83,104,111,112)) then
local _0xB725 = _0x5999.BSDShop.Window:FindFirstChild(string.char(76,101,115,115,101,114,71,114,97,105,108,115)) or _0x5999.BSDShop.Window:FindFirstChild(string.char(65,109,111,117,110,116))
if _0xB725 and _0xB725.Text then
_0x0BB3 = tonumber(_0xB725.Text:match(string.char(37,100,43))) or _0x0BB3
end
end
end)
for _0xA1C3, itemInfo in pairs(_0x77DC) do
local _0xCF17 = itemInfo.Name or itemInfo.item_id or tostring(_0xA1C3)
local _0x86B9 = itemInfo.Cost or itemInfo.price or 0
local _0xC0D1 = itemInfo.Currency orstring.char(80,101,97,114,108,115)local _0xC47E = false
if _0x6BCA.MerchantItem ==string.char(65,108,108)or (_0x6BCA.MerchantItems and table.find(_0x6BCA.MerchantItems,string.char(65,108,108))) then
_0xC47E = true
elseif _0x6BCA.MerchantItem == _0xCF17 or (_0x6BCA.MerchantItems and table.find(_0x6BCA.MerchantItems, _0xCF17)) then
_0xC47E = true
end
if _0xC47E then
if _0xC0D1 ==string.char(71,101,109,115)and (_0x63A7 - _0x86B9) >= (_0x6BCA.KeepGems or 0) then
if _0x35A6:FindFirstChild(string.char(98,117,121,95,116,114,97,118,101,108,108,105,110,103,95,109,101,114,99,104,97,110,116,95,105,116,101,109)) then
_0x35A6.buy_travelling_merchant_item:InvokeServer(_0xA1C3)
elseif _0x35A6:FindFirstChild(string.char(98,117,121,95,98,115,100,95,115,104,111,112,95,105,116,101,109)) then
_0x35A6.buy_bsd_shop_item:InvokeServer(_0xA1C3)
end
elseif _0xC0D1 ~=string.char(71,101,109,115)and (_0x0BB3 - _0x86B9) >= (_0x6BCA.KeepSummerPearls or 0) then
if _0x35A6:FindFirstChild(string.char(98,117,121,95,116,114,97,118,101,108,108,105,110,103,95,109,101,114,99,104,97,110,116,95,105,116,101,109)) then
_0x35A6.buy_travelling_merchant_item:InvokeServer(_0xA1C3)
elseif _0x35A6:FindFirstChild(string.char(98,117,121,95,98,115,100,95,115,104,111,112,95,105,116,101,109)) then
_0x35A6.buy_bsd_shop_item:InvokeServer(_0xA1C3)
end
end
end
end
end
end)
end
end
local _0x9328 = function()
local _0x9B64 = _0x9DDA:FindFirstChild(string.char(95,68,65,84,65)) and _0x9DDA._DATA:FindFirstChild(string.char(82,111,103,117,101,108,105,107,101))
if _0x9B64 and _0x9B64:FindFirstChild(string.char(87,97,105,116,105,110,103,70,111,114,82,111,103,117,101,108,105,107,101,67,104,111,105,99,101)) and _0x9B64.WaitingForRoguelikeChoice.Value == true then
return true
end
local _0x5999 = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x1D70 = _0x5999 and _0x5999:FindFirstChild(string.char(67,97,114,100,83,101,108,101,99,116,82,111,103,117,101,108,105,107,101))
if _0x1D70 and _0x1D70.Enabled == true then
return true
end
return false
end
local _0x0108 = function()
if not _0x6BCA.AutoPickCards and not _0x6BCA.BestForEventCurrency then return end
if not _0x9328() then return end
local _0x7D8B = _0x95D5()
if _0x31CF.LastVotedRoundChoice and (_0x7D8B - (_0x31CF.LastVotedRoundTime or 0) < 3.5) then
return
end
local _0x5999 = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x1D70 = _0x5999 and _0x5999:FindFirstChild(string.char(67,97,114,100,83,101,108,101,99,116,82,111,103,117,101,108,105,107,101))
local _0x6A57 = _0x1D70 and _0x1D70:FindFirstChild(string.char(109,97,105,110)) and _0x1D70.main:FindFirstChild(string.char(112,105,99,107)) and _0x1D70.main.pick:FindFirstChild(string.char(105,110,110,101,114)) and _0x1D70.main.pick.inner:FindFirstChild(string.char(80,97,103,101,85,73))
if not _0x6A57 then return end
local _0x4A56 = {}
local _0xBA89 = false
for _0xFB8C, cardFrame in ipairs(_0x6A57:GetChildren()) do
if cardFrame:IsA(string.char(71,117,105,79,98,106,101,99,116)) and cardFrame.Name ~=string.char(85,73,76,105,115,116,76,97,121,111,117,116)and cardFrame.Name ~=string.char(67,111,110,102,105,103,117,114,97,116,105,111,110)then
local _0xF642 =""for _0x620A, _0xA9E2 in ipairs(cardFrame:GetDescendants()) do
if _0xA9E2:IsA(string.char(84,101,120,116,76,97,98,101,108)) and _0xA9E2.Text and #_0xA9E2.Text > 0 then
_0xF642 = _0xF642 ..string.char(32).. _0xA9E2.Text
end
end
local _0xD8A8 = _0xF642:lower()
local _0x81FA = 0
local _0xA342 = _0xF642:match(string.char(37,43,40,37,100,43,41,37,37,37,115,42,83,117,109,109,101,114)) or _0xF642:match(string.char(40,37,100,43,41,37,37,37,115,42,83,117,109,109,101,114)) or _0xF642:match(string.char(40,37,100,43,41,37,37,37,115,42,80,101,97,114,108,115)) or _0xF642:match(string.char(37,43,40,37,100,43,41,37,37,37,115,42,82,101,119,97,114,100))
if _0xA342 then
_0x81FA = tonumber(_0xA342) or 0
end
local _0x9F93 = string.find(_0xD8A8,string.char(112,104,121,115,105,99,97,108,32,114,101,115,105,115,116)) ~= nil
local _0x660D = string.find(_0xD8A8,string.char(109,97,103,105,99,32,114,101,115,105,115,116)) ~= nil
local _0xDA99 = _0x9F93 or _0x660D
if not _0xDA99 then
_0xBA89 = true
end
local _0xF70A = 0
local _0xA589 = {}
local _0x8616 = {
[string.char(97,116,116,97,99,107)] =string.char(97,116,116,97,99,107),
[string.char(97,116,116,97,99,107,32,100,97,109,97,103,101)] =string.char(97,116,116,97,99,107),
[string.char(114,97,110,103,101)] =string.char(114,97,110,103,101),
[string.char(99,111,111,108,100,111,119,110)] =string.char(99,111,111,108,100,111,119,110),
[string.char(99,114,105,116,32,99,104,97,110,99,101)] =string.char(99,114,105,116),
[string.char(112,104,121,115,32,99,114,105,116,32,99,104,97,110,99,101)] =string.char(112,104,121,115,32,99,114,105,116),
[string.char(109,97,103,105,99,32,99,114,105,116,32,99,104,97,110,99,101)] =string.char(109,97,103,105,99,32,99,114,105,116),
[string.char(112,104,121,115,32,100,97,109,97,103,101)] =string.char(112,104,121,115,32,100,97,109,97,103,101),
[string.char(109,97,103,105,99,32,100,97,109,97,103,101)] =string.char(109,97,103,105,99,32,100,97,109,97,103,101),
[string.char(98,111,115,115,32,100,97,109,97,103,101)] =string.char(98,111,115,115,32,100,97,109,97,103,101),
[string.char(100,97,109,97,103,101,32,118,115,32,102,108,121,105,110,103)] =string.char(102,108,121,105,110,103),
[string.char(115,117,109,109,101,114,32,112,101,97,114,108,115)] =string.char(112,101,97,114,108),
[string.char(109,111,110,101,121,32,40,194,165,41)] =string.char(194,165),
[string.char(109,111,110,101,121)] =string.char(194,165),
[string.char(115,101,99,114,101,116,32,100,114,111,112,32,114,97,116,101)] =string.char(115,101,99,114,101,116),
[string.char(115,101,99,114,101,116,32,100,114,111,112)] =string.char(115,101,99,114,101,116),
[string.char(115,116,97,114,32,103,111,108,101,109,32,99,104,97,110,99,101)] =string.char(103,111,108,101,109),
[string.char(98,108,101,115,115,105,110,103,115)] =string.char(98,108,101,115,115,105,110,103)}
local _0x67B6 = _0x6BCA.TakeCardsPriority or {}
_0x31CF.TakenCardsCount = _0x31CF.TakenCardsCount or {}
for i, _0x0245 in ipairs(_0x67B6) do
local _0x81C7 = type(_0x0245) ==string.char(116,97,98,108,101)and _0x0245.name or tostring(_0x0245)
local _0x7928 = type(_0x0245) ==string.char(116,97,98,108,101)and (tonumber(_0x0245.limit) or 0) or 0
local _0x03E2 = _0x8616[_0x81C7:lower()] or _0x81C7:lower()
if string.find(_0xD8A8, _0x03E2) then
table.insert(_0xA589, _0x81C7)
local _0x39AD = _0x31CF.TakenCardsCount[_0x81C7] or 0
if _0x7928 > 0 and _0x39AD >= _0x7928 then
_0xF70A = math.max(_0xF70A, 10)
else
local _0xBCFF = 1000 - i * 50
if _0xBCFF > _0xF70A then
_0xF70A = _0xBCFF
end
end
end
end
local _0x5733 = 0
local _0xBAA7 = {}
local _0xAC73 = {
[string.char(112,104,121,115,105,99,97,108,32,114,101,115,105,115,116)] =string.char(112,104,121,115,105,99,97,108,32,114,101,115,105,115,116),
[string.char(109,97,103,105,99,32,114,101,115,105,115,116)] =string.char(109,97,103,105,99,32,114,101,115,105,115,116),
[string.char(101,110,101,109,121,32,104,101,97,108,116,104)] =string.char(104,101,97,108,116,104),
[string.char(101,110,101,109,121,32,115,112,101,101,100)] =string.char(101,110,101,109,121,32,115,112,101,101,100),
[string.char(101,110,101,109,121,32,114,101,103,101,110)] =string.char(114,101,103,101,110),
[string.char(101,110,101,109,121,32,115,104,105,101,108,100)] =string.char(115,104,105,101,108,100),
[string.char(101,120,112,108,111,115,105,118,101,32,100,101,97,116,104,115)] =string.char(101,120,112,108,111,115,105,118,101),
[string.char(98,117,114,115,116,32,101,110,101,109,121,32,115,112,101,101,100)] =string.char(98,117,114,115,116),
[string.char(110,101,119,32,112,97,116,104,115)] =string.char(110,101,119,32,112,97,116,104),
[string.char(112,108,97,99,101,109,101,110,116,47,117,112,103,114,97,100,101,32,99,111,115,116)] =string.char(99,111,115,116),
[string.char(101,110,101,109,121,32,102,108,121,105,110,103,32,99,104,97,110,99,101)] =string.char(102,108,121,105,110,103,32,99,104,97,110,99,101),
[string.char(102,108,121,101,114,115,32,115,111,97,114,105,110,103)] =string.char(115,111,97,114,105,110,103),
[string.char(101,110,101,109,121,32,112,97,115,115,105,118,101,115)] =string.char(112,97,115,115,105,118,101),
[string.char(108,105,103,104,116,110,105,110,103,32,115,116,114,105,107,101,115)] =string.char(108,105,103,104,116,110,105,110,103),
[string.char(99,117,114,115,101,115)] =string.char(99,117,114,115,101)}
local _0x4559 = _0x6BCA.AvoidCardsPriority or {}
_0x31CF.AvoidedCardsCount = _0x31CF.AvoidedCardsCount or {}
for i, _0x0245 in ipairs(_0x4559) do
local _0x81C7 = type(_0x0245) ==string.char(116,97,98,108,101)and _0x0245.name or tostring(_0x0245)
local _0x7928 = type(_0x0245) ==string.char(116,97,98,108,101)and (tonumber(_0x0245.limit) or 0) or 0
local _0x03E2 = _0xAC73[_0x81C7:lower()] or _0x81C7:lower()
if string.find(_0xD8A8, _0x03E2) then
table.insert(_0xBAA7, _0x81C7)
local _0xBC43 = _0x31CF.AvoidedCardsCount[_0x81C7] or 0
if _0x7928 == 0 or _0xBC43 < _0x7928 then
_0x5733 = _0x5733 + (5000 - i * 100)
end
end
end
table.insert(_0x4A56, {
_0x7490 = cardFrame,
_0x2278 = cardFrame.Name,
_0x27C9 = _0xFB8C,
_0x81FA = _0x81FA,
_0xDA99 = _0xDA99,
_0xF70A = _0xF70A,
_0x5733 = _0x5733,
hasAvoidTrait = (_0x5733 > 0),
netScore = _0xF70A - _0x5733,
matchedTakes = _0xA589,
matchedAvoids = _0xBAA7
})
end
end
if #_0x4A56 == 0 then return end
local _0x600C = false
for _0x620A, _0x4CAE in ipairs(_0x4A56) do
if not _0x4CAE.hasResist and not _0x4CAE.hasAvoidTrait then
_0x600C = true
break
end
end
local _0xFFA1 = nil
if _0x6BCA.BestForEventCurrency then
table.sort(_0x4A56, function(_0x3C0B, _0x37AA)
if _0x600C then
local _0x4C06 = _0x3C0B.hasResist or _0x3C0B.hasAvoidTrait
local _0xA16C = _0x37AA.hasResist or _0x37AA.hasAvoidTrait
if _0x4C06 and not _0xA16C then return false end
if not _0x4C06 and _0xA16C then return true end
elseif _0xBA89 then
if _0x3C0B.hasResist and not _0x37AA.hasResist then return false end
if not _0x3C0B.hasResist and _0x37AA.hasResist then return true end
end
if _0x3C0B.pearlBonus ~= _0x37AA.pearlBonus then
return _0x3C0B.pearlBonus > _0x37AA.pearlBonus
end
return _0x3C0B.netScore > _0x37AA.netScore
end)
_0xFFA1 = _0x4A56[1]
else
table.sort(_0x4A56, function(_0x3C0B, _0x37AA)
if _0x600C then
local _0x4C06 = _0x3C0B.hasResist or _0x3C0B.hasAvoidTrait
local _0xA16C = _0x37AA.hasResist or _0x37AA.hasAvoidTrait
if _0x4C06 and not _0xA16C then return false end
if not _0x4C06 and _0xA16C then return true end
end
return _0x3C0B.netScore > _0x37AA.netScore
end)
_0xFFA1 = _0x4A56[1]
end
if _0xFFA1 and _0xFFA1.frame then
local _0x45DB = _0xFFA1.frame
local _0x23C0 = tostring(_0xFFA1.key or _0xFFA1.index orstring.char(49))
_0x31CF.LastVotedRoundChoice = _0x23C0
_0x31CF.LastVotedRoundTime = _0x95D5()
if _0xFFA1.matchedTakes then
for _0x620A, tName in ipairs(_0xFFA1.matchedTakes) do
_0x31CF.TakenCardsCount[tName] = (_0x31CF.TakenCardsCount[tName] or 0) + 1
end
end
if _0xFFA1.matchedAvoids then
for _0x620A, aName in ipairs(_0xFFA1.matchedAvoids) do
_0x31CF.AvoidedCardsCount[aName] = (_0x31CF.AvoidedCardsCount[aName] or 0) + 1
end
end
pcall(function()
local _0x4BD3 = require(game.ReplicatedStorage.src.Loader)
local _0x387F = _0x4BD3.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
if _0x387F and _0x387F.roguelike_select_ui then
_0x387F.roguelike_select_ui:_vote(_0x23C0)
end
end)
pcall(function()
local _0x4BD3 = require(game.ReplicatedStorage.src.Loader)
local _0x9C5A = _0x4BD3.load_client_service(nil,string.char(69,110,100,112,111,105,110,116,115,67,108,105,101,110,116))
if _0x9C5A and _0x9C5A.invoke_server then
_0x9C5A.invoke_server(string.char(115,101,108,101,99,116,95,114,111,103,117,101,108,105,107,101,95,111,112,116,105,111,110), _0x23C0)
end
end)
pcall(function()
if _0x35A6 and _0x35A6:FindFirstChild(string.char(115,101,108,101,99,116,95,114,111,103,117,101,108,105,107,101,95,111,112,116,105,111,110)) then
_0x35A6.select_roguelike_option:InvokeServer(_0x23C0)
end
end)
pcall(function()
if _0x35A6 and _0x35A6:FindFirstChild(string.char(115,101,108,101,99,116,95,114,111,103,117,101,108,105,107,101,95,111,112,116,105,111,110)) and tonumber(_0x23C0) then
_0x35A6.select_roguelike_option:InvokeServer(tonumber(_0x23C0))
end
end)
local _0xC519 = _0x45DB:IsA(string.char(71,117,105,66,117,116,116,111,110)) and _0x45DB or _0x45DB:FindFirstChildWhichIsA(string.char(71,117,105,66,117,116,116,111,110), true)
if _0xC519 then
pcall(function() firesignal(_0xC519.Activated) end)
pcall(function() firesignal(_0xC519.MouseButton1Click) end)
end
local _0xE251 = _0x1D70.main:FindFirstChild(string.char(66,111,116,116,111,109)) and _0x1D70.main.Bottom:FindFirstChild(string.char(83,101,108,101,99,116))
if _0xE251 then
pcall(function() firesignal(_0xE251.Activated) end)
pcall(function() firesignal(_0xE251.MouseButton1Click) end)
end
pcall(function()
_0x1D70.Enabled = false
local _0x4BD3 = require(game.ReplicatedStorage.src.Loader)
local _0x387F = _0x4BD3.load_client_service(nil,string.char(71,85,73,83,101,114,118,105,99,101))
if _0x387F and _0x387F.roguelike_select_ui then
_0x387F.roguelike_select_ui:hide()
end
end)
end
end
local _0x7506 = function()
if _0x733B() then
_0x31CF.MatchStartTime = nil
_0x31CF.TakenCardsCount = nil
_0x31CF.AvoidedCardsCount = nil
return
end
if not _0x31CF.MatchStartTime then
_0x31CF.MatchStartTime = _0x95D5()
_0x31CF.TakenCardsCount = {}
_0x31CF.AvoidedCardsCount = {}
end
local _0x7D8B = _0x95D5()
if _0x6BCA.SummerLeaveLowLevel and (_0x7D8B - (_0x31CF.LastLowLevelCheck or 0) > 3.0) then
_0x31CF.LastLowLevelCheck = _0x7D8B
local _0x29DC = 0
local _0x4263 = _0x6BCA.SummerLowLevelUnder or 10
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x6B3F ~= _0xD5C8 then
local _0xCF8A = 999
pcall(function()
if _0x6B3F:FindFirstChild(string.char(108,101,97,100,101,114,115,116,97,116,115)) and _0x6B3F.leaderstats:FindFirstChild(string.char(76,101,118,101,108)) then
_0xCF8A = _0x6B3F.leaderstats.Level.Value
elseif _0x6B3F:FindFirstChild(string.char(95,108,101,118,101,108)) then
_0xCF8A = _0x6B3F._level.Value
end
end)
if _0xCF8A < _0x4263 then
_0x29DC = _0x29DC + 1
end
end
end
if _0x29DC >= (_0x6BCA.SummerLeaveWhenFound or 1) then
pcall(function()
TeleportService:Teleport(8304191830)
end)
return
end
end
if _0x6BCA.SummerLeaveFewPlayers and (_0x7D8B - _0x31CF.MatchStartTime > 20) and (_0x7D8B - (_0x31CF.LastFewPlayersCheck or 0) > 3.0) then
_0x31CF.LastFewPlayersCheck = _0x7D8B
local _0x1C81 = #_0x69F1:GetPlayers()
if _0x1C81 < (_0x6BCA.SummerLeaveUnder or 5) then
pcall(function()
TeleportService:Teleport(8304191830)
end)
return
end
end
if (_0x6BCA.AutoPickCards or _0x6BCA.BestForEventCurrency) and (_0x7D8B - (_0x31CF.LastCardCheck or 0) > 0.8) then
_0x31CF.LastCardCheck = _0x7D8B
if _0x9328() then
pcall(_0x0108)
else
_0x31CF.LastVotedRoundChoice = nil
end
end
if _0x6BCA.AutoClaimMapBoard and (_0x7D8B - (_0x31CF.LastMapBoardCheck or 0) > 5.0) then
_0x31CF.LastMapBoardCheck = _0x7D8B
pcall(function()
if _0x35A6:FindFirstChild(string.char(99,108,97,105,109,95,115,117,109,109,101,114,50,95,109,97,112,95,98,111,97,114,100,95,108,105,110,101,115)) then
_0x35A6.claim_summer2_map_board_lines:InvokeServer()
end
end)
end
end
local _0xFF7B = {}
local _0xAA31 = {}
local _0x4083 = true
getgenv().AJ_HUB_BUFF_STOP = function()
_0x4083 = false
end
local function _0x7F92()
local _0xBE1D = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if not _0xBE1D then return 0 end
local _0x5E52 = 0
local function _0x0B84(str)
if not str or str ==""then return end
local _0x8B3B = string.match(str,string.char(40,91,37,43,37,45,93,63,37,100,43,37,46,63,37,100,42,41,37,37,37,115,42,91,67,99,93,91,79,111,93,91,79,111,93,91,76,108,93,91,68,100,93,91,79,111,93,91,87,119,93,91,78,110,93))
if _0x8B3B then
local _0x22AE = tonumber(_0x8B3B)
if _0x22AE and _0x22AE > _0x5E52 then _0x5E52 = _0x22AE end
end
local _0x82EF = string.match(str,string.char(91,67,99,93,91,79,111,93,91,79,111,93,91,76,108,93,91,68,100,93,91,79,111,93,91,87,119,93,91,78,110,93,91,37,115,37,119,93,42,58,37,115,42,40,91,37,43,37,45,93,63,37,100,43,37,46,63,37,100,42,41,37,37))
if _0x82EF then
local _0x22AE = tonumber(_0x82EF)
if _0x22AE and _0x22AE > _0x5E52 then _0x5E52 = _0x22AE end
end
local _0x2134 = string.match(str,string.char(91,67,99,93,91,79,111,93,91,79,111,93,91,76,108,93,91,68,100,93,91,79,111,93,91,87,119,93,91,78,110,93,91,37,115,37,119,93,42,37,115,43,40,91,37,43,37,45,93,63,37,100,43,37,46,63,37,100,42,41,37,37))
if _0x2134 then
local _0x22AE = tonumber(_0x2134)
if _0x22AE and _0x22AE > _0x5E52 then _0x5E52 = _0x22AE end
end
local _0xC21F = string.match(str,string.char(40,91,37,43,37,45,93,63,37,100,43,37,46,63,37,100,42,41,37,37,37,115,42,91,67,99,93,91,68,100,93))
if _0xC21F then
local _0x22AE = tonumber(_0xC21F)
if _0x22AE and _0x22AE > _0x5E52 then _0x5E52 = _0x22AE end
end
end
local _0x2E0D = _0xBE1D:FindFirstChild(string.char(71,97,109,101,76,101,118,101,108,73,110,102,111))
if _0x2E0D then
for _0x620A, desc in ipairs(_0x2E0D:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0x0B84(desc.Text)
end
end
end
if _0x5E52 == 0 then
local _0xBA96 = {
_0xBE1D:FindFirstChild(string.char(71,97,109,101,76,101,118,101,108)),
_0xBE1D:FindFirstChild(string.char(76,101,118,101,108,73,110,102,111)),
_0xBE1D:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115)),
}
for _0x620A, _0x4CAE in ipairs(_0xBA96) do
if _0x4CAE then
for _0x620A, desc in ipairs(_0x4CAE:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
_0x0B84(desc.Text)
end
end
if _0x5E52 > 0 then break end
end
end
end
return _0x5E52
end
local function _0xA008(unit)
if not unit or not unit.Parent then return false end
local _0x0421 = _0xD5C8
if not _0x0421 then return false end
local _0x80CA =string.char(112,108,97,121,101,114,95,117,110,105,116,115,58).. tostring(_0x0421.UserId)
if _0x054E:HasTag(unit, _0x80CA) then
return true
end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 then
local _0x983E = _0x3F52:FindFirstChild(string.char(112,108,97,121,101,114))
if _0x983E and _0x983E.Value then
if _0x983E.Value == _0x0421 then return true end
if typeof(_0x983E.Value) ==string.char(73,110,115,116,97,110,99,101)and _0x983E.Value:IsA(string.char(80,108,97,121,101,114)) and _0x983E.Value.Name == _0x0421.Name then return true end
if typeof(_0x983E.Value) ==string.char(115,116,114,105,110,103)and _0x983E.Value == _0x0421.Name then return true end
end
end
local _0x3DF7 = unit:GetAttribute(string.char(111,119,110,101,114)) or unit:GetAttribute(string.char(112,108,97,121,101,114)) or unit:GetAttribute(string.char(111,119,110,101,114,95,105,100))
if _0x3DF7 and (_0x3DF7 == _0x0421.UserId or _0x3DF7 == _0x0421.Name) then
return true
end
return false
end
local function _0xA8D5(unitKey)
local _0xAE1C = {}
local _0xBB64 = _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83))
if not _0xBB64 then
return _0xAE1C
end
for _0x620A, unit in ipairs(_0xBB64:GetChildren()) do
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if _0x3F52 and _0x3F52:FindFirstChild(string.char(105,100)) and string.find(string.lower(_0x3F52.id.Value), string.lower(unitKey)) then
if _0xA008(unit) then
table.insert(_0xAE1C, unit)
end
end
end
table.sort(_0xAE1C, function(_0x3C0B, _0x37AA)
local _0x9B37 = _0x3C0B:GetAttribute(string.char(95,83,80,65,87,78,95,85,78,73,84,95,85,85,73,68)) or 0
local _0x4EBB = _0x37AA:GetAttribute(string.char(95,83,80,65,87,78,95,85,78,73,84,95,85,85,73,68)) or 0
if _0x9B37 ~= _0x4EBB then
return _0x9B37 < _0x4EBB
end
return tostring(_0x3C0B) < tostring(_0x37AA)
end)
return _0xAE1C
end
local function _0x12CE(unit)
if not unit or not unit.Parent or not unit:FindFirstChild(string.char(95,115,116,97,116,115)) then
return 63.62
end
local _0x3F52 = unit._stats
local _0xCC42 = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107,95,99,111,111,108,100,111,119,110)) and _0x3F52.active_attack_cooldown.Value or 63.62
if _0xCC42 <= 0 then _0xCC42 = 63.62 end
return _0xCC42
end
local function _0xC184(unit)
if not unit or not unit.Parent or not unit:FindFirstChild(string.char(95,115,116,97,116,115)) then
return 9999, false, 63.62
end
local _0x3F52 = unit._stats
local _0x64C3 = _0x12CE(unit)
local _0x570C = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107)) and _0x3F52.active_attack.Value or""local _0x8345, _0xBE65, _0xCBC5, _0x799C = pcall(function()
local _0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0x4450 = _0x4BD3.load_client_service(nil,string.char(65,116,116,97,99,107,115,82,101,112,108,105,99,97,116,101))
if _0x4450 and _0x4450.get_current_active_attack_cooldown then
local _0x8FDF, _0x92AD, _0xF68E = _0x4450.get_current_active_attack_cooldown(unit, _0x570C)
return _0x8FDF, _0x92AD, _0xF68E
end
end)
if _0x8345 and (_0xCBC5 == true or (_0xBE65 and _0xBE65 <= 0.05)) then
return 0, true, _0x799C or _0x64C3
end
if _0x8345 and _0xBE65 and type(_0xBE65) ==string.char(110,117,109,98,101,114)and _0xBE65 > 0 then
return _0xBE65, false, _0x799C or _0x64C3
end
local _0x8B56 = _0x95D5()
local _0x800D = _0xFF7B[unit] or 0
local _0xA762 = 0
if _0x800D > 0 then
_0xA762 = _0x64C3 - (_0x8B56 - _0x800D)
end
local _0xDA59 = _0x3F52:FindFirstChild(string.char(108,97,115,116,95,97,99,116,105,118,101,95,99,97,115,116)) and _0x3F52.last_active_cast.Value or -100000000
local _0x4E9E = 0
if _0xDA59 > 0 then
_0x4E9E = _0x64C3 - (_0x8B56 - _0xDA59)
end
local _0x8985 = math.max(_0xA762, _0x4E9E)
local _0x9D21 = _0x8985 <= 0.05
return math.max(_0x8985, 0), _0x9D21, _0x64C3
end
local function _0x06B8(unit)
if not unit or not unit.Parent then return false,string.char(110,111,95,117,110,105,116)end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if not _0x3F52 then return false,string.char(110,111,95,115,116,97,116,115)end
local _0xD925 = _0x3F52:FindFirstChild(string.char(117,110,105,116,95,115,116,117,110,110,101,100)) and _0x3F52.unit_stunned.Value or 0
if _0xD925 > 0 then return false,string.char(115,116,117,110,110,101,100)end
local _0x9FE3 = _0x3F52:FindFirstChild(string.char(102,114,111,122,101,110)) and _0x3F52.frozen.Value or false
if _0x9FE3 then return false,string.char(102,114,111,122,101,110)end
local _0x500E = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,113,117,101,117,101,100,95,111,114,95,117,115,105,110,103)) and _0x3F52.active_queued_or_using.Value or false
if _0x500E then return false,string.char(117,115,105,110,103)end
local _0x1BC4, _0xC05A = _0xC184(unit)
if not _0xC05A and _0x1BC4 > 0.1 then
return false,string.char(99,111,111,108,100,111,119,110)end
local _0x10A5 = _0xAA31[unit] or 0
if (_0x95D5() - _0x10A5) < 0.4 then
return false,string.char(116,104,114,111,116,116,108,101,100)end
return true,string.char(114,101,97,100,121)end
local function _0xAB0C(unit)
if not unit or not unit.Parent or not unit:FindFirstChild(string.char(95,115,116,97,116,115)) then
return false
end
_0xAA31[unit] = _0x95D5()
local _0x026E = false
local _0x9C5A = _0xF5ED()
if _0x9C5A and _0x9C5A.invoke_server then
local _0xCA46, _0x81D4 = pcall(function()
return _0x9C5A.invoke_server(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107), unit)
end)
if _0xCA46 and (_0x81D4 == true or (_0x81D4 ~= false and _0x81D4 ~= nil and type(_0x81D4) ~=string.char(115,116,114,105,110,103))) then
_0x026E = true
end
end
if not _0x026E then
if _0x35A6:FindFirstChild(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107)) then
local _0xCA46, _0x81D4 = pcall(function()
return _0x35A6.use_active_attack:InvokeServer(unit)
end)
if _0xCA46 and (_0x81D4 == true or (_0x81D4 ~= false and _0x81D4 ~= nil and type(_0x81D4) ~=string.char(115,116,114,105,110,103))) then
_0x026E = true
end
end
end
if _0x026E then
_0xFF7B[unit] = _0x95D5()
end
return _0x026E
end
local _0xE464 = {}
local function _0x5D4B(unit)
local _0x7A17 = unit and (unit:GetAttribute(string.char(95,83,80,65,87,78,95,85,78,73,84,95,85,85,73,68)) or unit.Name)
if _0x7A17 and _0xE464[_0x7A17] then
return _0xE464[_0x7A17]
end
local _0x3F52 = unit and unit:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x64C3 = _0x12CE(unit)
local _0xD6A1 = _0x3F52 and _0x3F52:FindFirstChild(string.char(97,116,116,97,99,107,95,99,111,111,108,100,111,119,110)) and _0x3F52.attack_cooldown.Value or 15
local _0xC6C9 = math.floor(_0xD6A1 % 10)
local _0xAD7F = (_0xC6C9 >= 3 and _0xC6C9 <= 8) and _0xC6C9 or 4
if _0x64C3 > 60 and (_0x64C3 - 60 + 1) > _0xAD7F then
_0xAD7F = _0x64C3 - 60 + 1
end
if _0x7A17 then
_0xE464[_0x7A17] = _0xAD7F
end
return _0xAD7F
end
local function _0xDBB0(unit, maxWaitSec)
local _0xCF1D = _0x95D5() + (maxWaitSec or 90)
while _0x4083 and _0x95D5() < _0xCF1D do
if _0x733B() then return false end
if not unit or not unit.Parent then return false end
local _0xCA46, _0x958C = _0x06B8(unit)
if _0xCA46 then
return true
end
local _0x1BC4 = _0xC184(unit)
task.wait(math.clamp(_0x1BC4, 0.15, 0.5))
end
return false
end
local function _0x7AF2(unit, maxWaitSec)
if not _0xDBB0(unit, maxWaitSec or 90) then
return false
end
local _0xCF1D = _0x95D5() + 8.0
while _0x4083 and _0x95D5() < _0xCF1D do
if _0x733B() then return false end
if not unit or not unit.Parent then return false end
local _0xCA46 = _0x06B8(unit)
if _0xCA46 then
if _0xAB0C(unit) then
return true
end
end
task.wait(0.4)
end
return false
end
local _0x01AC = function(groupKey, isEnabledFn)
task.spawn(function()
local _0x23F7
local function _0xD645()
if _0x23F7 then
pcall(task.cancel, _0x23F7)
_0x23F7 = nil
end
end
while _0x4083 do
if _0x733B() or not isEnabledFn() then
_0xD645()
task.wait(1)
else
local _0x419C = _0xA8D5(groupKey)
if #_0x419C < 4 then
_0xD645()
task.wait(1)
else
if not _0x23F7 or coroutine.status(_0x23F7) ==string.char(100,101,97,100)then
_0x23F7 = task.spawn(function()do
local _0xAB3C = _0xA8D5(groupKey)
if #_0xAB3C >= 4 then
local _0x9D32 = false
for _0x620A, _0xB417 in ipairs(_0xAB3C) do
local _0x620A, _0x9D21 = _0xC184(_0xB417)
if not _0x9D21 then
_0x9D32 = true
break
end
end
if not _0x9D32 thenwhile _0x4083 do
if _0x733B() or not isEnabledFn() then return end
local _0x3EEE = _0xA8D5(groupKey)
if #_0x3EEE < 4 then return end
local _0x620A, _0x3165 = _0xC184(_0x3EEE[1])
local _0x620A, _0x73C1 = _0xC184(_0x3EEE[2])
if _0x3165 and _0x73C1 then break end
task.wait(0.5)
end
end
end
end
while _0x4083 do
if _0x733B() or not isEnabledFn() then return end
local _0xAB3C = _0xA8D5(groupKey)
if #_0xAB3C < 4 then return end
local _0x88BC, _0x9D3C, _0x1058, _0x3F43 = _0xAB3C[1], _0xAB3C[2], _0xAB3C[3], _0xAB3C[4]
local _0xAD7F = _0x5D4B(_0x88BC)
local _0xBC60 = math.max(_0x12CE(_0x88BC) + 15, 75)local _0x3165 = _0x7AF2(_0x88BC, _0xBC60)
local _0xB4D7 = _0x95D5()local _0x0A5A = math.max((_0xB4D7 + _0xAD7F) - _0x95D5(), 0)
if _0x0A5A > 0 then task.wait(_0x0A5A) end
if not _0x4083 or _0x733B() or not isEnabledFn() then return end
local _0x73C1 = _0x7AF2(_0x9D3C, _0xBC60)
local _0x4FC1 = _0x73C1 and _0x95D5() or (_0xB4D7 + _0xAD7F)local _0xB6BC = math.max((_0xB4D7 + 30) - _0x95D5(), 0)
if _0xB6BC > 0 then task.wait(_0xB6BC) end
if not _0x4083 or _0x733B() or not isEnabledFn() then return end
local _0x9DDB = _0x7AF2(_0x1058, _0xBC60)
local _0x9022 = _0x9DDB and _0x95D5() or (_0xB4D7 + 30)local _0xAECF = math.max((_0x4FC1 + 30) - _0x95D5(), 0)
if _0xAECF > 0 then task.wait(_0xAECF) end
if not _0x4083 or _0x733B() or not isEnabledFn() then return end
local _0xAA63 = _0x7AF2(_0x3F43, _0xBC60)
local _0xF6FA = _0xAA63 and _0x95D5() or (_0x4FC1 + 30)local _0x003E = math.max((_0x9022 + 30) - _0x95D5(), 0)
if _0x003E > 0 then
task.wait(_0x003E)
end
end
end)
else
local _0xAB3C = _0xA8D5(groupKey)
if #_0xAB3C < 4 then
_0xD645()
end
task.wait(0.5)
end
end
end
end
_0xD645()
end)
end
_0x01AC(string.char(119,101,110,100,121), function() return _0x6BCA.AutoBuffWendy end)
_0x01AC(string.char(101,114,119,105,110), function() return _0x6BCA.AutoBuffCommander end)
_0x01AC(string.char(108,101,97,102,121), function() return _0x6BCA.AutoBuffWendy or _0x6BCA.AutoBuffCommander end)
local _0xD483 = true
local _0x9C5D = {}
local function _0xC792()
local _0xAE1C = {}
local _0xBB64 = _0x9DDA:FindFirstChild(string.char(95,85,78,73,84,83))
if not _0xBB64 then return _0xAE1C end
for _0x620A, unit in ipairs(_0xBB64:GetChildren()) do
if _0xC89F(unit) and _0xA008(unit) then
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x4E43 = _0x3F52 and _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107)) and _0x3F52.active_attack.Value
if _0x4E43 and _0x4E43 ~=""and _0x4E43 ~=string.char(110,105,108)then
table.insert(_0xAE1C, unit)
end
end
end
table.sort(_0xAE1C, function(_0x3C0B, _0x37AA)
local _0x9B37 = _0x3C0B:GetAttribute(string.char(95,83,80,65,87,78,95,85,78,73,84,95,85,85,73,68)) or 0
local _0x4EBB = _0x37AA:GetAttribute(string.char(95,83,80,65,87,78,95,85,78,73,84,95,85,85,73,68)) or 0
if _0x9B37 ~= _0x4EBB then
return _0x9B37 < _0x4EBB
end
return tostring(_0x3C0B) < tostring(_0x37AA)
end)
return _0xAE1C
end
local function _0xFF10(unit)
if not unit or not unit.Parent then return 5.0 end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x002E = _0x3F52 and _0x3F52:FindFirstChild(string.char(117,112,103,114,97,100,101)) and _0x3F52.upgrade.Value or 0
return (_0x002E >= 7) and 5.0 or 4.0
end
local function _0xF302(unit)
if not unit or not unit.Parent then return 9999 end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if not _0x3F52 then return 9999 end
local _0x3AA5 = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107,95,99,111,111,108,100,111,119,110)) and _0x3F52.active_attack_cooldown.Value or 15
local _0x2F2B = _0x7F92 and _0x7F92() or 0
local _0x64C3 = math.max(_0x3AA5, _0x3AA5 * (1 + (math.max(_0x2F2B, 0) / 100)))
local _0x2A14 = _0x3F52:FindFirstChild(string.char(108,97,115,116,95,97,99,116,105,118,101,95,99,97,115,116)) and _0x3F52.last_active_cast.Value or -100000000
local _0x8DFA = _0x9C5D[unit] or 0
local _0x7028 = math.max(_0x2A14, _0x8DFA)
local _0x8B56 = _0x95D5()
if _0x7028 > 0 then
return math.max(0, _0x64C3 - (_0x8B56 - _0x7028))
end
return 0
end
local function _0x71CC(unit)
if not unit or not unit.Parent then return false,string.char(110,111,95,117,110,105,116)end
local _0x3F52 = unit:FindFirstChild(string.char(95,115,116,97,116,115))
if not _0x3F52 then return false,string.char(110,111,95,115,116,97,116,115)end
local _0x4E43 = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,97,116,116,97,99,107)) and _0x3F52.active_attack.Value
if not _0x4E43 or _0x4E43 ==""or _0x4E43 ==string.char(110,105,108)then return false,string.char(110,111,95,97,99,116,105,118,101)end
local _0xD925 = _0x3F52:FindFirstChild(string.char(117,110,105,116,95,115,116,117,110,110,101,100)) and _0x3F52.unit_stunned.Value or 0
if _0xD925 > 0 then return false,string.char(115,116,117,110,110,101,100)end
local _0x9FE3 = _0x3F52:FindFirstChild(string.char(102,114,111,122,101,110)) and _0x3F52.frozen.Value or false
if _0x9FE3 then return false,string.char(102,114,111,122,101,110)end
local _0x500E = _0x3F52:FindFirstChild(string.char(97,99,116,105,118,101,95,113,117,101,117,101,100,95,111,114,95,117,115,105,110,103)) and _0x3F52.active_queued_or_using.Value or false
if _0x500E then return false,string.char(117,115,105,110,103)end
local _0x1BC4 = _0xF302(unit)
if _0x1BC4 > 0.08 then
return false,string.char(99,111,111,108,100,111,119,110)end
return true,string.char(114,101,97,100,121)end
local function _0x0A7E(unit)
if not unit or not unit.Parent or not unit:FindFirstChild(string.char(95,115,116,97,116,115)) then return false end
local _0x026E = false
local _0x9C5A = _0xF5ED and _0xF5ED()
if _0x9C5A and _0x9C5A.invoke_server then
local _0xCA46, _0x81D4 = pcall(function()
return _0x9C5A.invoke_server(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107), unit)
end)
if _0xCA46 and (_0x81D4 == true or (_0x81D4 ~= false and _0x81D4 ~= nil and type(_0x81D4) ~=string.char(115,116,114,105,110,103))) then
_0x026E = true
end
end
if not _0x026E and _0x35A6:FindFirstChild(string.char(117,115,101,95,97,99,116,105,118,101,95,97,116,116,97,99,107)) then
local _0xCA46, _0x81D4 = pcall(function()
return _0x35A6.use_active_attack:InvokeServer(unit)
end)
if _0xCA46 and (_0x81D4 == true or (_0x81D4 ~= false and _0x81D4 ~= nil and type(_0x81D4) ~=string.char(115,116,114,105,110,103))) then
_0x026E = true
end
end
if _0x026E then
_0x9C5D[unit] = _0x95D5()
end
return _0x026E
end
local function _0xDD50()
if not _0x6BCA.UnitCustomSettings then return false end
local _0x1263 = _0x0A68(false)
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0xC89F(_0x8F48) then
local _0x423B = _0x6BCA.UnitCustomSettings[_0x8F48.slot]
if _0x423B and (_0x423B.IdealLoop == true or _0x423B.Ability ==string.char(73,100,101,97,108,32,76,111,111,112)) then
return true
end
end
end
for _0xB2DF = 1, 6 do
local _0x423B = _0x6BCA.UnitCustomSettings[_0xB2DF]
if _0x423B and (_0x423B.IdealLoop == true or _0x423B.Ability ==string.char(73,100,101,97,108,32,76,111,111,112)) then
return true
end
end
return false
end
local function _0xF373()
task.spawn(function()
while _0xD483 do
if _0x733B() or not _0xDD50() then
task.wait(0.5)
else
local _0x419C = _0xC792()
if #_0x419C == 0 then
task.wait(0.4)
else
local _0x7D8B = _0x95D5()
local _0x1F33 = 0
for _0x620A, _0xB417 in ipairs(_0x419C) do
local _0x3F52 = _0xB417:FindFirstChild(string.char(95,115,116,97,116,115))
local _0x2A14 = _0x3F52 and _0x3F52:FindFirstChild(string.char(108,97,115,116,95,97,99,116,105,118,101,95,99,97,115,116)) and _0x3F52.last_active_cast.Value or 0
local _0x8DFA = _0x9C5D[_0xB417] or 0
local _0x7028 = math.max(_0x2A14, _0x8DFA)
if _0x7028 > 0 then
local _0x75AF = _0xFF10(_0xB417)
local _0x0A67 = _0x7028 + _0x75AF
if _0x0A67 > _0x1F33 then
_0x1F33 = _0x0A67
end
end
end
local _0xF5BA = _0x1F33 - _0x7D8B
if _0xF5BA > 0.08 then
task.wait(math.clamp(_0xF5BA - 0.08, 0.03, 0.8))
else
local _0x002D = nil
local _0x0F8A = math.huge
for _0x620A, _0xB417 in ipairs(_0x419C) do
if _0x71CC(_0xB417) then
local _0x3F52 = _0xB417._stats
local _0x2A14 = _0x3F52:FindFirstChild(string.char(108,97,115,116,95,97,99,116,105,118,101,95,99,97,115,116)) and _0x3F52.last_active_cast.Value or -100000000
local _0x8DFA = _0x9C5D[_0xB417] or 0
local _0x7028 = math.max(_0x2A14, _0x8DFA)
if _0x7028 < _0x0F8A then
_0x002D = _0xB417
_0x0F8A = _0x7028
end
end
end
if _0x002D then
local _0xCA46 = _0x0A7E(_0x002D)
if _0xCA46 then
task.wait(0.2)
else
task.wait(0.1)
end
else
local _0x4073 = 9999
for _0x620A, _0xB417 in ipairs(_0x419C) do
local _0x1BC4 = _0xF302(_0xB417)
if _0x1BC4 < _0x4073 then
_0x4073 = _0x1BC4
end
end
task.wait(math.clamp(_0x4073, 0.05, 0.4))
end
end
end
end
end
end)
end
_0xF373()
if getgenv().AJ_HUB_HEARTBEAT then
pcall(function() getgenv().AJ_HUB_HEARTBEAT:Disconnect() end)
getgenv().AJ_HUB_HEARTBEAT = nil
end
if getgenv().AJ_HUB_HEARTBEAT then
pcall(function() getgenv().AJ_HUB_HEARTBEAT:Disconnect() end)
getgenv().AJ_HUB_HEARTBEAT = nil
end
if getgenv().AJ_HUB_MAIN_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_MAIN_THREAD)
getgenv().AJ_HUB_MAIN_THREAD = nil
end
getgenv().AJ_HUB_MAIN_THREAD = task.spawn(function()
local _0xD05E = 0
while true do
task.wait(0.12)
_0xD05E = _0xD05E + 1
if _0x733B() then
if _0x31CF.CurrentMapKey then
local _0x936C = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if _0x936C then _0x936C:Destroy() end
local _0x0AF9 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119))
if _0x0AF9 then _0x0AF9:Destroy() end
local _0x1AEA = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,80,108,97,99,101,109,101,110,116,77,97,114,107,101,114))
if _0x1AEA then _0x1AEA:Destroy() end
local _0xB307 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,72,111,118,101,114,77,97,114,107,101,114))
if _0xB307 then _0xB307:Destroy() end
_0x31CF.CurrentMapKey = nil
_0x31CF.CurrentMapName = nil
_0x31CF.CurrentMapData = nil
_0x31CF.AntiPunishIdx = nil
_0x31CF.AntiPunishWalking = false
_0x31CF.PlayerAnchors = nil
_0x31CF.StickClusterCenter = nil
_0x31CF.GriffinBuffCompleted = false
_0x31CF.GriffinPlacedOnce = false
if _0x31CF.PickingPlacementArea then
_0x31CF.PickingPlacementArea = false
if _0x31CF.PlacementPickConn then
_0x31CF.PlacementPickConn:Disconnect()
_0x31CF.PlacementPickConn = nil
end
if _0x31CF.PlacementPickMouseConn then
_0x31CF.PlacementPickMouseConn:Disconnect()
_0x31CF.PlacementPickMouseConn = nil
end
end
end
_0xF19A()
if not _0xF241() then
_0x45A6()
_0x230E()
end
else
_0xF241()
if _0x31CF.processAutoGriffith then _0x31CF.processAutoGriffith() end
_0xB814()
_0x455A()
if _0xD05E % 2 == 0 then
_0x74B1()
_0xDEB6()
end
if _0xD05E % 4 == 0 then
_0xDB83()
_0xD11E()
_0xF19A()
end
if _0xD05E % 6 == 0 then
_0xEE56()
_0x7506()
end
end
end
end)
task.spawn(function()
task.wait(0.5)
if not _0x733B() then
_0x80DD()
if _0x6BCA.ShowPlaceArea then
_0x63E3()
end
end
end)
local function _0x8785(inst, rot)
if not inst then return end
local _0x2995 = inst:FindFirstChild(string.char(65,74,71,114,97,100,105,101,110,116)) or Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x2995.Name =string.char(65,74,71,114,97,100,105,101,110,116)_0x2995.Color = ColorSequence.new(Color3.fromRGB(183, 176, 205), Color3.fromRGB(213, 199, 183))
_0x2995.Rotation = rot or 0
_0x2995.Parent = inst
return _0x2995
end
local function _0x67F8(_0xA3AB)
if _0x6BCA.DontShowDiscordPrompt then
return
end
local _0xC9DB = nil
pcall(function()
_0xC9DB = game:GetService(string.char(67,111,114,101,71,117,105))
end)
local _0x0FAC = _0x0F73()
local _0x8074 = (_0x0FAC and _0x0FAC:FindFirstChild(string.char(65,74,95,72,85,66,95,68,105,115,99,111,114,100,80,114,111,109,112,116)))
or (_0xC9DB and _0xC9DB:FindFirstChild(string.char(65,74,95,72,85,66,95,68,105,115,99,111,114,100,80,114,111,109,112,116)))
if _0x8074 then
_0x8074:Destroy()
end
local _0x4110 = true
if _0xA3AB and _0xA3AB.toggle_menu then
_0xA3AB.toggle_menu(false)
end
if _0xF396 and _0xF396.items then
_0xF396.items.Enabled = false
end
local _0xEC9D = _0xA3AB and _0xA3AB.toggle_menu
if _0xEC9D then
_0xA3AB.toggle_menu = function(bool)
if _0x4110 then
return
end
return _0xEC9D(bool)
end
end
local function _0x4030(_0x22AE)
pcall(function()
if _0xF396 and _0xF396.other then
_0xF396.other.Enabled = false
end
if _0xF396 and _0xF396.items then
_0xF396.items.Enabled = _0x22AE
for _0x620A, _0x840D in ipairs(_0xF396.items:GetChildren()) do
if _0x840D:IsA(string.char(70,114,97,109,101)) and (_0x840D.Size.X.Offset >= 400 or _0x840D:FindFirstChild(string.char(65,74,77,111,98,105,108,101,83,99,97,108,101))) then
_0x840D.Visible = _0x22AE
end
end
end
end)
pcall(function()
local _0x2D4F = {}
if _0xC9DB then table.insert(_0x2D4F, _0xC9DB) end
if _0x0FAC and _0x0FAC ~= _0xC9DB then table.insert(_0x2D4F, _0x0FAC) end
for _0x620A, _0x2157 in ipairs(_0x2D4F) do
for _0x620A, _0x2995 in ipairs(_0x2157:GetChildren()) do
if _0x2995:IsA(string.char(83,99,114,101,101,110,71,117,105)) and _0x2995.Name ==string.char(65,74,95,72,85,66,95,83,67,82,69,69,78,95,71,85,73)then
_0x2995.Enabled = _0x22AE
for _0x620A, _0x840D in ipairs(_0x2995:GetChildren()) do
if _0x840D:IsA(string.char(70,114,97,109,101)) and (_0x840D.Size.X.Offset >= 400 or _0x840D:FindFirstChild(string.char(65,74,77,111,98,105,108,101,83,99,97,108,101))) then
_0x840D.Visible = _0x22AE
end
end
elseif _0x2995:IsA(string.char(83,99,114,101,101,110,71,117,105)) and _0x2995.Name ==string.char(65,74,95,72,85,66,95,79,84,72,69,82,95,71,85,73)then
_0x2995.Enabled = false
end
end
end
end)
end
_0x4030(false)
task.spawn(function()
while _0x4110 do
_0x4030(false)
task.wait(0.08)
end
end)
local _0x1A32 =string.char(104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,103,103,47,106,116,114,52,89,65,121,52,71,57)local _0xB55F = false
local function _0x07C8()
pcall(function()
if setclipboard then
setclipboard(_0x1A32)
elseif toclipboard then
toclipboard(_0x1A32)
end
end)
pcall(function()
game:GetService(string.char(83,116,97,114,116,101,114,71,117,105)):SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), {
Title =string.char(65,74,32,72,85,66,32,124,32,68,105,115,99,111,114,100),
Text =string.char(68,105,115,99,111,114,100,32,108,105,110,107,32,99,111,112,105,101,100,32,116,111,32,99,108,105,112,98,111,97,114,100,33),
Duration = 4
})
end)
if not _0xD885.TouchEnabled then
pcall(function()
local _0x238C = request or http_request or (syn and syn.request)
if _0x238C then
_0x238C({
Url =string.char(104,116,116,112,58,47,47,49,50,55,46,48,46,48,46,49,58,54,52,54,51,47,114,112,99,63,118,61,49),
Method =string.char(80,79,83,84),
Headers = {[string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110), [string.char(79,114,105,103,105,110)] =string.char(104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,99,111,109)},
Body = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101)):JSONEncode({
cmd =string.char(73,78,86,73,84,69,95,66,82,79,87,83,69,82),
_0x1FCD = {_0x62F5 =string.char(106,116,114,52,89,65,121,52,71,57)},
nonce = game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101)):GenerateGUID(false)
})
})
end
end)
end
end
_0x07C8()
local _0x338E = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0x338E.Name =string.char(65,74,95,72,85,66,95,68,105,115,99,111,114,100,80,114,111,109,112,116)_0x338E.ResetOnSpawn = false
_0x338E.IgnoreGuiInset = true
_0x338E.DisplayOrder = 999999
_0x338E.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function()
if _0x0FAC then
_0x338E.Parent = _0x0FAC
elseif syn and syn.protect_gui and _0xC9DB then
syn.protect_gui(_0x338E)
_0x338E.Parent = _0xC9DB
elseif _0xC9DB then
_0x338E.Parent = _0xC9DB
end
end)
if not _0x338E.Parent and _0x0FAC then _0x338E.Parent = _0x0FAC end
local _0x73A8 = Instance.new(string.char(70,114,97,109,101))
_0x73A8.Position = UDim2.new(0, 0, 0, -60)
_0x73A8.Size = UDim2.new(1, 0, 1, 120)
_0x73A8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0x73A8.BackgroundTransparency = 0.55
_0x73A8.BorderSizePixel = 0
_0x73A8.Parent = _0x338E
local _0xED4E = _0x7A44()
local _0x81C1 = math.min(420, math.max(280, _0xED4E.X - 32))
local _0x6119 = Instance.new(string.char(70,114,97,109,101))
_0x6119.Size = UDim2.new(0, _0x81C1, 0, 245)
_0x6119.Position = UDim2.new(0.5, -math.floor(_0x81C1 * 0.5), 0.5, -122)
_0x6119.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
_0x6119.BorderSizePixel = 0
_0x6119.Parent = _0x73A8
local _0x30D0 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x30D0.CornerRadius = UDim.new(0, 10)
_0x30D0.Parent = _0x6119
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x63E0.Thickness = 1.2
_0x63E0.Color = Color3.fromRGB(183, 176, 205)
_0x63E0.Transparency = 0.35
_0x63E0.Parent = _0x6119
local _0x3E7E = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x3E7E.Size = UDim2.new(1, -40, 0, 28)
_0x3E7E.Position = UDim2.new(0, 20, 0, 16)
_0x3E7E.BackgroundTransparency = 1
_0x3E7E.Font = Enum.Font.GothamBold
_0x3E7E.Text =string.char(65,74,32,72,85,66)_0x3E7E.TextSize = 20
_0x3E7E.TextColor3 = Color3.fromRGB(255, 255, 255)
_0x3E7E.TextXAlignment = Enum.TextXAlignment.Center
_0x3E7E.Parent = _0x6119
local _0x214A = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0x214A.Color = ColorSequence.new{
ColorSequenceKeypoint.new(0, Color3.fromRGB(183, 176, 205)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(213, 199, 183))
}
_0x214A.Parent = _0x3E7E
local _0x16D3 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x16D3.Size = UDim2.new(1, -40, 0, 36)
_0x16D3.Position = UDim2.new(0, 20, 0, 46)
_0x16D3.BackgroundTransparency = 1
_0x16D3.Font = Enum.Font.GothamMedium
_0x16D3.Text =string.char(74,111,105,110,32,111,117,114,32,111,102,102,105,99,105,97,108,32,68,105,115,99,111,114,100,32,102,111,114,32,117,112,100,97,116,101,115,44,32,99,111,110,102,105,103,115,32,38,32,115,117,112,112,111,114,116,33,10,76,105,110,107,32,104,97,115,32,98,101,101,110,32,99,111,112,105,101,100,32,116,111,32,121,111,117,114,32,99,108,105,112,98,111,97,114,100,46)_0x16D3.TextSize = 13
_0x16D3.TextColor3 = Color3.fromRGB(180, 180, 195)
_0x16D3.TextWrapped = true
_0x16D3.TextXAlignment = Enum.TextXAlignment.Center
_0x16D3.Parent = _0x6119
local _0x293B = Instance.new(string.char(70,114,97,109,101))
_0x293B.Size = UDim2.new(1, -40, 0, 32)
_0x293B.Position = UDim2.new(0, 20, 0, 90)
_0x293B.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
_0x293B.BorderSizePixel = 0
_0x293B.Parent = _0x6119
local _0x5005 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x5005.CornerRadius = UDim.new(0, 6)
_0x5005.Parent = _0x293B
local _0xC602 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xC602.Size = UDim2.new(1, -16, 1, 0)
_0xC602.Position = UDim2.new(0, 8, 0, 0)
_0xC602.BackgroundTransparency = 1
_0xC602.Font = Enum.Font.Code
_0xC602.Text = _0x1A32
_0xC602.TextSize = 13
_0xC602.TextColor3 = Color3.fromRGB(183, 176, 205)
_0xC602.TextXAlignment = Enum.TextXAlignment.Center
_0xC602.Parent = _0x293B
local _0xBFA4 = Instance.new(string.char(70,114,97,109,101))
_0xBFA4.Size = UDim2.new(1, -40, 0, 22)
_0xBFA4.Position = UDim2.new(0, 20, 0, 132)
_0xBFA4.BackgroundTransparency = 1
_0xBFA4.Parent = _0x6119
local _0x536F = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x536F.Size = UDim2.new(0, 18, 0, 18)
_0x536F.Position = UDim2.new(0, 2, 0, 2)
_0x536F.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
_0x536F.BorderSizePixel = 0
_0x536F.Text =""_0x536F.AutoButtonColor = false
_0x536F.Parent = _0xBFA4
local _0x9DD3 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x9DD3.CornerRadius = UDim.new(0, 4)
_0x9DD3.Parent = _0x536F
local _0x2431 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x2431.Thickness = 1
_0x2431.Color = Color3.fromRGB(183, 176, 205)
_0x2431.Transparency = 0.4
_0x2431.Parent = _0x536F
local _0x43A0 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x43A0.Size = UDim2.new(1, 0, 1, 0)
_0x43A0.BackgroundTransparency = 1
_0x43A0.Font = Enum.Font.GothamBold
_0x43A0.Text =string.char(88)_0x43A0.TextSize = 13
_0x43A0.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x43A0.Visible = false
_0x43A0.Parent = _0x536F
local _0xC1C9 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xC1C9.Size = UDim2.new(1, -28, 1, 0)
_0xC1C9.Position = UDim2.new(0, 28, 0, 0)
_0xC1C9.BackgroundTransparency = 1
_0xC1C9.Font = Enum.Font.Gotham
_0xC1C9.Text =string.char(68,111,110,39,116,32,115,104,111,119,32,116,104,105,115,32,97,103,97,105,110)_0xC1C9.TextSize = 12
_0xC1C9.TextColor3 = Color3.fromRGB(175, 175, 190)
_0xC1C9.TextXAlignment = Enum.TextXAlignment.Left
_0xC1C9.Parent = _0xBFA4
local function _0x8505()
_0xB55F = not _0xB55F
_0x43A0.Visible = _0xB55F
if _0xB55F then
_0x536F.BackgroundColor3 = Color3.fromRGB(40, 36, 50)
else
_0x536F.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
end
end
_0x536F.MouseButton1Click:Connect(_0x8505)
_0xC1C9.MouseButton1Click:Connect(_0x8505)
local _0x9A38 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x9A38.Size = UDim2.new(0.5, -25, 0, 34)
_0x9A38.Position = UDim2.new(0, 20, 0, 168)
_0x9A38.BackgroundColor3 = Color3.fromRGB(183, 176, 205)
_0x9A38.Font = Enum.Font.GothamBold
_0x9A38.Text =string.char(74,111,105,110,32,68,105,115,99,111,114,100)_0x9A38.TextSize = 13
_0x9A38.TextColor3 = Color3.fromRGB(15, 15, 20)
_0x9A38.AutoButtonColor = true
_0x9A38.Parent = _0x6119
local _0xF1A8 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0xF1A8.CornerRadius = UDim.new(0, 6)
_0xF1A8.Parent = _0x9A38
local _0xAA20 = Instance.new(string.char(85,73,71,114,97,100,105,101,110,116))
_0xAA20.Color = ColorSequence.new{
ColorSequenceKeypoint.new(0, Color3.fromRGB(183, 176, 205)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(213, 199, 183))
}
_0xAA20.Parent = _0x9A38
local _0x0025 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x0025.Size = UDim2.new(0.5, -25, 0, 34)
_0x0025.Position = UDim2.new(0.5, 5, 0, 168)
_0x0025.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
_0x0025.Font = Enum.Font.GothamBold
_0x0025.Text =string.char(67,111,110,116,105,110,117,101)_0x0025.TextSize = 13
_0x0025.TextColor3 = Color3.fromRGB(200, 200, 215)
_0x0025.AutoButtonColor = true
_0x0025.Parent = _0x6119
local _0x3774 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x3774.CornerRadius = UDim.new(0, 6)
_0x3774.Parent = _0x0025
local function _0xE881()
_0x4110 = false
if _0xB55F then
_0x6BCA.DontShowDiscordPrompt = true
_0xFFA3()
_0x40FA()
end
game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101)):Create(_0x73A8, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
local _0x8B64 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101)):Create(_0x6119, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Position = UDim2.new(0.5, -210, 0.5, -75), BackgroundTransparency = 1})
_0x8B64:Play()
_0x8B64.Completed:Connect(function()
_0x338E:Destroy()
task.wait(0.05)
if _0xEC9D and _0xA3AB then
_0xA3AB.toggle_menu = _0xEC9D
end
if _0xA3AB and _0xA3AB.toggle_menu then
_0xA3AB.toggle_menu(true)
end
if _0xF396 and _0xF396.items then
_0xF396.items.Enabled = true
end
_0x4030(true)
end)
end
_0x9A38.MouseButton1Click:Connect(function()
_0x07C8()
_0x9A38.Text =string.char(67,111,112,105,101,100,33)task.delay(0.9, function()
_0xE881()
end)
end)
_0x0025.MouseButton1Click:Connect(function()
_0xE881()
end)
end
pcall(function()
local _0x473D = _0x0F73()
if _0x473D then
for _0x620A, child in ipairs(_0x473D:GetChildren()) do
if child:IsA(string.char(83,99,114,101,101,110,71,117,105)) and (child.Name ==string.char(65,74,95,72,85,66,95,83,67,82,69,69,78,95,71,85,73)or child.Name ==string.char(65,74,95,72,85,66,95,79,84,72,69,82,95,71,85,73)or child.Name ==string.char(65,74,95,72,85,66,95,77,111,98,105,108,101,84,111,103,103,108,101)) then
pcall(function() child:Destroy() end)
end
end
end
end)
local _0xA3AB = _0xF396:window({
_0x0B53 =string.char(65,74,32,72,85,66),
gameInfo =string.char(65,110,105,109,101,32,65,100,118,101,110,116,117,114,101,115),
})
_0x31CF.HubWindow = _0xA3AB
getgenv().AJ_HUB_LIBRARY = _0xF396
getgenv().AJ_HUB_CLEANUP = function()
pcall(function()
_0xF396:unload_menu()
end)
end
getgenv().AJ_HUB_LOADED = true
_0x67F8(_0xA3AB)
local _0xC460, _0xA135 = _0xA3AB:tab({
_0x0B53 =string.char(77,97,105,110),
_0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,54,51,49),
tabs = {string.char(83,116,111,114,121,32,38,32,83,116,97,103,101,115),string.char(82,97,105,100,115,32,38,32,67,104,97,108,108,101,110,103,101,115)},
_0x1199 = {string.char(77,97,105,110),string.char(77,97,105,110)}
})
do
local _0x3EB0 = _0xC460:column({size = 1})
local _0x42EB = _0xC460:column({size = 1})
local _0x287B = _0x3EB0:section({_0x0B53 =string.char(83,116,111,114,121), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,48,54,50,54,51), _0xFFC2 = true, size = 0.63})
_0x287B:dropdown({
_0x0B53 =string.char(87,111,114,108,100),
items = {string.char(80,108,97,110,101,116,32,71,114,101,101,110,105,101),string.char(87,97,108,108,101,100,32,67,105,116,121),string.char(83,110,111,119,121,32,84,111,119,110),string.char(83,97,110,100,32,86,105,108,108,97,103,101),string.char(78,97,118,121,32,66,97,121),string.char(70,105,101,110,100,32,67,105,116,121),string.char(83,112,105,114,105,116,32,87,111,114,108,100),string.char(65,110,116,32,75,105,110,103,100,111,109),string.char(77,97,103,105,99,32,84,111,119,110),string.char(72,97,117,110,116,101,100,32,65,99,97,100,101,109,121),string.char(77,97,103,105,99,32,72,105,108,108,115),string.char(83,112,97,99,101,32,67,101,110,116,101,114),string.char(65,108,105,101,110,32,83,112,97,99,101,115,104,105,112),string.char(70,97,98,108,101,100,32,75,105,110,103,100,111,109),string.char(82,117,105,110,101,100,32,67,105,116,121),string.char(80,117,112,112,101,116,32,73,115,108,97,110,100),string.char(86,105,114,116,117,97,108,32,68,117,110,103,101,111,110),string.char(83,110,111,119,121,32,75,105,110,103,100,111,109),string.char(68,117,110,103,101,111,110,32,84,104,114,111,110,101),string.char(77,111,117,110,116,97,105,110,32,84,101,109,112,108,101),string.char(82,97,105,110,32,86,105,108,108,97,103,101),string.char(83,104,105,98,117,121,97,32,68,105,115,116,114,105,99,116)},
_0xFFC2 = _0x6BCA.StoryWorld,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.StoryWorld = _0x3A18
_0x5C78()
end
})
_0x287B:dropdown({
_0x0B53 =string.char(65,99,116),
items = {string.char(65,99,116,32,49),string.char(65,99,116,32,50),string.char(65,99,116,32,51),string.char(65,99,116,32,52),string.char(65,99,116,32,53),string.char(65,99,116,32,54),string.char(73,110,102,105,110,105,116,101)},
_0xFFC2 = _0x6BCA.StoryAct,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.StoryAct = _0x3A18
_0x5C78()
end
})
_0x287B:dropdown({
_0x0B53 =string.char(68,105,102,102,105,99,117,108,116,121),
items = {string.char(78,111,114,109,97,108),string.char(72,97,114,100)},
_0xFFC2 = _0x6BCA.StoryDifficulty,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.StoryDifficulty = _0x3A18
_0x5C78()
end
})
_0x287B:toggle({
_0x0B53 =string.char(70,114,105,101,110,100,115,32,79,110,108,121),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.StoryFriendsOnly,
_0xD032 = function(_0x3A18)
_0x6BCA.StoryFriendsOnly = _0x3A18
_0x5C78()
end
})
_0x287B:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinStory,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,74,111,105,110,83,116,111,114,121), _0x3A18)
end
})
_0x287B:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoFindMatchStory,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,83,116,111,114,121), _0x3A18)
if not _0x3A18 then _0xB5A5() end
end
})
local _0x892B = _0x3EB0:section({_0x0B53 =string.char(74,111,105,110,32,76,97,115,116,32,65,99,116), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,57,55,53,48), _0xFFC2 = true, size = 0.37})
_0x892B:toggle({
_0x0B53 =string.char(74,111,105,110,32,76,97,115,116,32,65,99,116),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.JoinLastAct,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(74,111,105,110,76,97,115,116,65,99,116), _0x3A18)
end
})
_0x892B:toggle({
_0x0B53 =string.char(87,111,114,108,100,32,83,107,105,112),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.WorldSkip,
_0xD032 = function(_0x3A18)
_0x6BCA.WorldSkip = _0x3A18
_0x5C78()
end
})
local _0xA7EC = _0x42EB:section({_0x0B53 =string.char(76,101,103,101,110,100,32,83,116,97,103,101), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,54,53,52,57), _0xFFC2 = true, size = 0.48})
_0xA7EC:dropdown({
_0x0B53 =string.char(83,116,97,103,101),
items = {string.char(77,97,103,105,99,32,72,105,108,108,115,32,40,69,108,102,32,73,110,118,97,115,105,111,110,41),string.char(83,112,105,114,105,116,32,73,110,118,97,115,105,111,110),string.char(83,112,97,99,101,32,67,101,110,116,101,114),string.char(70,97,98,108,101,100,32,75,105,110,103,100,111,109,32,40,71,101,110,101,114,97,108,115,41),string.char(82,117,105,110,101,100,32,67,105,116,121,32,40,77,105,100,110,105,103,104,116,41),string.char(86,105,114,116,117,97,108,32,68,117,110,103,101,111,110,32,40,66,111,115,115,101,115,41),string.char(68,117,110,103,101,111,110,32,84,104,114,111,110,101),string.char(82,97,105,110,32,86,105,108,108,97,103,101)},
_0xFFC2 = _0x6BCA.LegendStage,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.LegendStage = _0x3A18
_0x5C78()
end
})
_0xA7EC:dropdown({
_0x0B53 =string.char(65,99,116),
items = {string.char(65,99,116,32,49),string.char(65,99,116,32,50),string.char(65,99,116,32,51)},
_0xFFC2 = _0x6BCA.LegendAct,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.LegendAct = _0x3A18
_0x5C78()
end
})
_0xA7EC:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,76,101,103,101,110,100),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinLegend,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoJoinLegend = _0x3A18
_0x5C78()
end
})
_0xA7EC:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoFindMatchLegend,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoFindMatchLegend = _0x3A18
_0x5C78()
if not _0x3A18 then _0xB5A5() end
end
})
local _0x67E6 = _0x42EB:section({_0x0B53 =string.char(73,110,102,105,110,105,116,121,32,77,97,110,115,105,111,110), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,48,54,51,49,56), _0xFFC2 = true, size = 0.52})
_0x67E6:slider({
_0x0B53 =string.char(82,111,111,109),
_0x4C84 = 1,
max = 150,
interval = 1,
_0xFFC2 = _0x6BCA.MansionRoom,
_0xD032 = function(_0x3A18)
_0x6BCA.MansionRoom = _0x3A18
_0x5C78()
end
})
_0x67E6:dropdown({
_0x0B53 =string.char(68,105,102,102,105,99,117,108,116,121),
items = {string.char(72,97,114,100),string.char(78,111,114,109,97,108)},
_0xFFC2 = _0x6BCA.MansionDifficulty,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.MansionDifficulty = _0x3A18
_0x5C78()
end
})
_0x67E6:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,73,110,102,105,110,105,116,121,32,77,97,110,115,105,111,110),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinMansion,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoJoinMansion = _0x3A18
_0x5C78()
end
})
_0x67E6:toggle({
_0x0B53 =string.char(74,111,105,110,32,76,97,115,116,32,82,111,111,109),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.JoinLastMansionRoom,
_0xD032 = function(_0x3A18)
_0x6BCA.JoinLastMansionRoom = _0x3A18
_0x5C78()
end
})
_0x67E6:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoFindMatchMansion,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoFindMatchMansion = _0x3A18
_0x5C78()
if not _0x3A18 then _0xB5A5() end
end
})
end
do
local _0x3EB0 = _0xA135:column({size = 1})
local _0x42EB = _0xA135:column({size = 1})
local _0xD8C1 = _0x3EB0:section({_0x0B53 =string.char(82,97,105,100), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,51,51,51,55), _0xFFC2 = true, size = 0.52})
_0xD8C1:dropdown({
_0x0B53 =string.char(82,97,105,100),
items = {string.char(67,117,114,114,101,110,116,32,82,97,105,100),string.char(78,105,103,104,116,109,97,114,101,32,84,114,97,105,110),string.char(87,97,108,108,101,100,32,67,105,116,121),string.char(83,97,110,100,32,86,105,108,108,97,103,101),string.char(70,117,116,117,114,101,32,67,105,116,121),string.char(70,117,116,117,114,101,32,67,105,116,121,32,40,84,121,114,97,110,116,39,115,32,73,110,118,97,115,105,111,110,41),string.char(67,117,114,115,101,100,32,70,101,115,116,105,118,97,108),string.char(83,97,99,114,101,100,32,80,108,97,110,101,116),string.char(83,116,114,97,110,103,101,32,84,111,119,110),string.char(83,116,111,114,109,32,72,105,100,101,111,117,116),string.char(65,110,116,32,75,105,110,103,100,111,109,32,40,77,105,100,110,105,103,104,116,41),string.char(82,117,105,110,101,100,32,67,105,116,121,32,40,84,104,101,32,77,101,110,97,99,101,41)},
_0xFFC2 = _0x6BCA.RaidWorld,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.RaidWorld = _0x3A18
_0x5C78()
end
})
_0xD8C1:dropdown({
_0x0B53 =string.char(65,99,116),
items = {string.char(65,99,116,32,49),string.char(65,99,116,32,50),string.char(65,99,116,32,51),string.char(65,99,116,32,52),string.char(65,99,116,32,53)},
_0xFFC2 = _0x6BCA.RaidAct,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.RaidAct = _0x3A18
_0x5C78()
end
})
_0xD8C1:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,82,97,105,100),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinRaid,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoJoinRaid = _0x3A18
_0x5C78()
end
})
_0xD8C1:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoFindMatchRaid,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoFindMatchRaid = _0x3A18
_0x5C78()
if not _0x3A18 then _0xB5A5() end
end
})
local _0x506C = _0x3EB0:section({_0x0B53 =string.char(65,114,116,105,102,97,99,116,32,83,116,97,103,101), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,51,48,48,54), _0xFFC2 = true, size = 0.48})
_0x506C:dropdown({
_0x0B53 =string.char(74,111,105,110,32,87,105,116,104),
items = {string.char(70,105,110,100,32,77,97,116,99,104),string.char(79,119,110,32,82,111,111,109)},
_0xFFC2 = _0x6BCA.ArtifactJoinMode,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.ArtifactJoinMode = _0x3A18
_0x5C78()
end
})
_0x506C:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,65,114,116,105,102,97,99,116,32,83,116,97,103,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinArtifact,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoJoinArtifact = _0x3A18
_0x5C78()
if not _0x3A18 then _0xB5A5() end
end
})
_0x506C:toggle({
_0x0B53 =string.char(65,117,116,111,32,67,108,97,105,109,32,67,108,101,97,114,32,82,101,119,97,114,100,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoClaimArtifactRewards,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoClaimArtifactRewards = _0x3A18
_0x5C78()
end
})
local _0xEE40 = _0x42EB:section({_0x0B53 =string.char(67,104,97,108,108,101,110,103,101), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,48,53,54,57,54), _0xFFC2 = true, size = 1.0})
_0xEE40:dropdown({
_0x0B53 =string.char(82,101,119,97,114,100,115),
items = {string.char(65,108,108,32,47,32,65,110,121),string.char(71,101,109,115),string.char(83,116,97,114,32,82,101,109,110,97,110,116,115),string.char(84,114,97,105,116,32,82,101,114,111,108,108,115),string.char(83,116,97,116,32,82,101,114,111,108,108,115),string.char(71,111,108,100)},
_0xFFC2 = _0x6BCA.ChallengeRewardFilter,
width = 160,
_0xD032 = function(_0x3A18)
_0x6BCA.ChallengeRewardFilter = _0x3A18
_0x5C78()
end
})
_0xEE40:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,67,104,97,108,108,101,110,103,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinChallenge,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,74,111,105,110,67,104,97,108,108,101,110,103,101), _0x3A18)
end
})
_0xEE40:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104,32,67,104,97,108,108,101,110,103,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoFindMatchChallenge,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,67,104,97,108,108,101,110,103,101), _0x3A18)
if not _0x3A18 then _0xB5A5() end
end
})
_0xEE40:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,68,97,105,108,121,32,67,104,97,108,108,101,110,103,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoJoinDailyChallenge,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,74,111,105,110,68,97,105,108,121,67,104,97,108,108,101,110,103,101), _0x3A18)
end
})
_0xEE40:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104,32,68,97,105,108,121,32,67,104,97,108,108,101,110,103,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoFindMatchDailyChallenge,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,68,97,105,108,121,67,104,97,108,108,101,110,103,101), _0x3A18)
if not _0x3A18 then _0xB5A5() end
end
})
end
local _0xF24C, _0xEC69, _0x3A6C = _0xA3AB:tab({
_0x0B53 =string.char(65,117,116,111,32,80,108,97,121),
_0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0xBE2B.Icons[string.char(112,108,97,121)],
tabs = {string.char(65,117,116,111,32,80,108,97,121),string.char(85,110,105,116,32,83,101,116,116,105,110,103,115),string.char(80,97,114,116,121)},
_0x1199 = {string.char(65,117,116,111,32,80,108,97,121),string.char(65,117,116,111,32,80,108,97,121),string.char(80,97,114,116,121)},
_0x73F7 = {string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0xBE2B.Icons[string.char(112,108,97,121)],string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0xBE2B.Icons[string.char(112,108,97,121)],string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0xBE2B.Icons[string.char(117,115,101,114,115)],
},
_0xBA7F = {20, 20, 40}
})
getgenv().AJ_HUB_UNIT_SETTINGS_TAB = _0xEC69
local _0x8FE1 = {}
getgenv().AJ_HUB_UPDATE_CARDS = function()
for _0x620A, _0x8823 in pairs(_0x8FE1) do
pcall(_0x8823)
end
end
do
local _0x3EB0 = _0xF24C:column({size = 1});(function(_0xAE51)local _0xE9A4 = {string.char(65,117,116,111,80,108,97,99,101,69,110,97,98,108,101,100),string.char(80,97,116,104,80,101,114,99,101,110,116,97,103,101),string.char(80,108,97,99,101,109,101,110,116,83,112,97,99,105,110,103),string.char(80,108,97,99,101,65,110,121,119,104,101,114,101),string.char(85,115,101,67,117,115,116,111,109,80,108,97,99,101,109,101,110,116,65,114,101,97),string.char(67,117,115,116,111,109,80,108,97,99,101,109,101,110,116,65,114,101,97,115),string.char(80,108,97,99,101,83,116,105,99,107,84,111,80,108,97,121,101,114,115),string.char(65,100,118,97,110,99,101,100,76,97,110,101,115),string.char(70,108,97,110,107,83,105,100,101),string.char(83,104,111,119,80,108,97,99,101,65,114,101,97),string.char(83,104,111,119,78,101,120,116,80,108,97,99,101,109,101,110,116),string.char(72,121,98,114,105,100,71,114,111,117,110,100),string.char(72,121,98,114,105,100,72,105,108,108),string.char(65,117,116,111,85,112,103,114,97,100,101,69,110,97,98,108,101,100),string.char(71,108,111,98,97,108,77,97,120,85,112,103,114,97,100,101,115),string.char(80,104,111,101,110,105,120,82,101,105,110,99,97,114,110,97,116,101),string.char(65,117,116,111,65,98,105,108,105,116,105,101,115,69,110,97,98,108,101,100),string.char(65,98,105,108,105,116,121,77,111,100,101),string.char(65,98,105,108,105,116,121,83,116,97,114,116,87,97,118,101),string.char(65,117,116,111,83,116,97,114,116),string.char(65,117,116,111,87,97,118,101,83,107,105,112),string.char(65,117,116,111,82,101,112,108,97,121),string.char(65,117,116,111,68,105,115,109,105,115,115,82,101,115,117,108,116,115),string.char(65,117,116,111,78,101,120,116,83,116,111,114,121),string.char(65,117,116,111,78,101,120,116,82,111,111,109),string.char(65,117,116,111,78,101,120,116,80,111,114,116,97,108),string.char(65,117,116,111,76,101,97,118,101),string.char(65,117,116,111,66,117,102,102,87,101,110,100,121),string.char(65,117,116,111,66,117,102,102,67,111,109,109,97,110,100,101,114),string.char(65,117,116,111,71,114,105,102,102,105,116,104),string.char(65,117,116,111,71,114,105,102,102,105,116,104,87,97,118,101),string.char(71,108,111,98,97,108,84,97,114,103,101,116,80,114,105,111,114,105,116,121),string.char(85,115,101,67,117,115,116,111,109,80,108,97,99,101,109,101,110,116,79,114,100,101,114),string.char(80,108,97,99,101,109,101,110,116,79,114,100,101,114),string.char(83,108,111,116,85,112,103,114,97,100,101,80,114,105,111,114,105,116,121),string.char(83,108,111,116,80,108,97,99,101,109,101,110,116),string.char(83,108,111,116,76,105,109,105,116,115),string.char(83,108,111,116,77,97,120,85,112,103,114,97,100,101,115),string.char(85,110,105,116,67,117,115,116,111,109,83,101,116,116,105,110,103,115),
}local _0x1260 = {string.char(83,108,111,116,80,108,97,99,101,109,101,110,116),string.char(83,108,111,116,76,105,109,105,116,115),string.char(83,108,111,116,77,97,120,85,112,103,114,97,100,101,115),string.char(83,108,111,116,85,112,103,114,97,100,101,80,114,105,111,114,105,116,121),string.char(85,110,105,116,67,117,115,116,111,109,83,101,116,116,105,110,103,115)}local _0xAD75 = {
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(65,117,116,111,32,80,108,97,99,101,32,85,110,105,116,115),string.char(65,117,116,111,80,108,97,99,101,69,110,97,98,108,101,100)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(65,117,116,111,32,80,108,97,99,101,32,80,97,116,104),string.char(80,97,116,104,80,101,114,99,101,110,116,97,103,101)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(71,114,105,100,32,83,112,97,99,105,110,103),string.char(80,108,97,99,101,109,101,110,116,83,112,97,99,105,110,103)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(80,108,97,99,101,32,65,110,121,119,104,101,114,101),string.char(80,108,97,99,101,65,110,121,119,104,101,114,101)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(67,117,115,116,111,109,32,80,108,97,99,101,109,101,110,116,32,65,114,101,97),string.char(85,115,101,67,117,115,116,111,109,80,108,97,99,101,109,101,110,116,65,114,101,97)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(80,108,97,99,101,32,85,110,105,116,32,83,116,105,99,107,32,84,111,32,80,108,97,121,101,114,115),string.char(80,108,97,99,101,83,116,105,99,107,84,111,80,108,97,121,101,114,115)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(65,117,116,111,32,85,112,103,114,97,100,101,32,85,110,105,116,115),string.char(65,117,116,111,85,112,103,114,97,100,101,69,110,97,98,108,101,100)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(65,117,116,111,32,85,115,101,32,65,98,105,108,105,116,105,101,115),string.char(65,117,116,111,65,98,105,108,105,116,105,101,115,69,110,97,98,108,101,100)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(83,104,111,119,32,80,108,97,99,101,109,101,110,116,32,71,114,105,100),string.char(83,104,111,119,80,108,97,99,101,65,114,101,97)},
{string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115),string.char(83,104,111,119,32,78,101,120,116,32,80,108,97,99,101,109,101,110,116),string.char(83,104,111,119,78,101,120,116,80,108,97,99,101,109,101,110,116)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,83,116,97,114,116),string.char(65,117,116,111,83,116,97,114,116)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,83,107,105,112,32,87,97,118,101),string.char(65,117,116,111,87,97,118,101,83,107,105,112)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,82,101,112,108,97,121),string.char(65,117,116,111,82,101,112,108,97,121)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,67,108,111,115,101,32,82,101,115,117,108,116,115,32,83,99,114,101,101,110),string.char(65,117,116,111,68,105,115,109,105,115,115,82,101,115,117,108,116,115)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,78,101,120,116,32,83,116,111,114,121),string.char(65,117,116,111,78,101,120,116,83,116,111,114,121)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,78,101,120,116,32,82,111,111,109),string.char(65,117,116,111,78,101,120,116,82,111,111,109)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,78,101,120,116,32,80,111,114,116,97,108),string.char(65,117,116,111,78,101,120,116,80,111,114,116,97,108)},
{string.char(77,97,116,99,104),string.char(65,117,116,111,32,76,101,97,118,101),string.char(65,117,116,111,76,101,97,118,101)},
{string.char(66,117,102,102,115),string.char(65,117,116,111,32,66,117,102,102,32,87,101,110,100,121),string.char(65,117,116,111,66,117,102,102,87,101,110,100,121)},
{string.char(66,117,102,102,115),string.char(65,117,116,111,32,66,117,102,102,32,67,111,109,109,97,110,100,101,114),string.char(65,117,116,111,66,117,102,102,67,111,109,109,97,110,100,101,114)},
}
local function _0x393E(_0xA714)
if type(_0xA714) ~=string.char(116,97,98,108,101)then
return _0xA714
end
local _0x961B = {}
for _0x31C9, _0x22AE in pairs(_0xA714) do
_0x961B[_0x31C9] = _0x393E(_0x22AE)
end
return _0x961B
end
local function _0xF010(_0x3C0B, _0x37AA)
if type(_0x3C0B) ~= type(_0x37AA) then
return false
end
if type(_0x3C0B) ~=string.char(116,97,98,108,101)then
return _0x3C0B == _0x37AA
end
for _0x31C9, _0x22AE in pairs(_0x3C0B) do
if not _0xF010(_0x22AE, _0x37AA[_0x31C9]) then
return false
end
end
for _0x31C9 in pairs(_0x37AA) do
if _0x3C0B[_0x31C9] == nil then
return false
end
end
return true
end
local function _0x69A0(text)
pcall(function()
_0xF396.notifications:create_notification({_0x0B53 =string.char(65,117,116,111,32,80,108,97,121,32,83,101,116,115), _0xCC16 = text})
end)
endlocal function _0x3C48(force)
local _0x11B7 = {}
local _0xCA46, _0x1263 = pcall(_0x0A68, force)
if _0xCA46 and type(_0x1263) ==string.char(116,97,98,108,101)then
for _0x620A, _0x8F48 in ipairs(_0x1263) do
_0x11B7[#_0x11B7 + 1] = {_0x311E = _0x8F48.slot, _0x0B53 = tostring(_0x8F48.name)}
end
table.sort(_0x11B7, function(_0x3C0B, _0x37AA)
return _0x3C0B.slot < _0x37AA.slot
end)
end
return _0x11B7
end
local function _0x5D63(_0x11B7)
local _0xA3F2 = {}
for _0x620A, _0x0245 in ipairs(_0x11B7 or {}) do
_0xA3F2[#_0xA3F2 + 1] = _0x0245.name
end
return #_0xA3F2 > 0 and table.concat(_0xA3F2,string.char(44,32)) orstring.char(110,111,110,101,32,115,97,118,101,100)endlocal function _0x7B98(_0x3C0B, _0x37AA)
if #_0x3C0B == 0 or #_0x3C0B ~= #_0x37AA then
return false
end
local _0x9CA7 = {}
for _0x620A, _0x0245 in ipairs(_0x3C0B) do
_0x9CA7[_0x0245.name] = (_0x9CA7[_0x0245.name] or 0) + 1
end
for _0x620A, _0x0245 in ipairs(_0x37AA) do
if not _0x9CA7[_0x0245.name] or _0x9CA7[_0x0245.name] == 0 then
return false
end
_0x9CA7[_0x0245.name] = _0x9CA7[_0x0245.name] - 1
end
return true
endlocal function _0x409C(_0x2FBF, _0x7D8B)
if not _0x7B98(_0x2FBF, _0x7D8B) then
return nil
end
local _0x5ACE = {}
for _0x620A, _0x0245 in ipairs(_0x7D8B) do
_0x5ACE[_0x0245.name] = _0x5ACE[_0x0245.name] or {}
table.insert(_0x5ACE[_0x0245.name], _0x0245.slot)
end
local _0xD6D3 = {}
for _0x620A, _0x0245 in ipairs(_0x2FBF) do
_0xD6D3[_0x0245.slot] = table.remove(_0x5ACE[_0x0245.name], 1)
end
return _0xD6D3
end
local function _0x1E21()
local _0xC76F = {}
for _0x620A, _0x2278 in ipairs(_0xE9A4) do
if _0x6BCA[_0x2278] ~= nil then
_0xC76F[_0x2278] = _0x393E(_0x6BCA[_0x2278])
end
end
return _0xC76F
endif type(_0x6BCA.AutoPlaySets) ~=string.char(116,97,98,108,101)then
_0x6BCA.AutoPlaySets = {}
end
if not _0x6BCA.AutoPlaySets[string.char(68,101,102,97,117,108,116)] then
_0x6BCA.AutoPlaySets[string.char(68,101,102,97,117,108,116)] = {Team = _0x3C48(false), Settings = _0x1E21()}
end
do
local _0xBA7F, _0x1601 = {string.char(68,101,102,97,117,108,116)}, {Default = true}
for _0x620A, _0x0B53 in ipairs(type(_0x6BCA.AutoPlaySetOrder) ==string.char(116,97,98,108,101)and _0x6BCA.AutoPlaySetOrder or {}) do
if type(_0x0B53) ==string.char(115,116,114,105,110,103)and _0x6BCA.AutoPlaySets[_0x0B53] and not _0x1601[_0x0B53] then
_0x1601[_0x0B53] = true
_0xBA7F[#_0xBA7F + 1] = _0x0B53
end
end
for _0x0B53 in pairs(_0x6BCA.AutoPlaySets) do
if not _0x1601[_0x0B53] then
_0x1601[_0x0B53] = true
_0xBA7F[#_0xBA7F + 1] = _0x0B53
end
end
_0x6BCA.AutoPlaySetOrder = _0xBA7F
end
if not _0x6BCA.AutoPlaySets[_0x6BCA.ActiveAutoPlaySet] then
_0x6BCA.ActiveAutoPlaySet =string.char(68,101,102,97,117,108,116)end
local _0x29ED
local _0x2580local function _0xD7A6()
for _0x620A, _0x0245 in ipairs(_0xAD75) do
local _0xE530 = _0xF396._elements[_0x0245[1] ..string.char(47).. _0x0245[2]]
if _0xE530 and _0xE530.set_silent and _0x6BCA[_0x0245[3]] ~= nil then
pcall(_0xE530.set_silent, _0x6BCA[_0x0245[3]])
end
end
_0x31CF.LastGridCompute = 0
pcall(_0x80DD)
pcall(_0x63E3)
if _0x31CF.updatePlacementMarker then
pcall(_0x31CF.updatePlacementMarker)
end
if getgenv().AJ_HUB_REBUILD_CARDS then
pcall(getgenv().AJ_HUB_REBUILD_CARDS)
elseif getgenv().AJ_HUB_UPDATE_CARDS then
pcall(getgenv().AJ_HUB_UPDATE_CARDS)
end
_0x40FA()
end
local function _0xDE29(_0x0B53)
local _0xCF26 = _0x6BCA.AutoPlaySets[_0x0B53]
if not _0xCF26 then
return false
end
local _0xBAAC = _0x393E(_0xCF26.Settings or {})local _0xD6D3 = _0x409C(_0xCF26.Team or {}, _0x3C48(true))
if _0xD6D3 then
local _0xB362 = false
for savedSlot, nowSlot in pairs(_0xD6D3) do
if savedSlot ~= nowSlot then
_0xB362 = true
end
end
if _0xB362 then
for _0x620A, tableKey in ipairs(_0x1260) do
local _0xD9FE = _0xBAAC[tableKey]
if type(_0xD9FE) ==string.char(116,97,98,108,101)then
local _0x1DC4 = {}
for _0x311E, _0xA714 in pairs(_0xD9FE) do
if _0xD6D3[_0x311E] then
_0x1DC4[_0xD6D3[_0x311E]] = _0xA714
end
end
for _0x311E, _0xA714 in pairs(_0xD9FE) do
if _0xD6D3[_0x311E] == nil and _0x1DC4[_0x311E] == nil then
_0x1DC4[_0x311E] = _0xA714
end
end
_0xBAAC[tableKey] = _0x1DC4
end
end
if type(_0xBAAC.PlacementOrder) ==string.char(116,97,98,108,101)then
local _0x95D0 = {}
for _0x620A, _0x311E in ipairs(_0xBAAC.PlacementOrder) do
_0x95D0[#_0x95D0 + 1] = _0xD6D3[_0x311E] or _0x311E
end
_0xBAAC.PlacementOrder = _0x95D0
end
end
end
for _0x620A, _0x2278 in ipairs(_0xE9A4) do
if _0xBAAC[_0x2278] ~= nil then
_0x6BCA[_0x2278] = _0xBAAC[_0x2278]
end
end
_0x6BCA.ActiveAutoPlaySet = _0x0B53
_0xD7A6()
return true
end
local function _0xBFCF()
if not _0x2580 then
return
end
local _0xCF26 = _0x6BCA.AutoPlaySets[_0x6BCA.ActiveAutoPlaySet]
local _0x2FBF = _0xCF26 and _0xCF26.Team or {}
local _0x7D8B = _0x3C48(false)
local _0x673C = {string.char(83,97,118,101,100,32,116,101,97,109,58,32).. _0x5D63(_0x2FBF)}
local _0x0860 =string.char(67,117,114,114,101,110,116,32,116,101,97,109,58,32).. _0x5D63(_0x7D8B)
if #_0x2FBF > 0 and #_0x7D8B > 0 then
_0x0860 = _0x0860 .. (_0x7B98(_0x2FBF, _0x7D8B) andstring.char(32,32,40,115,97,109,101,32,116,101,97,109,41)orstring.char(32,32,40,100,105,102,102,101,114,101,110,116,32,116,101,97,109,41))
end
_0x673C[#_0x673C + 1] = _0x0860
if _0xCF26 and not _0xF010(_0xCF26.Settings or {}, _0x1E21()) then
_0x673C[#_0x673C + 1] =string.char(85,110,115,97,118,101,100,32,99,104,97,110,103,101,115,58,32,112,114,101,115,115,32,83,97,118,101,32,83,101,116,32,116,111,32,107,101,101,112,32,116,104,101,109,32,105,110,32,116,104,105,115,32,115,101,116)end
_0x2580.items[string.char(110,97,109,101)].Text = table.concat(_0x673C,string.char(10))
end
local function _0x8733()
if _0x29ED then
_0x29ED:refresh_options(_0x6BCA.AutoPlaySetOrder)
_0x29ED.set_silent(_0x6BCA.ActiveAutoPlaySet)
end
_0xBFCF()
endlocal _0x27BA = _0xAE51:section({_0x0B53 =string.char(65,117,116,111,32,80,108,97,121,32,83,101,116,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,53,51,49,55), _0xFFC2 = true, size = 1})
_0x29ED = _0x27BA:dropdown({
_0x0B53 =string.char(83,101,116),
items = _0x6BCA.AutoPlaySetOrder,
_0xFFC2 = _0x6BCA.ActiveAutoPlaySet,
_0xD032 = function(_0x3A18)
if _0x3A18 == _0x6BCA.ActiveAutoPlaySet then
return
end
if _0xDE29(_0x3A18) then
local _0xCDF2 = _0x6BCA.AutoPlaySets[_0x3A18].Team or {}
local _0x7D8B = _0x3C48(false)
if #_0xCDF2 > 0 and #_0x7D8B > 0 and not _0x7B98(_0xCDF2, _0x7D8B) then
_0x69A0(string.char(76,111,97,100,101,100,32,34).. _0x3A18 ..string.char(34,46,32,89,111,117,114,32,99,117,114,114,101,110,116,32,116,101,97,109,32,105,115,32,110,111,116,32,116,104,101,32,116,101,97,109,32,115,97,118,101,100,32,105,110,32,116,104,105,115,32,115,101,116,46))
else
_0x69A0(string.char(76,111,97,100,101,100,32,34).. _0x3A18 ..string.char(34,46))
end
_0xBFCF()
end
end
})
_0x2580 = _0x27BA:label({_0x0B53 =string.char(46,46,46)})
_0x27BA:button({
_0x0B53 =string.char(83,97,118,101,32,83,101,116),
_0xD032 = function()
local _0x0B53 = _0x6BCA.ActiveAutoPlaySet
local _0x11B7 = _0x3C48(true)
_0x6BCA.AutoPlaySets[_0x0B53] = {Team = _0x11B7, Settings = _0x1E21()}
_0x40FA()
_0xBFCF()
_0x69A0(string.char(83,97,118,101,100,32,34).. _0x0B53 ..string.char(34,32,119,105,116,104,32,116,101,97,109,58,32).. _0x5D63(_0x11B7))
end
})
_0x27BA:textbox({_0x0B53 =string.char(78,101,119,32,115,101,116,32,110,97,109,101), _0x2A98 =string.char(97,117,116,111,112,108,97,121,95,115,101,116,95,110,97,109,101), _0x9B70 =string.char(76,101,97,118,101,32,101,109,112,116,121,32,102,111,114,32,116,104,101,32,110,101,120,116,32,110,117,109,98,101,114)})
_0x27BA:button({
_0x0B53 =string.char(67,114,101,97,116,101,32,83,101,116,32,40,102,114,111,109,32,99,117,114,114,101,110,116,32,116,101,97,109,41),
_0xD032 = function()
local _0x0B53 = tostring(_0xF396.flags[string.char(97,117,116,111,112,108,97,121,95,115,101,116,95,110,97,109,101)] or"")
_0x0B53 = string.sub((string.gsub(string.gsub(_0x0B53,string.char(94,37,115,43),""),string.char(37,115,43,36),"")), 1, 24)
if _0x0B53 ==""then
local _0x27C9 = #_0x6BCA.AutoPlaySetOrder + 1
_0x0B53 =string.char(83,101,116,32).. _0x27C9
while _0x6BCA.AutoPlaySets[_0x0B53] do
_0x27C9 = _0x27C9 + 1
_0x0B53 =string.char(83,101,116,32).. _0x27C9
end
end
for existing in pairs(_0x6BCA.AutoPlaySets) do
if string.lower(existing) == string.lower(_0x0B53) then
_0x69A0(string.char(65,32,115,101,116,32,99,97,108,108,101,100,32,34).. existing ..string.char(34,32,97,108,114,101,97,100,121,32,101,120,105,115,116,115,46))
return
end
end
local _0x11B7 = _0x3C48(true)
_0x6BCA.AutoPlaySets[_0x0B53] = {Team = _0x11B7, Settings = _0x1E21()}
table.insert(_0x6BCA.AutoPlaySetOrder, _0x0B53)
_0x6BCA.ActiveAutoPlaySet = _0x0B53
if _0xF396.config_flags[string.char(97,117,116,111,112,108,97,121,95,115,101,116,95,110,97,109,101)] then
_0xF396.config_flags[string.char(97,117,116,111,112,108,97,121,95,115,101,116,95,110,97,109,101)]("")
end
_0x8733()
_0x40FA()
_0x69A0(string.char(67,114,101,97,116,101,100,32,34).. _0x0B53 ..string.char(34,32,119,105,116,104,32,116,101,97,109,58,32).. _0x5D63(_0x11B7))
end
})
_0x27BA:button({
_0x0B53 =string.char(68,101,108,101,116,101,32,83,101,116),
_0xD032 = function()
local _0x0B53 = _0x6BCA.ActiveAutoPlaySet
if _0x0B53 ==string.char(68,101,102,97,117,108,116)then
_0x69A0(string.char(84,104,101,32,68,101,102,97,117,108,116,32,115,101,116,32,99,97,110,39,116,32,98,101,32,100,101,108,101,116,101,100,46))
return
end
_0xF396._hub:Confirm(string.char(68,101,108,101,116,101,32,116,104,101,32,115,101,116,32,34).. _0x0B53 ..string.char(34,63,32,73,116,115,32,115,97,118,101,100,32,115,101,116,116,105,110,103,115,32,97,110,100,32,116,101,97,109,32,97,114,101,32,108,111,115,116,46), function(confirmed)
if not confirmed or not _0x6BCA.AutoPlaySets[_0x0B53] then
return
end
_0x6BCA.AutoPlaySets[_0x0B53] = nil
for _0x27C9, existing in ipairs(_0x6BCA.AutoPlaySetOrder) do
if existing == _0x0B53 then
table.remove(_0x6BCA.AutoPlaySetOrder, _0x27C9)
break
end
end
_0xDE29(string.char(68,101,102,97,117,108,116))
_0x8733()
_0x69A0(string.char(68,101,108,101,116,101,100,32,34).. _0x0B53 ..string.char(34,46,32,84,104,101,32,68,101,102,97,117,108,116,32,115,101,116,32,105,115,32,108,111,97,100,101,100,46))
end,string.char(68,101,108,101,116,101),string.char(67,97,110,99,101,108))
end
})
_0x27BA:toggle({
_0x0B53 =string.char(83,119,105,116,99,104,32,83,101,116,32,66,121,32,84,101,97,109),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoSelectSetByTeam == true,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSelectSetByTeam = _0x3A18
end
})
_0x27BA:label({_0x0B53 =string.char(87,104,101,110,32,111,110,44,32,116,104,101,32,115,101,116,32,115,97,118,101,100,32,102,111,114,32,121,111,117,114,32,101,113,117,105,112,112,101,100,32,116,101,97,109,32,105,115,32,108,111,97,100,101,100,32,105,110,32,116,104,101,32,108,111,98,98,121)})
_0xBFCF()
task.spawn(function()
local _0x002D, _0xC36A = nil, 0
while getgenv().AJ_HUB_LIBRARY == _0xF396 do
pcall(_0xBFCF)
_0xC36A = _0xC36A + 1
if _0x6BCA.AutoSelectSetByTeam and _0xC36A % 2 == 0 and _0x733B() then
pcall(function()
local _0x7D8B = _0x3C48(false)
local _0x0935
if #_0x7D8B > 0 then
local _0x5C16 = _0x6BCA.AutoPlaySets[_0x6BCA.ActiveAutoPlaySet]
if _0x5C16 and _0x7B98(_0x5C16.Team or {}, _0x7D8B) then
_0x0935 = _0x6BCA.ActiveAutoPlaySet
else
for _0x620A, _0x0B53 in ipairs(_0x6BCA.AutoPlaySetOrder) do
local _0xCF26 = _0x6BCA.AutoPlaySets[_0x0B53]
if _0xCF26 and _0x7B98(_0xCF26.Team or {}, _0x7D8B) then
_0x0935 = _0x0B53
break
end
end
end
endif _0x0935 and _0x0935 ~= _0x6BCA.ActiveAutoPlaySet then
if _0x002D == _0x0935 then
_0x002D = nil
if _0xDE29(_0x0935) then
_0x8733()
_0x69A0(string.char(84,101,97,109,32,114,101,99,111,103,110,105,115,101,100,58,32,108,111,97,100,101,100,32,34).. _0x0935 ..string.char(34,46))
end
else
_0x002D = _0x0935
end
else
_0x002D = nil
end
end)
end
task.wait(1)
end
end)
end)(_0x3EB0)
local _0xE69B = _0x3EB0:section({_0x0B53 =string.char(80,108,97,99,101,109,101,110,116,32,38,32,85,112,103,114,97,100,101,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,53,51,49,55), _0xFFC2 = true, size = 1})
_0xE69B:toggle({
_0x0B53 =string.char(65,117,116,111,32,80,108,97,99,101,32,85,110,105,116,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoPlaceEnabled,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoPlaceEnabled = _0x3A18
if _0x3A18 then
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end
end
})
_0xE69B:slider({
_0x0B53 =string.char(65,117,116,111,32,80,108,97,99,101,32,80,97,116,104),
_0x4C84 = 0,
max = 100,
interval = 1,
_0xFFC2 = _0x6BCA.PathPercentage,
suffix =string.char(37),
_0xD032 = function(_0x3A18)
_0x6BCA.PathPercentage = _0x3A18
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
for _0x620A, _0x8823 in pairs(_0x8FE1) do
pcall(_0x8823)
end
end
})
_0xE69B:slider({
_0x0B53 =string.char(71,114,105,100,32,83,112,97,99,105,110,103),
_0x4C84 = 1.5,
max = 8,
interval = 0.5,
_0xFFC2 = _0x6BCA.PlacementSpacing or 2.0,
suffix =string.char(115,116,117,100,115),
_0xD032 = function(_0x3A18)
_0x6BCA.PlacementSpacing = _0x3A18
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end
})
_0xE69B:toggle({
_0x0B53 =string.char(80,108,97,99,101,32,65,110,121,119,104,101,114,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.PlaceAnywhere,
_0xD032 = function(_0x3A18)
_0x6BCA.PlaceAnywhere = _0x3A18
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end
})
_0xE69B:toggle({
_0x0B53 =string.char(67,117,115,116,111,109,32,80,108,97,99,101,109,101,110,116,32,65,114,101,97),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = (_0x6BCA.UseCustomPlacementArea ~= false),
_0xD032 = function(_0x3A18)
_0x6BCA.UseCustomPlacementArea = _0x3A18
_0x31CF.updatePlacementMarker()
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end
})
_0xE69B:toggle({
_0x0B53 =string.char(80,108,97,99,101,32,85,110,105,116,32,83,116,105,99,107,32,84,111,32,80,108,97,121,101,114,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.PlaceStickToPlayers,
_0xD032 = function(_0x3A18)
_0x6BCA.PlaceStickToPlayers = _0x3A18
_0x31CF.PlayerAnchors = nil
_0x31CF.StickClusterCenter = nil
_0x31CF.GriffinBuffCompleted = false
end
})
_0xE69B:button({
_0x0B53 =string.char(83,101,116,32,80,108,97,99,101,109,101,110,116,32,65,114,101,97,32,40,67,108,105,99,107,32,77,97,112,41),
_0xD032 = function()
_0x31CF.startPickingPlacementArea()
end
})
_0xE69B:button({
_0x0B53 =string.char(67,108,101,97,114,32,80,108,97,99,101,109,101,110,116,32,65,114,101,97,32,40,67,117,114,114,101,110,116,32,77,97,112,41),
_0xD032 = function()
_0x31CF.clearPlacementArea()
end
})
_0xE69B:toggle({
_0x0B53 =string.char(65,117,116,111,32,85,112,103,114,97,100,101,32,85,110,105,116,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoUpgradeEnabled,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoUpgradeEnabled = _0x3A18
end
})
_0xE69B:label({_0x0B53 =string.char(85,115,101,115,32,116,104,101,32,105,110,45,103,97,109,101,32,97,117,116,111,32,117,112,103,114,97,100,101,32,40,121,111,117,114,32,117,112,103,114,97,100,101,32,112,114,105,111,114,105,116,121,44,32,49,32,116,111,32,51,41)})
_0xE69B:toggle({
_0x0B53 =string.char(65,117,116,111,32,85,115,101,32,65,98,105,108,105,116,105,101,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoAbilitiesEnabled,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoAbilitiesEnabled = _0x3A18
end
})
_0xE69B:toggle({
_0x0B53 =string.char(83,104,111,119,32,80,108,97,99,101,109,101,110,116,32,71,114,105,100),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.ShowPlaceArea,
_0xD032 = function(_0x3A18)
_0x6BCA.ShowPlaceArea = _0x3A18
if not _0x733B() then
_0x63E3()
else
local _0x936C = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if _0x936C then _0x936C:Destroy() end
end
end
})
_0xE69B:toggle({
_0x0B53 =string.char(83,104,111,119,32,78,101,120,116,32,80,108,97,99,101,109,101,110,116),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.ShowNextPlacement,
_0xD032 = function(_0x3A18)
_0x6BCA.ShowNextPlacement = _0x3A18
if not _0x733B() then
_0x86C0()
else
local _0x0AF9 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119))
if _0x0AF9 then _0x0AF9:Destroy() end
end
end
})
local _0x42EB = _0xF24C:column({size = 1})
local _0x1D53 = _0x42EB:section({_0x0B53 =string.char(77,97,116,99,104), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,48,55,50,50), _0xFFC2 = true, size = 0.68})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,83,116,97,114,116),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoStart,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoStart = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,83,107,105,112,32,87,97,118,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoWaveSkip,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoWaveSkip = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,82,101,112,108,97,121),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoReplay,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoReplay = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,67,108,111,115,101,32,82,101,115,117,108,116,115,32,83,99,114,101,101,110),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoDismissResults == true,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoDismissResults = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,78,101,120,116,32,83,116,111,114,121),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoNextStory,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoNextStory = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,78,101,120,116,32,82,111,111,109),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoNextRoom,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoNextRoom = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,78,101,120,116,32,80,111,114,116,97,108),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoNextPortal,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoNextPortal = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,117,116,111,32,76,101,97,118,101),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoLeave,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoLeave = _0x3A18
end
})
_0x1D53:toggle({
_0x0B53 =string.char(65,110,116,105,32,80,117,110,105,115,104,109,101,110,116),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AntiPunishment,
_0xD032 = function(_0x3A18)
_0x6BCA.AntiPunishment = _0x3A18
if not _0x3A18 then
pcall(function()
local _0xE71A = _0xD5C8.Character
local _0xB303 = _0xE71A and _0xE71A:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0xFB27 = _0xE71A and _0xE71A:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xB303 and _0xFB27 then
_0xB303:MoveTo(_0xFB27.Position)
end
end)
end
end
})
local _0x5D16 = _0x42EB:section({_0x0B53 =string.char(66,117,102,102,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,49,56,53,53), _0xFFC2 = true, size = 0.32})
_0x5D16:toggle({
_0x0B53 =string.char(65,117,116,111,32,66,117,102,102,32,87,101,110,100,121),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoBuffWendy,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoBuffWendy = _0x3A18
end
})
_0x5D16:toggle({
_0x0B53 =string.char(65,117,116,111,32,66,117,102,102,32,67,111,109,109,97,110,100,101,114),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoBuffCommander,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoBuffCommander = _0x3A18
end
})
end
;(function()
_0x6BCA.PlacementOrder = _0x6BCA.PlacementOrder or {1, 2, 3, 4, 5, 6}
_0x6BCA.SlotUpgradePriority = _0x6BCA.SlotUpgradePriority or {[1] = 1, [2] = 2, [3] = 3, [4] = 3, [5] = 3, [6] = 3}
_0x6BCA.UseCustomPlacementOrder = true
local _0xAE51 = _0xEC69:column({_0xA31A =string.char(70,117,108,108)})
local _0x27BA = _0xAE51:section({_0x0B53 =string.char(69,113,117,105,112,112,101,100,32,85,110,105,116,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,57,56,56,48,51,55), _0xFFC2 = true, size = 1})
local _0x2B6E = _0x27BA.items[string.char(101,108,101,109,101,110,116,115)]
local function _0x163C(slotNumber)
local _0x9C2D = _0xD5C8.PlayerGui:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
if not _0x9C2D or not _0x9C2D:FindFirstChild(string.char(76,105,118,101,115)) or not _0x9C2D.Lives:FindFirstChild(string.char(70,114,97,109,101)) then return nil end
local _0xB4D6 = _0x9C2D.Lives.Frame:FindFirstChild(string.char(85,110,105,116,115))
if not _0xB4D6 then return nil end
local _0x241D = _0xB4D6:FindFirstChild(tostring(slotNumber))
if not _0x241D then return nil end
local _0x80F7 = _0x241D:FindFirstChildWhichIsA(string.char(87,111,114,108,100,77,111,100,101,108), true)
local _0x4D1D = _0x80F7 and _0x80F7:FindFirstChildWhichIsA(string.char(77,111,100,101,108))
if not _0x4D1D then return nil end
local _0xED4E = Instance.new(string.char(86,105,101,119,112,111,114,116,70,114,97,109,101))
_0xED4E.Size = UDim2.new(1, 0, 1, 0)
_0xED4E.BackgroundTransparency = 1
_0xED4E.BorderSizePixel = 0
_0xED4E.Active = false
local _0x8942 = Instance.new(string.char(87,111,114,108,100,77,111,100,101,108), _0xED4E)
local _0xD6B8 = _0x4D1D:Clone()
_0xD6B8.Parent = _0x8942
local _0xC8BE = Instance.new(string.char(67,97,109,101,114,97), _0xED4E)
_0xC8BE.FieldOfView = 36
local _0xB84E = _0xD6B8:FindFirstChild(string.char(72,101,97,100)) or _0xD6B8:FindFirstChild(string.char(102,97,107,101,104,101,97,100)) or _0xD6B8.PrimaryPart
if _0xB84E then
local _0xAFE8 = _0xB84E.CFrame.LookVector
local _0x4389 = _0xB84E.Position + (_0xAFE8 * 2.3) + Vector3.new(0, 0.15, 0)
_0xC8BE.CFrame = CFrame.new(_0x4389, _0xB84E.Position)
else
_0xC8BE.CFrame = CFrame.new(Vector3.new(0, 0.25, 2.4), Vector3.new(0, 0, 0))
end
_0xED4E.CurrentCamera = _0xC8BE
return _0xED4E
end
local _0x1263 = _0x0A68()
local _0x846C = {}
for i = 1, 6 do
_0x846C[i] =string.char(83,108,111,116,32).. i
end
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x8F48.slot and _0x8F48.name then
_0x846C[_0x8F48.slot] = _0x8F48.name
end
end
table.clear(_0x8FE1)
local _0x59A8 = {}
local _0x18CD = nil
local function _0x2C11()
if _0x18CD then
local _0x8823 = _0x18CD
_0x18CD = nil
pcall(_0x8823)
end
end
pcall(function()
if _0x2B6E and _0x2B6E:IsA(string.char(83,99,114,111,108,108,105,110,103,70,114,97,109,101)) then
_0x2B6E:GetPropertyChangedSignal(string.char(67,97,110,118,97,115,80,111,115,105,116,105,111,110)):Connect(_0x2C11)
end
end)
local function _0xC490(_0x311E, targetP)
local _0x9219 = table.find(_0x6BCA.PlacementOrder, _0x311E) or _0x311E
if _0x9219 == targetP then return end
local _0x7544 = _0x6BCA.PlacementOrder[targetP]
_0x6BCA.PlacementOrder[targetP] = _0x311E
_0x6BCA.PlacementOrder[_0x9219] = _0x7544
_0x6BCA.UseCustomPlacementOrder = true
for _0x620A, _0x8823 in pairs(_0x8FE1) do
_0x8823()
end
_0x40FA()
end
getgenv().AJ_HUB_SET_PLACE_PRIORITY = _0xC490
local function _0xAB70(_0x311E, targetP)
targetP = math.clamp(targetP, 1, 3)if _0x31CF.GetUpgradePriority(_0x311E) == targetP then return end
_0x6BCA.SlotUpgradePriority[_0x311E] = targetP
for _0x620A, _0x8823 in pairs(_0x8FE1) do
_0x8823()
end
_0x40FA()
end
getgenv().AJ_HUB_SET_UPG_PRIORITY = _0xAB70
local function _0x61EC(_0x311E)
local _0xBDB7 = _0x6BCA.UnitCustomSettings[_0x311E] or {}
local _0xCDEB = _0x846C[_0x311E] or (string.char(83,108,111,116,32).. _0x311E)
local _0x6777 = Instance.new(string.char(70,114,97,109,101))
_0x6777.Name =string.char(85,110,105,116,67,97,114,100,95).. _0x311E
_0x6777.Size = UDim2.new(1, 0, 0, 52)
_0x6777.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
_0x6777.ClipsDescendants = true
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x6777).CornerRadius = UDim.new(0, 7)
local _0xEA43 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x6777)
_0xEA43.Color = Color3.fromRGB(42, 42, 50)
_0xEA43.Thickness = 1
_0x6777.LayoutOrder = table.find(_0x6BCA.PlacementOrder, _0x311E) or _0x311E
_0x6777.Parent = _0x2B6E
local _0xFAE9 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xFAE9.Name =string.char(72,101,97,100,101,114)_0xFAE9.Size = UDim2.new(1, 0, 0, 52)
_0xFAE9.BackgroundTransparency = 1
_0xFAE9.Text =""_0xFAE9.ZIndex = 25
_0xFAE9.Active = true
_0xFAE9.Parent = _0x6777
local _0x11BB = Instance.new(string.char(70,114,97,109,101))
_0x11BB.Size = UDim2.new(0, 40, 0, 40)
_0x11BB.Position = UDim2.new(0, 8, 0.5, -20)
_0x11BB.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
_0x11BB.Active = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x11BB).CornerRadius = UDim.new(0, 7)
local _0xF2FF = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x11BB)
_0xF2FF.Color = Color3.fromRGB(50, 50, 62)
_0x11BB.Parent = _0xFAE9
local _0x2708 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x2708.Size = UDim2.new(1, 0, 1, 0)
_0x2708.BackgroundTransparency = 1
_0x2708.Font = Enum.Font.GothamBold
_0x2708.TextSize = 13
_0x2708.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x2708.Text = tostring(_0x311E)
_0x2708.Active = false
_0x2708.Parent = _0x11BB
pcall(function()
local _0xED4E = _0x163C(_0x311E)
if _0xED4E then
_0xED4E.Active = false
_0x2708.Visible = false
_0xED4E.Parent = _0x11BB
end
end)
local _0xFCFD = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xFCFD.Size = UDim2.new(0, 220, 0, 18)
_0xFCFD.Position = UDim2.new(0, 56, 0, 8)
_0xFCFD.BackgroundTransparency = 1
_0xFCFD.Font = Enum.Font.GothamBold
_0xFCFD.TextSize = 13
_0xFCFD.TextColor3 = Color3.fromRGB(255, 255, 255)
_0xFCFD.TextXAlignment = Enum.TextXAlignment.Left
_0xFCFD.TextTruncate = Enum.TextTruncate.AtEnd
_0xFCFD.Text = _0xCDEB
_0xFCFD.Active = false
_0xFCFD.Parent = _0xFAE9
local _0xE92B = Instance.new(string.char(70,114,97,109,101))
_0xE92B.Size = UDim2.new(1, -90, 0, 18)
_0xE92B.Position = UDim2.new(0, 56, 0, 28)
_0xE92B.BackgroundTransparency = 1
_0xE92B.Active = false
local _0x86BA = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0xE92B)
_0x86BA.FillDirection = Enum.FillDirection.Horizontal
_0x86BA.Padding = UDim.new(0, 5)
_0xE92B.Parent = _0xFAE9
local function _0x377D(initialText, _0xFC27, _0xDC9E, strokeColor)
local _0x2407 = Instance.new(string.char(70,114,97,109,101))
_0x2407.BackgroundColor3 = _0xFC27 or Color3.fromRGB(36, 36, 44)
_0x2407.Size = UDim2.new(0, 0, 1, 0)
_0x2407.AutomaticSize = Enum.AutomaticSize.X
_0x2407.Active = false
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x2407).CornerRadius = UDim.new(0, 4)
if strokeColor then
local _0xEB28 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x2407)
_0xEB28.Color = strokeColor
_0xEB28.Thickness = 1
end
local _0xDDE6 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x2407)
_0xDDE6.PaddingLeft = UDim.new(0, 6)
_0xDDE6.PaddingRight = UDim.new(0, 6)
local _0x18F0 = Instance.new(string.char(84,101,120,116,76,97,98,101,108), _0x2407)
_0x18F0.Size = UDim2.new(1, 0, 1, 0)
_0x18F0.BackgroundTransparency = 1
_0x18F0.Font = Enum.Font.GothamBold
_0x18F0.TextSize = 10
_0x18F0.TextColor3 = _0xDC9E or Color3.fromRGB(220, 220, 230)
_0x18F0.Text = initialText
_0x18F0.Active = false
_0x2407.Parent = _0xE92B
return _0x18F0, _0x2407
end
local _0x3574 = table.find(_0x6BCA.PlacementOrder, _0x311E) or _0x311E
local _0x0B2F = _0x31CF.GetUpgradePriority(_0x311E)
local _0xD4B0 = _0x6BCA.SlotLimits[_0x311E] or 6
local _0xD876 = _0x6BCA.SlotMaxUpgrades[_0x311E] or 15
local _0x2D4E, _0xAFD5 = _0x377D(string.char(80,108,97,99,101,32,35).. _0x3574, Color3.fromRGB(183, 176, 205), Color3.fromRGB(18, 18, 24))
_0x8785(_0xAFD5, 45)
local _0x243C, _0x5BBC = _0x377D(string.char(85,112,103,32,35).. _0x0B2F, Color3.fromRGB(36, 36, 44), Color3.fromRGB(213, 199, 183), Color3.fromRGB(183, 176, 205))
local _0xE100 = _0x377D((_0xD4B0 == 0 andstring.char(83,107,105,112)or (_0xD4B0 > 5 andstring.char(77,97,120)or (_0xD4B0 ..string.char(32,77,97,120)))), Color3.fromRGB(34, 34, 42), (_0xD4B0 == 0 and Color3.fromRGB(239, 68, 68) or Color3.fromRGB(220, 220, 230)))
local _0x558F = _0x377D((_0xD876 > 12 andstring.char(77,97,120)or (string.char(85,112,103,114,97,100,101,32).. _0xD876)), Color3.fromRGB(34, 34, 42), Color3.fromRGB(220, 220, 230))
local _0xD8DC, _0xF325 = _0x377D(string.char(73,100,101,97,108,32,76,111,111,112), Color3.fromRGB(48, 36, 68), Color3.fromRGB(213, 199, 240), Color3.fromRGB(183, 176, 205))
_0xF325.Visible = false
local _0xE422, _0x8110 = _0x377D(string.char(65,117,116,111,32,71,114,105,102,102,105,116,104), Color3.fromRGB(68, 36, 48), Color3.fromRGB(240, 199, 213), Color3.fromRGB(205, 176, 183))
_0x8110.Visible = false
local _0x15C2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x15C2.Size = UDim2.new(0, 16, 0, 16)
_0x15C2.Position = UDim2.new(1, -22, 0.5, -8)
_0x15C2.BackgroundTransparency = 1
_0x15C2.Font = Enum.Font.SourceSansBold
_0x15C2.TextSize = 14
_0x15C2.TextColor3 = Color3.fromRGB(170, 170, 185)
_0x15C2.Text =string.char(226,150,188)_0x15C2.Active = false
_0x15C2.Parent = _0xFAE9
local _0x271D = Instance.new(string.char(70,114,97,109,101))
_0x271D.Name =string.char(66,111,100,121)_0x271D.Size = UDim2.new(1, 0, 0, 330)
_0x271D.Position = UDim2.new(0, 0, 0, 52)
_0x271D.BackgroundTransparency = 1
_0x271D.Parent = _0x6777
local _0xDB2A = Instance.new(string.char(70,114,97,109,101))
_0xDB2A.Size = UDim2.new(1, -16, 0, 1)
_0xDB2A.Position = UDim2.new(0, 8, 0, 0)
_0xDB2A.BackgroundColor3 = Color3.fromRGB(38, 38, 46)
_0xDB2A.BorderSizePixel = 0
_0xDB2A.Parent = _0x271D
local _0x1991 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x271D)
_0x1991.Padding = UDim.new(0, 6)
_0x1991.FillDirection = Enum.FillDirection.Vertical
local _0xBD46 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x271D)
_0xBD46.PaddingTop = UDim.new(0, 8)
_0xBD46.PaddingLeft = UDim.new(0, 8)
_0xBD46.PaddingRight = UDim.new(0, 8)
local function _0x5D15(labelText, initialP, isPlacement, onPick, maxP)
maxP = maxP or 6
local _0x4425 = Instance.new(string.char(70,114,97,109,101))
_0x4425.Size = UDim2.new(1, 0, 0, 24)
_0x4425.BackgroundTransparency = 1
_0x4425.Parent = _0x271D
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Size = UDim2.new(0, 130, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.Font = Enum.Font.GothamBold
_0xA9E2.TextSize = 11
_0xA9E2.TextColor3 = Color3.fromRGB(240, 240, 245)
_0xA9E2.TextXAlignment = Enum.TextXAlignment.Left
_0xA9E2.Text = labelText
_0xA9E2.Parent = _0x4425
local _0x3A03 = Instance.new(string.char(70,114,97,109,101))
_0x3A03.Size = UDim2.new(0, 180, 1, 0)
_0x3A03.Position = UDim2.new(0, 135, 0, 0)
_0x3A03.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3A03).CornerRadius = UDim.new(0, 5)
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x3A03)
_0x63E0.Color = Color3.fromRGB(44, 44, 56)
_0x63E0.Thickness = 1
_0x3A03.Parent = _0x4425
local _0xAC79 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xAC79.Size = UDim2.new(0, 24, 1, 0)
_0xAC79.Position = UDim2.new(0, 0, 0, 0)
_0xAC79.BackgroundTransparency = 1
_0xAC79.Font = Enum.Font.GothamBold
_0xAC79.TextSize = 11
_0xAC79.Text =string.char(226,151,132)_0xAC79.Parent = _0x3A03
local _0xF34C = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xF34C.Size = UDim2.new(0, 24, 1, 0)
_0xF34C.Position = UDim2.new(1, -24, 0, 0)
_0xF34C.BackgroundTransparency = 1
_0xF34C.Font = Enum.Font.GothamBold
_0xF34C.TextSize = 11
_0xF34C.Text =string.char(226,150,186)_0xF34C.Parent = _0x3A03
local _0xA85C = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xA85C.Size = UDim2.new(1, -48, 1, 0)
_0xA85C.Position = UDim2.new(0, 24, 0, 0)
_0xA85C.BackgroundTransparency = 1
_0xA85C.Font = Enum.Font.GothamBold
_0xA85C.TextSize = 11
_0xA85C.TextColor3 = Color3.fromRGB(183, 176, 205)
_0xA85C.Parent = _0x3A03
local _0x9219 = initialP
local function _0x4305(_0x6B3F)
_0x9219 = math.clamp(_0x6B3F, 1, maxP)
_0xA85C.Text = tostring(_0x9219)
_0xAC79.TextColor3 = (_0x9219 > 1) and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(75, 75, 85)
_0xF34C.TextColor3 = (_0x9219 < maxP) and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(75, 75, 85)
end
_0x4305(initialP)
_0xAC79.MouseButton1Click:Connect(function()
if _0x9219 > 1 then
onPick(_0x9219 - 1)
end
end)
_0xF34C.MouseButton1Click:Connect(function()
if _0x9219 < maxP then
onPick(_0x9219 + 1)
end
end)
_0xA85C.MouseButton1Click:Connect(function()
local _0x55C3 = _0xF396 and _0xF396.items
if not _0x55C3 then return end
_0x2C11()
local _0x342E = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x342E.Size = UDim2.new(1, 0, 1, 0)
_0x342E.BackgroundTransparency = 1
_0x342E.Text =""_0x342E.ZIndex = 499
_0x342E.Parent = _0x55C3
local _0x3093 = Instance.new(string.char(70,114,97,109,101))
local _0xC4A4 = _0x3A03.AbsolutePosition
local _0x81E1 = _0x3A03.AbsoluteSize
_0x3093.Position = UDim2.fromOffset(_0xC4A4.X, _0xC4A4.Y + _0x81E1.Y + 3)
_0x3093.Size = UDim2.fromOffset(_0x81E1.X, maxP * 24 + 6)
_0x3093.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
_0x3093.ZIndex = 500
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3093).CornerRadius = UDim.new(0, 5)
local _0x22E7 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x3093)
_0x22E7.Color = Color3.fromRGB(183, 176, 205)
_0x22E7.Thickness = 1
_0x3093.Parent = _0x55C3
local _0x9CAA = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x3093)
_0x9CAA.Padding = UDim.new(0, 2)
local _0x8530 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x3093)
_0x8530.PaddingTop = UDim.new(0, 3)
_0x8530.PaddingBottom = UDim.new(0, 3)
_0x8530.PaddingLeft = UDim.new(0, 3)
_0x8530.PaddingRight = UDim.new(0, 3)
local function _0x1C90()
if _0x3093 and _0x3093.Parent then _0x3093:Destroy() end
if _0x342E and _0x342E.Parent then _0x342E:Destroy() end
if _0x18CD == _0x1C90 then
_0x18CD = nil
end
end
_0x18CD = _0x1C90
_0x342E.MouseButton1Click:Connect(_0x1C90)
for i = 1, maxP do
local _0xF43E = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xF43E.Size = UDim2.new(1, 0, 0, 22)
_0xF43E.ZIndex = 501
local _0xC4A0 = (i == _0x9219)
_0xF43E.BackgroundColor3 = _0xC4A0 and Color3.fromRGB(38, 38, 48) or Color3.fromRGB(22, 22, 28)
_0xF43E.Font = Enum.Font.GothamMedium
_0xF43E.TextSize = 11
_0xF43E.TextColor3 = _0xC4A0 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(210, 210, 220)
_0xF43E.TextXAlignment = Enum.TextXAlignment.Left
_0xF43E.Text = (_0xC4A0 andstring.char(32,32,226,151,143,32,32)orstring.char(32,32,32,32,32,32)) .. tostring(i)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xF43E).CornerRadius = UDim.new(0, 4)
_0xF43E.Parent = _0x3093
_0xF43E.MouseEnter:Connect(function()
_0xF43E.BackgroundColor3 = Color3.fromRGB(44, 44, 56)
end)
_0xF43E.MouseLeave:Connect(function()
_0xF43E.BackgroundColor3 = (i == _0x9219) and Color3.fromRGB(38, 38, 48) or Color3.fromRGB(22, 22, 28)
end)
_0xF43E.MouseButton1Click:Connect(function()
_0x1C90()
onPick(i)
end)
end
end)
return _0x4305
end
local function _0x778B(labelText, initialVal, minVal, maxVal, onChange, formatFunc, step)
step = step or 1
local _0x4425 = Instance.new(string.char(70,114,97,109,101))
_0x4425.Size = UDim2.new(1, 0, 0, 24)
_0x4425.BackgroundTransparency = 1
_0x4425.Parent = _0x271D
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Size = UDim2.new(0, 130, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.Font = Enum.Font.GothamBold
_0xA9E2.TextSize = 11
_0xA9E2.TextColor3 = Color3.fromRGB(240, 240, 245)
_0xA9E2.TextXAlignment = Enum.TextXAlignment.Left
_0xA9E2.Text = labelText
_0xA9E2.Parent = _0x4425
local _0x3A03 = Instance.new(string.char(70,114,97,109,101))
_0x3A03.Size = UDim2.new(0, 180, 1, 0)
_0x3A03.Position = UDim2.new(0, 135, 0, 0)
_0x3A03.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3A03).CornerRadius = UDim.new(0, 5)
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x3A03)
_0x63E0.Color = Color3.fromRGB(44, 44, 56)
_0x63E0.Thickness = 1
_0x3A03.Parent = _0x4425
local _0xAC79 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xAC79.Size = UDim2.new(0, 24, 1, 0)
_0xAC79.Position = UDim2.new(0, 0, 0, 0)
_0xAC79.BackgroundTransparency = 1
_0xAC79.Font = Enum.Font.GothamBold
_0xAC79.TextSize = 13
_0xAC79.TextColor3 = Color3.fromRGB(183, 176, 205)
_0xAC79.Text =string.char(45)_0xAC79.Parent = _0x3A03
local _0x5F04 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5F04.Size = UDim2.new(1, -48, 1, 0)
_0x5F04.Position = UDim2.new(0, 24, 0, 0)
_0x5F04.BackgroundTransparency = 1
_0x5F04.Font = Enum.Font.GothamBold
_0x5F04.TextSize = 11
_0x5F04.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x5F04.Text = formatFunc and formatFunc(initialVal) or tostring(initialVal)
_0x5F04.Parent = _0x3A03
local _0xF34C = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xF34C.Size = UDim2.new(0, 24, 1, 0)
_0xF34C.Position = UDim2.new(1, -24, 0, 0)
_0xF34C.BackgroundTransparency = 1
_0xF34C.Font = Enum.Font.GothamBold
_0xF34C.TextSize = 13
_0xF34C.TextColor3 = Color3.fromRGB(183, 176, 205)
_0xF34C.Text =string.char(43)_0xF34C.Parent = _0x3A03
local _0x3AA6 = initialVal
local function _0xC203(newVal)
_0x3AA6 = math.clamp(newVal, minVal, maxVal)
_0x5F04.Text = formatFunc and formatFunc(_0x3AA6) or tostring(_0x3AA6)
onChange(_0x3AA6)
_0x40FA()
end
_0xAC79.MouseButton1Click:Connect(function() _0xC203(_0x3AA6 - step) end)
_0xF34C.MouseButton1Click:Connect(function() _0xC203(_0x3AA6 + step) end)
return {
_0x4305 = function()
_0x5F04.Text = formatFunc and formatFunc(_0x3AA6) or tostring(_0x3AA6)
end,
getValue = function() return _0x3AA6 end,
setValue = function(_0x22AE) _0xC203(_0x22AE) end
}
end
local function _0x626C(labelText, initialVal, minVal, maxVal, onChange, formatFunc)
local _0x4425 = Instance.new(string.char(70,114,97,109,101))
_0x4425.Size = UDim2.new(1, 0, 0, 24)
_0x4425.BackgroundTransparency = 1
_0x4425.Parent = _0x271D
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Size = UDim2.new(0, 130, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.Font = Enum.Font.GothamBold
_0xA9E2.TextSize = 11
_0xA9E2.TextColor3 = Color3.fromRGB(240, 240, 245)
_0xA9E2.TextXAlignment = Enum.TextXAlignment.Left
_0xA9E2.Text = labelText
_0xA9E2.Parent = _0x4425
local _0x3A03 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x3A03.Size = UDim2.new(0, 180, 1, 0)
_0x3A03.Position = UDim2.new(0, 135, 0, 0)
_0x3A03.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
_0x3A03.Text =""_0x3A03.AutoButtonColor = false
_0x3A03.Active = true
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3A03).CornerRadius = UDim.new(0, 5)
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x3A03)
_0x63E0.Color = Color3.fromRGB(44, 44, 56)
_0x63E0.Thickness = 1
_0x3A03.Parent = _0x4425
local _0xA67D = Instance.new(string.char(70,114,97,109,101))
_0xA67D.Name =string.char(84,114,97,99,107)_0xA67D.Size = UDim2.new(1, -54, 0, 4)
_0xA67D.Position = UDim2.new(0, 8, 0.5, -2)
_0xA67D.BackgroundColor3 = Color3.fromRGB(44, 44, 56)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xA67D).CornerRadius = UDim.new(1, 0)
_0xA67D.Parent = _0x3A03
local _0x3AA6 = math.clamp(initialVal or minVal, minVal, maxVal)
local _0xF17D = (_0x3AA6 - minVal) / math.max(1, maxVal - minVal)
local _0xDCE0 = Instance.new(string.char(70,114,97,109,101))
_0xDCE0.Name =string.char(70,105,108,108)_0xDCE0.Size = UDim2.new(_0xF17D, 0, 1, 0)
_0xDCE0.BackgroundColor3 = Color3.fromRGB(183, 176, 205)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xDCE0).CornerRadius = UDim.new(1, 0)
_0xDCE0.Parent = _0xA67D
local _0x4087 = Instance.new(string.char(70,114,97,109,101))
_0x4087.Name =string.char(75,110,111,98)_0x4087.Size = UDim2.new(0, 10, 0, 10)
_0x4087.Position = UDim2.new(_0xF17D, -5, 0.5, -5)
_0x4087.BackgroundColor3 = Color3.fromRGB(240, 240, 245)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x4087).CornerRadius = UDim.new(1, 0)
_0x4087.Parent = _0xA67D
local _0x5F04 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5F04.Name =string.char(86,97,108,76,98,108)_0x5F04.Size = UDim2.new(0, 42, 1, 0)
_0x5F04.Position = UDim2.new(1, -44, 0, 0)
_0x5F04.BackgroundTransparency = 1
_0x5F04.Font = Enum.Font.GothamBold
_0x5F04.TextSize = 10
_0x5F04.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x5F04.Text = formatFunc and formatFunc(_0x3AA6) or tostring(_0x3AA6)
_0x5F04.Parent = _0x3A03
local _0x0785 = false
local _0x91EE = 0
local _0x94C5 = nil
local function _0xAA17(posX)
local _0xA029 = _0xA67D.AbsolutePosition.X
local _0x52AE = _0xA67D.AbsoluteSize.X
if _0x52AE <= 0 then return end
local _0x8E48 = math.clamp((posX - _0xA029) / _0x52AE, 0, 1)
local _0x3A18 = math.floor(minVal + (maxVal - minVal) * _0x8E48 + 0.5)
_0x3A18 = math.clamp(_0x3A18, minVal, maxVal)
_0x3AA6 = _0x3A18
_0xDCE0.Size = UDim2.new(_0x8E48, 0, 1, 0)
_0x4087.Position = UDim2.new(_0x8E48, -5, 0.5, -5)
_0x5F04.Text = formatFunc and formatFunc(_0x3A18) or tostring(_0x3A18)
onChange(_0x3A18)
if _0x95D5() - _0x91EE >= 0.35 then
_0x91EE = _0x95D5()
_0x40FA()
end
end
local function _0xB1A3(posX)
_0x0785 = true
_0xF396._sliderDragging = true
if _0xF396._dragStateMap then
for _0x620A, _0xB2DF in pairs(_0xF396._dragStateMap) do
_0xB2DF.dragging = false
_0xB2DF.dragInput = nil
end
end
_0x94C5 = _0x5373(_0xA67D)
_0xAA17(posX)
end
local function _0xF69E()
if _0x0785 then
_0x0785 = false
_0xF396._sliderDragging = false
_0x630F(_0x94C5)
_0x94C5 = nil
_0x40FA()
end
end
local function _0xA606(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xB1A3(input.Position.X)
end
end
_0x3A03.InputBegan:Connect(_0xA606)
_0xA67D.InputBegan:Connect(_0xA606)
_0xD885.InputChanged:Connect(function(input)
if _0x0785 and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
_0xAA17(input.Position.X)
end
end)
_0xD885.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
_0xF69E()
end
end)
return {
_0x4425 = _0x4425,
_0x4305 = function()
local _0x8E48 = (_0x3AA6 - minVal) / math.max(1, maxVal - minVal)
_0xDCE0.Size = UDim2.new(_0x8E48, 0, 1, 0)
_0x4087.Position = UDim2.new(_0x8E48, -5, 0.5, -5)
_0x5F04.Text = formatFunc and formatFunc(_0x3AA6) or tostring(_0x3AA6)
end,
getValue = function() return _0x3AA6 end,
setValue = function(_0x22AE)
_0x3AA6 = math.clamp(_0x22AE, minVal, maxVal)
local _0x8E48 = (_0x3AA6 - minVal) / math.max(1, maxVal - minVal)
_0xDCE0.Size = UDim2.new(_0x8E48, 0, 1, 0)
_0x4087.Position = UDim2.new(_0x8E48, -5, 0.5, -5)
_0x5F04.Text = formatFunc and formatFunc(_0x3AA6) or tostring(_0x3AA6)
onChange(_0x3AA6)
_0x40FA()
end
}
end
local function _0x5491(labelText, options, defaultVal, onSelect)
local _0x4425 = Instance.new(string.char(70,114,97,109,101))
_0x4425.Size = UDim2.new(1, 0, 0, 24)
_0x4425.BackgroundTransparency = 1
_0x4425.Parent = _0x271D
local _0xA9E2 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA9E2.Size = UDim2.new(0, 130, 1, 0)
_0xA9E2.BackgroundTransparency = 1
_0xA9E2.Font = Enum.Font.GothamBold
_0xA9E2.TextSize = 11
_0xA9E2.TextColor3 = Color3.fromRGB(240, 240, 245)
_0xA9E2.TextXAlignment = Enum.TextXAlignment.Left
_0xA9E2.Text = labelText
_0xA9E2.Parent = _0x4425
local _0x3A03 = Instance.new(string.char(70,114,97,109,101))
_0x3A03.Size = UDim2.new(0, 180, 1, 0)
_0x3A03.Position = UDim2.new(0, 135, 0, 0)
_0x3A03.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3A03).CornerRadius = UDim.new(0, 5)
local _0x63E0 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x3A03)
_0x63E0.Color = Color3.fromRGB(44, 44, 56)
_0x63E0.Thickness = 1
_0x3A03.Parent = _0x4425
local _0xBD1F = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xBD1F.Size = UDim2.new(1, 0, 1, 0)
_0xBD1F.BackgroundTransparency = 1
_0xBD1F.AutoButtonColor = false
_0xBD1F.Text =""_0xBD1F.Parent = _0x3A03
local _0x5F04 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5F04.Size = UDim2.new(1, -26, 1, 0)
_0x5F04.Position = UDim2.new(0, 8, 0, 0)
_0x5F04.BackgroundTransparency = 1
_0x5F04.Font = Enum.Font.GothamBold
_0x5F04.TextSize = 11
_0x5F04.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x5F04.TextXAlignment = Enum.TextXAlignment.Left
_0x5F04.TextTruncate = Enum.TextTruncate.AtEnd
_0x5F04.Text = defaultVal
_0x5F04.Parent = _0xBD1F
local _0x9D48 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9D48.Size = UDim2.new(0, 18, 1, 0)
_0x9D48.Position = UDim2.new(1, -20, 0, 0)
_0x9D48.BackgroundTransparency = 1
_0x9D48.Font = Enum.Font.GothamBold
_0x9D48.TextSize = 10
_0x9D48.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x9D48.Text =string.char(226,150,188)_0x9D48.Parent = _0xBD1F
local _0x24CC = defaultVal
_0xBD1F.MouseButton1Click:Connect(function()
local _0x55C3 = _0xF396 and _0xF396.items
if not _0x55C3 then return end
_0x2C11()
local _0x342E = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x342E.Size = UDim2.new(1, 0, 1, 0)
_0x342E.BackgroundTransparency = 1
_0x342E.Text =""_0x342E.ZIndex = 499
_0x342E.Parent = _0x55C3
local _0x3093 = Instance.new(string.char(70,114,97,109,101))
local _0xC4A4 = _0x3A03.AbsolutePosition
local _0x81E1 = _0x3A03.AbsoluteSize
_0x3093.Position = UDim2.fromOffset(_0xC4A4.X, _0xC4A4.Y + _0x81E1.Y + 3)
_0x3093.Size = UDim2.fromOffset(_0x81E1.X, #options * 24 + 6)
_0x3093.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
_0x3093.ZIndex = 500
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x3093).CornerRadius = UDim.new(0, 5)
local _0x22E7 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x3093)
_0x22E7.Color = Color3.fromRGB(183, 176, 205)
_0x22E7.Thickness = 1
_0x3093.Parent = _0x55C3
local _0x9CAA = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116), _0x3093)
_0x9CAA.Padding = UDim.new(0, 2)
local _0x8530 = Instance.new(string.char(85,73,80,97,100,100,105,110,103), _0x3093)
_0x8530.PaddingTop = UDim.new(0, 3)
_0x8530.PaddingBottom = UDim.new(0, 3)
_0x8530.PaddingLeft = UDim.new(0, 3)
_0x8530.PaddingRight = UDim.new(0, 3)
local function _0x1C90()
if _0x3093 and _0x3093.Parent then _0x3093:Destroy() end
if _0x342E and _0x342E.Parent then _0x342E:Destroy() end
if _0x18CD == _0x1C90 then
_0x18CD = nil
end
end
_0x18CD = _0x1C90
_0x342E.MouseButton1Click:Connect(_0x1C90)
for _0x620A, _0x20ED in ipairs(options) do
local _0xF43E = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xF43E.Size = UDim2.new(1, 0, 0, 22)
_0xF43E.ZIndex = 501
local _0xC4A0 = (_0x20ED == _0x24CC)
_0xF43E.BackgroundColor3 = _0xC4A0 and Color3.fromRGB(38, 38, 48) or Color3.fromRGB(22, 22, 28)
_0xF43E.Font = Enum.Font.GothamMedium
_0xF43E.TextSize = 11
_0xF43E.TextColor3 = _0xC4A0 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(210, 210, 220)
_0xF43E.TextXAlignment = Enum.TextXAlignment.Left
_0xF43E.Text = (_0xC4A0 andstring.char(32,32,226,151,143,32,32)orstring.char(32,32,32,32,32,32)) .. _0x20ED
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xF43E).CornerRadius = UDim.new(0, 4)
_0xF43E.Parent = _0x3093
_0xF43E.MouseEnter:Connect(function()
_0xF43E.BackgroundColor3 = Color3.fromRGB(44, 44, 56)
end)
_0xF43E.MouseLeave:Connect(function()
_0xF43E.BackgroundColor3 = (_0x20ED == _0x24CC) and Color3.fromRGB(38, 38, 48) or Color3.fromRGB(22, 22, 28)
end)
_0xF43E.MouseButton1Click:Connect(function()
_0x24CC = _0x20ED
_0x5F04.Text = _0x20ED
_0x1C90()
onSelect(_0x20ED)
_0x40FA()
end)
end
end)
return {
_0xCF26 = function(_0x20ED)
_0x24CC = _0x20ED
_0x5F04.Text = _0x20ED
end,
setOptions = function(newOpts)
options = newOpts
end,
get = function() return _0x24CC end,
_0x4425 = _0x4425
}
end
local _0xABC3 = _0x5D15(string.char(80,108,97,99,101,32,79,114,100,101,114), _0x3574, true, function(targetP)
_0xC490(_0x311E, targetP)
end)
local _0x6A47 = _0x5D15(string.char(85,112,103,114,97,100,101,32,80,114,105,111,114,105,116,121), _0x0B2F, false, function(targetP)
_0xAB70(_0x311E, targetP)
end, 3)
_0x778B(string.char(80,108,97,99,101,32,76,105,109,105,116), _0x6BCA.SlotLimits[_0x311E] or 6, 0, 6, function(_0x22AE)
_0x6BCA.SlotLimits[_0x311E] = (_0x22AE > 5) and 6 or _0x22AE
_0x6BCA.SlotPlacement[_0x311E] = (_0x22AE > 0)
if _0x6BCA.UnitCustomSettings[_0x311E] then _0x6BCA.UnitCustomSettings[_0x311E].Amount = (_0x22AE > 5) and 6 or _0x22AE end
_0xE100.Text = (_0x22AE == 0) andstring.char(83,107,105,112)or (_0x22AE > 5 andstring.char(77,97,120)or (_0x22AE ..string.char(32,77,97,120)))
_0xE100.TextColor3 = (_0x22AE == 0) and Color3.fromRGB(239, 68, 68) or Color3.fromRGB(220, 220, 230)
_0x63E3()
end, function(_0x22AE)
if _0x22AE == 0 then returnstring.char(83,107,105,112)end
if _0x22AE > 5 then returnstring.char(77,97,120)end
return tostring(_0x22AE)
end)
local _0x3F3E = _0x6BCA.SlotMaxUpgrades[_0x311E] or 15
local _0x897D = (_0x3F3E >= 15) and 13 or math.min(_0x3F3E, 13)
_0x778B(string.char(77,97,120,32,85,112,103,114,97,100,101), _0x897D, 0, 13, function(_0x22AE)
local _0x5D0F = (_0x22AE >= 13) and 15 or _0x22AE
_0x6BCA.SlotMaxUpgrades[_0x311E] = _0x5D0F
if _0x6BCA.UnitCustomSettings[_0x311E] then _0x6BCA.UnitCustomSettings[_0x311E].MaxUpgrade = _0x5D0F end
_0x558F.Text = (_0x22AE >= 13) andstring.char(77,97,120)or (string.char(85,112,103,114,97,100,101,32).. _0x22AE)
end, function(_0x22AE)
if _0x22AE >= 13 then returnstring.char(77,97,120)end
return tostring(_0x22AE)
end)
_0x778B(string.char(80,108,97,99,101,32,65,116,32,87,97,118,101), (_0x6BCA.UnitCustomSettings[_0x311E] and tonumber(_0x6BCA.UnitCustomSettings[_0x311E].PlaceWave)) or 1, 1, 100, function(_0x22AE)
if _0x6BCA.UnitCustomSettings[_0x311E] then _0x6BCA.UnitCustomSettings[_0x311E].PlaceWave = _0x22AE end
end, function(_0x22AE)
if _0x22AE <= 1 then returnstring.char(83,116,97,114,116)end
returnstring.char(87,97,118,101,32).. _0x22AE
end)
local function _0x7BA6()
local _0x1772 = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x1772) do
if _0x8F48.slot == _0x311E and _0x552F(_0x8F48) then
return true
end
end
local _0xB37A = _0x846C and _0x846C[_0x311E]
if _0xB37A and _0x552F({ _0x0B53 = _0xB37A, _0xB826 = _0xB37A }) then
return true
end
return false
end
local function _0x539A()
local _0x1772 = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x1772) do
if _0x8F48.slot == _0x311E and _0x60A5(_0x8F48) then
return true
end
end
local _0xB37A = _0x846C and _0x846C[_0x311E]
if _0xB37A and _0x60A5({ _0x0B53 = _0xB37A, _0xB826 = _0xB37A }) then
return true
end
return false
end
local _0xB354 = _0x778B(string.char(80,97,116,104,32,80,111,115,105,116,105,111,110), _0xBDB7.CustomPath or 0, 0, 100, function(_0x22AE)
if _0x6BCA.UnitCustomSettings[_0x311E] then _0x6BCA.UnitCustomSettings[_0x311E].CustomPath = _0x22AE end
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end, function(_0x22AE)
if _0x22AE == 0 then
if _0x7BA6() then
returnstring.char(65,117,116,111,32,40,57,53,37,32,67,46,69,46,79,41)elseif _0x539A() then
returnstring.char(65,117,116,111,32,40).. (_0x6BCA.FarmPathPercentage or 85) ..string.char(37,32,70,97,114,109,41)else
returnstring.char(65,117,116,111,32,40).. _0x6BCA.PathPercentage ..string.char(37,41)end
end
return _0x22AE ..string.char(37)end, 5)
local _0x8CA1 = _0xBDB7.Target orstring.char(65,117,116,111)if _0x8CA1 ==string.char(68,101,102,97,117,108,116)then _0x8CA1 =string.char(65,117,116,111)end
_0x5491(string.char(84,97,114,103,101,116,32,80,114,105,111,114,105,116,121), {string.char(65,117,116,111),string.char(70,105,114,115,116),string.char(76,97,115,116),string.char(83,116,114,111,110,103,101,115,116)}, _0x8CA1, function(_0x7AAC)
if _0x6BCA.UnitCustomSettings[_0x311E] then _0x6BCA.UnitCustomSettings[_0x311E].Target = _0x7AAC end
end)
local function _0xBF2C()
local _0x1772 = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x1772) do
if _0x8F48.slot == _0x311E and _0xC89F(_0x8F48) then
return true
end
end
local _0xB37A = _0x846C and _0x846C[_0x311E]
if _0xB37A and _0xC89F({ _0x0B53 = _0xB37A, _0xB826 = _0xB37A }) then
return true
end
return false
end
local _0x5A4D = _0xBF2C()
local _0xAA5A = _0xBDB7.Ability orstring.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121)if _0xAA5A ==string.char(68,101,102,97,117,108,116)or _0xAA5A ==string.char(82,101,97,100,121)then
_0xAA5A = _0x5A4D andstring.char(73,100,101,97,108,32,76,111,111,112)orstring.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121)end
local _0x7E3E = _0x5A4D and {string.char(73,100,101,97,108,32,76,111,111,112),string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121),string.char(87,104,101,110,32,66,111,115,115,32,73,115,32,78,101,97,114),string.char(70,114,111,109,32,87,97,118,101),string.char(68,105,115,97,98,108,101,100)} or {string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121),string.char(87,104,101,110,32,66,111,115,115,32,73,115,32,78,101,97,114),string.char(70,114,111,109,32,87,97,118,101),string.char(68,105,115,97,98,108,101,100)}
local _0xD14F
local _0x0942
_0xD14F = _0x5491(string.char(65,117,116,111,32,65,98,105,108,105,116,121), _0x7E3E, _0xAA5A, function(_0x3C0B)
if _0x6BCA.UnitCustomSettings[_0x311E] then
_0x6BCA.UnitCustomSettings[_0x311E].Ability = _0x3C0B
_0x6BCA.UnitCustomSettings[_0x311E].IdealLoop = (_0x3C0B ==string.char(73,100,101,97,108,32,76,111,111,112))
end
if _0x0942 then
_0x0942(_0x3C0B ==string.char(73,100,101,97,108,32,76,111,111,112), true)
end
end)
local _0xC454 = Instance.new(string.char(70,114,97,109,101))
_0xC454.Name =string.char(73,100,101,97,108,76,111,111,112,82,111,119)_0xC454.Size = UDim2.new(1, 0, 0, 24)
_0xC454.BackgroundTransparency = 1
_0xC454.Visible = _0x5A4D
_0xC454.Parent = _0x271D
local _0xA61F = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xA61F.Size = UDim2.new(0, 130, 1, 0)
_0xA61F.BackgroundTransparency = 1
_0xA61F.Font = Enum.Font.GothamBold
_0xA61F.TextSize = 11
_0xA61F.TextColor3 = Color3.fromRGB(240, 240, 245)
_0xA61F.TextXAlignment = Enum.TextXAlignment.Left
_0xA61F.Text =string.char(73,100,101,97,108,32,76,111,111,112)_0xA61F.Parent = _0xC454
local _0x2B39 = (_0xBDB7.IdealLoop == true or _0xAA5A ==string.char(73,100,101,97,108,32,76,111,111,112))
if _0x5A4D and _0xBDB7.IdealLoop == nil and (_0xBDB7.Ability == nil or _0xBDB7.Ability ==string.char(73,100,101,97,108,32,76,111,111,112)or _0xBDB7.Ability ==string.char(68,101,102,97,117,108,116)) then
_0x2B39 = true
_0xBDB7.IdealLoop = true
_0xBDB7.Ability =string.char(73,100,101,97,108,32,76,111,111,112)if _0x6BCA.UnitCustomSettings[_0x311E] then
_0x6BCA.UnitCustomSettings[_0x311E].IdealLoop = true
_0x6BCA.UnitCustomSettings[_0x311E].Ability =string.char(73,100,101,97,108,32,76,111,111,112)end
end
local _0x8676 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x8676.Size = UDim2.new(0, 44, 0, 22)
_0x8676.Position = UDim2.new(0, 135, 0, 1)
_0x8676.BackgroundColor3 = _0x2B39 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(28, 28, 36)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x8676).CornerRadius = UDim.new(1, 0)
local _0xD80A = Instance.new(string.char(85,73,83,116,114,111,107,101), _0x8676)
_0xD80A.Color = _0x2B39 and Color3.fromRGB(213, 199, 183) or Color3.fromRGB(44, 44, 56)
_0xD80A.Thickness = 1
_0x8676.Text =""_0x8676.Parent = _0xC454
local _0x26F5 = Instance.new(string.char(70,114,97,109,101))
_0x26F5.Size = UDim2.new(0, 16, 0, 16)
_0x26F5.Position = _0x2B39 and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
_0x26F5.BackgroundColor3 = _0x2B39 and Color3.fromRGB(18, 18, 24) or Color3.fromRGB(120, 120, 135)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x26F5).CornerRadius = UDim.new(1, 0)
_0x26F5.Parent = _0x8676
_0x0942 = function(_0x3A18, skipDropdownSync)
_0x2B39 = _0x3A18
if _0x6BCA.UnitCustomSettings[_0x311E] then
_0x6BCA.UnitCustomSettings[_0x311E].IdealLoop = _0x3A18
if _0x3A18 then
_0x6BCA.UnitCustomSettings[_0x311E].Ability =string.char(73,100,101,97,108,32,76,111,111,112)elseif _0x6BCA.UnitCustomSettings[_0x311E].Ability ==string.char(73,100,101,97,108,32,76,111,111,112)then
_0x6BCA.UnitCustomSettings[_0x311E].Ability =string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121)end
end
if _0xF325 then
_0xF325.Visible = _0xBF2C() and _0x2B39
end
_0x2563:Create(_0x26F5, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Position = _0x2B39 and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
BackgroundColor3 = _0x2B39 and Color3.fromRGB(18, 18, 24) or Color3.fromRGB(120, 120, 135)
}):Play()
_0x2563:Create(_0x8676, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
BackgroundColor3 = _0x2B39 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(28, 28, 36)
}):Play()
_0xD80A.Color = _0x2B39 and Color3.fromRGB(213, 199, 183) or Color3.fromRGB(44, 44, 56)
if not skipDropdownSync and _0xD14F and _0xD14F.set then
_0xD14F.set(_0x2B39 andstring.char(73,100,101,97,108,32,76,111,111,112)orstring.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121))
end
_0x40FA()
end
_0x8676.MouseButton1Click:Connect(function()
_0x0942(not _0x2B39)
end)
local function _0xDBDD()
local _0x1772 = _0x0A68()
for _0x620A, _0x8F48 in ipairs(_0x1772) do
if _0x8F48.slot == _0x311E and _0x31CF.isGriffinUnit(_0x8F48) then
return true
end
end
local _0xB37A = _0x846C and _0x846C[_0x311E]
if _0xB37A and _0x31CF.isGriffinUnit({ _0x0B53 = _0xB37A, _0xB826 = _0xB37A }) then
return true
end
return false
end
local _0x4AB3 = _0xDBDD()
local _0x6F6D = Instance.new(string.char(70,114,97,109,101))
_0x6F6D.Name =string.char(65,117,116,111,71,114,105,102,102,105,116,104,82,111,119)_0x6F6D.Size = UDim2.new(1, 0, 0, 24)
_0x6F6D.BackgroundTransparency = 1
_0x6F6D.Visible = _0x4AB3
_0x6F6D.Parent = _0x271D
local _0x2FC1 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x2FC1.Size = UDim2.new(0, 130, 1, 0)
_0x2FC1.BackgroundTransparency = 1
_0x2FC1.Font = Enum.Font.GothamBold
_0x2FC1.TextSize = 11
_0x2FC1.TextColor3 = Color3.fromRGB(240, 240, 245)
_0x2FC1.TextXAlignment = Enum.TextXAlignment.Left
_0x2FC1.Text =string.char(65,117,116,111,32,71,114,105,102,102,105,116,104)_0x2FC1.Parent = _0x6F6D
local _0x33F0 = (_0xBDB7.AutoGriffith == true)
local _0xA429 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xA429.Size = UDim2.new(0, 44, 0, 22)
_0xA429.Position = UDim2.new(0, 135, 0, 1)
_0xA429.BackgroundColor3 = _0x33F0 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(28, 28, 36)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0xA429).CornerRadius = UDim.new(1, 0)
local _0x12B7 = Instance.new(string.char(85,73,83,116,114,111,107,101), _0xA429)
_0x12B7.Color = _0x33F0 and Color3.fromRGB(213, 199, 183) or Color3.fromRGB(44, 44, 56)
_0x12B7.Thickness = 1
_0xA429.Text =""_0xA429.Parent = _0x6F6D
local _0x6B20 = Instance.new(string.char(70,114,97,109,101))
_0x6B20.Size = UDim2.new(0, 16, 0, 16)
_0x6B20.Position = _0x33F0 and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
_0x6B20.BackgroundColor3 = _0x33F0 and Color3.fromRGB(18, 18, 24) or Color3.fromRGB(120, 120, 135)
Instance.new(string.char(85,73,67,111,114,110,101,114), _0x6B20).CornerRadius = UDim.new(1, 0)
_0x6B20.Parent = _0xA429
local _0x8448 = _0x626C(string.char(71,114,105,102,102,105,116,104,32,87,97,118,101), _0xBDB7.AutoGriffithWave or 1, 1, 100, function(_0x22AE)
if _0x6BCA.UnitCustomSettings[_0x311E] then
_0x6BCA.UnitCustomSettings[_0x311E].AutoGriffithWave = _0x22AE
end
end, function(_0x22AE)
returnstring.char(87,97,118,101,32).. _0x22AE
end)
local _0xCAD9 = _0x271D:GetChildren()
local _0xFF61 = _0xCAD9[#_0xCAD9]
_0xFF61.Name =string.char(65,117,116,111,71,114,105,102,102,105,116,104,87,97,118,101,82,111,119)_0xFF61.Visible = _0x4AB3 and _0x33F0
local function _0xF6A8(_0x3A18)
_0x33F0 = _0x3A18
if _0x6BCA.UnitCustomSettings[_0x311E] then
_0x6BCA.UnitCustomSettings[_0x311E].AutoGriffith = _0x3A18
end
if _0x8110 then
_0x8110.Visible = _0xDBDD() and _0x33F0
end
if _0xFF61 then
_0xFF61.Visible = _0xDBDD() and _0x33F0
end
if _0xFA29 then
local _0x682B = _0x33F0 and 380 or 315
pcall(function()
_0x2563:Create(_0x6777, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Size = UDim2.new(1, 0, 0, _0x682B)
}):Play()
end)
task.delay(0.2, function()
if _0x6777 and _0x6777.Parent and _0xFA29 then
_0x6777.Size = UDim2.new(1, 0, 0, _0x682B)
end
end)
end
_0x2563:Create(_0x6B20, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Position = _0x33F0 and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
BackgroundColor3 = _0x33F0 and Color3.fromRGB(18, 18, 24) or Color3.fromRGB(120, 120, 135)
}):Play()
_0x2563:Create(_0xA429, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
BackgroundColor3 = _0x33F0 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(28, 28, 36)
}):Play()
_0x12B7.Color = _0x33F0 and Color3.fromRGB(213, 199, 183) or Color3.fromRGB(44, 44, 56)
_0x40FA()
end
_0xA429.MouseButton1Click:Connect(function()
_0xF6A8(not _0x33F0)
end)
_0x8FE1[_0x311E] = function()
local _0x09D7 = table.find(_0x6BCA.PlacementOrder, _0x311E) or _0x311E
local _0xB845 = _0x31CF.GetUpgradePriority(_0x311E)
_0x6777.LayoutOrder = _0x09D7
_0x2D4E.Text =string.char(80,108,97,99,101,32,35).. _0x09D7
_0x243C.Text =string.char(85,112,103,32,35).. _0xB845
_0xABC3(_0x09D7)
_0x6A47(_0xB845)
if _0xB354 and _0xB354.refresh then
_0xB354.refresh()
end
local _0x015E = _0xBF2C()
_0xC454.Visible = _0x015E
if _0x015E then
if _0xD14F and _0xD14F.setOptions then
_0xD14F.setOptions({string.char(73,100,101,97,108,32,76,111,111,112),string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121),string.char(87,104,101,110,32,66,111,115,115,32,73,115,32,78,101,97,114),string.char(70,114,111,109,32,87,97,118,101),string.char(68,105,115,97,98,108,101,100)})
end
else
if _0xD14F and _0xD14F.setOptions then
_0xD14F.setOptions({string.char(87,104,101,110,101,118,101,114,32,82,101,97,100,121),string.char(87,104,101,110,32,66,111,115,115,32,73,115,32,78,101,97,114),string.char(70,114,111,109,32,87,97,118,101),string.char(68,105,115,97,98,108,101,100)})
end
end
local _0x985D = _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x311E]
local _0x3CAD = (_0x985D and (_0x985D.IdealLoop == true or _0x985D.Ability ==string.char(73,100,101,97,108,32,76,111,111,112)))
if _0xF325 then
_0xF325.Visible = _0x015E and _0x3CAD
end
local _0x8A2D = _0xDBDD()
_0x6F6D.Visible = _0x8A2D
local _0x5199 = (_0x985D and _0x985D.AutoGriffith == true)
if _0xFF61 then
_0xFF61.Visible = _0x8A2D and _0x5199
end
if _0x8110 then
_0x8110.Visible = _0x8A2D and _0x5199
end
pcall(function()
local _0x1263 = cachedEq or _0x0A68(false)
local _0x40D1 = nil
for _0x620A, _0x8F48 in ipairs(_0x1263) do
if _0x8F48.slot == _0x311E then
_0x40D1 = _0x8F48
break
end
end
local _0x0DED = _0x40D1 and _0x40D1.name or (string.char(69,109,112,116,121,32,40,83,108,111,116,32).. _0x311E ..string.char(41))
if _0xFCFD and _0xFCFD.Text ~= _0x0DED then
_0xFCFD.Text = _0x0DED
end
local _0xDA15 = _0x40D1 and (_0x40D1.uuid or _0x40D1.name) or (string.char(101,109,112,116,121,95).. _0x311E)
local _0xBB81 = _0x11BB and _0x11BB:FindFirstChildWhichIsA(string.char(86,105,101,119,112,111,114,116,70,114,97,109,101))
if _0x59A8[_0x311E] ~= _0xDA15 or not _0xBB81 then
_0x59A8[_0x311E] = _0xDA15
if _0x11BB then
for _0x620A, ch in ipairs(_0x11BB:GetChildren()) do
if ch:IsA(string.char(86,105,101,119,112,111,114,116,70,114,97,109,101)) then
ch:Destroy()
end
end
local _0xED4E = _0x163C(_0x311E)
if _0xED4E then
_0xED4E.Active = false
_0x2708.Visible = false
_0xED4E.Parent = _0x11BB
else
_0x2708.Visible = true
_0x2708.Text = tostring(_0x311E)
end
end
end
end)
end
local _0xFA29 = false
local _0xE9FA = 0
local function _0x1DF1()
if _0x95D5() - _0xE9FA < 0.2 then return end
_0xE9FA = _0x95D5()
_0x2C11()
_0xFA29 = not _0xFA29
local _0x015E = _0xBF2C()
local _0x8A2D = _0xDBDD()
local _0x985D = _0x6BCA.UnitCustomSettings and _0x6BCA.UnitCustomSettings[_0x311E]
local _0x5199 = (_0x985D and _0x985D.AutoGriffith == true)
local _0x2133 = 282
if _0x8A2D then
_0x2133 = _0x5199 and 380 or 315
elseif _0x015E then
_0x2133 = 315
end
local _0xAC12 = _0xFA29 and _0x2133 or 52
_0x15C2.Text = _0xFA29 andstring.char(226,150,178)orstring.char(226,150,188)_0x15C2.TextColor3 = _0xFA29 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(170, 170, 185)
_0xEA43.Color = _0xFA29 and Color3.fromRGB(183, 176, 205) or Color3.fromRGB(42, 42, 50)
pcall(function()
_0x2563:Create(_0x6777, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
Size = UDim2.new(1, 0, 0, _0xAC12)
}):Play()
end)
task.delay(0.22, function()
if _0x6777 and _0x6777.Parent then
_0x6777.Size = UDim2.new(1, 0, 0, _0xAC12)
end
end)
end
getgenv().AJ_EXPAND_REGISTRY = getgenv().AJ_EXPAND_REGISTRY or {}
getgenv().AJ_EXPAND_REGISTRY[_0x311E] = _0x1DF1
_0xFAE9.Activated:Connect(_0x1DF1)
_0xFAE9.MouseButton1Click:Connect(_0x1DF1)
end
for _0x311E = 1, 6 do
_0x61EC(_0x311E)
end
getgenv().AJ_HUB_REBUILD_CARDS = function()
for _0x311E = 1, 6 do
local _0x8A74 = _0x2B6E:FindFirstChild(string.char(85,110,105,116,67,97,114,100,95).. _0x311E)
if _0x8A74 then
_0x8A74:Destroy()
end
_0x8FE1[_0x311E] = nil
end
for _0x311E = 1, 6 do
_0x61EC(_0x311E)
end
local _0x8F48 = _0x0A68(false)
for _0x311E = 1, 6 do
if _0x8FE1[_0x311E] then
pcall(_0x8FE1[_0x311E], _0x8F48)
end
end
end
end)()
local _0x5EEF = function()
local _0x8F48 = _0x0A68(false)
for _0xB2DF = 1, 6 do
if _0x8FE1[_0xB2DF] then
pcall(_0x8FE1[_0xB2DF], _0x8F48)
end
end
end
getgenv().AJ_HUB_REFRESH_ROSTER = _0x5EEF
local function _0x9436()
pcall(function()
local _0x5999 = _0xD5C8:WaitForChild(string.char(80,108,97,121,101,114,71,117,105), 10)
if not _0x5999 then return end
local _0x9C2D = _0x5999:WaitForChild(string.char(115,112,97,119,110,95,117,110,105,116,115), 10)
if not _0x9C2D then return end
local _0x7490 = _0x9C2D:WaitForChild(string.char(76,105,118,101,115), 10) and _0x9C2D.Lives:WaitForChild(string.char(70,114,97,109,101), 10)
local _0xB4D6 = _0x7490 and _0x7490:WaitForChild(string.char(85,110,105,116,115), 10)
if not _0xB4D6 then return end
for slotIndex = 1, 6 do
local _0x241D = _0xB4D6:WaitForChild(tostring(slotIndex), 5)
if _0x241D then
_0x241D:GetAttributeChangedSignal(string.char(95,101,113,117,105,112,112,101,100,95,102,114,97,109,101,95,117,110,105,116,95,117,117,105,100)):Connect(function()
task.wait(0.1)
_0x5EEF()
end)
end
end
end)
end
task.spawn(_0x9436)
_0xD5C8.PlayerGui.ChildAdded:Connect(function(child)
if child.Name ==string.char(115,112,97,119,110,95,117,110,105,116,115)then
task.wait(0.5)
_0x9436()
_0x5EEF()
end
end)
task.spawn(function()
local _0xEEE6 =""while true do
task.wait(2.0)
pcall(function()
local _0x9C2D = _0xD5C8.PlayerGui:FindFirstChild(string.char(115,112,97,119,110,95,117,110,105,116,115))
local _0xE8E8 = _0x9C2D and _0x9C2D:FindFirstChild(string.char(76,105,118,101,115)) and _0x9C2D.Lives:FindFirstChild(string.char(70,114,97,109,101)) and _0x9C2D.Lives.Frame:FindFirstChild(string.char(85,110,105,116,115))
if _0xE8E8 then
local _0xD349 =""for _0xB2DF = 1, 6 do
local _0x3C30 = _0xE8E8:FindFirstChild(tostring(_0xB2DF))
local _0x1392 = _0x3C30 and _0x3C30:GetAttribute(string.char(95,101,113,117,105,112,112,101,100,95,102,114,97,109,101,95,117,110,105,116,95,117,117,105,100)) orstring.char(110,105,108)local _0xCF44 = _0x3C30 and _0x3C30:FindFirstChild(string.char(110,97,109,101), true)
local _0x86F2 = _0xCF44 and _0xCF44.Text orstring.char(110,111,110,101)_0xD349 = _0xD349 .. _0xB2DF ..string.char(58).. _0x1392 ..string.char(58).. _0x86F2 ..string.char(59)end
if _0xD349 ~= _0xEEE6 then
_0xEEE6 = _0xD349
_0x5EEF()
end
end
end)
end
end)
;(function()
local _0x3EB0 = _0x3A6C:column({size = 1})
local _0x9B07 = _0x3EB0:section({_0x0B53 =string.char(65,117,116,111,32,80,97,114,116,121,32,83,101,116,116,105,110,103,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,54,53,48,55), _0xFFC2 = true, size = 0.58})
local _0xC4A1 = _0x9B07:toggle({
_0x0B53 =string.char(65,117,116,111,32,80,97,114,116,121,32,69,110,97,98,108,101,100),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoPartyEnabled,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoPartyEnabled = _0x3A18
local _0xB17E = _0x5E63()
if _0x3A18 then
if _0xB17E ==string.char(77,97,105,110)then
_0x6BCA.PartyAutoInvite = true
if _0x2BB8 and _0x2BB8.set then pcall(function() _0x2BB8.set(true) end) end
elseif _0xB17E ==string.char(65,108,116)then
_0x6BCA.PartyAutoAccept = true
if _0xE687 and _0xE687.set then pcall(function() _0xE687.set(true) end) end
end
end
_0x40FA()
end
})
local _0x2BB8 = _0x9B07:toggle({
_0x0B53 =string.char(65,117,116,111,32,73,110,118,105,116,101,32,65,108,116,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.PartyAutoInvite,
_0xD032 = function(_0x3A18)
_0x6BCA.PartyAutoInvite = _0x3A18
if _0x3A18 then
_0x6BCA.AutoPartyEnabled = true
if _0xC4A1 and _0xC4A1.set then pcall(function() _0xC4A1.set(true) end) end
end
_0x40FA()
end
})
local _0xEB3E = _0x9B07:toggle({
_0x0B53 =string.char(87,97,105,116,32,70,111,114,32,80,97,114,116,121,32,40,65,117,116,111,32,74,111,105,110,41),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.PartyWaitForMembers,
_0xD032 = function(_0x3A18)
_0x6BCA.PartyWaitForMembers = _0x3A18
_0x40FA()
end
})
local _0xE687 = _0x9B07:toggle({
_0x0B53 =string.char(65,117,116,111,32,65,99,99,101,112,116,32,73,110,118,105,116,101,115),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.PartyAutoAccept,
_0xD032 = function(_0x3A18)
_0x6BCA.PartyAutoAccept = _0x3A18
if _0x3A18 then
_0x6BCA.AutoPartyEnabled = true
if _0xC4A1 and _0xC4A1.set then pcall(function() _0xC4A1.set(true) end) end
end
_0x40FA()
end
})
local _0xE813 = _0x3EB0:section({_0x0B53 =string.char(80,97,114,116,121,32,65,99,116,105,111,110,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,48,55,50,50), _0xFFC2 = true, size = 0.42})
local _0x9D94 = _0xE813:button({
_0x0B53 =string.char(73,110,118,105,116,101,32,65,108,108,32,65,108,116,115),
_0xD032 = function()
pcall(_0x4405)
end
})
local _0xA0D7 = _0xE813:button({
_0x0B53 =string.char(65,99,99,101,112,116,32,70,114,111,109,32,77,97,105,110),
_0xD032 = function()
pcall(_0x0507)
end
})
local _0x8BF5 = _0xE813:button({
_0x0B53 =string.char(76,101,97,118,101,32,80,97,114,116,121),
_0xD032 = function()
pcall(_0xEDDC)
end
})
local function _0x58A2(elem, visible)
if not elem then return end
pcall(function()
if elem.items then
if elem.items[string.char(116,111,103,103,108,101)] then
elem.items[string.char(116,111,103,103,108,101)].Visible = visible
end
if elem.items[string.char(98,117,116,116,111,110,95,101,108,101,109,101,110,116)] then
elem.items[string.char(98,117,116,116,111,110,95,101,108,101,109,101,110,116)].Visible = visible
end
end
end)
end
local function _0x0E28()
local _0xB17E = _0x5E63()
local _0xD16F = (_0xB17E ==string.char(77,97,105,110))
local _0x7BE1 = (_0xB17E ==string.char(65,108,116))
_0x58A2(_0x2BB8, _0xD16F)
_0x58A2(_0xEB3E, _0xD16F)
_0x58A2(_0x9D94, _0xD16F)
_0x58A2(_0xE687, _0x7BE1)
_0x58A2(_0xA0D7, _0x7BE1)
end
local _0x42EB = _0x3A6C:column({size = 1})
local _0xA9B2 = _0x42EB:section({_0x0B53 =string.char(80,97,114,116,121,32,85,115,101,114,110,97,109,101,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,54,51,49), _0xFFC2 = true, size = 0.5})
local _0x1BD8 = (_0x6BCA.PartyMainUser and #_0x6BCA.PartyMainUser:gsub(string.char(37,115,43),"") > 0) and _0x6BCA.PartyMainUser or""local _0x3A21 = (_0x6BCA.PartyAltUsers and #_0x6BCA.PartyAltUsers:gsub(string.char(37,115,43),"") > 0) and _0x6BCA.PartyAltUsers or""_0xA9B2:textbox({
_0x0B53 =string.char(77,97,105,110,32,85,115,101,114,110,97,109,101,58),
_0x2A98 =string.char(112,97,114,116,121,95,109,97,105,110,95,117,115,101,114),
_0xFFC2 = _0x1BD8,
_0xD032 = function(_0x3A18)
_0x6BCA.PartyMainUser = _0x3A18
_0x3F67(_0x6BCA.PartyMainUser, _0x6BCA.PartyAltUsers)
_0x40FA()
_0x0E28()
end
})
_0xA9B2:textbox({
_0x0B53 =string.char(65,108,116,32,85,115,101,114,110,97,109,101,115,32,40,99,111,109,109,97,45,115,101,112,97,114,97,116,101,100,41,58),
_0x2A98 =string.char(112,97,114,116,121,95,97,108,116,95,117,115,101,114,115),
_0xFFC2 = _0x3A21,
_0xD032 = function(_0x3A18)
_0x6BCA.PartyAltUsers = _0x3A18
_0x3F67(_0x6BCA.PartyMainUser, _0x6BCA.PartyAltUsers)
_0x40FA()
_0x0E28()
end
})
_0x3F67(_0x6BCA.PartyMainUser, _0x6BCA.PartyAltUsers)
local _0x22E0 = _0x42EB:section({_0x0B53 =string.char(80,97,114,116,121,32,83,116,97,116,117,115,32,38,32,77,111,110,105,116,111,114), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,57,55,55,54,49,55), _0xFFC2 = true, size = 0.5})
local _0x2ED8 = _0x22E0:label({_0x0B53 =string.char(82,111,108,101,58,32,68,101,116,101,99,116,105,110,103,46,46,46)})
local _0xD924 = _0x22E0:label({_0x0B53 =string.char(80,97,114,116,121,32,73,68,58,32,78,111,110,101)})
local _0xC986 = _0x22E0:label({_0x0B53 =string.char(80,97,114,116,121,32,83,105,122,101,58,32,49)})
local _0x94C7 = _0x22E0:label({_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,71,97,116,101,58,32,67,104,101,99,107,105,110,103,46,46,46)})
_0x0E28()
task.spawn(function()
while task.wait(2.5) do
pcall(function()
if not _0x733B() then return end
_0x0E28()
local _0xB17E = _0x5E63()
local _0x3B25 = _0xD5C8:GetAttribute(string.char(80,97,114,116,121,73,100))
local _0x6AB7 = 0
if _0x3B25 then
for _0x620A, _0x6B3F in ipairs(_0x69F1:GetPlayers()) do
if _0x6B3F:GetAttribute(string.char(80,97,114,116,121,73,100)) == _0x3B25 then
_0x6AB7 = _0x6AB7 + 1
end
end
else
_0x6AB7 = 1
end
local _0xC05A, _0x958C = _0x6AF6()
if _0x2ED8 and _0x2ED8.items and _0x2ED8.items[string.char(110,97,109,101)] then
local _0x834E = (_0xB17E ==string.char(77,97,105,110)andstring.char(82,111,108,101,58,32,77,97,105,110,32,40,76,101,97,100,101,114,41))
or (_0xB17E ==string.char(65,108,116)andstring.char(82,111,108,101,58,32,65,108,116,32,40,70,111,108,108,111,119,101,114,41))
orstring.char(82,111,108,101,58,32,78,111,110,101,32,40,69,110,116,101,114,32,85,115,101,114,110,97,109,101,41)_0x2ED8.items[string.char(110,97,109,101)].Text = _0x834E
end
if _0xD924 and _0xD924.items and _0xD924.items[string.char(110,97,109,101)] then
_0xD924.items[string.char(110,97,109,101)].Text =string.char(80,97,114,116,121,32,73,68,58,32).. (_0x3B25 and tostring(_0x3B25) orstring.char(78,111,110,101))
end
if _0xC986 and _0xC986.items and _0xC986.items[string.char(110,97,109,101)] then
_0xC986.items[string.char(110,97,109,101)].Text = string.format(string.char(80,97,114,116,121,32,77,101,109,98,101,114,115,58,32,37,100), _0x6AB7)
end
if _0x94C7 and _0x94C7.items and _0x94C7.items[string.char(110,97,109,101)] then
_0x94C7.items[string.char(110,97,109,101)].Text =string.char(71,97,116,101,58,32).. (_0xC05A andstring.char(82,101,97,100,121)or tostring(_0x958C))
end
end)
end
end)
end)()
pcall(function()
local _0xECAB = _0xF396.init_config
_0xF396.init_config = function(self, _0x85D5)
_0x85D5:seperator({_0x0B53 =string.char(83,101,116,116,105,110,103,115)})
local _0x192A = _0x85D5:tab({_0x0B53 =string.char(67,111,110,102,105,103,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,57,56,55,53,48,56), tabs = {string.char(77,97,105,110)}, _0x1199 = {string.char(77,111,114,101)}, _0xBA7F = {50}})
local _0x95DD = _0x192A:column({})
local _0x7138 = (_0x31CF and _0x31CF.CurrentProfile) orstring.char(68,101,102,97,117,108,116)local _0x494B = nil
local _0x9352 = _0x95DD:section({_0x0B53 =string.char(67,108,111,117,100,32,67,111,110,102,105,103,115), size = 0.5, _0xFFC2 = true, _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,54,51,49)})
local _0x17CA =""_0x9352:textbox({
_0x0B53 =string.char(67,108,111,117,100,32,67,111,100,101,58),
_0x2A98 =string.char(99,108,111,117,100,95,99,102,103,95,99,111,100,101,95,105,110,112,117,116),
_0x9B70 =string.char(101,46,103,46,32,65,74,45,69,82,84,74,78),
_0xFFC2 ="",
_0xD032 = function(_0x3A18)
_0x17CA = _0x3A18
end
})
local _0x35E1 = _0x9352:label({
_0x0B53 =string.char(83,116,97,116,117,115,58,32,82,101,97,100,121)})
_0x9352:button({
_0x0B53 =string.char(76,111,97,100,32,67,111,110,102,105,103),
_0xD032 = function()
local _0x62F5 = _0xF396.flags and _0xF396.flags[string.char(99,108,111,117,100,95,99,102,103,95,99,111,100,101,95,105,110,112,117,116)]
if not _0x62F5 or #_0x62F5 == 0 then
_0x62F5 = _0x17CA
end
if not _0x62F5 or #_0x62F5 == 0 then
pcall(function()
if getclipboard then
local _0x4CAE = getclipboard()
if _0x4CAE and (#_0x4CAE >= 4) and (_0x4CAE:find(string.char(65,74,45)) or _0x4CAE:find(string.char(100,112,97,115,116,101)) or _0x4CAE:find(string.char(112,97,115,116,101,115,37,46,100,101,118))) then
_0x62F5 = _0x4CAE
end
end
end)
end
if not _0x62F5 or #_0x62F5 == 0 then
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100),
_0xCC16 =string.char(80,108,101,97,115,101,32,101,110,116,101,114,32,111,114,32,112,97,115,116,101,32,97,32,67,108,111,117,100,32,67,111,100,101,32,102,105,114,115,116,33)})
end
return
end
if _0x35E1 and _0x35E1.items and _0x35E1.items[string.char(110,97,109,101)] then
_0x35E1.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,68,111,119,110,108,111,97,100,105,110,103,46,46,46)end
task.spawn(function()
local _0xCA46, _0x2BF0, _0x2CAD = _0x50EF(_0x62F5)
if _0xCA46 then
if _0x35E1 and _0x35E1.items and _0x35E1.items[string.char(110,97,109,101)] then
_0x35E1.items[string.char(110,97,109,101)].Text = string.format(string.char(76,111,97,100,101,100,58,32,37,115,32,40,37,115,41), tostring(_0x62F5), os.date(string.char(37,72,58,37,77,58,37,83)))
end
if _0x494B and _0x494B.refresh_options then
pcall(function()
_0x494B:refresh_options(_0x75DC())
end)
end
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100),
_0xCC16 = string.format(string.char(67,108,111,117,100,32,67,111,110,102,105,103,32,91,37,115,93,32,108,111,97,100,101,100,33,32,40,37,115,32,102,105,101,108,100,115,41), tostring(_0x62F5), tostring(_0x2BF0))
})
end
pcall(function()
game:GetService(string.char(83,116,97,114,116,101,114,71,117,105)):SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), {
Title =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100,32,67,111,110,102,105,103),
Text = string.format(string.char(67,111,110,102,105,103,32,91,37,115,93,32,108,111,97,100,101,100,32,115,117,99,99,101,115,115,102,117,108,108,121,33), tostring(_0x62F5)),
Duration = 4
})
end)
else
if _0x35E1 and _0x35E1.items and _0x35E1.items[string.char(110,97,109,101)] then
_0x35E1.items[string.char(110,97,109,101)].Text =string.char(69,114,114,111,114,58,32,73,110,118,97,108,105,100,32,111,114,32,110,111,116,32,102,111,117,110,100)end
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100),
_0xCC16 = string.format(string.char(70,97,105,108,101,100,32,116,111,32,108,111,97,100,58,32,37,115), tostring(_0x2BF0 orstring.char(85,110,107,110,111,119,110,32,101,114,114,111,114)))
})
end
end
end)
end
})
_0x9352:button({
_0x0B53 =string.char(83,104,97,114,101,32,67,111,110,102,105,103),
_0xD032 = function()
if _0x35E1 and _0x35E1.items and _0x35E1.items[string.char(110,97,109,101)] then
_0x35E1.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,85,112,108,111,97,100,105,110,103,46,46,46)end
task.spawn(function()
local _0xA248 = _0xF396.flags and _0xF396.flags[string.char(99,111,110,102,105,103,95,110,97,109,101,95,116,101,120,116)]
local _0xCDD8 = (_0xA248 and #_0xA248 > 0) and _0xA248 or _0x7138 orstring.char(68,101,102,97,117,108,116)local _0xCA46, _0xACA6 = _0x34D7(_0xCDD8)
if _0xCA46 and _0xACA6 then
pcall(function()
if _0xF396.config_flags and _0xF396.config_flags[string.char(99,108,111,117,100,95,99,102,103,95,99,111,100,101,95,105,110,112,117,116)] then
_0xF396.config_flags[string.char(99,108,111,117,100,95,99,102,103,95,99,111,100,101,95,105,110,112,117,116)](_0xACA6)
end
_0x17CA = _0xACA6
end)
if _0x35E1 and _0x35E1.items and _0x35E1.items[string.char(110,97,109,101)] then
_0x35E1.items[string.char(110,97,109,101)].Text =string.char(67,111,100,101,58,32).. tostring(_0xACA6) ..string.char(32,40,67,111,112,105,101,100,33,41)end
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100),
_0xCC16 = string.format(string.char(67,108,111,117,100,32,67,111,100,101,32,91,37,115,93,32,99,111,112,105,101,100,32,116,111,32,99,108,105,112,98,111,97,114,100,33), tostring(_0xACA6))
})
end
pcall(function()
game:GetService(string.char(83,116,97,114,116,101,114,71,117,105)):SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), {
Title =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100,32,67,111,110,102,105,103),
Text = string.format(string.char(67,111,100,101,32,37,115,32,99,111,112,105,101,100,32,116,111,32,99,108,105,112,98,111,97,114,100,33), tostring(_0xACA6)),
Duration = 5
})
end)
else
if _0x35E1 and _0x35E1.items and _0x35E1.items[string.char(110,97,109,101)] then
_0x35E1.items[string.char(110,97,109,101)].Text =string.char(69,114,114,111,114,58,32,85,112,108,111,97,100,32,102,97,105,108,101,100)end
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66,32,124,32,67,108,111,117,100),
_0xCC16 =string.char(70,97,105,108,101,100,32,116,111,32,117,112,108,111,97,100,32,99,111,110,102,105,103,32,116,111,32,99,108,111,117,100,33)})
end
end
end)
end
})
local _0x008B = _0x95DD:section({_0x0B53 =string.char(68,105,115,99,111,114,100,32,87,101,98,104,111,111,107), size = 0.5, _0xFFC2 = true, _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,51,54,50)})
_0x008B:toggle({
_0x0B53 =string.char(83,101,110,100,32,77,97,116,99,104,32,87,101,98,104,111,111,107),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.WebhookEnabled,
_0xD032 = function(_0x3A18)
_0x6BCA.WebhookEnabled = _0x3A18
_0x40FA()
end
})
_0x008B:textbox({
_0x0B53 =string.char(87,101,98,104,111,111,107,32,85,82,76,58),
_0x2A98 =string.char(119,101,98,104,111,111,107,95,117,114,108,95,105,110,112,117,116),
_0xFFC2 = _0x6BCA.WebhookUrl or"",
_0xD032 = function(_0x3A18)
_0x6BCA.WebhookUrl = _0x3A18
_0x40FA()
end
})
_0x008B:toggle({
_0x0B53 =string.char(80,105,110,103,32,64,101,118,101,114,121,111,110,101,32,111,110,32,83,101,99,114,101,116),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.WebhookPingSecret,
_0xD032 = function(_0x3A18)
_0x6BCA.WebhookPingSecret = _0x3A18
_0x40FA()
end
})
_0x008B:button({
_0x0B53 =string.char(83,101,110,100,32,84,101,115,116,32,87,101,98,104,111,111,107),
_0xD032 = function()
_0x90A6(true)
end
})
local _0x4A8F = _0x192A:column({})
local _0x37C4 = _0x4A8F:section({_0x0B53 =string.char(83,101,116,116,105,110,103,115), _0xA31A =string.char(114,105,103,104,116), size = 1, _0xFFC2 = true, _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,49,50,57,51,56,48,49,53,48,53,55,52,51,49,51)})
local _0xD015, _0x8B04, _0xCF95 = _0x5E5D()
_0x37C4:textbox({_0x0B53 =string.char(67,111,110,102,105,103,32,110,97,109,101,58), _0x2A98 =string.char(99,111,110,102,105,103,95,110,97,109,101,95,116,101,120,116)})
_0x37C4:button({
_0x0B53 =string.char(83,97,118,101,32,116,111,32,68,105,115,107),
_0xD032 = function()
local _0xA248 = _0xF396.flags and _0xF396.flags[string.char(99,111,110,102,105,103,95,110,97,109,101,95,116,101,120,116)]
local _0xB0F3 = (_0xA248 and #_0xA248 > 0) and _0xA248 or _0x7138 orstring.char(68,101,102,97,117,108,116)_0xFFA3(_0xB0F3)
pcall(function()
if _0x494B and _0x494B.refresh_options then
_0x494B:refresh_options(_0x75DC())
end
end)
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 = string.format(string.char(67,111,110,102,105,103,32,91,37,115,93,32,115,97,118,101,100,32,102,111,114,32,37,115,33), _0xB0F3, _0x8B04)
})
end
end
})
_0x37C4:button({
_0x0B53 =string.char(82,101,108,111,97,100,32,102,114,111,109,32,68,105,115,107),
_0xD032 = function()
local _0xA248 = _0xF396.flags and _0xF396.flags[string.char(99,111,110,102,105,103,95,110,97,109,101,95,116,101,120,116)]
local _0xB0F3 = (_0xA248 and #_0xA248 > 0) and _0xA248 or _0x7138 orstring.char(68,101,102,97,117,108,116)_0xFC75(_0xB0F3)
if getgenv().AJ_HUB_UPDATE_CARDS then
getgenv().AJ_HUB_UPDATE_CARDS()
end
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 = string.format(string.char(67,111,110,102,105,103,32,91,37,115,93,32,108,111,97,100,101,100,32,102,111,114,32,37,115,33), _0xB0F3, _0x8B04)
})
end
end
})
_0x37C4:button({
_0x0B53 =string.char(74,111,105,110,32,68,105,115,99,111,114,100,32,40,67,111,112,121,32,76,105,110,107,41),
_0xD032 = function()
pcall(function()
if setclipboard then
setclipboard(string.char(104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,103,103,47,106,116,114,52,89,65,121,52,71,57))
elseif toclipboard then
toclipboard(string.char(104,116,116,112,115,58,47,47,100,105,115,99,111,114,100,46,103,103,47,106,116,114,52,89,65,121,52,71,57))
end
end)
pcall(function()
game:GetService(string.char(83,116,97,114,116,101,114,71,117,105)):SetCore(string.char(83,101,110,100,78,111,116,105,102,105,99,97,116,105,111,110), {
Title =string.char(65,74,32,72,85,66,32,124,32,68,105,115,99,111,114,100),
Text =string.char(68,105,115,99,111,114,100,32,108,105,110,107,32,99,111,112,105,101,100,32,116,111,32,99,108,105,112,98,111,97,114,100,33),
Duration = 4
})
end)
if _0xF396.notifications and _0xF396.notifications.create_notification then
_0xF396.notifications:create_notification({
_0x0B53 =string.char(65,74,32,72,85,66),
_0xCC16 =string.char(68,105,115,99,111,114,100,32,108,105,110,107,32,99,111,112,105,101,100,32,116,111,32,99,108,105,112,98,111,97,114,100,33)})
end
end
})
local _0x3B1D = (_0x6BCA.MenuAccent and Color3.fromRGB(_0x6BCA.MenuAccent.R, _0x6BCA.MenuAccent.G, _0x6BCA.MenuAccent.B)) or Color3.fromRGB(183, 176, 205)
_0x37C4:colorpicker({
_0x0B53 =string.char(77,101,110,117,32,65,99,99,101,110,116),
_0x2A98 =string.char(109,101,110,117,95,97,99,99,101,110,116),
_0xFC27 = _0x3B1D,
_0xD032 = function(_0xFC27, _0x1160)
_0xF396:update_theme(string.char(97,99,99,101,110,116), _0xFC27)
_0x6BCA.MenuAccent = {
R = math.floor(_0xFC27.R * 255),
G = math.floor(_0xFC27.G * 255),
B = math.floor(_0xFC27.B * 255),
Hex = _0xFC27:ToHex()
}
_0xFFA3()
end
})
local _0xD7A4 = nil
if _0x6BCA.MenuBind and _0x6BCA.MenuBind.key and _0x6BCA.MenuBind.key ~=string.char(78,79,78,69)then
pcall(function()
_0xD7A4 = _0xF396:convert_enum(_0x6BCA.MenuBind.key)
end)
end
_0x37C4:keybind({
_0x0B53 =string.char(77,101,110,117,32,66,105,110,100),
_0x2A98 =string.char(109,101,110,117,95,98,105,110,100),
_0x2278 = _0xD7A4,
_0x5A1E = (_0x6BCA.MenuBind and _0x6BCA.MenuBind.mode) orstring.char(84,111,103,103,108,101),
_0xFFC2 = true,
_0xD032 = function(bool)
_0x85D5.toggle_menu(bool)
end
})
_0x37C4:toggle({
_0x0B53 =string.char(65,110,116,105,45,65,70,75),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AntiPunishments,
_0xD032 = function(_0x3A18)
_0x6BCA.AntiPunishments = _0x3A18
_0x0168()
_0xFFA3()
end
})
_0x37C4:toggle({
_0x0B53 =string.char(65,117,116,111,32,76,111,97,100),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = _0x6BCA.AutoLoad,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoLoad = _0x3A18
if _0x3A18 and _0xDC92 then
_0xDC92(true)
end
_0xFFA3()
end
})
_0x37C4:toggle({
_0x0B53 =string.char(80,114,111,109,112,116,32,68,105,115,99,111,114,100,32,111,110,32,83,116,97,114,116,117,112),
type =string.char(116,111,103,103,108,101),
_0xFFC2 = not _0x6BCA.DontShowDiscordPrompt,
_0xD032 = function(_0x3A18)
_0x6BCA.DontShowDiscordPrompt = not _0x3A18
_0xFFA3()
end
})
local function _0x8E0A()
pcall(_0xFFA3, nil, true)if _0x31CF.DisableAllAutoUpgrades then
pcall(_0x31CF.DisableAllAutoUpgrades)
end
_0x31CF.Unloaded = true
for _0x2278, _0xA714 in pairs(_0x6BCA) do
if type(_0xA714) ==string.char(98,111,111,108,101,97,110)then
_0x6BCA[_0x2278] = false
end
end
if getgenv().AJ_HUB_AUTOSAVE_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_AUTOSAVE_THREAD)
getgenv().AJ_HUB_AUTOSAVE_THREAD = nil
end
if getgenv().AJ_HUB_AUTOSUMMON_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_AUTOSUMMON_THREAD)
getgenv().AJ_HUB_AUTOSUMMON_THREAD = nil
end
if getgenv().AJ_HUB_HEARTBEAT then
pcall(function() getgenv().AJ_HUB_HEARTBEAT:Disconnect() end)
getgenv().AJ_HUB_HEARTBEAT = nil
end
if getgenv().AJ_HUB_BUFF_STOP then pcall(getgenv().AJ_HUB_BUFF_STOP) end
if getgenv().AA_BUFF_STOP then pcall(getgenv().AA_BUFF_STOP) end
if _G.AA_BUFF_STOP then pcall(_G.AA_BUFF_STOP) end
if _0x31CF and _0x31CF.AntiAfkConnection then
pcall(function() _0x31CF.AntiAfkConnection:Disconnect() end)
_0x31CF.AntiAfkConnection = nil
end
pcall(function()
local _0x22AE = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,86,105,115,117,97,108,71,114,105,100))
if _0x22AE then _0x22AE:Destroy() end
local _0x2995 = _0x6009:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119)) or _0x9DDA:FindFirstChild(string.char(95,65,74,95,72,85,66,95,71,104,111,115,116,80,114,101,118,105,101,119))
if _0x2995 then _0x2995:Destroy() end
end)
getgenv().AJ_HUB_LOADED = nil
getgenv().AJ_HUB_BOOTING = nil
if getgenv().AJ_HUB_CLEANUP then
pcall(getgenv().AJ_HUB_CLEANUP)
getgenv().AJ_HUB_CLEANUP = nil
end
getgenv().AJ_HUB_LIBRARY = nil
getgenv().AJ_HUB_LAUNCHED = nil
getgenv().AJ_HUB_UNLOAD = nil
end
getgenv().AJ_HUB_UNLOAD = _0x8E0A
_0x37C4:button({
_0x0B53 =string.char(85,110,108,111,97,100,32,83,99,114,105,112,116),
_0xD032 = _0x8E0A
})
end
end)
local _0xA526, _0x620D = _0xA3AB:tab({
_0x0B53 =string.char(69,118,101,110,116),
_0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,51,49,48,53),
tabs = {string.char(83,117,109,109,101,114,32,72,117,110,116),string.char(67,97,114,100,115,32,38,32,77,101,114,99,104,97,110,116)},
_0x1199 = {string.char(83,117,109,109,101,114,32,72,117,110,116),string.char(83,117,109,109,101,114,32,72,117,110,116)},
_0xBA7F = {6, 6},_0x58B9 = Color3.fromRGB(255, 140, 50),
_0x9E4D =string.char(69,86,69,78,84),
sunrays = true
})
local function _0xE64A()
local _0xEECE = {string.char(65,100,118,101,110,116,117,114,101,114,32,84,111,119,110),string.char(65,108,105,101,110,32,83,112,97,99,101,115,104,105,112,32,40,85,110,100,101,114,119,97,116,101,114,41),string.char(65,110,116,32,75,105,110,103,100,111,109,32,40,83,117,109,109,101,114,41),string.char(65,115,115,97,115,115,105,110,32,80,97,114,107),string.char(67,117,114,115,101,100,32,70,101,115,116,105,118,97,108),string.char(68,117,110,103,101,111,110,32,84,104,114,111,110,101),string.char(70,97,98,108,101,100,32,75,105,110,103,100,111,109,32,40,83,117,109,109,101,114,41),string.char(70,105,101,110,100,32,67,105,116,121),string.char(70,117,116,117,114,101,32,67,105,116,121),string.char(72,97,117,110,116,101,100,32,65,99,97,100,101,109,121,32,40,83,117,109,109,101,114,41),string.char(72,97,117,110,116,101,100,32,77,97,110,115,105,111,110),string.char(72,101,108,108,105,115,104,32,67,105,116,121),string.char(77,97,103,105,99,32,72,105,108,108,115),string.char(77,97,103,105,99,32,84,111,119,110),string.char(77,111,117,110,116,97,105,110,32,84,101,109,112,108,101),string.char(78,97,118,121,32,66,97,121),string.char(78,105,103,104,116,109,97,114,101,32,84,114,97,105,110),string.char(79,116,104,101,114,119,111,114,100,108,121,32,80,108,97,110,101),string.char(80,108,97,110,101,116,32,71,114,101,101,110,105,101,32,40,83,117,109,109,101,114,41),string.char(80,117,112,112,101,116,32,73,115,108,97,110,100,32,40,83,117,109,109,101,114,41),string.char(82,97,105,110,32,86,105,108,108,97,103,101),string.char(82,117,105,110,101,100,32,67,105,116,121),string.char(83,97,99,114,101,100,32,80,108,97,110,101,116),string.char(83,97,110,100,32,86,105,108,108,97,103,101),string.char(83,104,105,98,117,121,97,32,68,105,115,116,114,105,99,116),string.char(83,107,121,32,65,105,114,99,114,97,102,116),string.char(83,107,121,32,73,115,108,97,110,100),string.char(83,110,111,119,121,32,75,105,110,103,100,111,109),string.char(83,110,111,119,121,32,84,111,119,110),string.char(83,112,97,99,101,32,67,101,110,116,101,114),string.char(83,112,105,114,105,116,32,84,111,119,110),string.char(83,112,105,114,105,116,32,87,111,114,108,100),string.char(83,116,111,114,109,32,72,105,100,101,111,117,116),string.char(83,116,114,97,110,103,101,32,84,111,119,110),string.char(86,105,114,116,117,97,108,32,68,117,110,103,101,111,110),string.char(87,97,108,108,101,100,32,67,105,116,121,32,40,83,117,109,109,101,114,41)}
local _0xED69 = {string.char(66,108,105,122,122,97,114,100),string.char(67,108,101,97,114),string.char(70,108,111,111,100,101,100),string.char(73,110,102,101,114,110,111),string.char(77,97,103,105,99,97,108),string.char(82,97,105,110,121),string.char(83,97,110,100,115,116,111,114,109),string.char(83,116,97,114,102,97,108,108),string.char(83,116,111,114,109,121),string.char(87,105,110,100,121)}
local _0x4C7C = {string.char(65,108,108),string.char(76,101,115,115,101,114,32,71,114,97,105,108,115),string.char(83,116,97,114,32,70,114,117,105,116),string.char(83,116,97,114,32,70,114,117,105,116,32,40,82,97,105,110,98,111,119,41),string.char(83,117,109,109,111,110,32,84,105,99,107,101,116),string.char(84,114,97,105,116,32,82,101,114,111,108,108,32,84,111,107,101,110),string.char(68,117,110,103,101,111,110,32,75,101,121),string.char(83,116,97,116,32,82,101,114,111,108,108),string.char(83,117,112,101,114,32,83,116,97,116,32,82,101,114,111,108,108)}
local _0x59C4 = {string.char(65,116,116,97,99,107),string.char(82,97,110,103,101),string.char(67,111,111,108,100,111,119,110),string.char(83,101,99,114,101,116,32,68,114,111,112),string.char(83,116,97,114,32,71,111,108,101,109,32,67,104,97,110,99,101),string.char(66,108,101,115,115,105,110,103,115),string.char(83,117,109,109,101,114,32,80,101,97,114,108,115),string.char(66,111,115,115,32,68,97,109,97,103,101),string.char(80,104,121,115,32,68,97,109,97,103,101),string.char(77,97,103,105,99,32,68,97,109,97,103,101),string.char(67,114,105,116,32,67,104,97,110,99,101),string.char(68,97,109,97,103,101,32,118,115,32,70,108,121,105,110,103),string.char(77,111,110,101,121,32,40,194,165,41)}
local _0xD3C1 = {string.char(80,104,121,115,105,99,97,108,32,82,101,115,105,115,116),string.char(77,97,103,105,99,32,82,101,115,105,115,116),string.char(69,110,101,109,121,32,72,101,97,108,116,104),string.char(69,110,101,109,121,32,83,112,101,101,100),string.char(69,110,101,109,121,32,82,101,103,101,110),string.char(69,110,101,109,121,32,83,104,105,101,108,100),string.char(69,120,112,108,111,115,105,118,101,32,68,101,97,116,104,115),string.char(66,117,114,115,116,32,69,110,101,109,121,32,83,112,101,101,100),string.char(78,101,119,32,80,97,116,104,115),string.char(80,108,97,99,101,109,101,110,116,47,85,112,103,114,97,100,101,32,67,111,115,116),string.char(69,110,101,109,121,32,70,108,121,105,110,103,32,67,104,97,110,99,101),string.char(70,108,121,101,114,115,32,83,111,97,114,105,110,103),string.char(69,110,101,109,121,32,80,97,115,115,105,118,101,115),string.char(76,105,103,104,116,110,105,110,103,32,83,116,114,105,107,101,115),string.char(67,117,114,115,101,115)}
local _0x3EB0 = _0xA526:column({size = 1})
local _0x42EB = _0xA526:column({size = 1})
local _0xF896 = _0x3EB0:section({_0x0B53 =string.char(83,117,109,109,101,114,32,72,117,110,116), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,51,49,48,53), _0xFFC2 = true, size = 1})
_0xF896:toggle({
_0x0B53 =string.char(65,117,116,111,32,70,105,110,100,32,77,97,116,99,104),
_0xFFC2 = _0x6BCA.AutoFindMatchSummer,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,70,105,110,100,77,97,116,99,104,83,117,109,109,101,114), _0x3A18)
if not _0x3A18 then _0xB5A5() end
end
})
_0xF896:toggle({
_0x0B53 =string.char(65,117,116,111,32,74,111,105,110,32,83,117,109,109,101,114,32,72,117,110,116),
_0xFFC2 = _0x6BCA.AutoJoinSummer,
_0xD032 = function(_0x3A18)
_0xA29D(string.char(65,117,116,111,74,111,105,110,83,117,109,109,101,114), _0x3A18)
if _0x3A18 and _0x1AAC() then
_0x8188()
end
end
})
_0xF896:dropdown({
_0x0B53 =string.char(83,107,105,112,32,77,97,112,115),
width = 100,
multi = true,
items = _0xEECE,
_0xFFC2 = (type(_0x6BCA.SummerSkipMaps) ==string.char(116,97,98,108,101)and _0x6BCA.SummerSkipMaps) or {},
_0xD032 = function(_0x3A18)
local _0x7861 = (type(_0x3A18) ==string.char(116,97,98,108,101)) and _0x3A18 or (_0x3A18 and {_0x3A18} or {})
_0x6BCA.SummerSkipMaps = _0x7861
end
})
_0xF896:dropdown({
_0x0B53 =string.char(83,107,105,112,32,87,101,97,116,104,101,114),
width = 100,
multi = true,
items = _0xED69,
_0xFFC2 = (type(_0x6BCA.SummerSkipWeather) ==string.char(116,97,98,108,101)and _0x6BCA.SummerSkipWeather) or {},
_0xD032 = function(_0x3A18)
local _0x7861 = (type(_0x3A18) ==string.char(116,97,98,108,101)) and _0x3A18 or (_0x3A18 and {_0x3A18} or {})
_0x6BCA.SummerSkipWeather = _0x7861
end
})
_0xF896:toggle({
_0x0B53 =string.char(65,117,116,111,32,67,108,97,105,109,32,77,97,112,32,66,111,97,114,100),
_0xFFC2 = _0x6BCA.AutoClaimMapBoard,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoClaimMapBoard = _0x3A18
end
})
_0xF896:toggle({
_0x0B53 =string.char(65,117,116,111,32,69,118,101,110,116,32,81,117,101,115,116,115),
_0xFFC2 = _0x6BCA.AutoEventQuests,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoEventQuests = _0x3A18
end
})
local _0xE046 = _0x42EB:section({_0x0B53 =string.char(69,118,101,110,116,32,80,97,114,116,121,32,70,105,108,116,101,114,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,54,53,48,55), _0xFFC2 = true, size = 0.55})
_0xE046:toggle({
_0x0B53 =string.char(76,101,97,118,101,32,79,110,32,76,111,119,32,76,101,118,101,108),
_0xFFC2 = _0x6BCA.SummerLeaveLowLevel,
_0xD032 = function(_0x3A18)
_0x6BCA.SummerLeaveLowLevel = _0x3A18
end
})
_0xE046:slider({
_0x0B53 =string.char(77,105,110,32,80,108,97,121,101,114,32,76,101,118,101,108),
_0x4C84 = 1,
max = 250,
interval = 1,
_0xFFC2 = _0x6BCA.SummerLowLevelUnder or 10,
_0xD032 = function(_0x3A18)
_0x6BCA.SummerLowLevelUnder = _0x3A18
end
})
_0xE046:dropdown({
_0x0B53 =string.char(84,114,105,103,103,101,114,32,67,111,117,110,116),
width = 95,
items = {string.char(49,32,112,108,97,121,101,114),string.char(50,32,112,108,97,121,101,114,115),string.char(51,32,112,108,97,121,101,114,115),string.char(52,32,112,108,97,121,101,114,115),string.char(53,32,112,108,97,121,101,114,115)},
_0xFFC2 = (_0x6BCA.SummerLeaveWhenFound or 1) ..string.char(32,112,108,97,121,101,114).. ((_0x6BCA.SummerLeaveWhenFound or 1) == 1 and""orstring.char(115)),
_0xD032 = function(_0x3A18)
_0x6BCA.SummerLeaveWhenFound = tonumber(string.match(_0x3A18,string.char(37,100,43))) or 1
end
})
_0xE046:toggle({
_0x0B53 =string.char(76,101,97,118,101,32,79,110,32,70,101,119,32,80,108,97,121,101,114,115),
_0xFFC2 = _0x6BCA.SummerLeaveFewPlayers,
_0xD032 = function(_0x3A18)
_0x6BCA.SummerLeaveFewPlayers = _0x3A18
end
})
_0xE046:dropdown({
_0x0B53 =string.char(77,105,110,32,80,108,97,121,101,114,115),
width = 95,
items = {string.char(50,32,112,108,97,121,101,114,115),string.char(51,32,112,108,97,121,101,114,115),string.char(52,32,112,108,97,121,101,114,115),string.char(53,32,112,108,97,121,101,114,115),string.char(54,32,112,108,97,121,101,114,115)},
_0xFFC2 = (_0x6BCA.SummerLeaveUnder or 5) ..string.char(32,112,108,97,121,101,114,115),
_0xD032 = function(_0x3A18)
_0x6BCA.SummerLeaveUnder = tonumber(string.match(_0x3A18,string.char(37,100,43))) or 5
end
})
local _0x19BA = _0x42EB:section({_0x0B53 =string.char(80,97,114,116,121,32,38,32,77,97,116,99,104,32,83,116,97,116,117,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,57,55,55,54,49,55), _0xFFC2 = true, size = 0.45})
local _0xB6B4 = _0x19BA:label({_0x0B53 =string.char(83,116,97,116,117,115,58,32,73,110,32,77,97,116,99,104)})
local _0xD151 = _0x19BA:label({_0x0B53 =string.char(84,101,97,109,32,83,105,122,101,58,32,49,32,80,108,97,121,101,114,115)})
local _0xC59F = _0x19BA:label({_0x0B53 =string.char(76,111,119,101,115,116,32,76,101,118,101,108,58,32,83,97,102,101)})
_0x19BA:button({
_0x0B53 =string.char(76,101,97,118,101,32,77,97,116,99,104,32,47,32,76,111,98,98,121),
_0xD032 = function()
pcall(function()
if _0x733B() then
_0x3B1C()
else
TeleportService:Teleport(8304191830)
end
end)
end
})
task.spawn(function()
while task.wait(2) do
pcall(function()
local _0x328E = _0x733B()
local _0x60C0 = _0x69F1:GetPlayers()
local _0x3E87 = #_0x60C0
local _0xB965 = 9999
for _0x620A, _0x6B3F in ipairs(_0x60C0) do
local _0xCF8A = 999
if _0x6B3F:FindFirstChild(string.char(108,101,97,100,101,114,115,116,97,116,115)) and _0x6B3F.leaderstats:FindFirstChild(string.char(76,101,118,101,108)) then
_0xCF8A = _0x6B3F.leaderstats.Level.Value
elseif _0x6B3F:FindFirstChild(string.char(95,108,101,118,101,108)) then
_0xCF8A = _0x6B3F._level.Value
end
if _0xCF8A < _0xB965 then _0xB965 = _0xCF8A end
end
if _0xB6B4 and _0xB6B4.items and _0xB6B4.items[string.char(110,97,109,101)] then
_0xB6B4.items[string.char(110,97,109,101)].Text = _0x328E andstring.char(83,116,97,116,117,115,58,32,73,110,32,76,111,98,98,121)orstring.char(83,116,97,116,117,115,58,32,73,110,32,77,97,116,99,104)end
if _0xD151 and _0xD151.items and _0xD151.items[string.char(110,97,109,101)] then
_0xD151.items[string.char(110,97,109,101)].Text = string.format(string.char(84,101,97,109,32,83,105,122,101,58,32,37,100,32,80,108,97,121,101,114,115), _0x3E87)
end
if _0xC59F and _0xC59F.items and _0xC59F.items[string.char(110,97,109,101)] then
local _0x9473 = (_0xB965 < (_0x6BCA.SummerLowLevelUnder or 10))
_0xC59F.items[string.char(110,97,109,101)].Text = string.format(string.char(76,111,119,101,115,116,32,76,101,118,101,108,58,32,37,100,32,37,115), _0xB965 == 9999 and 0 or _0xB965, _0x9473 andstring.char(91,68,65,78,71,69,82,93)orstring.char(91,83,65,70,69,93))
end
end)
end
end)
local _0x6BFC = _0x620D:column({size = 1})
local _0x90D7 = _0x620D:column({size = 1})
local _0x3315 = _0x6BFC:section({_0x0B53 =string.char(67,97,114,100,115,32,40,82,111,103,117,101,108,105,107,101,32,47,32,83,117,109,109,101,114,41), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,48,49,49), _0xFFC2 = true, size = 1})
_0x3315:toggle({
_0x0B53 =string.char(65,117,116,111,32,80,105,99,107,32,67,97,114,100,115),
_0xFFC2 = _0x6BCA.AutoPickCards,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoPickCards = _0x3A18
end
})
_0x3315:toggle({
_0x0B53 =string.char(66,101,115,116,32,70,111,114,32,69,118,101,110,116,32,67,117,114,114,101,110,99,121),
_0xFFC2 = (_0x6BCA.BestForEventCurrency ~= false),
_0xD032 = function(_0x3A18)
_0x6BCA.BestForEventCurrency = _0x3A18
end
})_0x31CF.HideNameTip = function()
if _0x31CF.NameTipConn then
_0x31CF.NameTipConn:Disconnect()
_0x31CF.NameTipConn = nil
end
if _0x31CF.NameTip then
_0x31CF.NameTip.Visible = false
end
end
_0x31CF.ShowNameTip = function(_0x76E8)
local _0xE313 = _0x76E8.Parent and _0x76E8.Parent.Size.Y.Offset or 32
local _0xE3FE = math.max(_0x76E8.AbsoluteSize.Y / (_0xE313 > 0 and _0xE313 or 32), 0.01)
local _0x54E0, _0xAFC7 = pcall(function()
return game:GetService(string.char(84,101,120,116,83,101,114,118,105,99,101)):GetTextSize(_0x76E8.Text, _0x76E8.TextSize, _0x76E8.Font, Vector2.new(10000, 100))
end)
if _0x54E0 and _0xAFC7.X <= (_0x76E8.AbsoluteSize.X / _0xE3FE) + 1 then
returnend
if not _0x31CF.NameTip or not _0x31CF.NameTip.Parent then
local _0x2FFB = Instance.new(string.char(70,114,97,109,101))
_0x2FFB.Name =string.char(78,97,109,101,84,111,111,108,116,105,112)_0x2FFB.AutomaticSize = Enum.AutomaticSize.XY
_0x2FFB.Size = UDim2.fromOffset(0, 0)
_0x2FFB.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
_0x2FFB.BorderSizePixel = 0
_0x2FFB.ZIndex = 1000
_0x2FFB.Visible = false
local _0x0D60 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x0D60.CornerRadius = UDim.new(0, 6)
_0x0D60.Parent = _0x2FFB
local _0x29A5 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x29A5.Color = Color3.fromRGB(110, 90, 200)
_0x29A5.Thickness = 1
_0x29A5.Parent = _0x2FFB
local _0xD689 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0xD689.PaddingLeft = UDim.new(0, 9)
_0xD689.PaddingRight = UDim.new(0, 9)
_0xD689.PaddingTop = UDim.new(0, 5)
_0xD689.PaddingBottom = UDim.new(0, 5)
_0xD689.Parent = _0x2FFB
local _0x5FEB = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5FEB.Name =string.char(84,101,120,116)_0x5FEB.BackgroundTransparency = 1
_0x5FEB.AutomaticSize = Enum.AutomaticSize.XY
_0x5FEB.Size = UDim2.fromOffset(0, 0)
_0x5FEB.Font = Enum.Font.GothamMedium
_0x5FEB.TextSize = 13
_0x5FEB.TextColor3 = Color3.fromRGB(235, 235, 245)
_0x5FEB.TextXAlignment = Enum.TextXAlignment.Left
_0x5FEB.ZIndex = 1001
_0x5FEB.Parent = _0x2FFB
_0x2FFB.Parent = _0xF396.items
_0x31CF.NameTip = _0x2FFB
end
local _0x2FFB = _0x31CF.NameTip
_0x2FFB.Text.Text = _0x76E8.Text
_0x2FFB.Visible = true
if _0x31CF.NameTipConn then
_0x31CF.NameTipConn:Disconnect()
end
_0x31CF.NameTipConn = _0xDF71.RenderStepped:Connect(function()
if not _0x76E8.Parent or not _0x2FFB.Parent then
_0x31CF.HideNameTip()
return
end
local _0xA433 = _0xD885:GetMouseLocation()
local _0x5A44 = game:GetService(string.char(71,117,105,83,101,114,118,105,99,101)):GetGuiInset()
local _0xCCA8 = _0xF396.items.AbsoluteSize
local _0x227F = math.clamp(_0xA433.X - _0x5A44.X + 14, 6, math.max(6, _0xCCA8.X - _0x2FFB.AbsoluteSize.X - 6))
local _0xDA42 = math.clamp(_0xA433.Y - _0x5A44.Y + 18, 6, math.max(6, _0xCCA8.Y - _0x2FFB.AbsoluteSize.Y - 6))
_0x2FFB.Position = UDim2.fromOffset(_0x227F, _0xDA42)
end)
end
local function _0x614C(parentFrame, titleText, cfgKey, getSyncDrop, onListChanged)
local _0x6119 = Instance.new(string.char(70,114,97,109,101))
_0x6119.Name = titleText:gsub(string.char(37,115,43),"") ..string.char(67,111,110,116,97,105,110,101,114)_0x6119.BackgroundTransparency = 1
_0x6119.Size = UDim2.new(1, 0, 0, 0)
_0x6119.AutomaticSize = Enum.AutomaticSize.Y
_0x6119.Parent = parentFrame
local _0x1558 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x1558.Padding = UDim.new(0, 6)
_0x1558.SortOrder = Enum.SortOrder.LayoutOrder
_0x1558.Parent = _0x6119
local _0xE6FB = Instance.new(string.char(70,114,97,109,101))
_0xE6FB.Name =string.char(72,101,97,100,101,114)_0xE6FB.BackgroundTransparency = 1
_0xE6FB.Size = UDim2.new(1, 0, 0, 16)
_0xE6FB.LayoutOrder = 1
_0xE6FB.Parent = _0x6119
local _0x83DA = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x83DA.Name =string.char(84,105,116,108,101)_0x83DA.BackgroundTransparency = 1
_0x83DA.Position = UDim2.new(0, 0, 0, 0)
_0x83DA.Size = UDim2.new(0.6, 0, 1, 0)
_0x83DA.Font = Enum.Font.GothamMedium
_0x83DA.Text = titleText
_0x83DA.TextColor3 = Color3.fromRGB(180, 180, 195)
_0x83DA.TextSize = 13
_0x83DA.TextXAlignment = Enum.TextXAlignment.Left
_0x83DA.Parent = _0xE6FB
local _0x517A = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x517A.Name =string.char(76,105,109,105,116,72,101,97,100,101,114)_0x517A.BackgroundTransparency = 1
_0x517A.Position = UDim2.new(1, -120, 0, 0)
_0x517A.Size = UDim2.new(0, 68, 1, 0)
_0x517A.Font = Enum.Font.GothamMedium
_0x517A.Text =string.char(76,105,109,105,116)_0x517A.TextColor3 = Color3.fromRGB(130, 130, 145)
_0x517A.TextSize = 12
_0x517A.TextXAlignment = Enum.TextXAlignment.Center
_0x517A.Parent = _0xE6FB
local _0x9848 = Instance.new(string.char(70,114,97,109,101))
_0x9848.Name =string.char(82,111,119,115)_0x9848.BackgroundTransparency = 1
_0x9848.Size = UDim2.new(1, 0, 0, 0)
_0x9848.AutomaticSize = Enum.AutomaticSize.Y
_0x9848.LayoutOrder = 2
_0x9848.Parent = _0x6119
local _0x6FB5 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x6FB5.Padding = UDim.new(0, 6)
_0x6FB5.SortOrder = Enum.SortOrder.LayoutOrder
_0x6FB5.Parent = _0x9848
local function _0x6D3F()
for _0x620A, ch in ipairs(_0x9848:GetChildren()) do
if ch:IsA(string.char(71,117,105,79,98,106,101,99,116)) and ch.Name ~=string.char(85,73,76,105,115,116,76,97,121,111,117,116)then
ch:Destroy()
end
end
local _0x53BA = _0x6BCA[cfgKey] or {}
for i, _0x376C in ipairs(_0x53BA) do
local _0x4425 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x4425.Name =string.char(82,111,119,95).. tostring(i)
_0x4425.AutoButtonColor = false
_0x4425.Text =""_0x4425.Size = UDim2.new(1, 0, 0, 32)
_0x4425.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
_0x4425.BorderSizePixel = 0
_0x4425.LayoutOrder = i
_0x4425.Parent = _0x9848
local _0xCB22 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0xCB22.CornerRadius = UDim.new(0, 6)
_0xCB22.Parent = _0x4425
local _0xEA31 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0xEA31.Color = Color3.fromRGB(40, 40, 52)
_0xEA31.Thickness = 1
_0xEA31.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0xEA31.Parent = _0x4425
local _0x9E4D = Instance.new(string.char(70,114,97,109,101))
_0x9E4D.Name =string.char(66,97,100,103,101)_0x9E4D.BackgroundColor3 = Color3.fromRGB(36, 32, 54)
_0x9E4D.BorderSizePixel = 0
_0x9E4D.Position = UDim2.new(0, 6, 0.5, -11)
_0x9E4D.Size = UDim2.new(0, 22, 0, 22)
_0x9E4D.Parent = _0x4425
local _0x9B00 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x9B00.CornerRadius = UDim.new(0, 4)
_0x9B00.Parent = _0x9E4D
local _0xAD2D = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xAD2D.BackgroundTransparency = 1
_0xAD2D.Size = UDim2.new(1, 0, 1, 0)
_0xAD2D.Font = Enum.Font.GothamBold
_0xAD2D.Text = tostring(i)
_0xAD2D.TextColor3 = Color3.fromRGB(183, 176, 205)
_0xAD2D.TextSize = 12
_0xAD2D.Parent = _0x9E4D
local _0xFCFD = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0xFCFD.Name =string.char(73,116,101,109,78,97,109,101)_0xFCFD.BackgroundTransparency = 1
_0xFCFD.Position = UDim2.new(0, 35, 0, 0)
_0xFCFD.Size = UDim2.new(1, -165, 1, 0)
_0xFCFD.Font = Enum.Font.GothamMedium
_0xFCFD.Text = tostring(_0x376C.name orstring.char(67,97,114,100))
_0xFCFD.TextColor3 = Color3.fromRGB(230, 230, 242)
_0xFCFD.TextSize = 13
_0xFCFD.TextXAlignment = Enum.TextXAlignment.Left
_0xFCFD.TextTruncate = Enum.TextTruncate.AtEnd
_0xFCFD.Parent = _0x4425local _0x57B0 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x57B0.Name =string.char(78,97,109,101,72,105,116)_0x57B0.BackgroundTransparency = 1
_0x57B0.Text =""_0x57B0.AutoButtonColor = false
_0x57B0.Position = _0xFCFD.Position
_0x57B0.Size = _0xFCFD.Size
_0x57B0.ZIndex = 3
_0x57B0.Parent = _0x4425
_0x57B0.MouseEnter:Connect(function()
_0x31CF.ShowNameTip(_0xFCFD)
end)
_0x57B0.MouseLeave:Connect(function()
_0x31CF.HideNameTip()
end)
local _0x713D = Instance.new(string.char(70,114,97,109,101))
_0x713D.Name =string.char(83,116,101,112,112,101,114)_0x713D.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
_0x713D.BorderSizePixel = 0
_0x713D.Position = UDim2.new(1, -120, 0.5, -11)
_0x713D.Size = UDim2.new(0, 68, 0, 22)
_0x713D.Parent = _0x4425
local _0xBC62 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0xBC62.CornerRadius = UDim.new(0, 4)
_0xBC62.Parent = _0x713D
local _0x6E07 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x6E07.Color = Color3.fromRGB(34, 34, 44)
_0x6E07.Thickness = 1
_0x6E07.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x6E07.Parent = _0x713D
local _0xAC79 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xAC79.Name =string.char(77,105,110,117,115)_0xAC79.BackgroundTransparency = 1
_0xAC79.Position = UDim2.new(0, 0, 0, 0)
_0xAC79.Size = UDim2.new(0, 20, 1, 0)
_0xAC79.Font = Enum.Font.GothamBold
_0xAC79.Text =string.char(45)_0xAC79.TextColor3 = Color3.fromRGB(130, 130, 150)
_0xAC79.TextSize = 14
_0xAC79.Parent = _0x713D
local _0x5F04 = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x5F04.Name =string.char(86,97,108,117,101)_0x5F04.BackgroundTransparency = 1
_0x5F04.Position = UDim2.new(0, 20, 0, 0)
_0x5F04.Size = UDim2.new(1, -40, 1, 0)
_0x5F04.Font = Enum.Font.GothamBold
_0x5F04.Text = (_0x376C.limit == 0 andstring.char(226,136,158)or tostring(_0x376C.limit or 0))
_0x5F04.TextColor3 = Color3.fromRGB(183, 176, 205)
_0x5F04.TextSize = 13
_0x5F04.Parent = _0x713D
local _0xF34C = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0xF34C.Name =string.char(80,108,117,115)_0xF34C.BackgroundTransparency = 1
_0xF34C.Position = UDim2.new(1, -20, 0, 0)
_0xF34C.Size = UDim2.new(0, 20, 1, 0)
_0xF34C.Font = Enum.Font.GothamBold
_0xF34C.Text =string.char(43)_0xF34C.TextColor3 = Color3.fromRGB(130, 130, 150)
_0xF34C.TextSize = 14
_0xF34C.Parent = _0x713D
local _0xCB62 = Instance.new(string.char(70,114,97,109,101))
_0xCB62.Name =string.char(65,114,114,111,119,115)_0xCB62.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
_0xCB62.BorderSizePixel = 0
_0xCB62.Position = UDim2.new(1, -46, 0.5, -11)
_0xCB62.Size = UDim2.new(0, 42, 0, 22)
_0xCB62.Parent = _0x4425
local _0x98CC = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x98CC.CornerRadius = UDim.new(0, 4)
_0x98CC.Parent = _0xCB62
local _0x6263 = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x6263.Color = Color3.fromRGB(34, 34, 44)
_0x6263.Thickness = 1
_0x6263.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_0x6263.Parent = _0xCB62
local _0x177D = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x177D.Name =string.char(85,112)_0x177D.BackgroundTransparency = 1
_0x177D.Position = UDim2.new(0, 0, 0, 0)
_0x177D.Size = UDim2.new(0.5, -1, 1, 0)
_0x177D.Font = Enum.Font.GothamBold
_0x177D.Text =string.char(226,150,178)_0x177D.TextColor3 = Color3.fromRGB(140, 140, 160)
_0x177D.TextSize = 9
_0x177D.Parent = _0xCB62
local _0xB619 = Instance.new(string.char(70,114,97,109,101))
_0xB619.BorderSizePixel = 0
_0xB619.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
_0xB619.Position = UDim2.new(0.5, 0, 0, 2)
_0xB619.Size = UDim2.new(0, 1, 1, -4)
_0xB619.Parent = _0xCB62
local _0x0BC7 = Instance.new(string.char(84,101,120,116,66,117,116,116,111,110))
_0x0BC7.Name =string.char(68,111,119,110)_0x0BC7.BackgroundTransparency = 1
_0x0BC7.Position = UDim2.new(0.5, 1, 0, 0)
_0x0BC7.Size = UDim2.new(0.5, -1, 1, 0)
_0x0BC7.Font = Enum.Font.GothamBold
_0x0BC7.Text =string.char(226,150,188)_0x0BC7.TextColor3 = Color3.fromRGB(140, 140, 160)
_0x0BC7.TextSize = 9
_0x0BC7.Parent = _0xCB62
local _0xFB8C = i
_0xAC79.MouseButton1Click:Connect(function()
if _0x376C.limit == 0 then
_0x376C.limit = 15
elseif _0x376C.limit == 1 then
_0x376C.limit = 0
elseif _0x376C.limit > 15 then
_0x376C.limit = 15
else
_0x376C.limit = _0x376C.limit - 1
end
_0x5F04.Text = (_0x376C.limit == 0 andstring.char(226,136,158)or tostring(_0x376C.limit))
if onListChanged then onListChanged() end
end)
_0xF34C.MouseButton1Click:Connect(function()
if _0x376C.limit == 0 then
_0x376C.limit = 1
elseif _0x376C.limit >= 15 then
_0x376C.limit = 0
else
_0x376C.limit = _0x376C.limit + 1
end
_0x5F04.Text = (_0x376C.limit == 0 andstring.char(226,136,158)or tostring(_0x376C.limit))
if onListChanged then onListChanged() end
end)
_0x177D.MouseButton1Click:Connect(function()
if _0xFB8C > 1 then
local _0xC83D = _0x6BCA[cfgKey][_0xFB8C]
_0x6BCA[cfgKey][_0xFB8C] = _0x6BCA[cfgKey][_0xFB8C - 1]
_0x6BCA[cfgKey][_0xFB8C - 1] = _0xC83D
_0x6D3F()
if onListChanged then onListChanged() end
end
end)
_0x0BC7.MouseButton1Click:Connect(function()
if _0xFB8C < #_0x6BCA[cfgKey] then
local _0xC83D = _0x6BCA[cfgKey][_0xFB8C]
_0x6BCA[cfgKey][_0xFB8C] = _0x6BCA[cfgKey][_0xFB8C + 1]
_0x6BCA[cfgKey][_0xFB8C + 1] = _0xC83D
_0x6D3F()
if onListChanged then onListChanged() end
end
end)
_0x4425.MouseButton2Click:Connect(function()
table.remove(_0x6BCA[cfgKey], _0xFB8C)
_0x6D3F()
if onListChanged then onListChanged() end
local _0x838E = getSyncDrop and getSyncDrop()
if _0x838E and _0x838E.set and _0x838E.multi_items then
local _0x9AB7 = {}
for _0x620A, it in ipairs(_0x6BCA[cfgKey]) do
table.insert(_0x9AB7, it.name)
end
_0x838E.multi_items = _0x9AB7
_0x838E.set(_0x9AB7)
end
end)
end
end
_0x6D3F()
return {
_0x6119 = _0x6119,
_0x4305 = _0x6D3F
}
end
local _0x0433 = _0x3315.items and _0x3315.items[string.char(101,108,101,109,101,110,116,115)]local function _0x82F6(_0x1008, allowed, defaultLimit)
local _0x8B8A = {}
for _0x620A, _0x0B53 in ipairs(allowed) do
_0x8B8A[_0x0B53:lower()] = _0x0B53
end
if _0x8B8A[string.char(97,116,116,97,99,107)] then
_0x8B8A[string.char(97,116,116,97,99,107,32,100,97,109,97,103,101)] = _0x8B8A[string.char(97,116,116,97,99,107)]
end
local _0x8A76, _0x1601 = {}, {}
for _0x620A, _0x0245 in ipairs(type(_0x1008) ==string.char(116,97,98,108,101)and _0x1008 or {}) do
local _0xF112 = type(_0x0245) ==string.char(116,97,98,108,101)and _0x0245.name or _0x0245
local _0x63F5 = type(_0xF112) ==string.char(115,116,114,105,110,103)and _0x8B8A[string.lower(_0xF112)] or nil
if _0x63F5 and not _0x1601[_0x63F5] then
_0x1601[_0x63F5] = true
local _0x7928 = type(_0x0245) ==string.char(116,97,98,108,101)and tonumber(_0x0245.limit) or nil
table.insert(_0x8A76, { _0x0B53 = _0x63F5, _0x7928 = _0x7928 or defaultLimit })
end
end
return _0x8A76
end
_0x6BCA.TakeCardsPriority = _0x82F6(_0x6BCA.TakeCardsPriority, _0x59C4, 5)
_0x6BCA.AvoidCardsPriority = _0x82F6(_0x6BCA.AvoidCardsPriority, _0xD3C1, 0)
do
local _0x3CD3, _0x9A39 = {}, {}
for _0x620A, _0x0245 in ipairs(_0x82F6(_0x6BCA.TakeCards, _0x59C4, 5)) do
table.insert(_0x3CD3, _0x0245.name)
end
for _0x620A, _0x0245 in ipairs(_0x82F6(_0x6BCA.AvoidCards, _0xD3C1, 0)) do
table.insert(_0x9A39, _0x0245.name)
end
_0x6BCA.TakeCards = _0x3CD3
_0x6BCA.AvoidCards = _0x9A39
end
local _0x9126 = {}
if type(_0x6BCA.TakeCardsPriority) ==string.char(116,97,98,108,101)and #_0x6BCA.TakeCardsPriority > 0 then
for _0x620A, it in ipairs(_0x6BCA.TakeCardsPriority) do
local _0x5309 = type(it) ==string.char(116,97,98,108,101)and it.name or tostring(it)
table.insert(_0x9126, _0x5309)
end
elseif type(_0x6BCA.TakeCards) ==string.char(116,97,98,108,101)and #_0x6BCA.TakeCards > 0 then
_0x9126 = _0x6BCA.TakeCards
_0x6BCA.TakeCardsPriority = {}
for _0x620A, _0x5309 in ipairs(_0x9126) do
table.insert(_0x6BCA.TakeCardsPriority, { _0x0B53 = _0x5309, _0x7928 = (_0x5309:lower() ==string.char(97,116,116,97,99,107)and 8 or 5) })
end
else
_0x9126 = {string.char(65,116,116,97,99,107)}
_0x6BCA.TakeCardsPriority = { { _0x0B53 =string.char(65,116,116,97,99,107), _0x7928 = 8 } }
end
local _0x7C18
_0x7C18 = _0x3315:dropdown({
_0x0B53 =string.char(84,97,107,101,32,67,97,114,100,115,32,87,105,116,104),
width = 115,
multi = true,
items = _0x59C4,
_0xFFC2 = _0x9126,
_0xD032 = function(_0x3A18)
local _0x4E70 = (type(_0x3A18) ==string.char(116,97,98,108,101)) and _0x3A18 or (_0x3A18 and {_0x3A18} or {})
_0x6BCA.TakeCards = _0x4E70
local _0x034B = {}
for _0x620A, _0xB2DF in ipairs(_0x4E70) do
if _0xB2DF and _0xB2DF ~=""and _0xB2DF ~=string.char(78,111,110,101)then
_0x034B[_0xB2DF:lower()] = true
end
end
local _0xD4D1 = _0x6BCA.TakeCardsPriority or {}
local _0xDDC5 = {}
local _0x8E29 = {}
for _0x620A, _0x376C in ipairs(_0xD4D1) do
local _0xCF17 = type(_0x376C) ==string.char(116,97,98,108,101)and _0x376C.name or tostring(_0x376C)
if _0x034B[_0xCF17:lower()] then
table.insert(_0xDDC5, _0x376C)
_0x8E29[_0xCF17:lower()] = true
end
end
for _0x620A, selName in ipairs(_0x4E70) do
if selName and selName ~=""and selName ~=string.char(78,111,110,101)then
if not _0x8E29[selName:lower()] then
local _0x1AFF = (selName:lower() ==string.char(97,116,116,97,99,107)and 8 or 5)
table.insert(_0xDDC5, { _0x0B53 = selName, _0x7928 = _0x1AFF })
_0x8E29[selName:lower()] = true
end
end
end
_0x6BCA.TakeCardsPriority = _0xDDC5
if _0x31CF.TakePriorityUI and _0x31CF.TakePriorityUI.refresh then
_0x31CF.TakePriorityUI.refresh()
end
_0x40FA()
end
})
_0x31CF.TakePriorityUI = _0x614C(_0x0433,string.char(84,97,107,101,32,80,114,105,111,114,105,116,121),string.char(84,97,107,101,67,97,114,100,115,80,114,105,111,114,105,116,121), function()
return _0x7C18
end, function()
_0x40FA()
end)
local _0xC91D = {}
if type(_0x6BCA.AvoidCardsPriority) ==string.char(116,97,98,108,101)and #_0x6BCA.AvoidCardsPriority > 0 then
for _0x620A, it in ipairs(_0x6BCA.AvoidCardsPriority) do
local _0x5309 = type(it) ==string.char(116,97,98,108,101)and it.name or tostring(it)
table.insert(_0xC91D, _0x5309)
end
elseif type(_0x6BCA.AvoidCards) ==string.char(116,97,98,108,101)and #_0x6BCA.AvoidCards > 0 then
_0xC91D = _0x6BCA.AvoidCards
_0x6BCA.AvoidCardsPriority = {}
for _0x620A, _0x5309 in ipairs(_0xC91D) do
table.insert(_0x6BCA.AvoidCardsPriority, { _0x0B53 = _0x5309, _0x7928 = 0 })
end
else
_0xC91D = {string.char(69,110,101,109,121,32,82,101,103,101,110)}
_0x6BCA.AvoidCardsPriority = { { _0x0B53 =string.char(69,110,101,109,121,32,82,101,103,101,110), _0x7928 = 0 } }
end
local _0x7684
_0x7684 = _0x3315:dropdown({
_0x0B53 =string.char(65,118,111,105,100,32,67,97,114,100,115,32,87,105,116,104),
width = 115,
multi = true,
items = _0xD3C1,
_0xFFC2 = _0xC91D,
_0xD032 = function(_0x3A18)
local _0x4E70 = (type(_0x3A18) ==string.char(116,97,98,108,101)) and _0x3A18 or (_0x3A18 and {_0x3A18} or {})
_0x6BCA.AvoidCards = _0x4E70
local _0x034B = {}
for _0x620A, _0xB2DF in ipairs(_0x4E70) do
if _0xB2DF and _0xB2DF ~=""and _0xB2DF ~=string.char(78,111,110,101)then
_0x034B[_0xB2DF:lower()] = true
end
end
local _0xD4D1 = _0x6BCA.AvoidCardsPriority or {}
local _0xDDC5 = {}
local _0x8E29 = {}
for _0x620A, _0x376C in ipairs(_0xD4D1) do
local _0xCF17 = type(_0x376C) ==string.char(116,97,98,108,101)and _0x376C.name or tostring(_0x376C)
if _0x034B[_0xCF17:lower()] then
table.insert(_0xDDC5, _0x376C)
_0x8E29[_0xCF17:lower()] = true
end
end
for _0x620A, selName in ipairs(_0x4E70) do
if selName and selName ~=""and selName ~=string.char(78,111,110,101)then
if not _0x8E29[selName:lower()] then
table.insert(_0xDDC5, { _0x0B53 = selName, _0x7928 = 0 })
_0x8E29[selName:lower()] = true
end
end
end
_0x6BCA.AvoidCardsPriority = _0xDDC5
if _0x31CF.AvoidPriorityUI and _0x31CF.AvoidPriorityUI.refresh then
_0x31CF.AvoidPriorityUI.refresh()
end
_0x40FA()
end
})
_0x31CF.AvoidPriorityUI = _0x614C(_0x0433,string.char(65,118,111,105,100,32,80,114,105,111,114,105,116,121),string.char(65,118,111,105,100,67,97,114,100,115,80,114,105,111,114,105,116,121), function()
return _0x7684
end, function()
_0x40FA()
end)
local _0x84B9 = _0x3315:label({
_0x0B53 =string.char(69,118,101,110,116,32,67,117,114,114,101,110,99,121,32,66,111,110,117,115,58,32,120,49,46,48,48,32,40,43,48,37,41)})
task.spawn(function()
while task.wait(3) do
pcall(function()
local _0x83A9 =string.char(120,49,46,48,48,32,40,43,48,37,41)local _0xABF2 = getgenv().XT_AnimeAdventures
if _0xABF2 and _0xABF2.UI and _0xABF2.UI.Values and _0xABF2.UI.Values[string.char(69,118,101,110,116,67,117,114,114,101,110,99,121,66,111,110,117,115)] then
_0x83A9 = tostring(_0xABF2.UI.Values[string.char(69,118,101,110,116,67,117,114,114,101,110,99,121,66,111,110,117,115)])
else
local _0x5999 = _0xD5C8:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
local _0x4901 = _0x5999 and _0x5999:FindFirstChild(string.char(71,97,109,101,76,101,118,101,108,73,110,102,111)) and _0x5999.GameLevelInfo:FindFirstChild(string.char(76,105,115,116,95,114,103)) and _0x5999.GameLevelInfo.List_rg:FindFirstChild(string.char(105,110,110,101,114)) and _0x5999.GameLevelInfo.List_rg.inner:FindFirstChild(string.char(115,99,114,111,108,108)) and _0x5999.GameLevelInfo.List_rg.inner.scroll:FindFirstChild(string.char(66,117,102,102,115)) and _0x5999.GameLevelInfo.List_rg.inner.scroll.Buffs:FindFirstChild(string.char(73,110,102,111,82,101,119,97,114,100))
if _0x4901 and _0x4901.Text and #_0x4901.Text > 0 then
_0x83A9 = _0x4901.Text:gsub(string.char(94,46,45,58,37,115,42),"")
elseif _0x5999 and _0x5999:FindFirstChild(string.char(87,97,118,101,115)) and _0x5999.Waves:FindFirstChild(string.char(77,97,105,110)) then
for _0x620A, desc in ipairs(_0x5999.Waves.Main:GetDescendants()) do
if desc:IsA(string.char(84,101,120,116,76,97,98,101,108)) and desc.Text and desc.Text:find(string.char(120,37,100,43,37,46,37,100,43)) then
_0x83A9 = desc.Text
break
end
end
end
end
if _0x84B9 and _0x84B9.items and _0x84B9.items[string.char(110,97,109,101)] then
_0x84B9.items[string.char(110,97,109,101)].Text =string.char(69,118,101,110,116,32,67,117,114,114,101,110,99,121,32,66,111,110,117,115,58,32).. _0x83A9
end
end)
end
end)
local _0x6657 = _0x90D7:section({_0x0B53 =string.char(84,114,97,118,101,108,105,110,103,32,77,101,114,99,104,97,110,116), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,49,57,48,52), _0xFFC2 = true, size = 0.58})
_0x6657:toggle({
_0x0B53 =string.char(65,117,116,111,32,66,117,121,32,84,114,97,118,101,108,105,110,103,32,77,101,114,99,104,97,110,116),
_0xFFC2 = _0x6BCA.AutoBuyMerchant,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoBuyMerchant = _0x3A18
end
})
_0x6657:dropdown({
_0x0B53 =string.char(73,116,101,109,115,32,84,111,32,66,117,121),
width = 105,
items = _0x4C7C,
_0xFFC2 = _0x6BCA.MerchantItem orstring.char(65,108,108),
_0xD032 = function(_0x3A18)
_0x6BCA.MerchantItem = _0x3A18
_0x6BCA.MerchantItems = {_0x3A18}
end
})
_0x6657:slider({
_0x0B53 =string.char(75,101,101,112,32,83,117,109,109,101,114,32,80,101,97,114,108,115),
_0x4C84 = 0,
max = 50000,
interval = 100,
_0xFFC2 = _0x6BCA.KeepSummerPearls or 0,
_0xD032 = function(_0x3A18)
_0x6BCA.KeepSummerPearls = _0x3A18
end
})
_0x6657:slider({
_0x0B53 =string.char(75,101,101,112,32,71,101,109,115),
_0x4C84 = 0,
max = 100000,
interval = 500,
_0xFFC2 = _0x6BCA.KeepGems or 0,
_0xD032 = function(_0x3A18)
_0x6BCA.KeepGems = _0x3A18
end
})
local _0xB27E = _0x90D7:section({_0x0B53 =string.char(72,121,98,114,105,100,32,85,110,105,116,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,50,49,49,56,56), _0xFFC2 = true, size = 0.42})
local _0x47BE = {string.char(78,111,110,101),string.char(65,108,108,32,72,121,98,114,105,100)}
pcall(function()
local _0x8F48 = _0x0A68()
for _0x620A, _0xB417 in ipairs(_0x8F48) do
if _0xB417.isHybrid and not table.find(_0x47BE, _0xB417.name) then
table.insert(_0x47BE, _0xB417.name)
end
end
end)
_0xB27E:dropdown({
_0x0B53 =string.char(79,110,32,71,114,111,117,110,100),
width = 105,
items = _0x47BE,
_0xFFC2 = _0x6BCA.HybridGround orstring.char(78,111,110,101),
_0xD032 = function(_0x3A18)
_0x6BCA.HybridGround = _0x3A18
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end
})
_0xB27E:dropdown({
_0x0B53 =string.char(79,110,32,72,105,108,108),
width = 105,
items = _0x47BE,
_0xFFC2 = _0x6BCA.HybridHill orstring.char(78,111,110,101),
_0xD032 = function(_0x3A18)
_0x6BCA.HybridHill = _0x3A18
_0x31CF.LastGridCompute = 0_0x80DD()
_0x63E3()
end
})
end
_0xE64A()
local function _0x446B()
local _0xCAEC = _0xA3AB:tab({
_0x0B53 =string.char(65,117,116,111,45,83,117,109,109,111,110),
_0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47).. _0xBE2B.Icons[string.char(108,105,115,116)],
tabs = {string.char(65,117,116,111,45,83,117,109,109,111,110)},
_0x1199 = {string.char(77,111,114,101)},
_0xBA7F = {50},
_0xC314 =string.char(65,117,116,111,45,83,117,109,109,111,110,44,32,99,108,111,117,100,32,99,111,110,102,105,103,115,32,97,110,100,32,101,120,116,114,97,115)})
local _0x3EB0 = _0xCAEC:column({size = 1})
local _0x42EB = _0xCAEC:column({size = 1})
local _0xEB7E = _0x3EB0:section({_0x0B53 =string.char(83,117,109,109,111,110,32,83,101,116,116,105,110,103,115), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,56,52,48), _0xFFC2 = true, size = 1})
local _0x22E0 = _0x42EB:section({_0x0B53 =string.char(83,116,97,116,117,115,32,38,32,73,110,102,111), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,56,50,54,54), _0xFFC2 = true, size = 0.42})
local _0xBFC4 = _0x42EB:section({_0x0B53 =string.char(65,117,116,111,32,83,101,108,108,32,40,65,117,116,111,45,83,117,109,109,111,110,32,79,110,108,121,41), _0x123C =string.char(114,98,120,97,115,115,101,116,105,100,58,47,47,55,48,55,50,55,49,57,51,51,56), _0xFFC2 = true, size = 0.58})
local _0x4BD3 = require(game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101)).src.Loader)
local _0xDA80 = _0x4BD3.load_data(nil,string.char(73,116,101,109,115))
local _0x7395 = _0x4BD3.load_data(nil,string.char(83,107,105,110,115))
local _0x3FA0 = _0x4BD3.load_data(nil,string.char(85,110,105,116,115))
local _0x5908 = _0x4BD3.load_client_service(nil,string.char(83,117,109,109,111,110,83,101,114,118,105,99,101,67,108,105,101,110,116))
local function _0x39FF()
local _0x6F9A = {}
local _0x1601 = {}
pcall(function()
local _0xF9AB = _0x4BD3.load_data(nil,string.char(66,97,110,110,101,114,115))
if _0xF9AB then
for _0x31C9, _0x22AE in pairs(_0xF9AB) do
if _0x22AE and _0x22AE.active ~= false and not _0x1601[_0x31C9] then
_0x1601[_0x31C9] = true
table.insert(_0x6F9A, tostring(_0x31C9))
end
end
end
end)
table.sort(_0x6F9A)
if #_0x6F9A == 0 then
_0x6F9A = {string.char(83,117,109,109,101,114,50,48,50,54),string.char(69,118,101,110,116,67,108,111,118,101,114),string.char(76,101,103,97,99,121)}
end
return _0x6F9A
end
local function _0xA4A0(sType)
if sType ==string.char(49,120)or sType ==string.char(49)or sType ==string.char(103,101,109,115)then
returnstring.char(103,101,109,115)elseif sType ==string.char(84,105,99,107,101,116,32,40,49,120,41)or sType ==string.char(84,105,99,107,101,116)or sType ==string.char(116,105,99,107,101,116)then
returnstring.char(116,105,99,107,101,116)else
returnstring.char(103,101,109,115,49,48)end
end
local function _0xE6EA(rarityList, targetRarity)
if not targetRarity then return false end
if type(rarityList) ==string.char(115,116,114,105,110,103)then
return string.lower(rarityList) == string.lower(targetRarity)
end
if type(rarityList) ~=string.char(116,97,98,108,101)then return false end
local _0x1C0A = string.lower(tostring(targetRarity))
for _0x31C9, _0x22AE in pairs(rarityList) do
if _0x22AE == true and string.lower(tostring(_0x31C9)) == _0x1C0A then
return true
elseif type(_0x22AE) ==string.char(115,116,114,105,110,103)and string.lower(_0x22AE) == _0x1C0A then
return true
end
end
return false
end
local function _0x0AC8(bannerId, _0x5E06)
local _0x7DC1 = (_0x5E06 ==string.char(103,101,109,115,49,48)and 10 or 1)
local _0x0421 = _0x69F1.LocalPlayer
local _0x3F52 = _0x0421 and _0x0421:FindFirstChild(string.char(95,115,116,97,116,115))
if not _0x3F52 then return false,string.char(78,111,32,80,108,97,121,101,114,32,83,116,97,116,115)end
if _0x5E06 ==string.char(116,105,99,107,101,116)then
local _0x8FA6 = 0
pcall(function()
if _0x5908 and _0x5908.session and _0x5908.session.inventory then
_0x8FA6 = _0x5908.session.inventory:get_number_of_owned_item(string.char(115,117,109,109,111,110,95,116,105,99,107,101,116)) or 0
end
end)
if _0x8FA6 >= _0x7DC1 then
return true
else
return false,string.char(78,111,32,83,117,109,109,111,110,32,84,105,99,107,101,116,115)end
end
local _0x1075 = nil
pcall(function()
local _0xF9AB = _0x4BD3.load_data(nil,string.char(66,97,110,110,101,114,115))
_0x1075 = _0xF9AB and _0xF9AB[bannerId]
end)
if not _0x1075 then
return false,string.char(85,110,107,110,111,119,110,32,66,97,110,110,101,114,32,40).. tostring(bannerId) ..string.char(41)end
if _0x1075.resource_cost then
local _0x5FA9 = _0x1075.resource_cost.id
local _0x5DFF = _0x1075.resource_cost.amount * _0x7DC1
local _0x34D8 = _0x3F52:FindFirstChild(string.char(95,114,101,115,111,117,114,99,101).. _0x5FA9)
local _0x09FB = _0x34D8 and _0x34D8.Value or 0
if _0x5FA9 ==string.char(83,117,109,109,101,114,80,101,97,114,108,115)and _0x6BCA.KeepSummerPearls and _0x6BCA.KeepSummerPearls > 0 then
if (_0x09FB - _0x5DFF) < _0x6BCA.KeepSummerPearls then
return false,string.char(80,101,97,114,108,115,32,82,101,115,101,114,118,101,32,76,105,109,105,116,32,40).. _0x09FB ..string.char(47).. _0x6BCA.KeepSummerPearls ..string.char(41)end
end
if _0x09FB >= _0x5DFF then
return true
else
return false,string.char(78,101,101,100,32).. _0x5DFF ..string.char(32).. _0x5FA9 ..string.char(32,40,72,97,118,101,58,32).. _0x09FB ..string.char(41)end
elseif _0x1075.id ==string.char(76,101,103,97,99,121)then
local _0x5DFF = 50 * _0x7DC1
local _0x34D8 = _0x3F52:FindFirstChild(string.char(95,114,101,115,111,117,114,99,101,71,101,109,115,76,101,103,97,99,121))
local _0x09FB = _0x34D8 and _0x34D8.Value or 0
if _0x09FB >= _0x5DFF then
return true
else
return false,string.char(78,101,101,100,32).. _0x5DFF ..string.char(32,76,101,103,97,99,121,32,71,101,109,115,32,40,72,97,118,101,58,32).. _0x09FB ..string.char(41)end
else
local _0xE7E9 = _0x1075.gem_cost or 50
local _0x5DFF = _0xE7E9 * _0x7DC1
local _0x34D8 = _0x3F52:FindFirstChild(string.char(103,101,109,95,97,109,111,117,110,116))
local _0x09FB = _0x34D8 and _0x34D8.Value or 0
if _0x6BCA.KeepGems and _0x6BCA.KeepGems > 0 then
if (_0x09FB - _0x5DFF) < _0x6BCA.KeepGems then
return false,string.char(71,101,109,115,32,82,101,115,101,114,118,101,32,76,105,109,105,116,32,40).. _0x09FB ..string.char(47).. _0x6BCA.KeepGems ..string.char(41)end
end
if _0x09FB >= _0x5DFF then
return true
else
return false,string.char(78,101,101,100,32).. _0x5DFF ..string.char(32,71,101,109,115,32,40,72,97,118,101,58,32).. _0x09FB ..string.char(41)end
end
end
local _0x5D30 = _0x39FF()
local _0x2D1E = _0x6BCA.AutoSummonBanner
if not _0x2D1E or not table.find(_0x5D30, _0x2D1E) then
_0x2D1E = table.find(_0x5D30,string.char(83,117,109,109,101,114,50,48,50,54)) andstring.char(83,117,109,109,101,114,50,48,50,54)or _0x5D30[1]
_0x6BCA.AutoSummonBanner = _0x2D1E
end
local _0x6C01 = 0
local _0x0551 = 0
local _0x203F = 0
local _0xF3F3 = false
local _0x9F1F = 0
local _0xC2CF = {}
local _0x99E4
local _0x7546
local _0x8862
local _0xB97B
local _0x05AC
local function _0x6E66()
if not _0xB97B or not _0xB97B.items or not _0xB97B.items[string.char(110,97,109,101)] then return end
pcall(function()
local _0x0421 = _0x69F1.LocalPlayer
local _0x3F52 = _0x0421 and _0x0421:FindFirstChild(string.char(95,115,116,97,116,115))
if not _0x3F52 then
_0xB97B.items[string.char(110,97,109,101)].Text =string.char(67,117,114,114,101,110,99,121,58,32,78,111,32,83,116,97,116,115)return
end
local _0x63A7 = _0x3F52.gem_amount and _0x3F52.gem_amount.Value or 0
local _0x0BB3 = _0x3F52:FindFirstChild(string.char(95,114,101,115,111,117,114,99,101,83,117,109,109,101,114,80,101,97,114,108,115)) and _0x3F52._resourceSummerPearls.Value or 0
local _0x7FA1 = _0x3F52:FindFirstChild(string.char(95,114,101,115,111,117,114,99,101,71,101,109,115,76,101,103,97,99,121)) and _0x3F52._resourceGemsLegacy.Value or 0
_0xB97B.items[string.char(110,97,109,101)].Text = string.format(string.char(71,101,109,115,58,32,37,115,32,124,32,80,101,97,114,108,115,58,32,37,115,32,124,32,76,101,103,97,99,121,58,32,37,115), tostring(_0x63A7), tostring(_0x0BB3), tostring(_0x7FA1))
end)
end
local function _0x6271()
if not _0x05AC or not _0x05AC.items or not _0x05AC.items[string.char(110,97,109,101)] then return end
_0x05AC.items[string.char(110,97,109,101)].Text = string.format(string.char(65,117,116,111,45,83,111,108,100,58,32,37,100,32,117,110,105,116,115,44,32,37,100,32,115,107,105,110,115), _0x0551, _0x203F)
end
local function _0xD8F7(itemsList, unitsList)
local _0x7D8B = _0x95D5()
local _0x901E = _0xF3F3 or ((_0x7D8B - (_0x9F1F or 0)) < 3.0)
if not _0x901E then
return
end
_0xF3F3 = false
_0x9F1F = 0
task.spawn(function()
if (not unitsList or #unitsList == 0) and (itemsList and #itemsList > 0 and type(itemsList[1]) ==string.char(115,116,114,105,110,103)) then
unitsList = itemsList
itemsList = nil
end
local _0x619F = {}
local _0x94A6 = {}if _0x6BCA.AutoSummonSellUnits and unitsList and type(unitsList) ==string.char(116,97,98,108,101)and #unitsList > 0 then
local _0x370F = _0x6BCA.AutoSummonSellUnitRarities or {string.char(82,97,114,101),string.char(69,112,105,99)}
local _0xAF88 = (_0x6BCA.AutoSummonKeepShiny ~= false)
local _0x1E1A = _0xE6EA(_0x370F,string.char(83,101,99,114,101,116))
for _0x620A, uItem in ipairs(unitsList) do
local _0xA038 = type(uItem) ==string.char(116,97,98,108,101)and uItem.uuid or uItem
if _0xA038 and type(_0xA038) ==string.char(115,116,114,105,110,103)and not _0xC2CF[_0xA038] then
local _0x6AD3 = _0x5908.session and _0x5908.session.collection and _0x5908.session.collection:get_unit_by_uuid(_0xA038)
if not _0x6AD3 and type(uItem) ==string.char(116,97,98,108,101)and uItem.unit_id then
_0x6AD3 = uItem
end
if not _0x6AD3 then
for _0x620A = 1, 6 do
task.wait(0.05)
_0x6AD3 = _0x5908.session and _0x5908.session.collection and _0x5908.session.collection:get_unit_by_uuid(_0xA038)
if _0x6AD3 then break end
end
end
if _0x6AD3 and _0x6AD3.unit_id then
_0xC2CF[_0xA038] = true
local _0x5E42 = (_0x6AD3.shiny == true)
if not (_0xAF88 and _0x5E42) then
local _0x9DD9 = _0x3FA0[_0x6AD3.unit_id]
local _0xA7E9 = _0x9DD9 and (_0x9DD9.rarity or _0x9DD9.Rarity)
local _0x0CE6 = tostring(_0xA7E9 or""):lower()
local _0x8388 = tostring(_0x6AD3.unit_id):lower()
local _0x2AEA = tostring(_0x9DD9 and _0x9DD9.name or""):lower()
local _0x4E91 = (_0x0CE6:find(string.char(115,101,99,114,101,116)) ~= nil)
or (_0x9DD9 and (_0x9DD9.is_secret == true or _0x9DD9.secret == true))
or (_0x8388:find(string.char(115,101,99,114,101,116)) ~= nil)
or (_0x2AEA:find(string.char(115,101,99,114,101,116)) ~= nil)
if _0x4E91 and not _0x1E1A thenelseif _0xA7E9 and _0xE6EA(_0x370F, _0xA7E9) then
table.insert(_0x619F, _0xA038)
end
end
end
end
end
endif _0x6BCA.AutoSummonSellSkins and itemsList and type(itemsList) ==string.char(116,97,98,108,101)and #itemsList > 0 then
local _0xAC1B = _0x6BCA.AutoSummonSellSkinRarities or {string.char(82,97,114,101),string.char(69,112,105,99)}
local _0xAF88 = (_0x6BCA.AutoSummonKeepShiny ~= false)
for _0x620A, it in ipairs(itemsList) do
if type(it) ==string.char(116,97,98,108,101)and it.item_id and it.uuid and not _0xC2CF[it.uuid] then
local _0x54BA = _0xDA80[it.item_id]
local _0x77EA = _0x54BA and _0x54BA.usage and _0x54BA.usage.skin_id
if _0x77EA then
_0xC2CF[it.uuid] = true
local _0xD3DA = _0x7395[_0x77EA]
local _0x3540 = _0xD3DA and (_0xD3DA._skin_rarity or _0xD3DA.rarity) or (_0x54BA and _0x54BA.rarity)
local _0x5E42 = (it._unique_item_data and it._unique_item_data.shiny == true) or (it.shiny == true)
if not (_0xAF88 and _0x5E42) then
if _0x3540 and _0xE6EA(_0xAC1B, _0x3540) then
table.insert(_0x94A6, it.uuid)
end
end
end
end
end
end
if #_0x619F > 0 then
local _0xCA46 = pcall(function()
_0x35A6.autosell_hatched_units:InvokeServer(_0x619F)
end)
if _0xCA46 then
_0x0551 = _0x0551 + #_0x619F
_0x6271()
end
end
if #_0x94A6 > 0 then
local _0xCA46 = pcall(function()
_0x35A6.delete_unique_items:InvokeServer(_0x94A6)
end)
if _0xCA46 then
_0x203F = _0x203F + #_0x94A6
_0x6271()
end
end
end)
end
getgenv()._AJ_HUB_AUTOSUMMON_ON_REWARDS = function(itemsList, unitsList)
_0xD8F7(itemsList, unitsList)
end
_0xEB7E:toggle({
_0x0B53 =string.char(69,110,97,98,108,101,32,65,117,116,111,45,83,117,109,109,111,110),
_0xFFC2 = _0x6BCA.AutoSummonEnabled or false,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonEnabled = _0x3A18
_0x40FA()
if not _0x3A18 and _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,68,105,115,97,98,108,101,100)end
end
})
_0xEB7E:dropdown({
_0x0B53 =string.char(83,101,108,101,99,116,32,66,97,110,110,101,114),
items = _0x5D30,
_0xFFC2 = _0x2D1E,
width = 135,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonBanner = _0x3A18
_0x40FA()
if _0x7546 and _0x7546.items and _0x7546.items[string.char(110,97,109,101)] then
_0x7546.items[string.char(110,97,109,101)].Text =string.char(66,97,110,110,101,114,58,32).. tostring(_0x3A18) ..string.char(32,40).. tostring(_0x6BCA.AutoSummonType orstring.char(49,48,120)) ..string.char(41)end
end
})
_0xEB7E:dropdown({
_0x0B53 =string.char(83,117,109,109,111,110,32,84,121,112,101),
items = {string.char(49,48,120),string.char(49,120),string.char(84,105,99,107,101,116,32,40,49,120,41)},
_0xFFC2 = _0x6BCA.AutoSummonType orstring.char(49,48,120),
width = 120,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonType = _0x3A18
_0x40FA()
if _0x7546 and _0x7546.items and _0x7546.items[string.char(110,97,109,101)] then
_0x7546.items[string.char(110,97,109,101)].Text =string.char(66,97,110,110,101,114,58,32).. tostring(_0x6BCA.AutoSummonBanner orstring.char(83,117,109,109,101,114,50,48,50,54)) ..string.char(32,40).. tostring(_0x3A18) ..string.char(41)end
end
})
_0xEB7E:toggle({
_0x0B53 =string.char(83,107,105,112,32,65,110,105,109,97,116,105,111,110,32,40,70,97,115,116,41),
_0xFFC2 = _0x6BCA.AutoSummonSkipAnim ~= false,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonSkipAnim = _0x3A18
_0x40FA()
end
})
_0xEB7E:slider({
_0x0B53 =string.char(83,117,109,109,111,110,32,68,101,108,97,121,32,40,115,41),
_0x4C84 = 0.1,
max = 3.0,
interval = 0.1,
_0xFFC2 = _0x6BCA.AutoSummonDelay or 0.5,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonDelay = _0x3A18
_0x40FA()
end
})
_0x99E4 = _0x22E0:label({
_0x0B53 =string.char(83,116,97,116,117,115,58,32).. (_0x6BCA.AutoSummonEnabled andstring.char(65,99,116,105,118,101)orstring.char(73,100,108,101))
})
_0x7546 = _0x22E0:label({
_0x0B53 =string.char(66,97,110,110,101,114,58,32).. tostring(_0x6BCA.AutoSummonBanner orstring.char(83,117,109,109,101,114,50,48,50,54)) ..string.char(32,40).. tostring(_0x6BCA.AutoSummonType orstring.char(49,48,120)) ..string.char(41)})
_0x8862 = _0x22E0:label({
_0x0B53 =string.char(84,111,116,97,108,32,80,117,108,108,115,58,32,48)})
_0xB97B = _0x22E0:label({
_0x0B53 =string.char(67,117,114,114,101,110,99,121,58,32,67,104,101,99,107,105,110,103,46,46,46)})
_0x6E66()
_0x22E0:button({
_0x0B53 =string.char(83,117,109,109,111,110,32,79,110,99,101,32,40,84,101,115,116,41),
_0xD032 = function()
if not _0x733B() then
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,67,97,110,110,111,116,32,115,117,109,109,111,110,32,105,110,32,109,97,116,99,104,33)end
return
end
local _0xD7EB = _0x6BCA.AutoSummonBanner orstring.char(83,117,109,109,101,114,50,48,50,54)local _0x5E06 = _0xA4A0(_0x6BCA.AutoSummonType)
local _0x0814, _0x958C = _0x0AC8(_0xD7EB, _0x5E06)
if not _0x0814 then
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32).. tostring(_0x958C orstring.char(67,97,110,110,111,116,32,97,102,102,111,114,100))
end
return
end
task.spawn(function()
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,84,101,115,116,105,110,103,32,83,117,109,109,111,110,46,46,46)end
_0xF3F3 = true
_0x9F1F = _0x95D5()
local _0xCA46, _0xF133 = pcall(function()
_0x35A6.buy_from_banner:InvokeServer(_0xD7EB, _0x5E06)
end)
task.delay(1.0, function()
_0xF3F3 = false
end)
if _0xCA46 then
local _0xB1E1 = (_0x5E06 ==string.char(103,101,109,115,49,48)and 10 or 1)
_0x6C01 = _0x6C01 + _0xB1E1
if _0x8862 and _0x8862.items and _0x8862.items[string.char(110,97,109,101)] then
_0x8862.items[string.char(110,97,109,101)].Text =string.char(84,111,116,97,108,32,80,117,108,108,115,58,32).. tostring(_0x6C01)
end
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,84,101,115,116,32,80,117,108,108,101,100,32).. tostring(_0xB1E1) ..string.char(120,32,40).. tostring(_0xD7EB) ..string.char(41)end
else
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,69,114,114,111,114,58,32).. tostring(_0xF133)
end
end
_0x6E66()
end)
end
})
_0x22E0:button({
_0x0B53 =string.char(82,101,115,101,116,32,80,117,108,108,32,67,111,117,110,116,101,114),
_0xD032 = function()
_0x6C01 = 0
_0x0551 = 0
_0x203F = 0
if _0x8862 and _0x8862.items and _0x8862.items[string.char(110,97,109,101)] then
_0x8862.items[string.char(110,97,109,101)].Text =string.char(84,111,116,97,108,32,80,117,108,108,115,58,32,48)end
_0x6271()
end
})_0xBFC4:toggle({
_0x0B53 =string.char(65,117,116,111,32,83,101,108,108,32,85,110,105,116,115),
_0xFFC2 = _0x6BCA.AutoSummonSellUnits or false,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonSellUnits = _0x3A18
_0x40FA()
end
})
_0xBFC4:dropdown({
_0x0B53 =string.char(83,101,108,108,32,85,110,105,116,32,82,97,114,105,116,105,101,115),
multi = true,
width = 125,
items = {string.char(82,97,114,101),string.char(69,112,105,99),string.char(76,101,103,101,110,100,97,114,121),string.char(77,121,116,104,105,99),string.char(83,101,99,114,101,116)},
_0xFFC2 = _0x6BCA.AutoSummonSellUnitRarities or {string.char(82,97,114,101),string.char(69,112,105,99)},
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonSellUnitRarities = (type(_0x3A18) ==string.char(116,97,98,108,101)and _0x3A18 or {_0x3A18})
_0x40FA()
end
})
_0xBFC4:toggle({
_0x0B53 =string.char(65,117,116,111,32,83,101,108,108,32,83,107,105,110,115),
_0xFFC2 = _0x6BCA.AutoSummonSellSkins or false,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonSellSkins = _0x3A18
_0x40FA()
end
})
_0xBFC4:dropdown({
_0x0B53 =string.char(83,101,108,108,32,83,107,105,110,32,82,97,114,105,116,105,101,115),
multi = true,
width = 125,
items = {string.char(82,97,114,101),string.char(69,112,105,99),string.char(76,101,103,101,110,100,97,114,121),string.char(77,121,116,104,105,99),string.char(83,101,99,114,101,116)},
_0xFFC2 = _0x6BCA.AutoSummonSellSkinRarities or {string.char(82,97,114,101),string.char(69,112,105,99)},
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonSellSkinRarities = (type(_0x3A18) ==string.char(116,97,98,108,101)and _0x3A18 or {_0x3A18})
_0x40FA()
end
})
_0xBFC4:toggle({
_0x0B53 =string.char(75,101,101,112,32,83,104,105,110,121,32,40,85,110,105,116,115,32,38,32,83,107,105,110,115,41),
_0xFFC2 = _0x6BCA.AutoSummonKeepShiny ~= false,
_0xD032 = function(_0x3A18)
_0x6BCA.AutoSummonKeepShiny = _0x3A18
_0x40FA()
end
})
_0x05AC = _0xBFC4:label({
_0x0B53 =string.char(65,117,116,111,45,83,111,108,100,58,32,48,32,117,110,105,116,115,44,32,48,32,115,107,105,110,115)})
_0x6271()
if getgenv().AJ_HUB_AUTOSUMMON_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_AUTOSUMMON_THREAD)
getgenv().AJ_HUB_AUTOSUMMON_THREAD = nil
end
getgenv().AJ_HUB_AUTOSUMMON_THREAD = task.spawn(function()
while true do
task.wait(0.2)
if _0x6BCA.AutoSummonEnabled then
if not _0x733B() then
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,80,97,117,115,101,100,32,40,73,110,32,77,97,116,99,104,41)end
task.wait(2)
else
local _0xD7EB = _0x6BCA.AutoSummonBanner orstring.char(83,117,109,109,101,114,50,48,50,54)local _0x5E06 = _0xA4A0(_0x6BCA.AutoSummonType)
local _0x0814, _0x958C = _0x0AC8(_0xD7EB, _0x5E06)
_0x6E66()
if _0x7546 and _0x7546.items and _0x7546.items[string.char(110,97,109,101)] then
_0x7546.items[string.char(110,97,109,101)].Text =string.char(66,97,110,110,101,114,58,32).. tostring(_0xD7EB) ..string.char(32,40).. tostring(_0x6BCA.AutoSummonType orstring.char(49,48,120)) ..string.char(41)end
if not _0x0814 then
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32).. tostring(_0x958C orstring.char(73,110,115,117,102,102,105,99,105,101,110,116,32,67,117,114,114,101,110,99,121))
end
task.wait(2.5)
else
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,83,117,109,109,111,110,105,110,103,46,46,46)end
_0xF3F3 = true
_0x9F1F = _0x95D5()
local _0xCA46, _0xF133 = pcall(function()
_0x35A6.buy_from_banner:InvokeServer(_0xD7EB, _0x5E06)
end)
task.delay(1.0, function()
_0xF3F3 = false
end)
if _0xCA46 then
local _0xB1E1 = (_0x5E06 ==string.char(103,101,109,115,49,48)and 10 or 1)
_0x6C01 = _0x6C01 + _0xB1E1
if _0x8862 and _0x8862.items and _0x8862.items[string.char(110,97,109,101)] then
_0x8862.items[string.char(110,97,109,101)].Text =string.char(84,111,116,97,108,32,80,117,108,108,115,58,32).. tostring(_0x6C01)
end
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,80,117,108,108,101,100,32).. tostring(_0xB1E1) ..string.char(120,32,40).. tostring(_0xD7EB) ..string.char(41)end
else
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,69,114,114,111,114,58,32).. tostring(_0xF133)
end
end
_0x6E66()
local _0xE8C2 = math.max(0.1, tonumber(_0x6BCA.AutoSummonDelay) or 0.5)
task.wait(_0xE8C2)
end
end
else
if _0x99E4 and _0x99E4.items and _0x99E4.items[string.char(110,97,109,101)] then
local _0xC94C = _0x99E4.items[string.char(110,97,109,101)].Text
if _0xC94C:find(string.char(83,117,109,109,111,110,105,110,103)) or _0xC94C:find(string.char(80,117,108,108,101,100)) then
_0x99E4.items[string.char(110,97,109,101)].Text =string.char(83,116,97,116,117,115,58,32,73,100,108,101)end
end
task.wait(0.5)
end
end
end)
end
_0x446B()
_0xF396:init_config(_0xA3AB)
;(function()
local _0x075B = _0xF396._hub
local _0xF7D4 = _0x075B:CreateTab(string.char(83,99,114,105,112,116,32,83,101,116,116,105,110,103,115), _0xBE2B.Icons[string.char(115,101,116,116,105,110,103,115)],string.char(73,110,116,101,114,102,97,99,101,32,97,110,100,32,100,105,115,112,108,97,121), nil, {Order = 60})
local _0x0AC7 = _0xF7D4:CreateSection(string.char(73,110,116,101,114,102,97,99,101),string.char(76,101,102,116))
_0x0AC7:CreateKeybind(string.char(72,105,100,101,32,47,32,83,104,111,119,32,85,73), _0x075B:GetToggleKey(), function(_0x2278)
_0x075B:SetToggleKey(_0x2278)
_0x075B:Notify(string.char(75,101,121,98,105,110,100,32,99,104,97,110,103,101,100),string.char(72,105,100,101,32,47,32,83,104,111,119,32,85,73,32,105,115,32,110,111,119,32).. _0x2278.Name ..string.char(46), 3,string.char(115,117,99,99,101,115,115))
end)
_0x0AC7:CreateToggle(string.char(83,109,97,114,116,32,68,114,97,103,103,105,110,103), _0x075B:GetSmartDragging(), function(_0x5528)
_0x075B:SetSmartDragging(_0x5528)
end)
_0x0AC7:CreateLabel(string.char(83,109,111,111,116,104,32,100,114,97,103,103,105,110,103,44,32,97,110,100,32,116,104,101,32,119,105,110,100,111,119,32,97,108,119,97,121,115,32,115,116,97,121,115,32,102,117,108,108,121,32,111,110,32,115,99,114,101,101,110))
_0x0AC7:CreateToggle(string.char(65,117,116,111,32,71,85,73,32,83,105,122,101), _0x075B:GetAutoScale(), function(_0x5528)
_0x075B:SetAutoScale(_0x5528)
end)
_0x0AC7:CreateSlider(string.char(71,85,73,32,83,105,122,101), 50, 150, _0x075B:GetScaleMultiplier(), function(_0x3A18)
_0x075B:SetScaleMultiplier(_0x3A18)
end, 5)
_0x0AC7:CreateSlider(string.char(71,85,73,32,83,99,97,108,101), 50, 150, _0x075B:GetContentScale(), function(_0x3A18)
_0x075B:SetContentScale(_0x3A18)
end, 5)
_0x075B:FinishLoading()
end)()
_0x31CF.UIInitialized = true
pcall(function()
if _0x6BCA.MenuBind and _0x6BCA.MenuBind.key and _0x6BCA.MenuBind.key ~=string.char(78,79,78,69)then
local _0x1488 = _0xF396.config_flags and _0xF396.config_flags[string.char(109,101,110,117,95,98,105,110,100)]
if _0x1488 then
local _0xBB25 = _0xF396:convert_enum(_0x6BCA.MenuBind.key)
_0x1488({
_0x5A1E = _0x6BCA.MenuBind.mode orstring.char(84,111,103,103,108,101),
_0x2278 = _0xBB25 or _0x6BCA.MenuBind.key,
_0x5C16 = _0x6BCA.MenuBind.active ~= false
})
end
end
end)
if getgenv().AJ_HUB_AUTOSAVE_THREAD then
pcall(task.cancel, getgenv().AJ_HUB_AUTOSAVE_THREAD)
getgenv().AJ_HUB_AUTOSAVE_THREAD = nil
end
getgenv().AJ_HUB_AUTOSAVE_THREAD = task.spawn(function()
while true do
task.wait(30)
_0xFFA3()
end
end)
