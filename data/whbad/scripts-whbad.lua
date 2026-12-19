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
timer = 6
---when the timer for the cam return to normal state.
tim = 11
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
makeAnimatedLuaSprite('peter2', 'characters/peterrooten', 50, 320);
		addAnimationByPrefix('peter2', 'haha', 'peterrooten unfunnied', 24, false);
setProperty('peter2.alpha', 0)
		scaleObject('peter2', 1, 1);
		addLuaSprite('peter2',false)

setProperty('gf.visible', false)
addCharacterToList('brianrooten', 'dad')
addCharacterToList('briandark', 'dad')
addCharacterToList('stewieduo', 'boyfriend')
addCharacterToList('stewiedark', 'boyfriend')
addCharacterToList('CorruptCleveland', 'dad')
addCharacterToList('loisdark', 'dad')
addCharacterToList('loisdarkblank', 'gf')

addLuaScript('custom_events/Black effect')
addLuaScript('data/welcome-home/white effect')

	   makeLuaSprite('did', '', 0, 0);
        makeGraphic('did',5000,3000,'000000')
              setObjectCamera('did', 'hud')
	      addLuaSprite('did', false);

doTweenColor('00', 'boyfriend', '000000', 0.01, 'linear')
setProperty('bedroom.alpha', 0.3)

setObjectOrder('rain', 100001)
setObjectOrder('splash', 100002)
setObjectOrder('TheEnd', 100003)
setObjectOrder('effected_Anm', 100000)
setObjectOrder('effect', 100004)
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
setProperty('FlutterBelle.colorTransform.greenOffset', 0)
setProperty('FlutterBelle.colorTransform.redOffset', 0)
setProperty('FlutterBelle.colorTransform.blueOffset', 0)
setProperty('CorruptFluttershy.colorTransform.greenOffset', 0)
setProperty('CorruptFluttershy.colorTransform.redOffset', 0)
setProperty('CorruptFluttershy.colorTransform.blueOffset', 0)
setProperty('CorruptSweetieBell.colorTransform.greenOffset', 0)
setProperty('CorruptSweetieBell.colorTransform.redOffset', 0)
setProperty('CorruptSweetieBell.colorTransform.blueOffset', 0)
setProperty('CorruptTwilight.colorTransform.greenOffset', 0)
setProperty('CorruptTwilight.colorTransform.redOffset', 0)
setProperty('CorruptTwilight.colorTransform.blueOffset', 0)
setProperty('CorruptRarity.colorTransform.greenOffset', 255)
setProperty('CorruptRarity.colorTransform.redOffset', 255)
setProperty('CorruptRarity.colorTransform.blueOffset', 255)
end

function onUpdatePost()
if shake == true then -- UNUSED
cameraShake('camGame', 0.005, 1)
cameraShake('camHUD', 0.005, 1)
end
end

shake = false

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
doTweenZoom('cam', 'camGame', 1, 0.5, 'linear')
setProperty('defaultCamZoom', 1)
	elseif focus == 'dad' or 'gf' then
doTweenZoom('cam2', 'camGame', 0.7, 0.5, 'linear')
setProperty('defaultCamZoom', 0.7)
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
if cutscene == 0 then -- beginning (UNUSED)
setProperty('camFollow.x', 1400)
setProperty('camFollow.y', 900)
elseif cutscene == 1 then -- rainbowdash or all of them (UNUSED)
setProperty('camFollow.x', 250)
setProperty('camFollow.y', 930)
elseif cutscene == 2 then -- corrupt pinkiepie
setProperty('camFollow.x', 650)
setProperty('camFollow.y', 730)
elseif cutscene == 3 then -- fluttershy and flutterbelle
setProperty('camFollow.x', 400)
setProperty('camFollow.y', 830)
elseif cutscene == 4 then -- sweetiebell
setProperty('camFollow.x', 600)
setProperty('camFollow.y', 1030)
elseif cutscene == 5 then -- twilight or scootaloo depending on the timeline your going for
setProperty('camFollow.x', -50)
setProperty('camFollow.y', 900)
elseif cutscene == 6 then -- between fluttershy and the player
setProperty('camFollow.x', 900)
setProperty('camFollow.y', 830)
elseif cutscene == ptr then
setProperty('camFollow.x', -100)
setProperty('camFollow.y', 500)
end
end


