local global = ... or getgenv and getgenv() or getfenv and getfenv(0) or _G

local function is_guid(str)
    return type(str) == "string" and str:match("^%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x$") ~= nil
end

local dummy = function(...) end

if global.raknet then
    global.raknet = {enable=dummy,disable=dummy}
end

for i, v in pairs(getinstances()) do
    if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
        if v.Name:lower():find("adonis") or is_guid(v.Name) then
            global.hookmetamethod = dummy
        end
    end
end 

if global.gethwid then
    global.gethwid = dummy
end
