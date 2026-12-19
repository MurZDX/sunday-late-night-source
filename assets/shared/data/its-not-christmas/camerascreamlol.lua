local shakeForce = 0.010
local shakeTime = 0.25
local opponentNotesHidden = false
local zoomPhase1Done = false
local zoomPhase2Done = false

local baseZoom = 1
local targetZoom = 1.45
local baseScaleX = 1
local baseScaleY = 1
local stretchScaleX = 1.18
local stretchScaleY = 0.88

local oppCamOffsetX = -360
local oppCamOffsetY =  999   
function getOpponentCamPos()
    local x = getMidpointX('dad') + -150 + oppCamOffsetX
    local y = getMidpointY('dad') - -100 + oppCamOffsetY
    return x, y
end

function onCreatePost()
    baseZoom = getProperty('defaultCamZoom')
    if baseZoom == nil or baseZoom <= 0 then
        baseZoom = 1
    end
    baseScaleX = getProperty('camGame.scale.x')
    baseScaleY = getProperty('camGame.scale.y')
    if baseScaleX == nil or baseScaleX <= 0 then
        baseScaleX = 1
    end
    if baseScaleY == nil or baseScaleY <= 0 then
        baseScaleY = 1
    end
    local charCamX = getProperty('dad.cameraPosition[0]')
    local charCamY = getProperty('dad.cameraPosition[1]')
    if type(charCamX) == 'number' then
        oppCamOffsetX = charCamX
    end
    if type(charCamY) == 'number' then
        oppCamOffsetY = charCamY
    end
end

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

    if curStep >= 1152 and curStep < 1171 then
        if not zoomPhase1Done then
            zoomPhase1Done = true
            local stepSec = (crochet or 150) * 0.001
            local duration1 = math.max(0.05, (1171 - 1152) * stepSec)
            local camX, camY = getOpponentCamPos()
            setProperty('isCameraOnForcedPos', true)
            triggerEvent('Camera Follow Pos', tostring(camX), tostring(camY))
            doTweenZoom('camZoomSlowToFast', 'camGame', baseZoom + ((targetZoom - baseZoom) * 0.65), duration1, 'expoIn')
        end
    elseif curStep >= 1171 and curStep < 1183 then
        if not zoomPhase2Done then
            zoomPhase2Done = true
            local stepSec = (crochet or 150) * 0.001
            local duration2 = math.max(0.05, (1183 - 1171) * stepSec)
            local camX, camY = getOpponentCamPos()
            setProperty('isCameraOnForcedPos', true)
            triggerEvent('Camera Follow Pos', tostring(camX), tostring(camY))
            doTweenZoom('camZoomFullOpp', 'camGame', targetZoom, duration2, 'expoOut')
            doTweenX('camGameStretchX', 'camGame.scale', baseScaleX * stretchScaleX, duration2, 'expoOut')
            doTweenY('camGameStretchY', 'camGame.scale', baseScaleY * stretchScaleY, duration2, 'expoOut')
        end
    elseif curStep >= 1183 then
        if zoomPhase1Done or zoomPhase2Done then
            zoomPhase1Done = false
            zoomPhase2Done = false
            setProperty('isCameraOnForcedPos', false)
            triggerEvent('Camera Follow Pos', '', '')
            cancelTween('camZoomSlowToFast')
            cancelTween('camZoomFullOpp')
            cancelTween('camGameStretchX')
            cancelTween('camGameStretchY')
            doTweenZoom('camZoomReset', 'camGame', baseZoom, 0.25, 'cubeOut')
            doTweenX('camGameResetX', 'camGame.scale', baseScaleX, 0.25, 'cubeOut')
            doTweenY('camGameResetY', 'camGame.scale', baseScaleY, 0.25, 'cubeOut')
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