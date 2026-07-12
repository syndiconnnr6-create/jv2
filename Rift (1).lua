local AimBotSection = Tabs.Combat:AddLeftGroupbox("Aimbot")

local modeDropdown = AimBotSection:AddDropdown("AimbotMode", {
    Text = "Aimbot Mode",
    Values = { "Silent", "Mouse" },
    Default = "Silent",
    Callback = setAimbotMode
})

local silentToggle = AimBotSection:AddToggle("SilentEnabled", { Text = "Enabled (Silent)", Default = true, Callback = setSilentEnabled })
local noSpreadToggle = AimBotSection:AddToggle("NoSpread", { Text = "No Spread", Default = true, Callback = setNoSpread })
local instantBulletToggle = AimBotSection:AddToggle("InstantBullet", { Text = "Instant Bullet", Default = false, Callback = setInstantBullet })
local resolveYToggle = AimBotSection:AddToggle("ResolveY", { Text = "Resolve Y Velocity", Default = false, Callback = setResolveY })

local mouseToggle = AimBotSection:AddToggle("MouseAimbotToggle", { Text = "Enabled (Mouse)", Default = false, Callback = function(v) gameObjects.mouseAimbot.enabled = v end })
local mouseSmoothing = AimBotSection:AddSlider("MouseSmoothing", { Text = "Smoothing", Default = 50, Min = 0, Max = 100, Rounding = 1, Callback = setMouseSmoothing })
local mousePredictionX = AimBotSection:AddSlider("MousePredictionX", { Text = "Lateral Prediction (s)", Default = 20, Min = 0, Max = 50, Rounding = 1, Callback = setMousePredictionX })
local mouseBulletDrop = AimBotSection:AddSlider("MouseBulletDrop", { Text = "Bullet Drop Factor (%)", Default = 100, Min = 0, Max = 200, Rounding = 1, Callback = setMouseBulletDropFactor })
local mouseVerticalOffset = AimBotSection:AddSlider("MouseVerticalOffset", { Text = "Vertical Offset (studs)", Default = 0, Min = -10, Max = 10, Rounding = 1, Callback = setMouseVerticalOffset })
AimBotSection:AddLabel("Aim Key (Hold)"):AddKeyPicker("MouseAimKey", { Default = "MB2", SyncToggleState = false, Mode = "Hold", Text = "Aim Key", ChangedCallback = setMouseKeybind })

modeDropdown:OnChanged(function(value)
    if value == "Silent" then
        silentToggle:SetVisible(true)
        noSpreadToggle:SetVisible(true)
        instantBulletToggle:SetVisible(true)
        resolveYToggle:SetVisible(true)
        mouseToggle:SetVisible(false)
        mouseSmoothing:SetVisible(false)
        mousePredictionX:SetVisible(false)
        mouseBulletDrop:SetVisible(false)
        mouseVerticalOffset:SetVisible(false)
        local keyPicker = AimBotSection:GetElement("MouseAimKey")
        if keyPicker then keyPicker:SetVisible(false) end
        silentToggle:SetValue(gameObjects.silentAim.enabled)
    else
        silentToggle:SetVisible(false)
        noSpreadToggle:SetVisible(false)
        instantBulletToggle:SetVisible(false)
        resolveYToggle:SetVisible(false)
        mouseToggle:SetVisible(true)
        mouseSmoothing:SetVisible(true)
        mousePredictionX:SetVisible(true)
        mouseBulletDrop:SetVisible(true)
        mouseVerticalOffset:SetVisible(true)
        local keyPicker = AimBotSection:GetElement("MouseAimKey")
        if keyPicker then keyPicker:SetVisible(true) end
        mouseToggle:SetValue(gameObjects.mouseAimbot.enabled)
    end
end)

AimBotSection:AddDropdown("HitPart", { Values = { "Head", "UpperTorso", "HumanoidRootPart" }, Default = 1, Text = "Target Part", Callback = setHitPart })
AimBotSection:AddSlider("FovSize", { Text = "FOV Size", Default = 120, Min = 10, Max = 800, Rounding = 0, Callback = setFovSize })

local AimbotFOVSection = Tabs.Combat:AddRightGroupbox('FOV Settings')
AimbotFOVSection:AddToggle('ShowFOV', { Text = 'Show FOV Circle', Default = false, Callback = setFOVVisible })
AimbotFOVSection:AddSlider('FOVThickness', { Text = 'FOV Outline Thickness', Default = 2, Min = 0, Max = 10, Rounding = 1, Callback = setFOVThickness })
AimbotFOVSection:AddDropdown('FOVShape', { Text = 'FOV Shape', Default = 'Circle', Values = { 'Circle', 'Triangle', 'Star of David', 'Pentagon', 'Hexagon' }, Callback = setFOVShape })
AimbotFOVSection:AddToggle('FOVSpin', { Text = 'Spin FOV', Default = false, Callback = setFOVSpin })
AimbotFOVSection:AddSlider('FOVSpinSpeed', { Text = 'Spin Speed', Default = 45, Min = 0, Max = 360, Rounding = 1, Callback = setFOVSpinSpeed })
AimbotFOVSection:AddLabel('FOV Color'):AddColorPicker('FOVColor', { Default = Color3.fromRGB(255, 255, 255), Callback = setFOVColor })
AimbotFOVSection:AddToggle('FOVRainbow', { Text = 'Rainbow FOV', Default = false, Callback = setFOVRainbow })

local GunmodsSection = Tabs.Combat:AddRightGroupbox('Gun Modifications')
GunmodsSection:AddToggle('NoRecoil', { Text = 'No Recoil', Default = true, Callback = function(v) getgenv().norecoilenabled = v end })
GunmodsSection:AddToggle('NoGunSwayToggle', { Text = 'No Gun Sway', Default = false, Callback = setNoGunSway })
GunmodsSection:AddToggle('NoGunBobToggle', { Text = 'No Gun Bob', Default = false, Callback = setNoGunBob })

local function enableInstantAim()
    for _, v in next, getgc(true) do
        if type(v) == 'table' then
            for i, val in next, v do
                if type(i) == 'string' and i:find('GunAim') then
                    if type(val) == 'number' then v[i] = 100000000
                    elseif type(val) == 'function' then hookfunction(val, function() return 100000000 end) end
                end
            end
        end
    end
end
