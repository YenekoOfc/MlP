function onCreate()
    precacheImage('characters/Survivor Fluttershy Laments')
    precacheImage('characters/Survivor Dash Laments')
    precacheImage('characters/Survivor_Sweetie')
    precacheImage('characters/Scootie_Survivor')
    precacheImage('characters/Survivor Twilight Laments')
end

function onCreatePost()
local resetColor = 'ffffff'
local pinkiepieColor = 'f3b6cf'
local applejackColor = 'ffc261'
local applebloomColor = 'f4f49b'
local rarityColor = '5e4fa2'
local twilightsparkleColor = 'b689c8'
--setProperty('boyfriend.color', getColorFromHex(pinkiepieColor)) -- sets them the shade of pink but not fully pink

makeAnimatedLuaSprite('flutters', 'characters/Survivor Fluttershy Laments', getProperty('dad.x') + 100, getProperty('dad.y') + 25);
    addAnimationByPrefix('flutters', 'Idle', 'Survivor Fluttershy Idle', 13, true);
    setProperty('flutters.flipX', false)
    --setProperty('flutters.visible', false)
    setProperty('flutters.alpha', 0)
    scaleObject('flutters', 0.7, 0.7);
    addLuaSprite('flutters', false);

makeAnimatedLuaSprite('rainbow', 'characters/Survivor Dash Laments', getProperty('dad.x') + 100, getProperty('dad.y') + 0);
    addAnimationByPrefix('rainbow', 'Idle', 'Survivor Dash Idle', 13, true);
    setProperty('rainbow.flipX', false)
    --setProperty('rainbow.visible', false)
    setProperty('rainbow.alpha', 0)
    scaleObject('rainbow', 0.3, 0.3);
    addLuaSprite('rainbow', false);

makeAnimatedLuaSprite('sweetie', 'characters/Survivor_Sweetie', getProperty('dad.x') + 100, getProperty('dad.y') + 100);
    addAnimationByPrefix('sweetie', 'Idle', 'Survivor Sweetie Idle', 13, true);
    setProperty('sweetie.flipX', false)
    --setProperty('sweetie.visible', false)
    setProperty('sweetie.alpha', 0)
    scaleObject('sweetie', 0.7, 0.7);
    addLuaSprite('sweetie', false);

makeAnimatedLuaSprite('scootie', 'characters/Scootie_Survivor', getProperty('dad.x') + 250, getProperty('dad.y') + 300);
    addAnimationByPrefix('scootie', 'Idle', 'Scoot Idle', 24, true);
    setProperty('scootie.flipX', false)
    --setProperty('scootie.visible', false)
    setProperty('scootie.alpha', 0)
    scaleObject('scootie', 1, 1);
    addLuaSprite('scootie', false);
end

function onStepHit()
if curStep == 1296 then -- fluttershy appears
triggerEvent('Black effect', '0.5')
setProperty('flutters.alpha', 0.5)
setProperty('Peter.alpha', 0.5)
setProperty('ClevelandRara.alpha', 0.5)
setProperty('gf.alpha', 0.5)
doTweenColor('2000c', 'C2', 'FDF6AF', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.1, 'quadInOut')
doTweenColor('2500c', 'speed', 'FDF6AF', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.1, 'quadInOut')
doTweenColor('1000c', 'line', 'FDF6AF', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.1, 'quadInOut')
triggerEvent('GBG', 'on' , '')

