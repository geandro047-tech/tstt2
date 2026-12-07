local rs = game:GetService("ReplicatedStorage")
local net = rs:FindFirstChild("Network")
local createRem = net and net:FindFirstChild("Booths_CreateListing", true)
local removeRem = net and net:FindFirstChild("Booths_RemoveListing", true)

print("CreateListing:", createRem, createRem and createRem.ClassName)
print("RemoveListing:", removeRem, removeRem and removeRem.ClassName)

if createRem and createRem:IsA("RemoteFunction") and type(hookfunction) == "function" then
	local oldInvoke
	oldInvoke = hookfunction(createRem.InvokeServer, function(self, ...)
		local args = { ... }
		local ok, r1, r2 = pcall(oldInvoke, self, ...)
		print("[CREATE]", "ok=", ok, "args=", table.concat(args, ", "), "ret1=", tostring(r1), "ret2=", tostring(r2))
		return r1, r2
	end)
end

if removeRem and removeRem:IsA("RemoteFunction") and type(hookfunction) == "function" then
	local oldRem
	oldRem = hookfunction(removeRem.InvokeServer, function(self, ...)
		local args = { ... }
		local ok, r1, r2 = pcall(oldRem, self, ...)
		print("[REMOVE]", "ok=", ok, "args=", table.concat(args, ", "), "ret1=", tostring(r1), "ret2=", tostring(r2))
		return r1, r2
	end)
end
