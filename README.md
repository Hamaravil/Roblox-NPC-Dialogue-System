# Roblox NPC Dialogue System

A simple proximity-prompt dialogue framework. The server validates that the player is close to the NPC before sending dialogue text to that player's client. The client creates a basic dialogue window with Next and Close controls.

## Install

1. In `ReplicatedStorage`, create a folder named `DialogueSystem` and put `DialogueConfig.lua` inside as a **ModuleScript**.
2. Put `DialogueServer.server.lua` in `ServerScriptService` as a **Script**.
3. Put `DialogueClient.client.lua` in `StarterPlayer → StarterPlayerScripts` as a **LocalScript**.
4. In `Workspace`, create a folder named `NPCs`.
5. Put each NPC Model inside `Workspace/NPCs`. Add a `ProximityPrompt` under its `HumanoidRootPart` (or another BasePart), and set the prompt Attribute `DialogueId` to a key from `DialogueConfig.lua`, such as `VillageGuide`.

## Add a dialogue

Edit `DialogueConfig.lua` and add a new key with a `Title` and a `Lines` array. Use the same key as the NPC prompt's `DialogueId` attribute.

## Security

The server checks the prompt's distance and chooses the dialogue. The client only displays text; it cannot grant items or currency. When adding choices or rewards, send the selected choice back to the server and validate the dialogue state, distance, choice ID, and reward eligibility on the server before granting anything.
