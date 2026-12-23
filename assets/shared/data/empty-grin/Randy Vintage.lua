function onCreatePost()
    makeLuaSprite('borderL', 'Randy aspect', 0, 0)
    addLuaSprite('borderL', false)
    setObjectCamera('borderL', 'camOther')
    setProperty("borderL.visible", false)

    if not middlescroll then
        for i = 0, 3 do
            setPropertyFromGroup('strumLineNotes', i, 'x',
                getPropertyFromGroup('strumLineNotes', i, 'x') + 87)
        end


        for i = 4, 7 do
            setPropertyFromGroup('strumLineNotes', i, 'x',
                getPropertyFromGroup('strumLineNotes', i, 'x') - 78)

            setPropertyFromGroup('strumLineNotes', i, 'y',
                getPropertyFromGroup('strumLineNotes', i, 'y') + 0)
        end
    end

    makeAnimatedLuaSprite('Overlay', 'Randy Hilson filter', 100, -25)
    addAnimationByPrefix(
        'Overlay',
        'dance',
        'wow',
        4,
        true
    )

    addLuaSprite('Overlay', true)
    setObjectCamera('Overlay', 'camOther')
    setScrollFactor('Overlay', 0, 0)
    setObjectOrder("Overlay", -1)
    setGraphicSize("Overlay", screenWidth, screenHeight)
    screenCenter("Overlay")
end
