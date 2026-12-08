
local root = workspace.TradingPlaza.INTERACT.Machines.TradingTerminal

local function dump(obj, depth)
    if depth > 9 then return end

    local indent = string.rep("  ", depth)
    local line = indent .. obj.Name .. " [" .. obj.ClassName .. "]"

    if obj:IsA("TextLabel") or obj:IsA("TextButton") then
        line ..= ' TEXT="' .. obj.Text .. '"'
    end

    if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
        line ..= ' IMAGE="' .. obj.Image .. '"'
    end

    if obj:IsA("ProximityPrompt") then
        line ..= ' ACTION="' .. obj.ActionText
            .. '" OBJECT="' .. obj.ObjectText .. '"'
    end

    print(line)

    for _, child in ipairs(obj:GetChildren()) do
        dump(child, depth + 1)
    end
end

dump(root, 0)
