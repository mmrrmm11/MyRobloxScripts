local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "Neo Hub", HidePremium = false, SaveConfig = true, ConfigFolder = "NeoConfig"})

local MainTab = Window:MakeTab({Name = "Main", Icon = "rbxassetid://4483345998", PremiumOnly = false})

MainTab:AddToggle({
    Name = "Auto Parry (الصد التلقائي)",
    Default = false,
    Callback = function(Value)
        _G.AutoParry = Value
        while _G.AutoParry do
            task.wait()
            local Ball = workspace:FindFirstChild("Ball") or workspace:FindFirstChild("TennisBall")
            if Ball and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Ball.Position).Magnitude < 15 then
                -- هنا تضع الكود الخاص بالضرب في لعبتك
                print("Hitting the ball!")
            end
        end
    end    
})

OrionLib:Init()