Beat = false
function onStepHit()
if curStep == 304 then
nowM = true
cutscene = false
doTweenColor('00', 'boyfriend', 'ffffff', 0.01, 'linear')
doTweenAlpha('iconP1', 'iconP1', 1, 0.1, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.1, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.1, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.1, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.1, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.1, 'linear')
doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)
camspeed = 1
removeLuaSprite('bedroom', true)
setProperty('did.alpha', 0)
setProperty('bedroom.visible', false)
setProperty('stuff.alpha', 1)
setProperty('bg2_Anm.visible', true)
cameraFlash('camOther', 'ffffff', 1, true)
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Screen Shake', '0.4, 0.05', '0.4, 0.05')

elseif curStep == 432 then
doTweenAlpha('ap94', 'bg2_Anm', 0, 10, 'quadInOut')
doTweenAlpha('ap95', 'stuff', 0, 10, 'quadInOut')
doTweenAlpha('iconP1', 'iconP1', 0, 10, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 10, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 10, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 10, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 10, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 10, 'quadInOut')

setProperty('gf.visible', true)
triggerEvent('Change Character', 'dad', 'PinkieHome')
doTweenAlpha('ap93', 'dad', 0, 10, 'quadInOut')
cameraFlash('camOther', 'ffffff', 1, true)
nowM = true
cutscene = 2

elseif curStep == 496 then

doTweenAlpha('ap', 'Peter', 1, 12, 'linear')
doTweenAlpha('ap92', 'gf', 0, 12, 'linear')

elseif curStep == 560 then
nowM = false
cutscene = 2
doTweenZoom('cam2', 'camGame', 0.4, 1, 'linear')
setProperty('defaultCamZoom', 0.4)
elseif curStep == 624 then
doTweenAlpha('ap', 'Peter', 0, 1, 'quadInOut')
doTweenAlpha('ap92', 'gf', 1, 1, 'quadInOut')
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
doTweenAlpha('ap94', 'bg2_Anm', 1, 1, 'quadInOut')
doTweenAlpha('iconP1', 'iconP1', 1, 1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 1, 1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 1, 1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 1, 1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 1, 1, 'quadInOut')
cutscene = false

doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)
triggerEvent('Add Camera Zoom', 0.5,0.5)

doTweenAlpha('ap95', 'stuff', 1, 1, 'quadInOut')
triggerEvent('Black effect', '1')
nowM = true
elseif curStep == 649 then
triggerEvent('Change Character', 'dad', 'brianrooten')
setProperty('gf.visible', false)
triggerEvent('Play Animation', 'shock', 'bf')
setProperty('Peter.flipX', false)
objectPlayAnimation('peter2','haha')
setProperty('peter2.alpha', 1)

elseif curStep == 687 then
triggerEvent('Change Character', 'gf', 'loisdarkblank')
setProperty('gf.alpha', 0)

elseif curStep == 688 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Peter.alpha', 1)
removeLuaSprite('peter2', true)
setProperty('Peter.x', 1130)
setProperty('Peter.y', 600)

triggerEvent('Change Character', 'bf', 'stewieduo')

Beat = true

elseif curStep == 1072 then
cameraShake('camGame', 0.025, 1.5)
cameraFlash('camOther', 'ffffff', 1, true)

elseif curStep == 1200 then
Beat = false
nowM = false
cameraFlash('camOther', 'ffffff', 5, true)

setProperty('white.visible', true)
setProperty('stuff.visible', false)
removeLuaSprite('bg2_Anm', true)
setProperty('dad.visible', false)
setProperty('Peter.visible', false)
setProperty('CorruptFluttershy.visible', true)
setProperty('boyfriend.alpha', 0)
doTweenAlpha('ap93', 'dad', 0, 0.01, 'quadInOut')
camspeed = 0.3
doTweenZoom('cam2', 'camGame', 1, 0.1, 'linear')
setProperty('defaultCamZoom', 1)
cutscene = 3
triggerEvent('Change Character', 'bf', 'stewiedark')
doTweenAlpha('Shy', 'CorruptFluttershy', 1, 3, 'quadInOut')

