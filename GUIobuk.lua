for _, gui in ipairs(game.Players.LocalPlayer.PlayerGui:GetDescendants()) do
    if gui:IsA("ScreenGui") then gui.Enabled = true end
    if gui:IsA("GuiObject") then gui.Visible = true end
end
