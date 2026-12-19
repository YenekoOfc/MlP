local allowCountdown = false

beatHitFuncs = {

    [1] = function()
        doTweenAlpha('scoreTxt', 'scoreTxt', 0, 1, 'linear')
        doTweenAlpha('timeTxt', 'timeTxt', 0, 1, 'linear')
        doTweenAlpha('timeBar', 'timeBar', 0, 1, 'linear')
        noteTweenAlpha('dad1', 0, 0, 1, 'linear')
        noteTweenAlpha('dad2', 1, 0, 1, 'linear')
        noteTweenAlpha('dad3', 2, 0, 1, 'linear')
        noteTweenAlpha('dad4', 3, 0, 1, 'linear')
    end,
}
function onCreate()
    setPropertyFromClass("openfl.Lib", "application.window.title", "I know I'm faster than you!")
    end
    function onDestroy()
    setPropertyFromClass("openfl.Lib", "application.window.title", "What...? No... I can't let my friends down")

    end
timer = 5
---when the timer for the cam return to normal state.
tim = 10
--this is the timer for how fast do you want the cam to get back to normal

function onCreatePost()
makeAnimatedLuaSprite('peter2', 'characters/peterrooten', -200, 120);
		addAnimationByPrefix('peter2', 'haha', 'peterrooten unfunnied', 24, false);
setProperty('peter2.alpha', 0)
		scaleObject('peter2', 1, 1);
		addLuaSprite('peter2',false)

setProperty('gf.visible', false)
addCharacterToList('brianrooten', 'dad')
addCharacterToList('briandark', 'dad')
addCharacterToList('stewieduo', 'boyfriend')
addCharacterToList('stewierooten', 'boyfriend')
addCharacterToList('stewiedark', 'boyfriend')
addCharacterToList('loisdark', 'dad')
addCharacterToList('loisdarkblank', 'gf')
setProperty('defaultCamZoom', 0.9)

addLuaScript('custom_events/Black effect')
addLuaScript('data/welcome-home/white effect')

	   makeLuaSprite('did', '', 0, 0);
        makeGraphic('did',5000,3000,'000000')
              setObjectCamera('did', 'hud')
	      addLuaSprite('did', false);

doTweenColor('00', 'boyfriend', '000000', 0.01, 'linear')
setProperty('bedroom.alpha', 0.3)

doTweenAlpha('iconP1', 'iconP1', 0, 0.01, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'linear')

setProperty('boyfriend.colorTransform.greenOffset', 0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)
setProperty('gf.colorTransform.greenOffset', 0)
setProperty('gf.colorTransform.redOffset', 0)
setProperty('gf.colorTransform.blueOffset', 0)
setProperty('Peter.colorTransform.greenOffset', 0)
setProperty('Peter.colorTransform.redOffset', 0)
setProperty('Peter.colorTransform.blueOffset', 0)
setProperty('dad.colorTransform.greenOffset', 0)
setProperty('dad.colorTransform.redOffset', 0)
setProperty('dad.colorTransform.blueOffset', 0)
setProperty('Lois.colorTransform.greenOffset', 0)
setProperty('Lois.colorTransform.redOffset', 0)
setProperty('Lois.colorTransform.blueOffset', 0)
setProperty('CorruptRarity.colorTransform.greenOffset', 0)
setProperty('CorruptRarity.colorTransform.redOffset', 0)
setProperty('CorruptRarity.colorTransform.blueOffset', 0)
end

function onSongStart()
runTimer('get back', timer)
end

function onTimerCompleted(tag, loops, loopsLeft)
	if tag == 'get back' then
doTweenAlpha('dd','did', 0, tim,'linear')
doTweenZoom('cam', 'camGame', 0.9, tim, 'linear')

end
end

nowM = false

function onMoveCamera(focus)


if nowM == true then
	if focus == 'boyfriend' then
doTweenZoom('cam', 'camGame', 1.4, 0.5, 'linear')
setProperty('defaultCamZoom', 1.4)
	elseif focus == 'dad' or 'gf' then
