
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Configuration
local TARGET_OWNER = "YouAreEvadingTaxes"
local TIMEOUT = 10

local player = Players.LocalPlayer

-- Safe object lookup
local function getChild(parent, name)
    if not parent then
        return nil
    end

    local success, result = pcall(function()
        return parent:WaitForChild(name, TIMEOUT)
    end)

    if not success or not result then
        warn("Missing object:", name)
        return nil
    end

    return result
end

-- Start menu
local requests = getChild(ReplicatedStorage, "Requests")
local startMenu = getChild(requests, "StartMenu")
local startRemote = getChild(startMenu, "Start")

if startRemote and startRemote:IsA("RemoteEvent") then
    local success, err = pcall(function()
        startRemote:FireServer()
    end)

    if success then
        print("Start event fired")
    else
        warn("Start event failed:", err)
    end
else
    warn("Start RemoteEvent unavailable")
end

-- Read ping
local function readPing()
    local gui = getChild(player, "PlayerGui")
    local worldInfo = getChild(gui, "WorldInfo")
    local infoFrame = getChild(worldInfo, "InfoFrame")
    local serverInfo = getChild(infoFrame, "ServerInfo")
    local serverRegion = getChild(serverInfo, "ServerRegion")
    local pingIcon = getChild(serverRegion, "PingIcon")
    local pingLabel = getChild(pingIcon, "Ping")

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

-- Private server join
local privateServer = getChild(requests, "PrivateServer")

if privateServer and privateServer:IsA("RemoteFunction") then
    local success, result = pcall(function()
        return privateServer:InvokeServer("Join", TARGET_OWNER)
    end)

    if not success then
        warn("Private server join failed:", result)

    elseif type(result) == "table" then
        print(result.Message or "Join request completed")

    else
        print("Join request returned:", result)
    end
else
    warn("PrivateServer RemoteFunction unavailable")
end

print("Script execution completed")
