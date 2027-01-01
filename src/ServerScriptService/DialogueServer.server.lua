--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Config = require(ReplicatedStorage:WaitForChild("DialogueSystem"):WaitForChild("DialogueConfig"))

local npcFolder = Workspace:WaitForChild("NPCs")
local remote = ReplicatedStorage:FindFirstChild("DialogueEvent") or Instance.new("RemoteEvent")
remote.Name = "DialogueEvent"
remote.Parent = ReplicatedStorage

local connected: {[ProximityPrompt]: boolean} = {}

local function connectPrompt(prompt: ProximityPrompt)
    if connected[prompt] then return end
    connected[prompt] = true

    prompt.Triggered:Connect(function(player: Player)
        local dialogueId = prompt:GetAttribute("DialogueId")
        if type(dialogueId) ~= "string" then return end
        local dialogue = Config[dialogueId]
        if type(dialogue) ~= "table" or type(dialogue.Lines) ~= "table" then return end

        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        local part = prompt.Parent
        while part and not part:IsA("BasePart") do
            part = part.Parent
        end
        if not root or not part or not part:IsA("BasePart") then return end
        if (root.Position - part.Position).Magnitude > prompt.MaxActivationDistance + 5 then return end

        -- Send only display-safe fields. Never trust the client with rewards.
        remote:FireClient(player, {
            Title = tostring(dialogue.Title or "Dialogue"),
            Lines = dialogue.Lines,
        })
    end)
end

local function scan(instance: Instance)
    if instance:IsA("ProximityPrompt") then connectPrompt(instance) end
    for _, descendant in instance:GetDescendants() do
        if descendant:IsA("ProximityPrompt") then connectPrompt(descendant) end
    end
end

scan(npcFolder)
npcFolder.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("ProximityPrompt") then connectPrompt(descendant) end
end)
