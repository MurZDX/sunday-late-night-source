function onCreatePost()
    makeLuaSprite('borderL', 'aspect', 0, 0)
    addLuaSprite('borderL', false)
    setObjectCamera('borderL', 'camOther')

    makeAnimatedLuaSprite('Overlay', 'Noise', 0, 0)
    addAnimationByPrefix(
        'Overlay',
        'dance',
        'Noise ',
        24,
        true
    )

    addLuaSprite('Overlay', true)
    setObjectCamera('Overlay', 'camOther')
    setScrollFactor('Overlay', 0, 0)
    scaleObject('Overlay', 2, 2)
end