doTweenColor('wuka', 'dad', '000000', 0.01, 'quadInOut')
doTweenColor('odjdh', 'Peter', '000000', 0.01, 'quadInOut')
doTweenColor('dhhh', 'CorruptFluttershy', '000000', 0.01, 'quadInOut')

doTweenAlpha('iconP1', 'iconP1', 0, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'quadInOut')

elseif curStep == 1232 then
cutscene = false
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Peter.visible', true)
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')
doTweenAlpha('Shy', 'CorruptFluttershy', 0, 1, 'quadInOut')

elseif curStep == 1256 then
doTweenAlpha('ic3', 'Peter', 0, 1, 'quadInOut')

elseif curStep == 1264 then
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')
doTweenZoom('cam2', 'camGame', 1.2, 0.5, 'linear')
setProperty('defaultCamZoom', 1.2)
cutscene = false

elseif curStep == 1328 then
cameraFlash('camOther', 'ffffff', 1, true)
cameraShake('camGame', 0.05, 1.5)
setProperty('dad.visible', true)
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
camspeed = 2
doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)

elseif curStep == 1392 then
cutscene = 3
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('Shy', 'CorruptFluttershy', 1, 3, 'quadInOut')
doTweenAlpha('ap93', 'dad', 0, 2, 'quadInOut')
doTweenZoom('cam2', 'camGame', 1, 0.1, 'linear')
setProperty('defaultCamZoom', 1)

elseif curStep == 1456 then
cutscene = 4
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('CorruptSweetieBell.visible', true)
doTweenColor('ilao', 'CorruptSweetieBell', '000000', 0.01, 'quadInOut')
doTweenAlpha('Shy', 'CorruptFluttershy', 0, 2, 'quadInOut')
doTweenAlpha('sweetie', 'CorruptSweetieBell', 1, 1, 'quadInOut')
doTweenZoom('cam2', 'camGame', 1.2, 0.1, 'linear')
setProperty('defaultCamZoom', 1.2)

elseif curStep == 1520 then
cutscene = 5
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('CorruptTwilight.visible', true)
doTweenColor('looo', 'CorruptTwilight', '000000', 0.01, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 1, 1, 'quadInOut')
doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)

elseif curStep == 1544 then
cutscene = 3
cameraShake('camGame', 0.05, 2)
doTweenZoom('cam2', 'camGame', 0.6, 0.5, 'linear')
setProperty('defaultCamZoom', 0.6)

elseif curStep == 1584 then
cutscene = false
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')
doTweenAlpha('sweetie', 'CorruptSweetieBell', 0, 2, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 0, 2, 'quadInOut')
doTweenZoom('cam2', 'camGame', 1, 0.5, 'linear')
setProperty('defaultCamZoom', 1)

elseif curStep == 1648 then
cutscene = 6
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')
doTweenAlpha('Shy', 'CorruptFluttershy', 1, 1, 'quadInOut')
doTweenZoom('cam2', 'camGame', 0.6, 0.5, 'linear')
setProperty('defaultCamZoom', 0.6)

elseif curStep == 1712 then
Beat = true
nowM = false
cameraFlash('camOther', 'ffffff', 5, true)

removeLuaSprite('white', true)
setProperty('bg3_Anm.visible', true)
setProperty('stuff.visible', true)
setProperty('effect.visible', true)
setProperty('CorruptFluttershy.visible', false)
setProperty('CorruptSweetieBell.visible', false)
setProperty('FlutterBelle.visible', true)
setProperty('Peter.alpha', 1)
setProperty('boyfriend.alpha', 1)
setProperty('CorruptTwilight.alpha', 1)
setProperty('effectd_Anm.alpha', 0.4)
doTweenAlpha('ap93', 'dad', 1, 0.01, 'quadInOut')
doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)
cutscene = false
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Change Character', 'bf', 'stewieduo')
doTweenAlpha('cookies', 'FlutterBelle', 1, 0.01, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 1, 0.01, 'quadInOut')

