--!native

--[[
This script was made for making the server be able to replicate everything of the server-side console to all clients.
]]

if not game:GetService("RunService"):IsServer() then warn("This script should be executed on a Server Script <ClassName: Script>") return end

type Log = {
    message: string,
    messageType: Enum,
    timestamp: number,
    context: any?
}

type LogHistory = {Log}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LogService = game:GetService("LogService")
local LogHistory: LogHistory = LogService:GetLogHistory()

local Console = Instance.new("StringValue", ReplicatedStorage)
Console.Name = "ReplicatedConsole"

local function generate_output(log)
    local type_name = (log.messageType == Enum.MessageType.MessageOutput and "print") or (log.messageType == Enum.MessageType.MessageInfo and "info") or (log.messageType == Enum.MessageType.MessageWarning and "warning") or (log.messageType == Enum.MessageType.MessageError and "error")
    return "[" .. type_name .. "] " .. log.message
end

for i, v in pairs(LogHistory) do
    local a = Console.Value .. generate_output(v)
    if i ~= #LogHistory then
        a = a .. "\n"
    end
    Console.Value = a
end

LogService.MessageOut:Connect(function(msg, t)
    Console.Value = Console.Value .. "\n" .. generate_output({message=msg,messageType=t})
end)
