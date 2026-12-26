local storage = game:GetService("ReplicatedStorage")
local rs = storage:WaitForChild("_RetroStudio")
local editor = rs.Remotes.ScriptEditor
local scriptservice = require(rs.ScriptService)

local target = game:GetService("ServerScriptService"):WaitForChild("YOUR SCRIPT HERE") -- The target script! Change this.
local amount = 4000 -- This determines how many sections are made and how much you want it to lag!

local data = scriptservice.loadScript(target:GetAttribute("VisualSource"))
if type(data) ~= "table" then
	warn(data)
	return
end

local low = Vector2.zero
local high = Vector2.zero
for _, block in data.Blocks do
	low = low:Min(block.VisualPosition)
	high = high:Max(block.VisualPosition)
end
low -= Vector2.new(1000, 1000)
high += Vector2.new(1000, 1000)

for i = 1, amount do
	table.insert(data.Comments, {
		Name = "hashed lulz", -- comment message (if u wanna change it)
		Position = Vector2.new(math.random(low.X // 1, high.X // 1), math.random(low.Y // 1, high.Y // 1)),
		Size = Vector2.new(math.random(5000, 5000), math.random(5000, 5000)),
		Color = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255)),
	})
end

editor.GetScriptEditor:InvokeServer(target)
editor.OpenScript:InvokeServer(target)
editor.ScriptSaveRequested:InvokeServer({
	Editor = data.Editor,
	Blocks = data.Blocks,
	Object = target,
	Comments = data.Comments,
})
editor.CloseScript:InvokeServer(target)
print("shitted the hash")