doTweenColor('wuka', 'dad', 'ffffff', 0.01, 'quadInOut')
doTweenColor('odjdh', 'Peter', 'ffffff', 0.01, 'quadInOut')
doTweenColor('dhhh', 'CorruptFluttershy', 'ffffff', 0.01, 'quadInOut')
doTweenColor('ilao', 'CorruptSweetieBell', 'ffffff', 0.01, 'quadInOut')
doTweenColor('looo', 'CorruptTwilight', 'ffffff', 0.01, 'quadInOut')

elseif curStep == 1713 then
doTweenAlpha('iconP1', 'iconP1', 1, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 1, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 1, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 1, 0.1, 'quadInOut')

elseif curStep == 1840 then
cutscene = 3
doTweenZoom('cam2', 'camGame', 0.9, 0.1, 'linear')
setProperty('defaultCamZoom', 0.9)

elseif curStep == 1904 then
cutscene = false
doTweenZoom('cam2', 'camGame', 1.2, 0.1, 'linear')
setProperty('defaultCamZoom', 1.2)

elseif curStep == 1928 then
cutscene = 6
doTweenZoom('cam2', 'camGame', 0.6, 1, 'linear')
setProperty('defaultCamZoom', 0.6)

elseif curStep == 1936 then
cameraFlash('camOther', 'ffffff', 1, true)
cameraShake('camGame', 0.025, 1.5)

elseif curStep == 1968 then
cutscene = 3
doTweenZoom('cam2', 'camGame', 0.9, 0.5, 'linear')
setProperty('defaultCamZoom', 0.9)

elseif curStep == 2000 or curStep == 2064 then
nowM = true
cutscene = 5

elseif curStep == 2032 or curStep == 2080 then
cutscene = false

elseif curStep == 2096 then
cameraFlash('camOther', 'ffffff', 1, true)
cameraShake('camGame', 0.05, 1.5)

elseif curStep == 2224 then
Beat = false
nowM = false
cameraShake('camGame', 0.025, 1.5)
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 0, 2, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 2, 'quadInOut')
doTweenAlpha('ic2', 'Peter', 0, 2, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 0, 2, 'quadInOut')
doTweenAlpha('cookies', 'FlutterBelle', 0, 2, 'quadInOut')

doTweenAlpha('bg3_Anm', 'bg3_Anm', 0, 2, 'quadInOut')
doTweenAlpha('stuff', 'stuff', 0, 2, 'quadInOut')
doTweenAlpha('effect', 'effect', 0, 2, 'quadInOut')

doTweenAlpha('iconP1', 'iconP1', 0, 2, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 2, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 2, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 2, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 2, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 2, 'quadInOut')

doTweenZoom('cam2', 'camGame', 2, 2, 'linear')
setProperty('defaultCamZoom', 2)

elseif curStep == 2351 then
removeLuaSprite('stuff', true)
removeLuaSprite('bg3_Anm', true)
setProperty('boyfriend.colorTransform.greenOffset', 255)
setProperty('boyfriend.colorTransform.redOffset', 255)
setProperty('boyfriend.colorTransform.blueOffset', 255)
setProperty('Peter.colorTransform.greenOffset', 255)
setProperty('Peter.colorTransform.redOffset', 255)
setProperty('Peter.colorTransform.blueOffset', 255)

elseif curStep == 2352 then
Beat = true
nowM = true
cameraFlash('camOther', 'ffffff', 3, true)
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')
setProperty('whitebg2.alpha', 0.5)
setProperty('speed.alpha', 0.5)
setProperty('rain.alpha', 1)
setProperty('splash.alpha', 1)
setProperty('effectd_Anm.alpha', 0)

elseif curStep == 2480 then
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')

