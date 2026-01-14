if game.PlaceId == 17698425045 then
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "Villainhub", HidePremium = false, SaveConfig = true, ConfigFolder = "OrionTest"})

local Tab = Window:MakeTab({
	Name = "Combat",
	Icon = "rbxassetid://4483345998",
	PremiumOnly = false
})

Tab:AddDropdown({
    Name = "Style Changer",
    Default = "Hawk",
    Options = {"Hawk","OMNI", "Hitman","Philly"},
    Callback = function(selected)
        -- Get the local player
        local player = game:GetService("Players").LocalPlayer

        -- Make sure leaderstats exist
        if player:FindFirstChild("leaderstats") then
            local classStat = player.leaderstats:FindFirstChild("Class")
            if classStat then
                classStat.Value = selected  -- change the class to the selected style
                print("Class changed to:", selected)
            else
                warn("Class stat not found!")
            end
        else
            warn("leaderstats not found!")
        end
    end
})

-- Suppose you already have Window
local TeleportTab = Window:MakeTab({
    Name = "Teleport",
    Icon = "rbxassetid://4483345998", -- pick your icon
    PremiumOnly = false
})

TeleportTab:AddDropdown({
    Name = "Teleport",
    Default = "Library",
    Options = {"Library", "Gym", "Outside"},
    Callback = function(selected)
        local player = game.Players.LocalPlayer
        local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart") or player.CharacterAdded:Wait():WaitForChild("HumanoidRootPart")

        if selected == "Library" then
            hrp.CFrame = CFrame.new(-149.61, 4.57, 129.03)
        elseif selected == "Gym" then
            hrp.CFrame = CFrame.new(-149.48, 4.57, 20.03)
        elseif selected == "Outside" then
            hrp.CFrame = CFrame.new(-201.84, 6.75, 155.90)
        end

        print("Teleported to:", selected)
    end
})






end
OrionLib:Init()
