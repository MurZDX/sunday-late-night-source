local flashCount = 0

function onEvent(name, value1, value2)
    if name == "Image Flash" then
        local img = value1
        local time = tonumber(value2)
        
        if img == "" then return end
        if time == nil or time <= 0 then time = 1 end

        flashCount = flashCount + 1
        local tag = 'flashImg' .. flashCount

        makeLuaSprite(tag, img, 0, 0)
        setObjectCamera(tag, 'camOther')
        screenCenter(tag, 'xy')
        addLuaSprite(tag, true)
        
        doTweenAlpha('fade' .. tag, tag, 0, time, 'linear')
    end
end

function onTweenCompleted(tag)
    if string.find(tag, 'fadeflashImg') then
        local spriteTag = string.gsub(tag, 'fade', '')
        removeLuaSprite(spriteTag, true)
    end
end