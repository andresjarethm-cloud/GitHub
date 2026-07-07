local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Brainrot PvP Hub",
   LoadingTitle = "Cargando Script...",
   LoadingSubtitle = "by Andres",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "BrainrotConfig",
      FileName = "BigHub"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvite",
      RememberJoins = true
   },
   KeySystem = false
})

-- Pestaña Principal
local Tab = Window:CreateTab("PvP Modos", 4483362458) -- Icono por defecto

-- Botón 1: Killaura / Auto Attack
local KillauraActive = false
local Button1 = Tab:CreateButton({
   Name = "AUTO ATTACK (PvP)",
   Callback = function()
       KillauraActive = not KillauraActive
       if KillauraActive then
           Rayfield:Notify({Title = "Script Activo", Content = "Auto Attack Encendido", Duration = 2})
           
           -- Bucle de ataque
           task.spawn(function()
               while KillauraActive do
                   task.wait(0.1)
                   local localPlayer = game.Players.LocalPlayer
                   local character = localPlayer.Character
                   local tool = character and character:FindFirstChildOfClass("Tool")
                   
                   if tool then
                       tool:Activate()
                   end
               end
           end)
       else
           Rayfield:Notify({Title = "Script Desactivado", Content = "Auto Attack Apagado", Duration = 2})
       end
   end,
})

-- Botón 2: Teleport al jugador más cercano para robar puntos
local Button2 = Tab:CreateButton({
   Name = "TP CLOSEST PLAYER",
   Callback = function()
       local localPlayer = game.Players.LocalPlayer
       local character = localPlayer.Character
       local shortestDistance = math.huge
       local targetPlayer = nil

       for _, player in pairs(game.Players:GetPlayers()) do
           if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
               local distance = (character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
               if distance < shortestDistance then
                   shortestDistance = distance
                   targetPlayer = player
               end
           end
       end

       if targetPlayer and character and character:FindFirstChild("HumanoidRootPart") then
           character.HumanoidRootPart.CFrame = targetPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
           Rayfield:Notify({Title = "Teletransporte", Content = "Te moviste hacia: " .. targetPlayer.Name, Duration = 2})
       end
   end,
})

-- Botón 3: Velocidad rápida (Speed)
local SpeedActive = false
local Button3 = Tab:CreateButton({
   Name = "CARRY SPEED",
   Callback = function()
       local hum = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
       if hum then
           SpeedActive = not SpeedActive
           if SpeedActive then
               hum.WalkSpeed = 32 -- Velocidad aumentada
           else
               hum.WalkSpeed = 16 -- Velocidad normal
           end
       end
   end,
})
