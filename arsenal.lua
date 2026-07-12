-- lopr on top

game:GetService("StarterGui")
local PlayerService = game:GetService("Players")
local InputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
game:GetService("TweenService")
local LightingService = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local CurrentCamera = workspace.CurrentCamera
local LocalPlayer = PlayerService.LocalPlayer
local UserSettings = UserSettings()
local FlightSettings = {
    fly = false,
    flyspeed = 50
}
local CharacterModel = nil
local Humanoid = nil
local BodyVelocity = nil
local BodyAngularVelocity = nil
local Camera = nil
local IsFlying = false
local MovementKeys = {
    W = false,
    S = false,
    A = false,
    D = false,
    Space = false,
    LeftShift = false,
    Moving = false
}
local function FlyFunction()
    if LocalPlayer.Character and (LocalPlayer.Character.Head and not IsFlying) then
        CharacterModel = LocalPlayer.Character
        Humanoid = CharacterModel.Humanoid
        Humanoid.PlatformStand = true
        Camera = Workspace:WaitForChild("Camera")
        BodyVelocity = Instance.new("BodyVelocity")
        BodyAngularVelocity = Instance.new("BodyAngularVelocity")
        local VelocityObject = BodyVelocity
        local VelocityObject1 = BodyVelocity
        local VelocityObject2 = BodyVelocity
        local ZeroVector = Vector3.new(0, 0, 0)
        local MaxForceVector = Vector3.new(10000, 10000, 10000)
        VelocityObject2.P = 1000
        VelocityObject1.MaxForce = MaxForceVector
        VelocityObject.Velocity = ZeroVector
        local AngularVelocityObject = BodyAngularVelocity
        local AngularVelocityObject1 = BodyAngularVelocity
        local AngularVelocityObject2 = BodyAngularVelocity
        local ZeroVector1 = Vector3.new(0, 0, 0)
        local MaxTorqueVector = Vector3.new(10000, 10000, 10000)
        AngularVelocityObject2.P = 1000
        AngularVelocityObject1.MaxTorque = MaxTorqueVector
        AngularVelocityObject.AngularVelocity = ZeroVector1
        BodyVelocity.Parent = CharacterModel.Head
        BodyAngularVelocity.Parent = CharacterModel.Head
        IsFlying = true
        Humanoid.Died:connect(function()
            IsFlying = false
        end)
    end
end
local function StopFlyingFunction()
    if LocalPlayer.Character and IsFlying then
        Humanoid.PlatformStand = false
        if BodyVelocity then
            BodyVelocity:Destroy()
        end
        if BodyAngularVelocity then
            BodyAngularVelocity:Destroy()
        end
        IsFlying = false
    end
end
InputService.InputBegan:connect(function(Parameter1, Parameter2)
    if not Parameter2 then
        local KeyPair, KeyPair1, KeyPair2 = pairs(MovementKeys)
        while true do
            local UnknownVariable
            KeyPair2, UnknownVariable = KeyPair(KeyPair1, KeyPair2)
            if KeyPair2 == nil then
                break
            end
            if KeyPair2 ~= "Moving" and Parameter1.KeyCode == Enum.KeyCode[KeyPair2] then
                MovementKeys[KeyPair2] = true
                MovementKeys.Moving = true
            end
        end
    end
end)
InputService.InputEnded:connect(function(Parameter3, Parameter4)
    if not Parameter4 then
        local KeyPair3, KeyPair4, KeyPair5 = pairs(MovementKeys)
        local BooleanValue = false
        while true do
            local UnknownVariable1
            KeyPair5, UnknownVariable1 = KeyPair3(KeyPair4, KeyPair5)
            if KeyPair5 == nil then
                break
            end
            if KeyPair5 ~= "Moving" then
                if Parameter3.KeyCode == Enum.KeyCode[KeyPair5] then
                    MovementKeys[KeyPair5] = false
                end
                if MovementKeys[KeyPair5] then
                    BooleanValue = true
                end
            end
        end
        MovementKeys.Moving = BooleanValue
    end
end)
local function LocalFunction(Parameter5)
    return Parameter5.Unit * FlightSettings.flyspeed
end
RunService.Heartbeat:connect(function(Parameter6)
    if IsFlying and (CharacterModel and CharacterModel.PrimaryPart) then
        local PrimaryPartPosition = CharacterModel.PrimaryPart.Position
        local CFrameValue = Camera.CFrame
        local EulerAnglesX, EulerAnglesY, EulerAnglesZ = CFrameValue:toEulerAnglesXYZ()
        CharacterModel:SetPrimaryPartCFrame(CFrame.new(PrimaryPartPosition.x, PrimaryPartPosition.y, PrimaryPartPosition.z) * CFrame.Angles(EulerAnglesX, EulerAnglesY, EulerAnglesZ))
        if MovementKeys.W or (MovementKeys.S or (MovementKeys.A or (MovementKeys.D or (MovementKeys.Space or MovementKeys.LeftShift)))) then
            local NewVector = Vector3.new()
            if MovementKeys.W then
                NewVector = NewVector + LocalFunction(CFrameValue.lookVector)
            end
            if MovementKeys.S then
                NewVector = NewVector - LocalFunction(CFrameValue.lookVector)
            end
            if MovementKeys.A then
                NewVector = NewVector - LocalFunction(CFrameValue.rightVector)
            end
            if MovementKeys.D then
                NewVector = NewVector + LocalFunction(CFrameValue.rightVector)
            end
            if MovementKeys.Space then
                NewVector = NewVector + Vector3.new(0, FlightSettings.flyspeed, 0)
            end
            if MovementKeys.LeftShift then
                NewVector = NewVector - Vector3.new(0, FlightSettings.flyspeed, 0)
            end
            CharacterModel:TranslateBy(NewVector * Parameter6)
        end
    end
end)
local LibraryLoader = loadstring(game:HttpGetAsync("https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau"))()
local LibraryScript = loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau"))()
local LibraryScript1 = loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau"))()
local LibraryConfig = LibraryLoader
local WindowObject = LibraryLoader.CreateWindow(LibraryConfig, {
    Title = "Atlantic.dev | Arsenal | v0.1",
    SubTitle = "By Lopr",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Resize = true,
    MinSize = Vector2.new(470, 380),
    Acrylic = true,
    Theme = "Darker",
    MinimizeKey = Enum.KeyCode.LeftControl
})
local TabConfig = {
    Main = WindowObject:CreateTab({
        Title = "Combat",
        Icon = "swords"
    }),
    Gun = WindowObject:CreateTab({
        Title = "Weapon",
        Icon = "crosshair"
    }),
    Player = WindowObject:CreateTab({
        Title = "Movement",
        Icon = "user"
    }),
    Visuals = WindowObject:CreateTab({
        Title = "Visuals",
        Icon = "eye"
    }),
    World = WindowObject:CreateTab({
        Title = "World",
        Icon = "globe"
    }),
    Skins = WindowObject:CreateTab({
        Title = "Skins",
        Icon = "palette"
    }),
    Extra = WindowObject:CreateTab({
        Title = "Misc",
        Icon = "puzzle"
    }),
    Settings = WindowObject:CreateTab({
        Title = "System",
        Icon = "settings"
    })
}
local OptionsConfig = LibraryLoader.Options
TabConfig.Main:AddSection("Hitbox")
local BooleanFlag = false
local ConfigTable = {}
local IntegerValue = 21
local SmallIntegerValue = 6
local GameMode = "Team-Based"
local UnknownValue = nil
local PartNames = {
    "UpperTorso",
    "Head",
    "HumanoidRootPart"
}
local function LocalFunction1(Parameter7, Parameter8)
    if not ConfigTable[Parameter7] then
        ConfigTable[Parameter7] = {}
    end
    if not ConfigTable[Parameter7][Parameter8.Name] then
        ConfigTable[Parameter7][Parameter8.Name] = {
            CanCollide = Parameter8.CanCollide,
            Transparency = Parameter8.Transparency,
            Size = Parameter8.Size
        }
    end