elseif curStep == 2608 then
cameraFlash('camOther', 'ffffff', 3, true)
doTweenAlpha('ap93', 'dad', 1, 0.01, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 1, 0.01, 'quadInOut')
doTweenAlpha('cookies', 'FlutterBelle', 1, 0.01, 'quadInOut')
setProperty('whitebg2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('did.alpha', 0.5)
setProperty('effectd_Anm.alpha', 0.4)
setProperty('effect.alpha', 1)
setProperty('PonyvilleNight.alpha', 1)
setProperty('TheEnd.alpha', 1)
setProperty('bottomFloor.alpha', 1)
setProperty('rightCorner.alpha', 1)
setProperty('leftCorner.alpha', 1)

doTweenAlpha('iconP1', 'iconP1', 1, 0.01, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 1, 0.01, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.01, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 1, 0.01, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.01, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 1, 0.01, 'quadInOut')

setProperty('boyfriend.colorTransform.greenOffset', 0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)
setProperty('Peter.colorTransform.greenOffset', 0)
setProperty('Peter.colorTransform.redOffset', 0)
setProperty('Peter.colorTransform.blueOffset', 0)


elseif curStep == 2736 then
nowM = false
cameraFlash('camOther', 'ffffff', 5, true)
setProperty('effectd_Anm.alpha', 0.8)
setProperty('did.alpha', 0)
setProperty('PonyvilleNight.alpha', 0)
setProperty('TheEnd.alpha', 0)
setProperty('bottomFloor.alpha', 0)
setProperty('rightCorner.alpha', 0)
setProperty('leftCorner.alpha', 0)
setProperty('boyfriend.alpha', 0)
setProperty('Peter.visible', false)
setProperty('whitebg2.alpha', 0.5)
setProperty('speed.alpha', 0.5)
setProperty('FlutterBelle.visible', false)
setProperty('CorruptFluttershy.visible', true)
setProperty('CorruptSweetieBell.visible', true)

doTweenAlpha('ic2', 'Peter', 0, 0.01, 'quadInOut')
doTweenAlpha('Shy', 'CorruptFluttershy', 1, 0.01, 'quadInOut')
doTweenAlpha('sweetie', 'CorruptSweetieBell', 1, 0.01, 'quadInOut')

doTweenZoom('cam2', 'camGame', 0.5, 0.1, 'linear')
setProperty('defaultCamZoom', 0.5)

doTweenAlpha('iconP1', 'iconP1', 0, 0.01, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.01, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.01, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.01, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.01, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.01, 'quadInOut')

setProperty('boyfriend.colorTransform.greenOffset', 255)
setProperty('boyfriend.colorTransform.redOffset', 255)
setProperty('boyfriend.colorTransform.blueOffset', 255)
setProperty('Peter.colorTransform.greenOffset', 255)
setProperty('Peter.colorTransform.redOffset', 255)
setProperty('Peter.colorTransform.blueOffset', 255)
setProperty('dad.colorTransform.greenOffset', 255)
setProperty('dad.colorTransform.redOffset', 255)
setProperty('dad.colorTransform.blueOffset', 255)
setProperty('CorruptFluttershy.colorTransform.greenOffset', 255)
setProperty('CorruptFluttershy.colorTransform.redOffset', 255)
setProperty('CorruptFluttershy.colorTransform.blueOffset', 255)
setProperty('CorruptSweetieBell.colorTransform.greenOffset', 255)
setProperty('CorruptSweetieBell.colorTransform.redOffset', 255)
setProperty('CorruptSweetieBell.colorTransform.blueOffset', 255)
setProperty('CorruptTwilight.colorTransform.greenOffset', 255)
setProperty('CorruptTwilight.colorTransform.redOffset', 255)
setProperty('CorruptTwilight.colorTransform.blueOffset', 255)

elseif curStep == 2864 then
nowM = true
cameraFlash('camOther', 'ffffff', 3, true)
doTweenAlpha('ic4', 'boyfriend', 1, 2, 'quadInOut')
doTweenAlpha('ap93', 'dad', 0, 2, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 0, 2, 'quadInOut')
doTweenAlpha('Shy', 'CorruptFluttershy', 0, 2, 'quadInOut')
doTweenAlpha('sweetie', 'CorruptSweetieBell', 0, 2, 'quadInOut')

elseif curStep == 2928 then
setProperty('Peter.visible', true)
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')

elseif curStep == 2992 then
nowM = false
cutscene = 3
cameraShake('camGame', 0.025, 1.5)
cameraFlash('camOther', 'ffffff', 3, true)

setProperty('CorruptFluttershy.visible', false)
setProperty('CorruptSweetieBell.visible', false)
setProperty('FlutterBelle.visible', true)
setProperty('whitebg2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('did.alpha', 0.5)
setProperty('effectd_Anm.alpha', 0.4)
setProperty('effect.alpha', 1)
setProperty('PonyvilleNight.alpha', 1)
setProperty('TheEnd.alpha', 1)
setProperty('bottomFloor.alpha', 1)
setProperty('rightCorner.alpha', 1)
setProperty('leftCorner.alpha', 1)

doTweenAlpha('ap93', 'dad', 1, 0.01, 'quadInOut')
doTweenAlpha('cookies', 'FlutterBelle', 1, 0.01, 'quadInOut')
doTweenAlpha('light', 'CorruptTwilight', 1, 0.01, 'quadInOut')

doTweenZoom('cam2', 'camGame', 0.9, 0.5, 'linear')
setProperty('defaultCamZoom', 0.9)

doTweenAlpha('iconP1', 'iconP1', 1, 0.01, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 1, 0.01, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.01, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 1, 0.01, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.01, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 1, 0.01, 'quadInOut')

setProperty('boyfriend.colorTransform.greenOffset', 0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)
setProperty('Peter.colorTransform.greenOffset', 0)
setProperty('Peter.colorTransform.redOffset', 0)
setProperty('Peter.colorTransform.blueOffset', 0)
setProperty('dad.colorTransform.greenOffset', 0)
setProperty('dad.colorTransform.redOffset', 0)
setProperty('dad.colorTransform.blueOffset', 0)
setProperty('CorruptFluttershy.colorTransform.greenOffset', 0)
setProperty('CorruptFluttershy.colorTransform.redOffset', 0)
setProperty('CorruptFluttershy.colorTransform.blueOffset', 0)
setProperty('CorruptSweetieBell.colorTransform.greenOffset', 0)
setProperty('CorruptSweetieBell.colorTransform.redOffset', 0)
setProperty('CorruptSweetieBell.colorTransform.blueOffset', 0)
setProperty('CorruptTwilight.colorTransform.greenOffset', 0)
setProperty('CorruptTwilight.colorTransform.redOffset', 0)
setProperty('CorruptTwilight.colorTransform.blueOffset', 0)

elseif curStep == 3056 then
nowM = true
cutscene = 5

elseif curStep == 3080 then
nowM = false
cutscene = false

doTweenZoom('cam2', 'camGame', 0.6, 0.5, 'linear')
setProperty('defaultCamZoom', 0.6)

elseif curStep == 3088 or curStep == 3248 then
cameraShake('camGame', 0.025, 1.5)
cameraFlash('camOther', 'ffffff', 3, true)

elseif curStep == 3120 then
nowM = true
cameraShake('camGame', 0.025, 1.5)
cameraFlash('camOther', 'ffffff', 3, true)

elseif curStep == 3248 then
nowM = false
cutscene = false
cameraFlash('camOther', 'ffffff', 1, true)

doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)

elseif curStep == 3264 or curStep == 3296 then
cutscene = 3

doTweenZoom('cam2', 'camGame', 0.9, 0.1, 'linear')
setProperty('defaultCamZoom', 0.9)

elseif curStep == 3280 then
cutscene = false

doTweenZoom('cam2', 'camGame', 0.7, 0.1, 'linear')
setProperty('defaultCamZoom', 0.7)

elseif curStep == 3312 then
nowM = true
cutscene = false

elseif curStep == 3376 then
Beat = false
cutscene = false
cameraShake('camGame', 0.05, 1.5)
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('did.alpha', 0.75)
setProperty('camHUD.alpha', 0.5)
setProperty('effectd_Anm.alpha', 1)
setProperty('whitebg2.alpha', 0.5)
setProperty('speed.alpha', 0.5)
setProperty('PonyvilleNight.alpha', 0)
setProperty('TheEnd.alpha', 0)
setProperty('bottomFloor.alpha', 0)
setProperty('rightCorner.alpha', 0)
setProperty('leftCorner.alpha', 0)
setProperty('CorruptTwilight.visible', false)
setProperty('FlutterBelle.visible', false)
setProperty('CorruptRarity.visible', true)
setProperty('dad.alpha', 0)

doTweenAlpha('ic4', 'boyfriend', 0, 30, 'quadInOut')
doTweenAlpha('sagacious', 'CorruptRarity', 1, 30, 'quadInOut')

doTweenAlpha('iconP1', 'iconP1', 0, 0.01, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.01, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.01, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.01, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.01, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.01, 'quadInOut')

setProperty('boyfriend.colorTransform.greenOffset', 255)
setProperty('boyfriend.colorTransform.redOffset', 255)
setProperty('boyfriend.colorTransform.blueOffset', 255)
setProperty('Peter.colorTransform.greenOffset', 255)
setProperty('Peter.colorTransform.redOffset', 255)
setProperty('Peter.colorTransform.blueOffset', 255)
setProperty('dad.colorTransform.greenOffset', 255)
setProperty('dad.colorTransform.redOffset', 255)
setProperty('dad.colorTransform.blueOffset', 255)

elseif curStep == 3504 then
cameraShake('camGame', 0.025, 1.5)
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ic2', 'Peter', 0, 1, 'quadInOut')
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')

elseif curStep == 3632 then
cameraShake('camGame', 0.05, 1.5)
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 0, 2, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 2, 'quadInOut')
doTweenAlpha('sagacious', 'CorruptRarity', 0, 2, 'quadInOut')
doTweenAlpha('whitebg2', 'whitebg2', 0, 2, 'quadInOut')
doTweenAlpha('speed', 'speed', 0, 2, 'quadInOut')
doTweenAlpha('effect', 'effect', 0, 2, 'quadInOut')
doTweenAlpha('rain', 'rain', 0, 2, 'quadInOut')
doTweenAlpha('splash', 'splash', 0, 2, 'quadInOut')
doTweenAlpha('arrows', 'camHUD', 0, 2, 'quadInOut')

