local canStop = true
local mainSec = 3

function onEndSong()
    if canStop then
        makeLuaText("finish", "To be continued...", 0, 0, 0)
        addLuaText("finish")
        setObjectCamera("finish", "other")
        screenCenter("finish")
        runTimer("change", mainSec)
        canStop = false
        return Function_Stop
    end
end

function alrUnlockedFreeplay()
    return getPropertyFromClass("flixel.FlxG", "save.data.unlockedFreeplay") == true
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == "change" then
        if not alrUnlockedFreeplay() then
            doTweenAlpha("textBye1", "finish", 0, 2)
            runTimer("changeText", mainSec)
        else
            doTweenAlpha("textBye2", "finish", 0, 2)
        end
    end

    if tag == "changeText" then
        doTweenAlpha("textGo1", "finish", 1, 2)
        setTextString("finish", "You unlocked something special on main menu!")
        updateHitbox("finish")
        screenCenter("finish")
        runTimer("endMyShit", mainSec)
    end

    if tag == "endMyShit" then
        doTweenAlpha("textBye2", "finish", 0, 2)
    end
end

function onTweenCompleted(tag)
    if tag == "textBye2" then
        endSong()
    end
end