end
local function LocalFunction2(Parameter9)
    if ConfigTable[Parameter9] then
        local CharacterModel1 = Parameter9.Character
        if CharacterModel1 then
            local ConfigPair, ConfigPair1, ConfigPair2 = pairs(ConfigTable[Parameter9])
            while true do
                local UnknownVariable2
                ConfigPair2, UnknownVariable2 = ConfigPair(ConfigPair1, ConfigPair2)
                if ConfigPair2 == nil then
                    break
                end
                local ChildPart = CharacterModel1:FindFirstChild(ConfigPair2)
                if ChildPart and ChildPart:IsA("BasePart") then
                    ChildPart.CanCollide = UnknownVariable2.CanCollide
                    ChildPart.Transparency = UnknownVariable2.Transparency
                    ChildPart.Size = UnknownVariable2.Size
                end
            end
        end
        ConfigTable[Parameter9] = nil
    end
end
local function LocalFunction3(Parameter10, Parameter11)
    if not Parameter10.Character then
        return nil
    end
    local ChildrenTable = Parameter10.Character:GetChildren()
    local ChildIndex, ChildIndex1, ChildIndex2 = ipairs(ChildrenTable)
    while true do
        local UnknownVariable3
        ChildIndex2, UnknownVariable3 = ChildIndex(ChildIndex1, ChildIndex2)
        if ChildIndex2 == nil then
            break
        end
        if UnknownVariable3:IsA("BasePart") and UnknownVariable3.Name:lower():match(Parameter11:lower()) then
            return UnknownVariable3
        end
    end
    return nil
end
local function LocalFunction4(Parameter12)
    if Parameter12 and (Parameter12.Team and LocalPlayer.Team) then
        return (GameMode == "FFA" or GameMode == "Everyone") and true or Parameter12.Team ~= LocalPlayer.Team
    else
        return false
    end
end
local function LocalFunction5(Parameter13)
    local HumanoidRootPart = Parameter13 and Parameter13.Character and Parameter13.Character:FindFirstChild("HumanoidRootPart")
    if HumanoidRootPart then
        HumanoidRootPart = LocalFunction4(Parameter13)
    end
    return HumanoidRootPart
end
local function LocalFunction6()
    local PlayerService1 = PlayerService
    local PlayerIndex, PlayerIndex1, PlayerIndex2 = ipairs(PlayerService1:GetPlayers())
    local EmptyTable = {}
    while true do
        local UnknownVariable4
        PlayerIndex2, UnknownVariable4 = PlayerIndex(PlayerIndex1, PlayerIndex2)
        if PlayerIndex2 == nil then
            break
        end
        if UnknownVariable4 ~= LocalPlayer then
            EmptyTable[UnknownVariable4] = true
            if LocalFunction5(UnknownVariable4) then
                local PartNameIndex, PartNameIndex1, PlayerList = ipairs(PartNames)
                while true do
                    local CharacterName
                    PlayerList, CharacterName = PartNameIndex(PartNameIndex1, PlayerList)
                    if PlayerList == nil then
                        break
                    end
                    local CharacterModel = UnknownVariable4.Character:FindFirstChild(CharacterName) or LocalFunction3(UnknownVariable4, CharacterName)
                    if CharacterModel and CharacterModel:IsA("BasePart") then
                        LocalFunction1(UnknownVariable4, CharacterModel)
                        CharacterModel.CanCollide = false
                        CharacterModel.Transparency = 1 - SmallIntegerValue / 10
                        CharacterModel.Size = Vector3.new(IntegerValue, IntegerValue, IntegerValue)
                    end
                end
            elseif ConfigTable[UnknownVariable4] then
                LocalFunction2(UnknownVariable4)
            end
        end
    end
    local TableKey, TableValue, TableIndex = pairs(ConfigTable)
    while true do
        TableIndex = TableKey(TableValue, TableIndex)
        if TableIndex == nil then
            break
        end
        if not EmptyTable[TableIndex] then
            LocalFunction2(TableIndex)
        end
    end
