
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TARGET_OWNER = "YouAreEvadingTaxes"

local queueTeleport =
    queue_on_teleport

if queueTeleport then
    queueTeleport([[
        loadstring(game:HttpGet("YOUR_SCRIPT_URL"))()
    ]])
else
    warn("Teleport queue function unavailable.")
end

-- Read ping once
local player = Players.LocalPlayer
local pingLabel = player.PlayerGui
    :WaitForChild("WorldInfo")
    :WaitForChild("InfoFrame")
    :WaitForChild("ServerInfo")
    :WaitForChild("ServerRegion")
    :WaitForChild("PingIcon")
    :WaitForChild("Ping")

local ping = tonumber(pingLabel.Text:match("%d+"))
print("Current ping:", ping or "Unavailable")

-- Always attempt joining
local remote = ReplicatedStorage.Requests.PrivateServer

local success, result = pcall(function()
    return remote:InvokeServer("Join", TARGET_OWNER)
end)

if success then
    print(result and result.Message or "Join attempted")
else
    warn("Join failed:", result)
end