elseif curStep == 1304 then
triggerEvent('Black effect', '0.5')
setProperty('flutters.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('ClevelandRara.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('C2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('line.alpha', 0)

elseif curStep == 1328 then -- rainbowdash appears
triggerEvent('Black effect', '0.5')
setProperty('rainbow.alpha', 0.5)
setProperty('Peter.alpha', 0.5)
setProperty('ClevelandRara.alpha', 0.5)
setProperty('gf.alpha', 0.5)
doTweenColor('2000c', 'C2', '9EDBF9', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.1, 'quadInOut')
doTweenColor('2500c', 'speed', '9EDBF9', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.1, 'quadInOut')
doTweenColor('1000c', 'line', '9EDBF9', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.1, 'quadInOut')
triggerEvent('GBG', 'on' , '')

elseif curStep == 1336 then
triggerEvent('Black effect', '0.5')
setProperty('rainbow.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('ClevelandRara.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('C2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('line.alpha', 0)

elseif curStep == 1360 then -- sweetiebelle appears
triggerEvent('Black effect', '0.5')
setProperty('sweetie.alpha', 0.5)
setProperty('Peter.alpha', 0.5)
setProperty('ClevelandRara.alpha', 0.5)
setProperty('gf.alpha', 0.5)
doTweenColor('2000c', 'C2', 'B28DC0', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.1, 'quadInOut')
doTweenColor('2500c', 'speed', 'B28DC0', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.1, 'quadInOut')
doTweenColor('1000c', 'line', 'B28DC0', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.1, 'quadInOut')
triggerEvent('GBG', 'on' , '')

elseif curStep == 1368 then
triggerEvent('Black effect', '0.5')
setProperty('sweetie.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('ClevelandRara.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('C2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('line.alpha', 0)

elseif curStep == 1392 then -- scootaloo appears
triggerEvent('Black effect', '0.5')
setProperty('scootie.alpha', 0.5)
setProperty('Peter.alpha', 0.5)
setProperty('ClevelandRara.alpha', 0.5)
setProperty('gf.alpha', 0.5)
doTweenColor('2000c', 'C2', 'FBBA64', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.1, 'quadInOut')
doTweenColor('2500c', 'speed', 'FBBA64', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.1, 'quadInOut')
doTweenColor('1000c', 'line', 'FBBA64', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.1, 'quadInOut')
triggerEvent('GBG', 'on' , '')

elseif curStep == 1400 then
triggerEvent('Black effect', '0.5')
setProperty('scootie.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('ClevelandRara.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('C2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('line.alpha', 0)

elseif curStep == 1408 then
removeLuaSprite('flutters', true)
removeLuaSprite('rainbow', true)
removeLuaSprite('sweetie', true)
removeLuaSprite('scootie', true)
end
end

-- these codes can set any of the sprites of your choice a certain color by this event command
function rgbToHex(array)
    return (array[1] * 65536) + (array[2] * 256) + array[3]
end

function onEvent(n,v1,v2)
    if n == 'GBG' then
        if v1 == 'on' then
			setProperty("boyfriend.colorTransform.color", 0xf3b6cf)
            setProperty("gf.colorTransform.color", 0xffc261)
            setProperty("dad.colorTransform.color", 0xb689c8)
            setProperty("Peter.colorTransform.color", 0xf4f49b)
            setProperty("ClevelandRara.colorTransform.color", 0x5e4fa2)
            setProperty("quagmirecool.colorTransform.color", 0xf3b6cf)
            -- extra sprites
            setProperty("flutters.colorTransform.color", 0xfdf6af)
            setProperty("rainbow.colorTransform.color", 0x9edbf9)
            setProperty("sweetie.colorTransform.color", 0xb28dc0)
            setProperty("scootie.colorTransform.color", 0xfbba64)

        elseif v1 == 'off' then
        	resetColor('boyfriend')
            resetColor('gf')
            resetColor('dad')
            resetColor('Peter')
            resetColor('ClevelandRara')
            resetColor('quagmirecool')
            -- extra sprites
            resetColor('flutters')
            resetColor('rainbow')
            resetColor('sweetie')
            resetColor('scootie')
        end
    end
end

function resetColor(spr)
setProperty(spr..".colorTransform", nil)
local oa = getProperty(spr..".alpha")
setProperty(spr..".alpha", 0)
setProperty(spr..".alpha", oa)
end