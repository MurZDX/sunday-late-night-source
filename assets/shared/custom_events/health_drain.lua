local drainValue = 0.05
local minHealth = 0.1
local healValue = 0.02

function onEvent(name, value1, value2)
    if name == 'health_drain' then
        local val1 = tonumber(value1)
        local val2 = tonumber(value2)

        if val1 == nil or val1 < 0 then
            drainValue = 0.05
        else
            drainValue = val1
            if drainValue > 0.1 then
                drainValue = 0.1
            end
        end

        if val2 == nil then
            minHealth = 0.1
        else
            minHealth = val2
            if minHealth < 0.01 then
                minHealth = 0.01
            end
        end
    end
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
    local health = getProperty('health')
    
    if isSustainNote == false then
        if health > minHealth then
            if (health - drainValue) <= minHealth then
                setProperty("health", minHealth)
            else
                setProperty('health', health - drainValue)
            end
        end
    end
end

function goodNoteHit(membersIndex, noteData, noteType, isSustainNote)
    local health = getProperty('health')

    if isSustainNote == false then
        if health < 2 then
            if (health + healValue) >= 2 then
                setProperty('health', 2)
            else
                setProperty('health', health + healValue)
            end
        end
    end
end