-- // SETTINGS
local NEW_RARITY = "OG"
local COLOR = Color3.fromRGB(255, 215, 0)

-- // Function to modify billboard text
local function updateBillboard(obj)
    if obj:IsA("TextLabel") and obj.Parent:IsA("BillboardGui") then
        local text = obj.Text:lower()

        if text == "common" or text == "rare" or text == "epic" or text == "legendary" then
            obj.Text = NEW_RARITY
            obj.TextColor3 = COLOR
            obj.TextStrokeTransparency = 0 -- makes it pop more
        end
    end
end

-- // Apply to existing objects
for _, v in pairs(game:GetDescendants()) do
    pcall(updateBillboard, v)
end

-- // Apply to new ones (important for blocks spawning)
game.DescendantAdded:Connect(function(v)
    task.wait(0.05)
    pcall(updateBillboard, v)
end)

print("OG Billboard rarity loaded")