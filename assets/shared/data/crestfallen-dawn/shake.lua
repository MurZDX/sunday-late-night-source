local shakeForce = 0.004
local shakeTime = 0.25
local isshaking = false
local bothShaking = false

function onStepHit()
    if curStep == 768 then
        isshaking = true
    elseif curStep == 1216 then
        bothShaking = true
        isshaking = false
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if not isshaking and not bothShaking then
        return
    end

    if shakeForce > 0 and shakeTime > 0 then
        cameraShake('camGame', shakeForce, shakeTime)
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if not bothShaking then
        return
    end

    if shakeForce > 0 and shakeTime > 0 then
        cameraShake('camGame', shakeForce, shakeTime)
    end
end