end
PlayerService.PlayerRemoving:Connect(function(Parameter1)
    if ConfigTable[Parameter1] then
        ConfigTable[Parameter1] = nil
    end
end)
TabConfig.Main:CreateToggle("HitboxToggle", {
    Title = "Enable Hitbox Expander",
    Description = "Enlarges enemy hitboxes.",
    Default = false
}):OnChanged(function()
    BooleanFlag = OptionsConfig.HitboxToggle.Value
    LibraryLoader:Notify({
        Title = "Hitbox Expander",
        Content = "Status: " .. (BooleanFlag and "Enabled" or "Disabled"),
        Duration = 3
    })
    if BooleanFlag then
        if not (UnknownValue and UnknownValue.Connected) then
            UnknownValue = RunService.Heartbeat:Connect(LocalFunction6)
        end
    else
        if UnknownValue then
            UnknownValue:Disconnect()
            UnknownValue = nil
        end
        local TableItem, TableProperty, TableAttribute = pairs(ConfigTable)
        while true do
            TableAttribute = TableItem(TableProperty, TableAttribute)
            if TableAttribute == nil then
                break
            end
            LocalFunction2(TableAttribute)
        end
    end
end)
TabConfig.Main:CreateSlider("HitboxSizeSlider", {
    Title = "Hitbox Size",
    Description = "How large the enemy hitboxes will be.",
    Default = 21,
    Min = 1,
    Max = 30,
    Rounding = 0
}):OnChanged(function(Param1)
    IntegerValue = Param1
end)
TabConfig.Main:CreateSlider("HitboxTransSlider", {
    Title = "Hitbox Visibility",
    Description = "Adjusts hitbox visibility. 0 is fully invisible, 10 is fully visible.",
    Default = 6,
    Min = 0,
    Max = 10,
    Rounding = 1
}):OnChanged(function(Param2)
    SmallIntegerValue = Param2
end)
TabConfig.Main:CreateDropdown("HitboxTeamDropdown", {
    Title = "Team Check",
    Description = "Choose who the features will target.",
    Values = {
        "FFA",
        "Team-Based",
        "Everyone"
    },
    Default = "Team-Based"
}):OnChanged(function(Param3)
    GameMode = Param3
end)
TabConfig.Main:AddSection("Lock On")
local Flag1 = false
local GameMode = "Enemies"
local EnemyCharacter = nil
local NullValue = nil
local DistanceValue = 200
local BooleanFlag = false
local TimeValue = 0.2
local function Function1(FuncParam)
    if FuncParam and (FuncParam ~= LocalPlayer and (FuncParam.Team and LocalPlayer.Team)) then
        return GameMode == "Everyone" and true or FuncParam.Team ~= LocalPlayer.Team
    else
        return false
    end
end
local function Function2()
    local LocalCharacter = LocalPlayer.Character
    if not (LocalCharacter and LocalCharacter:FindFirstChild("Head")) then
        return nil
    end
    local HeadPosition = LocalCharacter.Head.Position
    local MaxValue = math.huge
    local PlayerService = PlayerService
    local PlayerList1, PlayerItem, PlayerIndex = ipairs(PlayerService:GetPlayers())
    local NullObject = nil
    while true do
        local CharacterModel1
        PlayerIndex, CharacterModel1 = PlayerList1(PlayerItem, PlayerIndex)
        if PlayerIndex == nil then
            break
        end
        if Function1(CharacterModel1) and CharacterModel1.Character and (CharacterModel1.Character:FindFirstChild("Head") and not CharacterModel1.Character:FindFirstChild("ForceField")) then
            local HeadObject = CharacterModel1.Character.Head
            local DistanceMagnitude = (HeadObject.Position - HeadPosition).Magnitude
            if DistanceMagnitude < MaxValue and DistanceMagnitude <= DistanceValue then
                local DirectionVector = (HeadObject.Position - HeadPosition).Unit * DistanceValue
                local RaycastParams1 = RaycastParams.new()
                RaycastParams1.FilterType = Enum.RaycastFilterType.Blacklist
                RaycastParams1.FilterDescendantsInstances = {
                    LocalCharacter
                }
                local RaycastResult = Workspace:Raycast(HeadPosition, DirectionVector, RaycastParams1)
                if RaycastResult and RaycastResult.Instance then
                    if RaycastResult.Instance:IsDescendantOf(CharacterModel1.Character) then
                        NullObject = CharacterModel1
                        MaxValue = DistanceMagnitude
                    end
                end
            end
        end
    end
    return NullObject
end
local function Function3()
    if not (EnemyCharacter and EnemyCharacter.Character and EnemyCharacter.Character:FindFirstChild("Head")) then
        EnemyCharacter = Function2()
    end
    if EnemyCharacter and EnemyCharacter.Character and EnemyCharacter.Character:FindFirstChild("Head") then
        local EnemyHead = EnemyCharacter.Character.Head
        local LocalCharacter1 = LocalPlayer.Character
        if not (LocalCharacter1 and LocalCharacter1:FindFirstChild("Head")) then
            return
        end
        local HeadPosition1 = LocalCharacter1.Head.Position
        local DirectionVector1 = (EnemyHead.Position - HeadPosition1).Unit * DistanceValue
        local RaycastParams2 = RaycastParams.new()
        RaycastParams2.FilterType = Enum.RaycastFilterType.Blacklist
        RaycastParams2.FilterDescendantsInstances = {
            LocalCharacter1
        }
        local RaycastResult1 = Workspace:Raycast(HeadPosition1, DirectionVector1, RaycastParams2)
        if RaycastResult1 and RaycastResult1.Instance and RaycastResult1.Instance:IsDescendantOf(EnemyCharacter.Character) then
            if BooleanFlag then
                local CFrameValue = CFrame.new(CurrentCamera.CFrame.Position, EnemyHead.Position)
                CurrentCamera.CFrame = CurrentCamera.CFrame:Lerp(CFrameValue, TimeValue)
            else
                CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, EnemyHead.Position)
            end
        else
            EnemyCharacter = nil
        end
    else
        EnemyCharacter = nil
    end
