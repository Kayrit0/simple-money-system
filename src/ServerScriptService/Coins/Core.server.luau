local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local CollectionService = game:GetService("CollectionService")
local DataStore = game:GetService("DataStoreService"):GetDataStore("Money")

local Config = require(ReplicatedStorage.Coins.Config)
local CoinClass = require(ReplicatedStorage.Coins.CoinClass)

Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"

	local Money = Instance.new("IntValue")
	Money.Name = "Money"
	Money.Parent = leaderstats

	if Config.DataStoreSave then
		local ok, val = pcall(function()
			return DataStore:GetAsync("player_" .. player.UserId)
		end)
		if not ok then
			warn(val)
		else
			if val ~= nil then
				Money.Value = val
			end
		end

		Money.Changed:Connect(function(new)
			saveValue(player, new)
		end)
	end
end)

function saveValue(player: Player, val)
	local ok, err = pcall(function()
		DataStore:SetAsync("player_" .. player.UserId, val)
	end)
	if not ok then
		warn(err)
	end
end

local Coins = CollectionService:GetTagged(Config.Tag)
for _, coin in Coins do
	if coin:IsA("BasePart") then
		CoinClass.New(coin)
	end
end

-- TouchEvent.Event:Connect(function(player: Player) end)
