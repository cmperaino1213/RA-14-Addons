-- Made by cmperaino1213 :heart:
-- Based off TimorousShadow's Bridge
-- More signalRecieved 's can be added'

local function sendWebhook(content,WEBHOOK)
    http(WEBHOOK, "post", { ["Content-Type"] = "application/json" }, jsonEncode({
        -- Tells jsonEncode to encode the info
        content = content
    }))
end
local function sendEmbed(content,webhook)
    -- for enbeds, requires json encoding before this point
    http(webhook,"post",{["Content-Type"] = "application/json"},content)
end

signalReceived("VIPLog", function(Data)
local Action = Data.Action
local Message = Data.Message
local player = Data.Player
local rank = Data.Rank
local team = Data.Team

local webhook = "https://discord.com/api/webhooks/1406592924237697186/KIeb9qkve6T78-vbnNptRXR_cv3lRHOvsGQks_JaeMvkb6b9dXOZ9G05YGZca8w19Zcq"
    local pl = {
		embeds = {
			{
				title = player .. " - " .. rank,
				color = 0xa31f15,
				fields = {
					{name = "", value = player .. " has deployed into RA-14 on " .. team .. " ." , inline = true},
				},
			},
		},
	}
local body = jsonEncode(pl)   
    if Action == "Log" then
    sendEmbed(body,webhook)
    end
end)

signalReceived("cDebug", function(Data)
local Action = Data.Action
local Time = Data.Time
local Message = Data.Message
local Webhook = "https://discord.com/api/webhooks/1558611649701609502/rXN9Kdhd5l0EaPWw5ckVWJcdmmcvbL2L37Jd0N2UWOihPu-97FTiaFLhXvG8LQNJV1JB"
        
Message = Time .. " " .. Message
sendWebhook(Message,Webhook)
end)

signalReceived("capzones",function(Data)
local Action = Data.Action
local Time = Data.Time
local Message = Data.Message
local Role = "<@&>"
local Webhook = "https://discord.com/api/webhooks/1562814877616316500/1-wX8XIMrF8RJ4yu3jrOXoCKmrLsgryCkfHW43pW_J-Mj-t4-eXGBurx8eabmjA7VNOG"
Message = Time .. " [" .. Action .. "] " .. Message .. " " .. Role
sendWebhook(Message,Webhook)

end)