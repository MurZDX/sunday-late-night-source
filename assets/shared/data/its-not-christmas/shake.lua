local shakeForce = 0.010
local shakeTime = 0.25
local opponentNotesHidden = false

function onStepHit()
    if curStep >= 896 and curStep < 1183 then
        if not opponentNotesHidden then
            opponentNotesHidden = true
            for i = 0, 3 do
                noteTweenAlpha('oppNoteHide' .. i, i, 0, 0.12, 'cubeOut')
            end
        end
    else
        if opponentNotesHidden then
            opponentNotesHidden = false
            for i = 0, 3 do
                noteTweenAlpha('oppNoteShow' .. i, i, 1, 0.12, 'cubeOut')
            end
        end
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if curStep >= 896 and curStep < 1183 then
        if shakeForce > 0 and shakeTime > 0 then
            cameraShake('camGame', shakeForce, shakeTime)
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)

end