end
TabConfig.Main:CreateToggle("LockOnToggle", {
    Title = "Enable Lock On",
    Description = "Automatically aims the camera at a visible target\'s head.",
    Default = false
}):OnChanged(function(Param4)
    Flag1 = Param4
    if Flag1 then
        if not NullValue then
            NullValue = RunService.RenderStepped:Connect(Function3)
        end
    else
        if NullValue then
            NullValue:Disconnect()
            NullValue = nil
        end
        EnemyCharacter = nil
    end
end)
TabConfig.Main:CreateDropdown("LockOnTargetDropdown", {
    Title = "Lock On Target",
    Description = "Choose who the Lock On will target.",
    Values = {
        "Enemies",
        "Everyone"
    },
    Default = "Enemies"
}):OnChanged(function(Param5)
    GameMode = Param5
    EnemyCharacter = nil
end)
TabConfig.Main:CreateToggle("SmoothLockOnToggle", {
    Title = "Enable Smooth Lock On",
    Description = "Smoothly aims the camera instead of instantly snapping.",
    Default = false
}):OnChanged(function(Param6)
    BooleanFlag = Param6
end)
TabConfig.Main:CreateSlider("SmoothnessSlider", {
    Title = "Lock On Smoothness",
    Description = "Controls the smoothing speed. Lower is slower.",
    Default = 20,
    Min = 1,
    Max = 50,
    Rounding = 0
}):OnChanged(function(Param7)
    TimeValue = Param7 / 100
end)
TabConfig.Main:AddSection("Triggerbot")
getgenv().triggerb = false
local GameType = "Team-Based"
local BooleanValue = true
local Flag2 = false
local RaycastParams3 = RaycastParams.new()
RaycastParams3.FilterType = Enum.RaycastFilterType.Blacklist
TabConfig.Main:CreateToggle("TriggerBotToggle", {
    Title = "Enable Triggerbot",
    Description = "Automatically shoots when your crosshair is over an enemy.",
    Default = false
}):OnChanged(function(FuncParam1)
    getgenv().triggerb = FuncParam1
    LibraryLoader:Notify({
        Title = "Triggerbot",
        Content = "Status: " .. (FuncParam1 and "Enabled" or "Disabled"),
        Duration = 3
    })
    if not FuncParam1 and Flag2 then
        Flag2 = false
        mouse1release()
    end
end)
TabConfig.Main:CreateDropdown("TriggerTeamDropdown", {
    Title = "Triggerbot Team Mode",
    Description = "Determines who the triggerbot will fire at.",
    Values = {
        "FFA",
        "Team-Based",
        "Everyone"
    },
    Default = "Team-Based"
}):OnChanged(function(FuncParam2)
    GameType = FuncParam2
end)
local function Function4(Param8)
    if Param8 and (Param8.Team and LocalPlayer.Team) then
        if GameType ~= "FFA" then
            if GameType ~= "Everyone" then
                if GameType ~= "Team-Based" then
                    return false
                else
                    return Param8.Team ~= LocalPlayer.Team
                end
            else
                return Param8 ~= LocalPlayer
            end
        else
            return true
        end
    else
        return false
    end
end
local function Function5()
    local PlayerObject = LocalPlayer
    local HumanoidObject = (PlayerObject.Character or PlayerObject.CharacterAdded:Wait()):FindFirstChildOfClass("Humanoid")
    if HumanoidObject then
        BooleanValue = HumanoidObject.Health > 0
        HumanoidObject.HealthChanged:Connect(function(Param9)
            BooleanValue = Param9 > 0
            if not BooleanValue and Flag2 then
                Flag2 = false
                mouse1release()
            end
        end)
    end
