local root = workspace.TradingPlaza.INTERACT.Machines.TradingTerminal
    :WaitForChild("TradingTerminal _Machine")
    :WaitForChild("Screens")

local function inspect(obj)
    print("\n========== " .. obj.Name .. " ==========")

    for name, value in pairs(obj:GetAttributes()) do
        print("ATTRIBUTE:", name, "=", value)
    end

    for _, child in ipairs(obj:GetDescendants()) do
        if child:IsA("TextLabel") or child:IsA("TextButton") then
            print("TEXT:", child:GetFullName(), "=", child.Text)
        elseif child:IsA("ImageLabel") or child:IsA("ImageButton") then
            print("IMAGE:", child:GetFullName(), "=", child.Image)
        end

        for name, value in pairs(child:GetAttributes()) do
            print("ATTRIBUTE:", child:GetFullName(), name, "=", value)
        end
    end
end

for _, screen in ipairs(root:GetChildren()) do
    print("\n######## SCREEN:", screen.Name, "########")

    for _, obj in ipairs(screen:GetDescendants()) do
        if obj:IsA("Frame") and obj.Name:match("!!") then
            inspect(obj)
        end
    end
end
