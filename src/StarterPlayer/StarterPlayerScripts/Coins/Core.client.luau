local CollectionService = game:GetService("CollectionService")
local CoinsFolder = game:GetService("ReplicatedStorage"):WaitForChild("Coins")
local Config = require(CoinsFolder.Config)
local CoinsClass = require(CoinsFolder.CoinClass)
local Coins = CollectionService:GetTagged(Config.Tag)

for _, k in Coins do
	if k:IsA("BasePart") then
		CoinsClass.New(k)
	end
end