end
LocalPlayer.CharacterAdded:Connect(Function5)
Function5()
RunService.RenderStepped:Connect(function()
    if getgenv().triggerb and BooleanValue then
        local CharacterModel2 = LocalPlayer.Character
        if CharacterModel2 then
            RaycastParams3.FilterDescendantsInstances = {
                CharacterModel2
            }
            local ViewportCenter = CurrentCamera.ViewportSize / 2
            local RayOrigin = CurrentCamera:ViewportPointToRay(ViewportCenter.X, ViewportCenter.Y)
            local RaycastResult2 = Workspace:Raycast(RayOrigin.Origin, RayOrigin.Direction * 5000, RaycastParams3)
            local Flag3 = false
            if RaycastResult2 and RaycastResult2.Instance then
                local ModelAncestor = RaycastResult2.Instance:FindFirstAncestorOfClass("Model")
                if ModelAncestor and ModelAncestor:FindFirstChild("Humanoid") then
                    local PlayerFromCharacter = PlayerService:GetPlayerFromCharacter(ModelAncestor)
                    Flag3 = PlayerFromCharacter and (Function4(PlayerFromCharacter) and not ModelAncestor:FindFirstChild("ForceField")) and true or Flag3
                end
            end
            if Flag3 then
                if not Flag2 then
                    Flag2 = true
                    mouse1press()
                end
            elseif Flag2 then
                Flag2 = false
                mouse1release()
            end
        end
    else
        if Flag2 then
            Flag2 = false
            mouse1release()
        end
        return
    end
end)
TabConfig.Main:AddSection("Ragebot")
TabConfig.Main:CreateToggle("AutoFarmToggle", {
    Title = "Enable Ragebot / Autofarm",
    Description = "WARNING: Very blatant. Automatically finds and kills enemies.",
    Default = false
}):OnChanged(function(Param10)
    getgenv().AutoFarm = Param10
    LibraryLoader:Notify({
        Title = "Ragebot",
        Content = "Status: " .. (Param10 and "Enabled" or "Disabled"),
        Duration = 3,
        SubContent = Param10 and "WARNING: This is a high-risk feature." or nil
    })
    local NullValue1 = nil
    local BooleanFlag1 = false
    ReplicatedStorage.wkspc.CurrentCurse.Value = Param10 and "Infinite Ammo" or ""
    local function Function6(FuncParam3)
        if FuncParam3 and FuncParam3 ~= LocalPlayer then
            if FuncParam3:IsA("Player") and PlayerService:FindFirstChild(FuncParam3.Name) then
                if FuncParam3.Character and (FuncParam3.Character:FindFirstChild("HumanoidRootPart") and not FuncParam3.Character:FindFirstChild("ForceField")) then
                    if FuncParam3:FindFirstChild("Status") and FuncParam3.Status.Alive.Value then
                        if FuncParam3.Team and LocalPlayer.Team then
                            if FuncParam3.Team ~= LocalPlayer.Team then
                                return FuncParam3.Team.Name ~= "Spectator"
                            else
                                return false
                            end
                        else
                            return false
                        end
                    else
                        return false
                    end
                else
                    return false
                end
            else
                return false
            end
        else
            return false
        end
    end
    local function Function7()
        local MaxValue1 = math.huge
        local PlayerService1 = PlayerService
        local PlayerList2, PlayerItem1, PlayerIndex1 = pairs(PlayerService1:GetPlayers())
        local NullObject1 = nil
        while true do
            local CharacterModel3
            PlayerIndex1, CharacterModel3 = PlayerList2(PlayerItem1, PlayerIndex1)
            if PlayerIndex1 == nil then
                break
            end
            if Function6(CharacterModel3) then
                local DistanceMagnitude1 = (LocalPlayer.Character.HumanoidRootPart.Position - CharacterModel3.Character.HumanoidRootPart.Position).Magnitude
                if DistanceMagnitude1 < MaxValue1 then
                    NullObject1 = CharacterModel3
                    MaxValue1 = DistanceMagnitude1
                end
            end
        end
        return NullObject1
    end
    local function Function8()
        ReplicatedStorage.wkspc.TimeScale.Value = 12
        NullValue1 = RunService.Stepped:Connect(function()
            if getgenv().AutoFarm then
                if ReplicatedStorage.wkspc.Status.RoundOver.Value == true then
                    if BooleanFlag1 then
                        mouse1release()
                        BooleanFlag1 = false
                    end
                    return
                end
                if not (LocalPlayer:FindFirstChild("Status") and LocalPlayer.Status.Alive.Value) then
                    if BooleanFlag1 then
                        mouse1release()
                        BooleanFlag1 = false
                    end
                    return
                end
                local PlayerObject1 = Function7()
                if PlayerObject1 then
                    local HumanoidRootPart = PlayerObject1.Character.HumanoidRootPart
                    local PositionOffset = HumanoidRootPart.Position - HumanoidRootPart.CFrame.LookVector * 2 + Vector3.new(0, 2, 0)
                    LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(PositionOffset)
                    if PlayerObject1.Character:FindFirstChild("Head") then
                        local HeadPosition2 = PlayerObject1.Character.Head.Position
                        camera.CFrame = CFrame.new(camera.CFrame.Position, HeadPosition2)
                    end
                    if not BooleanFlag1 then
                        mouse1press()
                        BooleanFlag1 = true
                    end
                elseif BooleanFlag1 then
                    mouse1release()
                    BooleanFlag1 = false
                end
            else
                if NullValue1 then
                    NullValue1:Disconnect()
                    NullValue1 = nil
                end
                if BooleanFlag1 then
                    mouse1release()
                    BooleanFlag1 = false
                end
            end
        end)
    end
    if Param10 then
        task.wait(0.5)
        if LocalPlayer.Character then
            Function8()
        end
    else
        ReplicatedStorage.wkspc.CurrentCurse.Value = ""
        getgenv().AutoFarm = false
        ReplicatedStorage.wkspc.TimeScale.Value = 1
        if NullValue1 then
            NullValue1:Disconnect()
            local UnusedValue = nil
        end
        if BooleanFlag1 then
            mouse1release()
            local UnusedFlag = false
        end
    end
end)
TabConfig.Gun:CreateParagraph("WeaponModHeader", {
    Title = "Gun Mods",
    Content = "Modify your weapon\'s performance."
})
local WeaponConfig = {
    FireRate = {},
    ReloadTime = {},
    EReloadTime = {},
    Auto = {},
    Spread = {},
    Recoil = {}
}
TabConfig.Gun:AddSection("Ammunition")
TabConfig.Gun:CreateToggle("InfAmmoV1Toggle", {
    Title = "Infinite Ammo (Curse)",
    Description = "Uses the game\'s curse system for infinite ammo.",
    Default = false
}):OnChanged(function()
    ReplicatedStorage.wkspc.CurrentCurse.Value = OptionsConfig.InfAmmoV1Toggle.Value and "Infinite Ammo" or ""
end)
local BooleanValue1 = false
TabConfig.Gun:CreateToggle("InfAmmoV2Toggle", {
    Title = "Infinite Ammo (Override)",
    Description = "Forces your ammo count to stay full.",
    Default = false
}):OnChanged(function()
    BooleanValue1 = OptionsConfig.InfAmmoV2Toggle.Value
    if BooleanValue1 then
        game:GetService("RunService").Stepped:connect(function()
            pcall(function()
                if BooleanValue1 and OptionsConfig.InfAmmoV2Toggle.Value then
                    local PlayerGui = LocalPlayer.PlayerGui
                    PlayerGui.GUI.Client.Variables.ammocount.Value = 99
                    PlayerGui.GUI.Client.Variables.ammocount2.Value = 99
                end
            end)
        end)
    end
end)
TabConfig.Gun:AddSection("Firing Mechanics")
TabConfig.Gun:CreateToggle("FastReloadToggle", {
    Title = "Instant Reload",
    Description = "Removes reload times.",
    Default = false
}):OnChanged(function()
    local FastReloadToggle = OptionsConfig.FastReloadToggle.Value
    local WeaponList, WeaponItem, WeaponIndex = pairs(ReplicatedStorage.Weapons:GetChildren())
    while true do
        local UnusedVariable
        WeaponIndex, UnusedVariable = WeaponList(WeaponItem, WeaponIndex)
        if WeaponIndex == nil then
            break
        end
        if UnusedVariable:FindFirstChild("ReloadTime") then
            if FastReloadToggle then
                if not WeaponConfig.ReloadTime[UnusedVariable] then
                    WeaponConfig.ReloadTime[UnusedVariable] = UnusedVariable.ReloadTime.Value
                end
                UnusedVariable.ReloadTime.Value = 0.01
            elseif WeaponConfig.ReloadTime[UnusedVariable] then
                UnusedVariable.ReloadTime.Value = WeaponConfig.ReloadTime[UnusedVariable]
            end
        end
        if UnusedVariable:FindFirstChild("EReloadTime") then
            if FastReloadToggle then
                if not WeaponConfig.EReloadTime[UnusedVariable] then
                    WeaponConfig.EReloadTime[UnusedVariable] = UnusedVariable.EReloadTime.Value
                end
                UnusedVariable.EReloadTime.Value = 0.01
            elseif WeaponConfig.EReloadTime[UnusedVariable] then
                UnusedVariable.EReloadTime.Value = WeaponConfig.EReloadTime[UnusedVariable]
            end
        end
    end
end)
TabConfig.Gun:CreateToggle("FastFireToggle", {
    Title = "Rapid Fire",
    Description = "Increases the fire rate of all weapons.",
    Default = false
}):OnChanged(function()
    local FastFireToggle = OptionsConfig.FastFireToggle.Value
    local WeaponDescendant, WeaponDescendantIndex, WeaponDescendant = pairs(ReplicatedStorage.Weapons:GetDescendants())
    while true do
        local UnknownValue
        WeaponDescendant, UnknownValue = WeaponDescendant(WeaponDescendantIndex, WeaponDescendant)
        if WeaponDescendant == nil then
            break
        end
        if UnknownValue.Name == "FireRate" or UnknownValue.Name == "BFireRate" then
            if FastFireToggle then
                if not WeaponConfig.FireRate[UnknownValue] then
                    WeaponConfig.FireRate[UnknownValue] = UnknownValue.Value
                end
                UnknownValue.Value = 0.02
            elseif WeaponConfig.FireRate[UnknownValue] then
                UnknownValue.Value = WeaponConfig.FireRate[UnknownValue]
            end
        end
    end
end)
TabConfig.Gun:CreateToggle("AlwaysAutoToggle", {
    Title = "Force Auto",
    Description = "Makes all weapons fully automatic.",
    Default = false
}):OnChanged(function()
    local AlwaysAutoToggleValue = OptionsConfig.AlwaysAutoToggle.Value
    local WeaponDescendant1, WeaponDescendant2, WeaponDescendant3 = pairs(ReplicatedStorage.Weapons:GetDescendants())
    while true do
        local UnusedValue
        WeaponDescendant3, UnusedValue = WeaponDescendant1(WeaponDescendant2, WeaponDescendant3)
        if WeaponDescendant3 == nil then
            break
        end
        if UnusedValue.Name == "Auto" or (UnusedValue.Name == "AutoFire" or (UnusedValue.Name == "Automatic" or (UnusedValue.Name == "AutoShoot" or UnusedValue.Name == "AutoGun"))) then
            if AlwaysAutoToggleValue then
                if not WeaponConfig.Auto[UnusedValue] then
                    WeaponConfig.Auto[UnusedValue] = UnusedValue.Value
                end
                UnusedValue.Value = true
            elseif WeaponConfig.Auto[UnusedValue] then
                UnusedValue.Value = WeaponConfig.Auto[UnusedValue]
            end
        end
    end
end)
TabConfig.Gun:AddSection("Weapon Stability")
TabConfig.Gun:CreateToggle("NoSpreadToggle", {
    Title = "No Spread",
    Description = "Removes all weapon spread.",
    Default = false
}):OnChanged(function()
    local NoSpreadToggleValue = OptionsConfig.NoSpreadToggle.Value
    local WeaponDescendant4, WeaponDescendant5, WeaponDescendant6 = pairs(ReplicatedStorage.Weapons:GetDescendants())
    while true do
        local UnusedValue1
        WeaponDescendant6, UnusedValue1 = WeaponDescendant4(WeaponDescendant5, WeaponDescendant6)
        if WeaponDescendant6 == nil then
            break
        end
        if UnusedValue1.Name == "MaxSpread" or (UnusedValue1.Name == "Spread" or UnusedValue1.Name == "SpreadControl") then
            if NoSpreadToggleValue then
                if not WeaponConfig.Spread[UnusedValue1] then
                    WeaponConfig.Spread[UnusedValue1] = UnusedValue1.Value
                end
                UnusedValue1.Value = 0
            elseif WeaponConfig.Spread[UnusedValue1] then
                UnusedValue1.Value = WeaponConfig.Spread[UnusedValue1]
            end
        end
    end
end)
TabConfig.Gun:CreateToggle("NoRecoilToggle", {
    Title = "No Recoil",
    Description = "Removes all weapon recoil.",
    Default = false
}):OnChanged(function()
    local NoRecoilToggleValue = OptionsConfig.NoRecoilToggle.Value
    local WeaponDescendant7, WeaponDescendant8, WeaponDescendant9 = pairs(ReplicatedStorage.Weapons:GetDescendants())
    while true do
        local UnusedValue2
        WeaponDescendant9, UnusedValue2 = WeaponDescendant7(WeaponDescendant8, WeaponDescendant9)
        if WeaponDescendant9 == nil then
            break
        end
        if UnusedValue2.Name == "RecoilControl" or UnusedValue2.Name == "Recoil" then
            if NoRecoilToggleValue then
                if not WeaponConfig.Recoil[UnusedValue2] then
                    WeaponConfig.Recoil[UnusedValue2] = UnusedValue2.Value
                end
                UnusedValue2.Value = 0
            elseif WeaponConfig.Recoil[UnusedValue2] then
                UnusedValue2.Value = WeaponConfig.Recoil[UnusedValue2]
            end
        end
    end
end)
TabConfig.Player:AddSection("Fly Hacks")
TabConfig.Player:CreateToggle("FlyToggle", {
    Title = "Enable Fly",
    Description = "Allows you to fly around the map.",
    Default = false
}):OnChanged(function()
    if OptionsConfig.FlyToggle.Value then
        FlyFunction()
    else
        StopFlyingFunction()
    end
    LibraryLoader:Notify({
        Title = "Fly",
        Content = "Status: " .. (OptionsConfig.FlyToggle.Value and "Enabled" or "Disabled"),
        Duration = 3
    })
end)
TabConfig.Player:CreateSlider("FlySpeedSlider", {
    Title = "Fly Speed",
    Description = "Controls how fast you move while flying.",
    Default = 50,
    Min = 1,
    Max = 500,
    Rounding = 0
}):OnChanged(function(Parameter1)
    FlightSettings.flyspeed = Parameter1
end)
TabConfig.Player:AddSection("Speed Hacks")
local WalkSpeedConfig = {
    WalkSpeed = 16
}
local BooleanValue = false
TabConfig.Player:CreateToggle("CustomWalkSpeedToggle", {
    Title = "Enable Speed",
    Description = "Allows for custom walk speed.",
    Default = false
}):OnChanged(function()
    BooleanValue = OptionsConfig.CustomWalkSpeedToggle.Value
end)
local VectorTypes = {
    "Velocity",
    "Vector",
    "CFrame"
}
local VectorType1 = VectorTypes[1]
TabConfig.Player:CreateDropdown("WalkMethodDropdown", {
    Title = "Speed Method",
    Description = "The physics method used to apply speed.",
    Values = VectorTypes,
    Default = "Velocity"
}):OnChanged(function(Parameter2)
    VectorType1 = Parameter2
end)
TabConfig.Player:CreateSlider("WalkSpeedSlider", {
    Title = "Walk Speed",
    Description = "Sets the desired walk speed.",
    Default = 16,
    Min = 16,
    Max = 500,
    Rounding = 0
}):OnChanged(function(Parameter3)
    WalkSpeedConfig.WalkSpeed = Parameter3
end)
local function LocalFunction1(Parameter4, Parameter5)
    local Character1 = Parameter4.Character
    local MoveDirection1
    if Character1 then
        MoveDirection1 = Character1:FindFirstChildOfClass("Humanoid")
    else
        MoveDirection1 = Character1
    end
    if Character1 then
        Character1 = Character1:FindFirstChild("HumanoidRootPart")
    end
    if MoveDirection1 and Character1 then
        local MoveSpeed1 = MoveDirection1.MoveDirection * WalkSpeedConfig.WalkSpeed
        if VectorType1 ~= "Velocity" then
            if VectorType1 ~= "Vector" then
                if VectorType1 ~= "CFrame" then
                    MoveDirection1.WalkSpeed = WalkSpeedConfig.WalkSpeed
                else
                    Character1.CFrame = Character1.CFrame + MoveDirection1.MoveDirection * WalkSpeedConfig.WalkSpeed * Parameter5 * 0.0001
                end
            else
                Character1.CFrame = Character1.CFrame + MoveSpeed1 * Parameter5 * 0.0001
            end
        else
            Character1.Velocity = Vector3.new(MoveSpeed1.X, Character1.Velocity.Y, MoveSpeed1.Z)
        end
    end
