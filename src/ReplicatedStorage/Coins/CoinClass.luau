local RunService = game:GetService("RunService")
local PlayersService = game:GetService("Players")
local config = require(script.Parent.Config)

local isServer = RunService:IsServer()
local isClient = RunService:IsClient()

local Coin = {}
Coin.__index = Coin

function Coin.New(part: BasePart)
	if not part or not part:IsA("BasePart") then
		warn("incorrect coin type", part.ClassName)
		return
	end
	local NewCoin = setmetatable({}, Coin)
	NewCoin.part = part
	NewCoin.Enabled = false

	part.Touched:Connect(function(otherPart)
		NewCoin:OnTouch(otherPart)
	end)

	NewCoin:Animate()

	return NewCoin
end

function Coin:Animate()
	if isClient and config.Rotation then
		local p: BasePart = self.part
		RunService.RenderStepped:Connect(function()
			p.Orientation += Vector3.new(0, 1 * config.RotationMultiplier, 0)
		end)
	end
end

function Coin:OnTouch(otherPart: BasePart)
	if isServer then
		if otherPart.Parent and otherPart.Parent:FindFirstChild("HumanoidRootPart") and not self.Enabled then
			local player = PlayersService:GetPlayerFromCharacter(otherPart.Parent)
			if player then
				self.Enabled = true
				self.part.CanCollide = false
				self.part.Transparency = 1
				for _, d in self.part:GetDescendants() do
					if d:IsA("Decal") then
						d.Transparency = 1
					end
				end
				-- TouchEvent:Fire(PlayersService[otherPart.Parent.Name])
				local CurrentBalance: IntValue = player.leaderstats.Money
				CurrentBalance.Value += rand()

				if config.AllowRespawn then
					task.spawn(function()
						task.wait(config.RespawnTime)
						self.part.CanCollide = true
						self.part.Transparency = 0
						for _, d in self.part:GetDescendants() do
							if d:IsA("Decal") then
								d.Transparency = 0
							end
						end
						self.Enabled = false
					end)
				else
					self.part:Destroy()
				end
			end
		end
	end
end

function rand()
	return math.random(config.MinMoney, config.MaxMoney)
end

return Coin
