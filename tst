
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local roots = {
    {name = "PlayerGui", obj = player:WaitForChild("PlayerGui")},
    {name = "Workspace", obj = workspace}
}

local terms = {"live", "sales", "sale", "recent"}
local matches = {}

local function containsTerm(value)
    value = string.lower(tostring(value or ""))
    for _, term in ipairs(terms) do
        if string.find(value, term, 1, true) then
            return true
        end
    end
    return false
end

local function getPath(obj)
    local ok, path = pcall(function()
        return obj:GetFullName()
    end)
    return ok and path or obj.Name
end

for _, entry in ipairs(roots) do
    for _, obj in ipairs(entry.obj:GetDescendants()) do
        local nameMatch = containsTerm(obj.Name)
        local textMatch = false

        if obj:IsA("TextLabel")
        or obj:IsA("TextButton")
        or obj:IsA("TextBox") then
            textMatch = containsTerm(obj.Text)
        end

        if nameMatch or textMatch then
            table.insert(matches, {
                obj = obj,
                source = entry.name,
                reason = nameMatch and "NAME" or "TEXT"
            })
        end
    end
end

local output = {}
local dumped = {}
local total = 0

local function add(line)
    table.insert(output, line)
end

local function dumpTree(root)
    local path = getPath(root)
    if dumped[path] then return end
    dumped[path] = true

    add("")
    add("===== UI ROOT: " .. path .. " =====")

    local count = 0

    local function walk(obj, depth)
        if count >= 140 or depth > 6 then return end
        count += 1

        local line = string.rep("  ", depth)
            .. obj.Name .. " [" .. obj.ClassName .. "]"

        if obj:IsA("TextLabel")
        or obj:IsA("TextButton")
        or obj:IsA("TextBox") then
            line ..= ' TEXT="' .. string.sub(obj.Text, 1, 120) .. '"'
        end

        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            line ..= ' IMAGE="' .. tostring(obj.Image) .. '"'
        end

        if obj:IsA("GuiObject") then
            line ..= " Visible=" .. tostring(obj.Visible)
        elseif obj:IsA("LayerCollector") then
            line ..= " Enabled=" .. tostring(obj.Enabled)
        end

        add(line)

        for _, child in ipairs(obj:GetChildren()) do
            walk(child, depth + 1)
        end
    end

    walk(root, 0)
    total += count
end

for _, match in ipairs(matches) do
    local root = match.obj

    for _ = 1, 3 do
        if not root.Parent then break end
        root = root.Parent

        if root:IsA("ScreenGui")
        or root:IsA("SurfaceGui")
        or root:IsA("BillboardGui") then
            break
        end
    end

    add(
        "MATCH [" .. match.source .. "/" .. match.reason .. "] "
        .. getPath(match.obj)
    )

    dumpTree(root)
end

if #matches == 0 then
    add("NO MATCHES: Live/Sales text or object names not found.")
else
    add("")
    add("MATCHES: " .. #matches .. " | DUMPED OBJECTS: " .. total)
end

local report = table.concat(output, "\n")

if type(setclipboard) == "function" then
    local ok = pcall(setclipboard, report)
    if ok then
        print("PS99 UI diagnostic copied to clipboard.")
    else
        print(report)
    end
else
    print(report)
end
