config = {}

config.Tag = "Coin" -- name of class tag

config.MinMoney = 1 -- minimum coin value
config.MaxMoney = 3 -- maximum coin value

config.Rotation = true -- enable/disable coin rotation
config.RotationMultiplier = 0.7 -- multiplier to rotation per frame

config.AllowRespawn = true -- enable/disable coins respawning
config.RespawnTime = 2 -- time to coin respawn

config.DataStoreSave = true -- enable/disable saving player's coins stat
-- MUST BE ENABLED API SERVICES IN EXPERIENCE SETTINGS TO USE THIS

return config
