function onCreatePost()
    makeLuaSprite('dark_bg_overlay', '', -1000, -1000)
    makeGraphic('dark_bg_overlay', 4000, 4000, '000000')
    setScrollFactor('dark_bg_overlay', 0, 0)
    setProperty('dark_bg_overlay.alpha', 0)
    setObjectOrder('dark_bg_overlay', getObjectOrder('gfGroup') - 1)
    addLuaSprite('dark_bg_overlay', false)
end

function onEvent(name, value1, value2)
    if name == "Darken Background" then
        local val = tonumber(value1)
        if val == nil then 
            val = 0.5 
        end
        setProperty('dark_bg_overlay.alpha', val)
    end
end