doTweenZoom('cam2', 'camGame', 0.9, 0.5, 'linear')
setProperty('defaultCamZoom', 0.9)
end
end
end

cutscene = false
unzoomyoufuckingdickhead = false
camspeed = 0.5
function onUpdate()
if unzoomyoufuckingdickhead then
setProperty('defaultCamZoom', 0.6)
end
setProperty('cameraSpeed', camspeed)
if cutscene == 1 then
setProperty('camFollow.x', 1000)
setProperty('camFollow.y', 500)
elseif cutscene == 2 then
setProperty('camFollow.x', 650)
setProperty('camFollow.y', 390)
elseif cutscene == ptr then
setProperty('camFollow.x', -100)
setProperty('camFollow.y', 500)
end
end


function onStepHit()
if curStep == 272 then
Beat = true
nowM = true
cameraFlash('camOther', 'ffffff', 1, true)
removeLuaSprite('bedroom', true)
setProperty('boyfriend.colorTransform.greenOffset', 255)
setProperty('boyfriend.colorTransform.redOffset', 255)
setProperty('boyfriend.colorTransform.blueOffset', 255)
setProperty('dad.colorTransform.greenOffset', 255)
setProperty('dad.colorTransform.redOffset', 255)
setProperty('dad.colorTransform.blueOffset', 255)

elseif curStep == 464 then
Beat = false
setProperty('dad.visible', false)
setProperty('boyfriend.visible', false)
--doTweenAlpha('Black', 'Black', 0, 0.5, 'linear')
--doTweenAlpha('camo', 'camHUD', 0, 0.5, 'quadInOut')

noteTweenAlpha('dad1', 0, 0, 0.5, 'linear')
noteTweenAlpha('dad2', 1, 0, 0.5, 'linear')
noteTweenAlpha('dad3', 2, 0, 0.5, 'linear')
noteTweenAlpha('dad4', 3, 0, 0.5, 'linear')
noteTweenAlpha('bf1', 4, 0, 0.5, 'linear')
noteTweenAlpha('bf2', 5, 0, 0.5, 'linear')
noteTweenAlpha('bf3', 6, 0, 0.5, 'linear')
noteTweenAlpha('bf4', 7, 0, 0.5, 'linear')

setProperty('boyfriend.colorTransform.greenOffset', 0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)
setProperty('dad.colorTransform.greenOffset', 0)
setProperty('dad.colorTransform.redOffset', 0)
setProperty('dad.colorTransform.blueOffset', 0)

elseif curStep == 696 then
--doTweenAlpha('Black', 'Black', 0.5, 0.5, 'linear')
--doTweenAlpha('camo', 'camHUD', 0.5, 0.5, 'quadInOut')
noteTweenAlpha('dad1', 0, 0.5, 0.5, 'linear')
noteTweenAlpha('dad2', 1, 0.5, 0.5, 'linear')
noteTweenAlpha('dad3', 2, 0.5, 0.5, 'linear')
noteTweenAlpha('dad4', 3, 0.5, 0.5, 'linear')

elseif curStep == 768 then
Beat = true
cameraFlash('camOther', 'ffffff', 1, true)
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Change Character', 'boyfriend', 'stewierooten')
doTweenAlpha('camo', 'camHUD', 1, 0.1, 'quadInOut')
doTweenZoom('cam2', 'camGame', 0.9, 0.1, 'linear')
setProperty('defaultCamZoom', 0.9)
setProperty('did.alpha', 0)
setProperty('Black.alpha', 0)
setProperty('dad.visible', true)
setProperty('boyfriend.visible', true)
setProperty('bedroom.visible', false)
setProperty('stuff.alpha', 1)
setProperty('bg2_Anm.visible', true)
setProperty('gf.visible', true)
camspeed = 1
doTweenAlpha('iconP1', 'iconP1', 1, 0.1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.1, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.1, 'linear')
if not middlescroll then
noteTweenAlpha('dad1', 0, 1, 0.1, 'linear')
noteTweenAlpha('dad2', 1, 1, 0.1, 'linear')
noteTweenAlpha('dad3', 2, 1, 0.1, 'linear')
noteTweenAlpha('dad4', 3, 1, 0.1, 'linear')
noteTweenAlpha('bf1', 4, 1, 0.1, 'linear')
noteTweenAlpha('bf2', 5, 1, 0.1, 'linear')
noteTweenAlpha('bf3', 6, 1, 0.1, 'linear')
noteTweenAlpha('bf4', 7, 1, 0.1, 'linear')
else
noteTweenAlpha('bf1', 4, 1, 0.1, 'linear')
noteTweenAlpha('bf2', 5, 1, 0.1, 'linear')
noteTweenAlpha('bf3', 6, 1, 0.1, 'linear')
noteTweenAlpha('bf4', 7, 1, 0.1, 'linear')
end

