--!strict
--[[
	Built-in unit test harness (ServerStorage.UnitTest).
	Usage: require(ServerStorage.UnitTest.RunUnitTest)(filter, timeout)
]]

local ServerStorage = game:GetService("ServerStorage")

local function fmt(v: any): string
	if type(v) == "string" then
		return string.format("%q", v)
	end
	return tostring(v)
end

local expect = {}

function expect.equal(actual: any, expected: any)
	if actual ~= expected then
		error(string.format("expected %s, got %s", fmt(expected), fmt(actual)), 2)
	end
end

function expect.truthy(value: any)
	if not value then
		error(string.format("expected truthy, got %s", fmt(value)), 2)
	end
end

function expect.falsy(value: any)
	if value then
		error(string.format("expected falsy, got %s", fmt(value)), 2)
	end
end

function expect.near(actual: number, expected: number, tolerance: number?)
	local tol = tolerance or 1e-6
	if type(actual) ~= "number" or math.abs(actual - expected) > tol then
		error(string.format("expected %s within %s of %s", fmt(actual), fmt(tol), fmt(expected)), 2)
	end
end

function expect.throws(fn: () -> ())
	local ok, err = pcall(fn)
	if ok then
		error("expected the function to throw, but it returned normally", 2)
	end
	return err
end

function expect.deepEqual(actual: any, expected: any)
	local function eq(a: any, b: any): boolean
		if a == b then
			return true
		end
		if type(a) ~= "table" or type(b) ~= "table" then
			return false
		end
		for k, v in pairs(a) do
			if not eq(v, b[k]) then
				return false
			end
		end
		for k in pairs(b) do
			if a[k] == nil then
				return false
			end
		end
		return true
	end
	if not eq(actual, expected) then
		error("tables are not deeply equal", 2)
	end
end

local function runOne(fn: () -> (), timeout: number): (string, number, string?)
	local done, ok, err = false, false, nil :: any
	local cpuStart = os.clock()
	task.spawn(function()
		ok, err = pcall(fn)
		done = true
	end)
	local waited = 0
	while not done and waited < timeout do
		waited += task.wait()
	end
	local elapsed = if waited > 0 then waited else (os.clock() - cpuStart)
	if not done then
		return "timeout", elapsed, string.format("exceeded %.1fs", timeout)
	elseif ok then
		return "pass", elapsed, nil
	else
		return "fail", elapsed, tostring(err)
	end
end

return function(filter: string?, timeout: number?)
	local caseTimeout = timeout or 5
	local totals = { run = 0, passed = 0, failed = 0 }
	local sessionStart = os.clock()
	local unitTest = ServerStorage:FindFirstChild("UnitTest")
	assert(unitTest, "ServerStorage.UnitTest missing")
	local casesFolder = unitTest:FindFirstChild("Cases")
	assert(casesFolder, "ServerStorage.UnitTest.Cases missing")

	for _, module in ipairs(casesFolder:GetDescendants()) do
		if module:IsA("ModuleScript") and (filter == nil or string.find(module.Name, filter, 1, true)) then
			local okRequire, caseFn = pcall(require, module)
			if not okRequire or type(caseFn) ~= "function" then
				totals.run += 1
				totals.failed += 1
				warn(string.format("[FAIL] %s | case did not return a function: %s", module.Name, tostring(caseFn)))
			else
				local t = { expect = expect }
				function t.test(name: string, fn: () -> ())
					totals.run += 1
					local status, elapsed, message = runOne(fn, caseTimeout)
					if status == "pass" then
						totals.passed += 1
						print(string.format("[PASS] %s > %s (%.3fs)", module.Name, name, elapsed))
					else
						totals.failed += 1
						warn(
							string.format(
								"[%s] %s > %s (%.3fs) | %s",
								string.upper(status),
								module.Name,
								name,
								elapsed,
								tostring(message)
							)
						)
					end
				end
				local okRun, runErr = pcall(caseFn, t)
				if not okRun then
					totals.run += 1
					totals.failed += 1
					warn(string.format("[FAIL] %s | error while building cases: %s", module.Name, tostring(runErr)))
				end
			end
		end
	end

	print(
		string.format(
			"[SUMMARY] %d run, %d passed, %d failed, %.3fs",
			totals.run,
			totals.passed,
			totals.failed,
			os.clock() - sessionStart
		)
	)
	return totals
end
