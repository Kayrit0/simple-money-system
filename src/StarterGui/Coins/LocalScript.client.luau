local Player = game.Players.LocalPlayer
local Coins: IntValue = Player:WaitForChild("leaderstats"):WaitForChild("Money")

local Counter = script.Parent.Frame.Counter

Counter.Text = Coins.Value

Coins.Changed:Connect(function()
	Counter.Text = Coins.Value
end)