end
RunService.Stepped:Connect(function(Parameter6)
    if BooleanValue and (LocalPlayer and LocalPlayer.Character) and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalFunction1(LocalPlayer, Parameter6)
    end
end)
TabConfig.Player:AddSection("Jump Hacks")
local BooleanValue1 = false
TabConfig.Player:CreateToggle("InfJumpToggle", {
    Title = "Enable Infinite Jump",
    Description = "Allows you to jump in mid-air.",
    Default = false
}):OnChanged(function()
    BooleanValue1 = OptionsConfig.InfJumpToggle.Value
    if BooleanValue1 then
        InputService.JumpRequest:Connect(function()
            if BooleanValue1 and OptionsConfig.InfJumpToggle.Value then
                LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
            end
        end)
    end
end)
TabConfig.Player:AddSection("Misc Movement")
local IntegerValue = 10
local NilValue = nil
TabConfig.Player:CreateToggle("AntiAimToggle", {
    Title = "Enable Anti-Aim",
    Description = "Spins you to make you harder to hit.",
    Default = false
}):OnChanged(function()
    local AntiAimToggleValue = OptionsConfig.AntiAimToggle.Value
    LibraryLoader:Notify({
        Title = "Anti-Aim",
        Content = "Status: " .. (AntiAimToggleValue and "Enabled" or "Disabled"),
        Duration = 3
    })
    local Character2 = LocalPlayer.Character
    if Character2 then
        Character2 = Character2:FindFirstChild("HumanoidRootPart")
    end
    if AntiAimToggleValue then
        if Character2 then
            local BodyAngularVelocity1 = Instance.new("BodyAngularVelocity")
            BodyAngularVelocity1.Name = "AntiAimSpin"
            BodyAngularVelocity1.AngularVelocity = Vector3.new(0, IntegerValue, 0)
            BodyAngularVelocity1.MaxTorque = Vector3.new(0, math.huge, 0)
            BodyAngularVelocity1.P = 500000
            BodyAngularVelocity1.Parent = Character2
            NilValue = Instance.new("BodyGyro")
            NilValue.Name = "AntiAimGyro"
            NilValue.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            NilValue.CFrame = Character2.CFrame
            NilValue.P = 3000
            NilValue.Parent = Character2
        end
    elseif Character2 then
        local AntiAimSpin1 = Character2:FindFirstChild("AntiAimSpin")
        if AntiAimSpin1 then
            AntiAimSpin1:Destroy()
        end
        if NilValue then
            NilValue:Destroy()
            NilValue = nil
        end
    end
end)
TabConfig.Player:CreateSlider("SpinSpeedSlider", {
    Title = "Spin Speed",
    Description = "Adjusts the rotation speed.",
    Default = 10,
    Min = 10,
    Max = 100,
    Rounding = 0
}):OnChanged(function(Parameter7)
    IntegerValue = Parameter7
    local Character3 = LocalPlayer.Character
    if Character3 then
        Character3 = Character3:FindFirstChild("HumanoidRootPart")
    end
    local AntiAimSpin2 = Character3 and Character3:FindFirstChild("AntiAimSpin")
    if AntiAimSpin2 then
        AntiAimSpin2.AngularVelocity = Vector3.new(0, IntegerValue, 0)
    end
end)
local BooleanValue2 = false
local function LocalFunction2()
    local Player1 = LocalPlayer
    while BooleanValue2 and OptionsConfig.NoClipToggle.Value do
        local Character4 = Player1.Character
        if Character4 then
            local Descendant1, Descendant2, Descendant3 = pairs(Character4:GetDescendants())
            while true do
                local UnusedValue3
                Descendant3, UnusedValue3 = Descendant1(Descendant2, Descendant3)
                if Descendant3 == nil then
                    break
                end
                if UnusedValue3:IsA("BasePart") then
                    UnusedValue3.CanCollide = false
                end
            end
        end
        RunService.Stepped:Wait()
    end
    local Character5 = Player1.Character
    if Character5 then
        local Descendant4, Descendant5, Descendant6 = pairs(Character5:GetDescendants())
        while true do
            local UnusedValue4
            Descendant6, UnusedValue4 = Descendant4(Descendant5, Descendant6)
            if Descendant6 == nil then
                break
            end
            if UnusedValue4:IsA("BasePart") then
                UnusedValue4.CanCollide = true
            end
        end
    end
