--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local remote = ReplicatedStorage:WaitForChild("DialogueEvent") :: RemoteEvent

local gui = Instance.new("ScreenGui")
gui.Name = "DialogueGui"
gui.ResetOnSpawn = false
gui.Enabled = false
gui.Parent = playerGui

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(520, 190)
panel.Position = UDim2.new(0.5, -260, 1, -220)
panel.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
panel.BorderSizePixel = 0
panel.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -24, 0, 34)
title.Position = UDim2.fromOffset(12, 8)
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left
title.TextColor3 = Color3.fromRGB(255, 220, 130)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = panel

local body = Instance.new("TextLabel")
body.Size = UDim2.new(1, -24, 0, 80)
body.Position = UDim2.fromOffset(12, 48)
body.BackgroundTransparency = 1
body.TextXAlignment = Enum.TextXAlignment.Left
body.TextYAlignment = Enum.TextYAlignment.Top
body.TextWrapped = true
body.TextColor3 = Color3.new(1, 1, 1)
body.TextSize = 17
body.Font = Enum.Font.Gotham
body.Parent = panel

local nextButton = Instance.new("TextButton")
nextButton.Size = UDim2.fromOffset(110, 34)
nextButton.Position = UDim2.new(1, -238, 1, -44)
nextButton.Text = "Next"
nextButton.Font = Enum.Font.GothamBold
nextButton.TextSize = 14
nextButton.Parent = panel

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(110, 34)
closeButton.Position = UDim2.new(1, -120, 1, -44)
closeButton.Text = "Close"
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 14
closeButton.Parent = panel

local lines: {string} = {}
local index = 1

local function closeDialogue()
    gui.Enabled = false
    lines = {}
    index = 1
end

local function renderLine()
    if #lines == 0 then closeDialogue(); return end
    body.Text = lines[index]
    nextButton.Text = index >= #lines and "Finish" or "Next"
end

nextButton.Activated:Connect(function()
    if index < #lines then
        index += 1
        renderLine()
    else
        closeDialogue()
    end
end)
closeButton.Activated:Connect(closeDialogue)

remote.OnClientEvent:Connect(function(dialogue)
    if type(dialogue) ~= "table" or type(dialogue.Lines) ~= "table" then return end
    title.Text = tostring(dialogue.Title or "Dialogue")
    lines = {}
    for _, line in ipairs(dialogue.Lines) do
        if type(line) == "string" then table.insert(lines, line) end
    end
    index = 1
    gui.Enabled = true
    renderLine()
end)
