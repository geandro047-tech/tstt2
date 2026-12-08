local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

print("=== ШПИОН ЗАПУЩЕН ===")

-- 1. Следим за созданием объектов (UI, ESP, парты и т.д.)
local oldInstanceNew = Instance.new
Instance.new = function(className, parent)
    local obj = oldInstanceNew(className, parent)
    -- Если это GUI, значит скрипт рисует меню
    if className == "ScreenGui" or className == "Frame" or className == "TextButton" then
        print("[UI] Создан объект:", className, "| Имя:", obj.Name)
    end
    return obj
end

-- 2. Следим за отправкой данных в сеть (Webhooks, API)
local oldRequest = syn and syn.request or http and http.request or http_request
if oldRequest then
    local newRequest = function(options)
        if options.Url then
            print("=====================================")
            print("[СЕТЬ] Отправка запроса на:", options.Url)
            if options.Body then
                print("[СЕТЬ] Данные:", options.Body)
            end
            print("=====================================")
        end
        return oldRequest(options)
    end
    if syn then syn.request = newRequest end
    if http then http.request = newRequest end
    if http_request then http_request = newRequest end
end

-- 3. Следим за вызовами серверных функций (самое важное для читов)
local oldNamecall
oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
    local method = getnamecallmethod()
    -- Если скрипт стреляет в сервер (например, для убийства или выдачи денег)
    if method == "FireServer" or method == "InvokeServer" then
        local args = {...}
        print("[СЕРВЕР] Вызов:", self:GetFullName())
        print("[СЕРВЕР] Аргументы:", args)
    end
    return oldNamecall(self, ...)
end)

print("=== ЖДЕМ ЗАПУСКА СКРИПТА ===")
