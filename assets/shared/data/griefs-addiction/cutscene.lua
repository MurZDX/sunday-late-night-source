local allowCountdown = false
local seenCutscene = false

function onStartCountdown()
    if isStoryMode and not seenCutscene and not allowCountdown then
        seenCutscene = true
        startVideo('grief-cutscene', true) 
        return Function_Stop
    end
    return Function_Continue
end