end
TabConfig.Player:CreateToggle("NoClipToggle", {
    Title = "Enable NoClip",
    Description = "Lets you walk through walls.",
    Default = false
}):OnChanged(function()
    BooleanValue2 = OptionsConfig.NoClipToggle.Value
    if BooleanValue2 then
        spawn(LocalFunction2)
    end
    LibraryLoader:Notify({
        Title = "NoClip",
        Content = "Status: " .. (BooleanValue2 and "Enabled" or "Disabled"),
        Duration = 3
    })
end)
LocalPlayer.CharacterAdded:Connect(function(Parameter8)
    if BooleanValue2 and OptionsConfig.NoClipToggle.Value then
        task.spawn(function()
            while BooleanValue2 and (OptionsConfig.NoClipToggle.Value and Parameter8.Parent) do
                local Instance1 = Parameter8
                local Descendant7, Descendant8, Descendant9 = pairs(Instance1:GetDescendants())
                while true do
                    local UnusedValue5
                    Descendant9, UnusedValue5 = Descendant7(Descendant8, Descendant9)
                    if Descendant9 == nil then
                        break
                    end
                    if UnusedValue5:IsA("BasePart") then
                        UnusedValue5.CanCollide = false
                    end
                end
                RunService.Stepped:Wait()
            end
            if Parameter8 and Parameter8.Parent then
                local Instance2 = Parameter8
                local Descendant10, Descendant11, Descendant12 = pairs(Instance2:GetDescendants())
                while true do
                    local UnusedValue6
                    Descendant12, UnusedValue6 = Descendant10(Descendant11, Descendant12)
                    if Descendant12 == nil then
                        break
                    end
                    if UnusedValue6:IsA("BasePart") then
                        UnusedValue6.CanCollide = true
                    end
                end
            end
        end)
    end
end)
TabConfig.Player:AddSection("Item Teleport")
local StringOption = "Both"
local BooleanValue3 = false
function managePickups()
    spawn(function()
        while BooleanValue3 and OptionsConfig.CollectDebrisToggle.Value do
            task.wait(0.1)
            pcall(function()
                local Character6 = LocalPlayer.Character
                local HumanoidRootPart1 = Character6 and Character6:FindFirstChild("HumanoidRootPart")
                if HumanoidRootPart1 then
                    local DebrisChild1, DebrisChild2, DebrisChild3 = pairs(Workspace.Debris:GetChildren())
                    while true do
                        local UnusedValue7
                        DebrisChild3, UnusedValue7 = DebrisChild1(DebrisChild2, DebrisChild3)
                        if DebrisChild3 == nil then
                            break
                        end
                        if StringOption == "DeadHP" and UnusedValue7.Name == "DeadHP" or (StringOption == "DeadAmmo" and UnusedValue7.Name == "DeadAmmo" or StringOption == "Both" and (UnusedValue7.Name == "DeadHP" or UnusedValue7.Name == "DeadAmmo")) then
                            UnusedValue7.CFrame = HumanoidRootPart1.CFrame * CFrame.new(0, 0.2, 0)
                        end
                    end
                end
            end)
        end
    end)