doTweenZoom('cam2', 'camGame', 2, 0.5, 'linear')
setProperty('defaultCamZoom', 2)

elseif curStep == 3710 then
doTweenZoom('cam2', 'camGame', 1.2, 0.1, 'linear')
setProperty('defaultCamZoom', 1.2)

elseif curStep == 3716 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('sagacious', 'CorruptRarity', 1, 0.01, 'quadInOut')
doTweenAlpha('whitebg2', 'whitebg2', 0.5, 0.01, 'quadInOut')
doTweenAlpha('speed', 'speed', 0.5, 0.01, 'quadInOut')
doTweenAlpha('effect', 'effect', 1, 0.01, 'quadInOut')
doTweenAlpha('rain', 'rain', 1, 0.01, 'quadInOut')
doTweenAlpha('splash', 'splash', 1, 0.01, 'quadInOut')

elseif curStep == 3720 then
doTweenAlpha('sagacious', 'CorruptRarity', 0, 1, 'quadInOut')
doTweenAlpha('whitebg2', 'whitebg2', 0, 1, 'quadInOut')
doTweenAlpha('speed', 'speed', 0, 1, 'quadInOut')
doTweenAlpha('effect', 'effect', 0, 1, 'quadInOut')
doTweenAlpha('rain', 'rain', 0, 1, 'quadInOut')
doTweenAlpha('splash', 'splash', 0, 1, 'quadInOut')

elseif curStep == 3730 then
setProperty('camGame.visible', false)
doTweenAlpha('camo', 'camHUD', 0, 1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 1, 'quadInOut')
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
