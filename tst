if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
	local oldNc
	oldNc = hookmetamethod(game, "__namecall", function(self, ...)
		local method = getnamecallmethod()
		if typeof(self) == "Instance" and (method == "InvokeServer" or method == "FireServer") then
			local n = tostring(self.Name or "")
			if n == "Booths_CreateListing" or n == "Booths_RemoveListing" then
				local args = { ... }
				local ok, r1, r2 = pcall(oldNc, self, ...)
				local sArgs = {}
				for i, a in ipairs(args) do sArgs[i] = tostring(a) end
				print("[" .. n .. "]", "ok=", ok, "args=", table.concat(sArgs, ", "), "ret1=", tostring(r1), "ret2=", tostring(r2))
				return r1, r2
			end
		end
		return oldNc(self, ...)
	end)
	print("Namecall hook active")
else
	print("hookmetamethod unavailable")
end