end
TabConfig.Player:CreateToggle("CollectDebrisToggle", {
    Title = "Enable Pickup TP",
    Description = "Teleports items to you.",
    Default = false
}):OnChanged(function()
    BooleanValue3 = OptionsConfig.CollectDebrisToggle.Value
    if BooleanValue3 then
        managePickups()
    end
end)
TabConfig.Player:CreateDropdown("DebrisDropdown", {
    Title = "Pickup Filter",
    Description = "Choose which items to teleport.",
    Values = {
        "Health",
        "Ammo",
        "Both"
    },
    Default = "Both"
}):OnChanged(function(Parameter9)
    StringOption = ({
        Health = "DeadHP",
        Ammo = "DeadAmmo",
        Both = "Both"
    })[Parameter9] or "Both"
end)
TabConfig.Visuals:CreateParagraph("PlayerCharmsSection", {
    Title = "Player Charms",
    Content = "Makes players visible through walls."
})
local ConfigTable = {
    Enabled = false,
    TeamCheck = "Enemies",
    InnerColor = Color3.fromRGB(0, 150, 255),
    OutlineColor = Color3.fromRGB(0, 0, 0),
    InnerTransparency = 0.6,
    OutlineTransparency = 0.2
}
local PlayerGui = LocalPlayer
local PlayerGuiInstance = LocalPlayer.WaitForChild(PlayerGui, "PlayerGui")
local EmptyTable = {}
local NilValue1 = nil
local function LocalFunction3(Parameter10)
    if EmptyTable[Parameter10] then
        local TableValue1, TableValue2, TableValue3 = pairs(EmptyTable[Parameter10])
        while true do
            local UnusedValue8
            TableValue3, UnusedValue8 = TableValue1(TableValue2, TableValue3)
            if TableValue3 == nil then
                break
            end
            if UnusedValue8.fill then
                UnusedValue8.fill:Destroy()
            end
            if UnusedValue8.outline then
                UnusedValue8.outline:Destroy()
            end
        end
        EmptyTable[Parameter10] = nil
    end
end
local function LocalFunction4(Parameter11)
    if Parameter11 and (Parameter11.Character and not EmptyTable[Parameter11]) then
        EmptyTable[Parameter11] = {}
        local CharacterChild1, CharacterChild2, CharacterChild3 = pairs(Parameter11.Character:GetChildren())
        while true do
            local BoxSize
            CharacterChild3, BoxSize = CharacterChild1(CharacterChild2, CharacterChild3)
            if CharacterChild3 == nil then
                break
            end
            if BoxSize:IsA("Bas... (43 KB kaldı)
