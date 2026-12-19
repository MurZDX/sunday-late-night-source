local isShaking = false
local shakeIntensity = 0
local offsetX = 0
local offsetY = 0

local savedOpponentX = {}
local savedOpponentY = {}
local savedPlayerX = {}
local savedPlayerY = {}
local positionsSaved = false

function onEvent(name, value1, value2)
    if name == 'Note Shake' then
        if not positionsSaved then
            for i = 0, 3 do
                savedOpponentX[i] = getPropertyFromGroup('opponentStrums', i, 'x')
                savedOpponentY[i] = getPropertyFromGroup('opponentStrums', i, 'y')
                savedPlayerX[i] = getPropertyFromGroup('playerStrums', i, 'x')
                savedPlayerY[i] = getPropertyFromGroup('playerStrums', i, 'y')
            end
            positionsSaved = true
        end

        if string.lower(value1) == 'start' then
            isShaking = true
            local splitValues = stringSplit(value2, ',')
            
            shakeIntensity = tonumber(splitValues[1])
            if shakeIntensity == nil then shakeIntensity = 5 end
            
            offsetX = tonumber(splitValues[2])
            if offsetX == nil then offsetX = 0 end
            
            offsetY = tonumber(splitValues[3])
            if offsetY == nil then offsetY = 0 end
            
        elseif string.lower(value1) == 'stop' then
            isShaking = false
            for i = 0, 3 do
                setPropertyFromGroup('opponentStrums', i, 'x', savedOpponentX[i])
                setPropertyFromGroup('opponentStrums', i, 'y', savedOpponentY[i])
                setPropertyFromGroup('playerStrums', i, 'x', savedPlayerX[i])
                setPropertyFromGroup('playerStrums', i, 'y', savedPlayerY[i])
            end
        end
    end
end

function onUpdatePost(elapsed)
    if isShaking then
        for i = 0, 3 do
            setPropertyFromGroup('opponentStrums', i, 'x', savedOpponentX[i] + offsetX + getRandomFloat(-shakeIntensity, shakeIntensity))
            setPropertyFromGroup('opponentStrums', i, 'y', savedOpponentY[i] + offsetY + getRandomFloat(-shakeIntensity, shakeIntensity))
            setPropertyFromGroup('playerStrums', i, 'x', savedPlayerX[i] + offsetX + getRandomFloat(-shakeIntensity, shakeIntensity))
            setPropertyFromGroup('playerStrums', i, 'y', savedPlayerY[i] + offsetY + getRandomFloat(-shakeIntensity, shakeIntensity))
        end
    end
end