local shakeForce = 0.004
local shakeTime = 0.25
local customHealthDrain = false

function onStepHit()
    if curStep == 884 then
        cameraShake('camGame', shakeForce, 999999)
        customHealthDrain = true
    elseif curStep == 1407 then
        cameraShake('camGame', 0, 0)
        customHealthDrain = false
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if customHealthDrain then
        if not isSustainNote then
            setHealth(getHealth() - 0.023)
        else
            setHealth(getHealth() - 0.004)
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if customHealthDrain then
        if not isSustainNote then
            setHealth(getHealth() + 0.023)
        else
            setHealth(getHealth() + 0.004)
        end
    end
end