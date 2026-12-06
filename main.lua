
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local TARGET_OWNER = "YouAreEvadingTaxes"

local player = Players.LocalPlayer

-- Safely find an object with a timeout
local function getChild(parent, name, timeout)
    local success, result = pcall(function()
        return parent:WaitForChild(name, timeout or 10)
    end)

    if success then
        return result
    end

    warn("Failed to find " .. name .. ": " .. tostring(result))
    return nil
end

-- Start menu
local requests = getChild(ReplicatedStorage, "Requests")
local startMenu = requests and getChild(requests, "StartMenu")
local startRemote = startMenu and getChild(startMenu, "Start")

if startRemote and startRemote:IsA("RemoteEvent") then
    local success, err = pcall(function()
        startRemote:FireServer()
    end)

    if not success then
        warn("Start failed:", err)
    end
else
    warn("Start RemoteEvent unavailable")
end

-- Read ping
local function readPing()
    local gui = getChild(player, "PlayerGui")
    local worldInfo = gui and getChild(gui, "WorldInfo")
    local infoFrame = worldInfo and getChild(worldInfo, "InfoFrame")
    local serverInfo = infoFrame and getChild(infoFrame, "ServerInfo")
    local region = serverInfo and getChild(serverInfo, "ServerRegion")
    local pingIcon = region and getChild(region, "PingIcon")
    local pingLabel = pingIcon and getChild(pingIcon, "Ping")

    if not pingLabel or not pingLabel:IsA("TextLabel") then
        warn("Ping label unavailable")
        return nil
    end

    local ping = tonumber(pingLabel.Text:match("%d+"))

    if ping then
        print("Current ping:", ping)
    else
        warn("Ping unavailable:", pingLabel.Text)
    end

    return ping
end

local ping = readPing()

print("Initialization complete")
