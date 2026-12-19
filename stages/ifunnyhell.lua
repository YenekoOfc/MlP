local spinnythingy = 0
local ifumode = false
local bopping = false

function onCreatePost()
    precacheImage('legifu')
addCharacterToList('legifu', 'gf');
precacheImage('Molestia Sprites')
addCharacterToList('IFU', 'gf');

end

function onCreate()
makeLuaSprite('abyss','ifunnyhell/abyss', -700, -500)
addLuaSprite('abyss',false)
setLuaSpriteScrollFactor('abyss',0.1,0.1)
scaleObject('abyss', 1.7, 1.7)

makeAnimatedLuaSprite('flames', 'ifunnyhell/FLAMESFLAMESBURNINGFLAMES', -120, 0)
setLuaSpriteScrollFactor('flames',0.4,0.4)
addAnimationByPrefix('flames', 'burning', 'Twiggie Boppin', 24, true)
objectPlayAnimation('flames', 'Twiggie Boppin')
scaleObject('flames', 0.6, 0.6)
setProperty('flames.alpha', 1)
setProperty('flames.color', getColorFromHex ('B192BF'))
addLuaSprite('flames', false)

makeLuaSprite('flycrowave','ifunnyhell/flycrowave', 100, -70)
addLuaSprite('flycrowave',false)
setLuaSpriteScrollFactor('flycrowave',0.4,0.4)
scaleObject('flycrowave', 0.5, 0.5)

makeLuaSprite('darkpillar','ifunnyhell/darkpillar', -520, -430)
setLuaSpriteScrollFactor('darkpillar',0.4,0.4)
scaleObject('darkpillar', 1.5, 1.5)
addLuaSprite('darkpillar',false)

 makeLuaSprite('verynotclosepillars-light','ifunnyhell/farpillar-light',-505,-720)
 setLuaSpriteScrollFactor('verynotclosepillars-light',0.55 ,0.55 )
 scaleObject('verynotclosepillars-light', 1, 1)
 addLuaSprite('verynotclosepillars-light', false)

makeLuaSprite('verynotclosepillars','ifunnyhell/farpillar', -505, 1050)
setLuaSpriteScrollFactor('verynotclosepillars',0.55 ,0.55 )
scaleObject('verynotclosepillars', 1, 1)
addLuaSprite('verynotclosepillars', false)

 makeLuaSprite('lessclosepillars-light','ifunnyhell/midpillar-light', -380, -620)
 setLuaSpriteScrollFactor('lessclosepillars-light',0.75 ,0.75 )
 scaleObject('lessclosepillars-light', 1, 1)
 addLuaSprite('lessclosepillars-light', false)

makeLuaSprite('lessclosepillars','ifunnyhell/midpillar', -380, 1200)
setLuaSpriteScrollFactor('lessclosepillars',0.75 ,0.75 )
scaleObject('lessclosepillars', 1, 1)
addLuaSprite('lessclosepillars', false)

 makeLuaSprite('closepillars-light','ifunnyhell/closepillar-light', -220, -570)
 setLuaSpriteScrollFactor('closepillars-light',1 ,1 )
 scaleObject('closepillars-light', 1, 1)
 addLuaSprite('closepillars-light', false)

makeLuaSprite('closepillars','ifunnyhell/closepillar', -220, 1300)
setLuaSpriteScrollFactor('closepillars',1 ,1 )
scaleObject('closepillars', 1, 1)
addLuaSprite('closepillars', false)

makeLuaSprite('brim','ifunnyhell/brimstone', -1000, -500)
addLuaSprite('brim', true)
setLuaSpriteScrollFactor('brim',0.1,0.1)
scaleObject('brim', 2, 2)

makeLuaSprite('legacy_platform','ifunnyhell/legacy_platform', 1620, 200)
addLuaSprite('legacy_platform',false)
setLuaSpriteScrollFactor('legacy_platform',1,1)
scaleObject('legacy_platform', 1, 1)

setProperty('verynotclosepillars-light.visible',false)
setProperty('lessclosepillars-light.visible',false)
setProperty('closepillars-light.visible',false)

setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'Gotcha')
setPropertyFromClass('GameOverSubstate', 'loopSoundName', 'Lettuce')
setPropertyFromClass('GameOverSubstate', 'endSoundName', 'RightByMySide')

end
function onUpdate()
songPos = getSongPosition()
local currentBeat = (songPos/1000)*(bpm/80)
doTweenX(flycrowaveTweenX, 'flycrowave', 700+1500*math.sin((currentBeat*0.02)*math.pi),0.001)
end
stepHitFuncs = {

    [128] = function()
    doTweenY('backpillarsrise', 'verynotclosepillars', -720, 7, 'linear')
    end,

    [608] = function()
    doTweenY('midpillarsrise', 'lessclosepillars', -620, 7, 'linear')
    end,

    [928] = function()
    doTweenY('frontpillarsrise', 'closepillars', -570, 7, 'linear')
    end,

    [1104] = function()
    ifumode = true
    doTweenY('brimrise', 'brim', -1000, 0.1, 'linear')
    doTweenY('firerise', 'flames', -1000, 0.1, 'linear')
    end,

    [1168] = function()
    bopping = true
    end,

    [2096] = function()
    bopping = false
    end,
}

function onStepHit()
    if stepHitFuncs[curStep] then 
        stepHitFuncs[curStep]() 
    elseif curStep % 2 == 0 and bopping == true then
    triggerEvent('Add Camera Zoom', 0.015, 0.015)
    end 
end

function onBeatHit()
    if curBeat % 2 == 0 then
        addAnimationByPrefix('flames', 'burning', 'Twiggie Boppin', 24, false)
        playAnim('flames','burning')
    end

    if curBeat % 2 == 0 and ifumode == true then
    doTweenX('backpillarbumpx', 'verynotclosepillars-light.scale', 1.1, 0.1, 'quartInOut')
    doTweenY('backpillarbumpy', 'verynotclosepillars-light.scale', 1.1, 0.1, 'quartInOut')
    end
end

function onTweenCompleted(tag)
    if tag == 'backpillarbumpx' then
        doTweenX('midpillarbumpx', 'lessclosepillars-light.scale', 1.1, 0.1, 'quartInOut')
        doTweenY('midpillarbumpy', 'lessclosepillars-light.scale', 1.1, 0.1, 'quartInOut')
        doTweenX('backpillarbumpxback', 'verynotclosepillars-light.scale', 1, 0.1, 'quartInOut')
        doTweenY('backpillarbumpyback', 'verynotclosepillars-light.scale', 1, 0.1, 'quartInOut')
    elseif tag == 'midpillarbumpx' then
        doTweenX('frontpillarbumpx', 'closepillars-light.scale', 1.1, 0.1, 'quartInOut')
        doTweenY('frontpillarbumpy', 'closepillars-light.scale', 1.1, 0.1, 'quartInOut')
        doTweenX('midpillarbumpxback', 'lessclosepillars-light.scale', 1, 0.1, 'quartInOut')
        doTweenY('midpillarbumpyback', 'lessclosepillars-light.scale', 1, 0.1, 'quartInOut')
    elseif tag == 'frontpillarbumpx' then
        doTweenX('frontpillarbumpxback', 'closepillars-light.scale', 1, 0.1, 'quartInOut')
        doTweenY('frontpillarbumpyback', 'closepillars-light.scale', 1, 0.1, 'quartInOut')
    end
end