elseif curStep == 888 then
cameraShake('camGame', 0.01, 0.5)

elseif curStep == 892 then
cameraShake('camGame', 0.025, 0.5)

elseif curStep == 896 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Lois.alpha', 1)

elseif curStep == 1024 then
Beat = false
cameraFlash('camOther', 'ffffff', 1, true)
doTweenColor('ojete', 'Lois', '000000', 0.01, 'quadInOut')
doTweenColor('wuka', 'dad', '000000', 0.01, 'quadInOut')
doTweenColor('afp', 'Peter', '000000', 0.01, 'quadInOut')
setProperty('white.visible', true)
setProperty('bg2_Anm.visible', false)
setProperty('stuff.visible', false)
setProperty('Peter.visible', false)
setProperty('defaultCamZoom', 0.9)
cutscene = false
triggerEvent('Change Character', 'bf', 'stewiedark')
doTweenAlpha('ap93', 'dad', 0, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')
doTweenAlpha('ap', 'Peter', 0, 0.01, 'quadInOut')
camspeed = 0.3
doTweenAlpha('iconP1', 'iconP1', 0, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'quadInOut')

elseif curStep == 1025 then
doTweenColor('ap', 'gf', '000000', 0.01, 'quadInOut')

elseif curStep == 1056 then
doTweenAlpha('Lois', 'Lois', 0, 1, 'quadInOut')

elseif curStep == 1088 then
doTweenAlpha('ap92', 'gf', 0, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')

elseif curStep == 1152 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')

elseif curStep == 1184 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 0, 1, 'quadInOut')
doTweenAlpha('ap92', 'gf', 1, 1, 'quadInOut')

elseif curStep == 1216 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')
doTweenAlpha('ap92', 'gf', 0, 1, 'quadInOut')

elseif curStep == 1248 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('Lois', 'Lois', 1, 1, 'quadInOut')

elseif curStep == 1264 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap92', 'gf', 1, 1, 'quadInOut')

elseif curStep == 1276 then
setProperty('Peter.visible', true)
doTweenAlpha('ap', 'Peter', 1, 15, 'linear')
doTweenAlpha('ap92', 'gf', 0, 15, 'linear')

elseif curStep == 1280 then
Beat2 = true
nowM = false
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('Lois', 'Lois', 0, 1, 'quadInOut')
--setProperty('defaultCamZoom', 0.5)

elseif curStep == 1400 then
setProperty('gf.visible', false)
triggerEvent('Play Animation', 'shock', 'bf')
objectPlayAnimation('peter2','haha')
setProperty('peter2.alpha', 1)

elseif curStep == 1407 then
triggerEvent('Change Character', 'gf', 'loisdarkblank')
setProperty('gf.alpha', 0)

elseif curStep == 1408 then
Beat2 = false
Beat = true
nowM = true
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Peter.flipX', false)
setProperty('gf.visible', false)
setProperty('white.visible', false)
setProperty('bg2_Anm.visible', true)
setProperty('stuff.visible', true)
setProperty('Peter.alpha', 1)
removeLuaSprite('peter2', true)
setProperty('Peter.x', 880)
setProperty('Peter.y', 400)
setProperty('Lois.x', 100)
setProperty('Lois.y', 250)
setProperty('defaultCamZoom', 0.9)
doTweenColor('ojete', 'Lois', 'ffffff', 0.01, 'linear')
doTweenColor('wuka', 'dad', 'ffffff', 0.01, 'quadInOut')
doTweenColor('ap', 'gf', 'ffffff', 0.01, 'quadInOut')
doTweenColor('afp', 'Peter', 'ffffff', 0.01, 'linear')
triggerEvent('Change Character', 'bf', 'stewieduo')
camspeed = 1
doTweenAlpha('iconP1', 'iconP1', 1, 0.1, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.1, 'linear')

elseif curStep == 1536 or curStep == 1664 or curstep == 2176 then
cameraFlash('camOther', 'ffffff', 1, true)

elseif curStep == 1716 or curStep == 1718 then
cameraShake('camGame', 0.01, 0.25)

elseif curStep == 1724 then
cameraShake('camGame', 0.025, 0.5)

elseif curStep == 1920 then
Beat = false
Beat2 = true
nowM = false
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('defaultCamZoom', 0.7)
setProperty('effectd_Anm.alpha', 0.5)
removeLuaSprite('bg2_Anm', true)
setProperty('bg3_Anm.visible', true)
setProperty('stuff.visible', true)
setProperty('effect.visible', true)

elseif curStep == 2048 then
nowM = true
doTweenAlpha('effectd_Anm', 'effectd_Anm', 1, 12, 'quadInOut')

elseif curStep == 2182 then
Beat2 = false
doTweenAlpha('camo3', 'camGame', 0, 0.1, 'quadInOut')
doTweenAlpha('camo', 'camHUD', 0, 0.1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 0.1, 'quadInOut')

elseif curStep == 2208 then
removeLuaSprite('bg3_Anm', true)
removeLuaSprite('stuff', true)
setProperty('white.visible', true)
setProperty('Peter.visible', false)
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('camo3', 'camGame', 1, 0.1, 'quadInOut')
doTweenAlpha('camo', 'camHUD', 0.5, 0.1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 1, 0.1, 'quadInOut')
setProperty('did.alpha', 0.75)
setProperty('effectd_Anm.alpha', 1)
doTweenColor('ojete', 'Lois', '000000', 0.01, 'quadInOut')
doTweenColor('wuka', 'dad', '000000', 0.01, 'quadInOut')
doTweenAlpha('ap93', 'dad', 0, 0.1, 'quadInOut')
doTweenAlpha('Lois', 'Lois', 0, 0.1, 'quadInOut')
triggerEvent('Change Character', 'bf', 'stewiedark')
camspeed = 0.3
doTweenAlpha('iconP1', 'iconP1', 0, 0.01, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'linear')

elseif curStep == 2209 then
setProperty('CorruptRarity.visible', true)
doTweenColor('slayqueen', 'CorruptRarity', '000000', 0.01, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 40, 'quadInOut')
doTweenAlpha('sagacious', 'CorruptRarity', 1, 40, 'quadInOut')

elseif curStep == 2272 then
doTweenAlpha('Lois', 'Lois', 1, 1, 'quadInOut')

elseif curStep == 2336 then
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
doTweenAlpha('Lois', 'Lois', 0, 1, 'quadInOut')

elseif curStep == 2478 then
setProperty('camGame.visible', false)
doTweenAlpha('camo', 'camHUD', 0, 0.5, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 0.5, 'quadInOut')
end
end


function onBeatHit()
if Beat == true then
if curBeat %2 == 0 then
triggerEvent('Weffect', '0.5')
triggerEvent('Add Camera Zoom', 0.2,0.05)
else
triggerEvent('Add Camera Zoom', 0.04,0.05)
end
end
if Beat2 == true then
if curBeat %1 == 0 then
triggerEvent('Weffect', '0.5')
triggerEvent('Add Camera Zoom', 0.2,0.05)
else
triggerEvent('Add Camera Zoom', 0.04,0.05)
end
end
end