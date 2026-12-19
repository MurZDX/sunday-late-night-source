local shakeForce = 0.004
local shakeTime = 0.25

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if curStep >= 0 and curStep < 2000 then
        if shakeForce > 0 and shakeTime > 0 then
            cameraShake('camGame', shakeForce, shakeTime)
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if (curStep >= 608 and curStep < 680) or (curStep >= 1200 and curStep < 2000) then
        if shakeForce > 0 and shakeTime > 0 then
            cameraShake('camGame', shakeForce, shakeTime)
        end
    end
end