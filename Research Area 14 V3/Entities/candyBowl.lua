-- made by cmperaino1213 :heart:
-- First attempt at an entity script :D
-- Candy Bowl Entity (no classification yet)

local resetTimer = 60

local playersInteracted = {}
local playerData = {}

local function chooseCandy(player)
local candy = math.random(1, 50)
local currentHealth = getPlayerMaxHealth(player)
local newHealth = currentHealth
local team = getTeam(player)
playerData[player].candyEaten = playerData[player].candyEaten + 1

    if team ~= "Actor" then
        if playerData[player].candyEaten >= 12 then
            kill(player)
            return
        end

        if candy >= 1 and candy <= 11 then
            if currentHealth < 200 then
                newHealth = currentHealth + 25
            else
                newHealth = 200
            end
            setPlayerMaxHealth(player, newHealth)
        elseif candy >= 24 and candy <= 27 then
            runCommand("scale " .. player .. " 1 1 1 1.25")
        elseif candy >= 28 and candy <= 29  then
            runCommand("run stopsounds " .. player .. " & playsound " .. player .. " 9045766377 yes 0.5 ")
        elseif candy == 30 then
            if currentHealth < 400 then    
                setPlayerMaxHealth(player, 400)
                task.wait(0.25)
                heal(player)
            end
            runCommand("run delay 120 maxHealth " .. player .. " 100")
        elseif candy >= 31 and candy <= 35 then
            runCommand("skin " .. player .. " 140 173 143")
        elseif candy >= 36 and candy <= 49 then
            damage(player, 25)
        elseif candy >= 50 then
            kill(player)
        end
    end
end

event("interaction", function(data)
local player = data.Value[1]
local part = data.Value[2]

    if part == "candyPart" then
    if playerData[player] == nil then 
            playerData[player] = {
            candyEaten = 0,
            cooldown = 0
        }
    end
    table.insert(playersInteracted, player)
        if playerData[player].cooldown <= 0 then
        chooseCandy(player)
        playerData[player].cooldown = 4
        end
    end
end)

while true do
    resetTimer = resetTimer - 2
    for _, player in pairs(playersInteracted) do
        playerData[player].cooldown = playerData[player].cooldown - 2
        if resetTimer <= 0 then
            playerData[player].candyEaten = 0
            resetTimer = 60
        end
    end
    task.wait(1)
end