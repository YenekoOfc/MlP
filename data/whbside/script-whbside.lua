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

function onEvent(name,value1,value2)
	if name == 'changeLyrics' then
	makeLuaText('bruhtxt', value1, 1250 , 0, 540)
	setTextSize('bruhtxt', 30)
	addLuaText('bruhtxt')
	setObjectCamera('bruhtxt', 'other')
    setTextColor('bruhtxt', value2)
	setTextString(value1)
	end
end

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
addCharacterToList('stewiedark', 'boyfriend')
addCharacterToList('loisdark', 'dad')
addCharacterToList('loisdarkblank', 'gf')
--setProperty('defaultCamZoom', 1.2)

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
end

function onUpdatePost()
if shake == true then
cameraShake('camGame', 0.0025, 1)
cameraShake('camHUD', 0.0025, 1)
end
if shake2 == true then
cameraShake('camGame', 0.005, 1)
cameraShake('camHUD', 0.005, 1)
end
end

shake = false
shake2 = false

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
setProperty('camFollow.x', 500)
setProperty('camFollow.y', 530)
elseif cutscene == ptr then
setProperty('camFollow.x', -100)
setProperty('camFollow.y', 500)
end
end


Beat = false
function onStepHit()
if curStep == 160 then
nowM = true
camspeed = 0.5
cameraFlash('camOther', 'ffffff', 1, true)
cameraShake('camGame', 0.025, 1)
elseif curStep == 390 then
doTweenAlpha('bedroom', 'bedroom', 0, 1, 'linear')
doTweenZoom('cam2', 'camGame', 20, 2, 'linear')
setProperty('defaultCamZoom', 20)
elseif curStep == 400 then
Beat = true
doTweenColor('00', 'boyfriend', 'ffffff', 0.01, 'linear')
doTweenAlpha('iconP1', 'iconP1', 1, 0.1, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.1, 'linear')
doTweenZoom('cam2', 'camGame', 0.9, 0.1, 'linear')
setProperty('defaultCamZoom', 0.9)
camspeed = 1
setProperty('gf.visible', true)
setProperty('did.alpha', 0)
setProperty('bedroom.visible', false)
setProperty('stuff.alpha', 1)
setProperty('bg2_Anm.visible', true)
cameraFlash('camOther', 'ffffff', 1, true)
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Screen Shake', '0.4, 0.05', '0.4, 0.05')
elseif curStep == 528 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Lois.alpha', 1)
elseif curStep == 656 then
Beat = false
cameraFlash('camOther', 'ffffff', 3, true)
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
doTweenAlpha('ap92', 'gf', 0, 1, 'quadInOut')
camspeed = 0.3
doTweenAlpha('iconP1', 'iconP1', 0, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'quadInOut')
elseif curStep == 657 then
doTweenColor('ap', 'gf', '000000', 0.01, 'quadInOut')
elseif curStep == 688 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap92', 'gf', 1, 1, 'quadInOut')
doTweenAlpha('Lois', 'Lois', 0, 1, 'quadInOut')
elseif curStep == 720 then
doTweenAlpha('ap92', 'gf', 0, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')
elseif curStep == 784 then
Beat = true
cameraShake('camGame', 0.025, 0.5)
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')
elseif curStep == 816 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 0, 1, 'quadInOut')
doTweenAlpha('ap92', 'gf', 1, 1, 'quadInOut')
elseif curStep == 848 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')
doTweenAlpha('ap92', 'gf', 0, 1, 'quadInOut')
elseif curStep == 880 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('Lois', 'Lois', 1, 1, 'quadInOut')
elseif curStep == 896 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap92', 'gf', 1, 1, 'quadInOut')
elseif curStep == 912 then
Beat = true
nowM = false
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Peter.visible', true)
doTweenAlpha('ap', 'Peter', 1, 15, 'linear')
doTweenAlpha('ap92', 'gf', 0, 15, 'linear')
doTweenAlpha('Lois', 'Lois', 0, 1, 'quadInOut')
--setProperty('defaultCamZoom', 0.5)
elseif curStep == 1032 then
setProperty('gf.visible', false)
triggerEvent('Play Animation', 'shock', 'bf')
objectPlayAnimation('peter2','haha')
setProperty('peter2.alpha', 1)

elseif curStep == 1039 then
triggerEvent('Change Character', 'gf', 'loisdarkblank')
setProperty('gf.alpha', 0)

elseif curStep == 1040 then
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

elseif curStep == 488 or curStep == 492 or curStep == 1152 or curStep == 1156 or curStep == 1160 or curStep == 1164 or curStep == 1204 or curStep == 1208 or curStep == 1212 then
cameraShake('camGame', 0.025, 0.5)

elseif curStep == 1376 or curStep == 1380 or curStep == 1384 then
cameraShake('camGame', 0.05, 0.5)

elseif curStep == 1296 or curStep == 1488 or curStep == 1552 or curStep == 1616 then
cameraFlash('camOther', 'ffffff', 1, true)

elseif curStep == 1424 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('bg2_Anm.visible', false)
setProperty('bg3_Anm.visible', true)
setProperty('effectd_Anm.alpha', 0.5)
setProperty('effect.visible', true)

elseif curStep == 1680 then
Beat = false
cameraFlash('camOther', 'ffffff', 1, true)
cameraShake('camGame', 0.05, 1.5)
doTweenAlpha('camo3', 'camGame', 0, 1, 'quadInOut')
doTweenAlpha('camo', 'camHUD', 0, 1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 1, 'quadInOut')

doTweenAlpha('iconP1', 'iconP1', 0, 1, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 1, 'linear')

elseif curStep == 1720 then
doTweenAlpha('camo', 'camHUD', 0.5, 1, 'quadInOut')
elseif curStep == 1744 then
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('white.visible', true)
setProperty('bg3_Anm.visible', false)
setProperty('stuff.visible', false)
setProperty('Peter.visible', false)
setProperty('Lois.visible', false)
setProperty('dad.visible', false)
setProperty('did.alpha', 0.5)
doTweenAlpha('camo3', 'camGame', 1, 0.1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 1, 0.1, 'quadInOut')
setProperty('effectd_Anm.alpha', 1)
doTweenColor('ojete', 'Lois', '000000', 0.01, 'quadInOut')
doTweenColor('wuka', 'dad', '000000', 0.01, 'quadInOut')
doTweenAlpha('Lois', 'Lois', 0, 0.01, 'quadInOut')
doTweenAlpha('ap93', 'dad', 0, 0.01, 'quadInOut')
triggerEvent('Change Character', 'bf', 'stewiedark')
camspeed = 0.5
elseif curStep == 1745 then
setProperty('CorruptRarity.visible', true)
doTweenColor('sagacious', 'CorruptRarity', '000000', 0.01, 'quadInOut')
doTweenAlpha('fancy', 'CorruptRarity', 1, 40, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 40, 'quadInOut')
elseif curStep == 1808 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Lois.visible', true)
doTweenAlpha('Lois', 'Lois', 1, 1, 'quadInOut')
elseif curStep == 1872 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('dad.visible', true)
doTweenAlpha('Lois', 'Lois', 0, 1, 'quadInOut')
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
elseif curStep == 2064 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('camo3', 'camGame', 0, 1.5, 'quadInOut')
doTweenAlpha('camo', 'camHUD', 0, 1.5, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 1.5, 'quadInOut')

elseif curStep == 193600 then
setProperty('camGame.visible', false)
setProperty('camOther.visible', false)
setProperty('camHUD.visible', false)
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
end
