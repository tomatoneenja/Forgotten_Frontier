--!strict
--[[
	Manual Studio entry point. Keep Disabled=true so Play does not auto-run tests.
	Enable this Script and press Play, or invoke RunUnitTest via execute_luau.
]]

local ServerStorage = game:GetService("ServerStorage")

require(ServerStorage.UnitTest.RunUnitTest)()
