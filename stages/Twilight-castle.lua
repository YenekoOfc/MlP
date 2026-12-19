function onCreate()
    makeLuaSprite('bg', 'Twilight-castle', -600, -300)
    setScrollFactor('bg', 0.9, 0.9)
    scaleObject('bg', 1.9, 1.9)
    addLuaSprite('bg', false)

    makeLuaSprite('decor', 'Twilight-castle/decor', -650, -200)
    setScrollFactor('decor', 1.0, 1.0)
    scaleObject('decor', 2.5, 2.5)
    addLuaSprite('decor', false)

    if not lowQuality then
        makeAnimatedLuaSprite('twilightBG', 'Twilight-castle/twilight', 100, 150)
        addAnimationByPrefix('twilightBG', 'idle', 'twilight idle', 24, true)
        setScrollFactor('twilightBG', 2.0, 2.0)
        addLuaSprite('twilightBG', false)
    end
end
