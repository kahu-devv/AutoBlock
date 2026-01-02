local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local isProcessing = false

local function notify(text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "System",
            Text = text,
            Duration = duration or 2
        })
    end)
end

local function showBlockDialog(player)
    print("[System] Opening block prompt for " .. player.Name)
    pcall(function()
        StarterGui:SetCore("PromptBlockPlayer", player)
    end)

    -- Optional: Monitor CoreGui for the prompt (for debugging only; cannot interact)
    local coreGui = game:GetService("CoreGui")
    local robloxGui = coreGui:FindFirstChild("RobloxGui")
    if robloxGui then
        print("[System] RobloxGui found. Watch for dynamic prompt instance here.")
    end
end

local function showAllBlockDialogs()
    if isProcessing then return end
    isProcessing = true

    local playersToProcess = {}
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(playersToProcess, player)
        end
    end

    if #playersToProcess == 0 then
        notify("No players to block", 2)
        isProcessing = false
        return
    end

    print("[System] Starting block prompts for " .. #playersToProcess .. " players")
    for i, player in ipairs(playersToProcess) do
        showBlockDialog(player)
        if i < #playersToProcess then
            task.wait(3)  -- Longer delay to allow each prompt to appear and be manually confirmed
        end
    end

    isProcessing = false
    print("[System]")
    notify("Opened)", 3)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.LeftControl then
        task.spawn(showAllBlockDialogs)
    end
end)

print("[System] Ready")
notify("Ready", 2)
