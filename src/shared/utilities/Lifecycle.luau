--!strict
--[[
	Tracks connections, threads, and instances for deterministic cleanup.
]]

local Lifecycle = {}
Lifecycle.__index = Lifecycle

export type Tracker = typeof(setmetatable(
	{} :: {
		_connections: { RBXScriptConnection },
		_threads: { thread },
		_instances: { Instance },
		_cleaned: boolean,
		_name: string,
	},
	Lifecycle
))

function Lifecycle.new(name: string?): Tracker
	local self = setmetatable({
		_connections = {} :: { RBXScriptConnection },
		_threads = {} :: { thread },
		_instances = {} :: { Instance },
		_cleaned = false,
		_name = name or "Lifecycle",
	}, Lifecycle)
	return self
end

function Lifecycle:GiveConnection(connection: RBXScriptConnection): RBXScriptConnection
	assert(not self._cleaned, self._name .. " already cleaned")
	table.insert(self._connections, connection)
	return connection
end

function Lifecycle:GiveThread(thread: thread): thread
	assert(not self._cleaned, self._name .. " already cleaned")
	table.insert(self._threads, thread)
	return thread
end

function Lifecycle:GiveInstance(instance: Instance): Instance
	assert(not self._cleaned, self._name .. " already cleaned")
	table.insert(self._instances, instance)
	return instance
end

function Lifecycle:Connect(signal: RBXScriptSignal, callback: (...any) -> ()): RBXScriptConnection
	return self:GiveConnection(signal:Connect(callback))
end

function Lifecycle:Spawn(callback: () -> ()): thread
	return self:GiveThread(task.spawn(callback))
end

function Lifecycle:Delay(seconds: number, callback: () -> ()): thread
	return self:GiveThread(task.delay(seconds, callback))
end

function Lifecycle:IsCleaned(): boolean
	return self._cleaned
end

function Lifecycle:Cleanup()
	if self._cleaned then
		return
	end
	self._cleaned = true

	for _, connection in ipairs(self._connections) do
		if connection.Connected then
			connection:Disconnect()
		end
	end
	table.clear(self._connections)

	for _, thread in ipairs(self._threads) do
		local status = coroutine.status(thread)
		if status ~= "dead" then
			pcall(task.cancel, thread)
		end
	end
	table.clear(self._threads)

	for _, instance in ipairs(self._instances) do
		if instance.Parent ~= nil then
			instance:Destroy()
		end
	end
	table.clear(self._instances)
end

return Lifecycle
