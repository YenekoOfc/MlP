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
addCharacterToList('CorruptCleveland', 'dad')
addCharacterToList('loisdark', 'dad')
addCharacterToList('loisdarkblank', 'gf')
addCharacterToList('peterrooten', 'boyfriend')
setProperty('CorruptFluttershy.alpha', 0)
setProperty('FlutterBelle.alpha', 0)
setProperty('CorruptScoot.alpha', 0)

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
if curStep == 128 then
nowM = true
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
setProperty('did.alpha', 0)
setProperty('bedroom.visible', false)
setProperty('stuff.alpha', 1)
setProperty('bg2_Anm.visible', true)
cameraFlash('camOther', 'ffffff', 1, true)
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Screen Shake', '0.4, 0.05', '0.4, 0.05')

elseif curStep == 256 then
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
doTweenZoom('cam2', 'camGame', 1, 0.9, 'linear')
setProperty('defaultCamZoom', 1)

elseif curStep == 352 then

doTweenAlpha('ap', 'Peter', 1, 10, 'linear')
doTweenAlpha('ap92', 'gf', 0, 10, 'linear')
nowM = false
elseif curStep == 384 then
cutscene = 2

setProperty('defaultCamZoom', 0.5)
elseif curStep == 448 then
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

setProperty('defaultCamZoom', 0.7)
triggerEvent('Add Camera Zoom', 0.5,0.5)

doTweenAlpha('ap95', 'stuff', 1, 1, 'quadInOut')
triggerEvent('Black effect', '1')
nowM = true
elseif curStep == 473 then
triggerEvent('Change Character', 'dad', 'brianrooten')
setProperty('gf.visible', false)
triggerEvent('Play Animation', 'shock', 'bf')
setProperty('Peter.flipX', false)
objectPlayAnimation('peter2','haha')
setProperty('peter2.alpha', 1)

elseif curStep == 511 then
triggerEvent('Change Character', 'gf', 'loisdarkblank')
setProperty('gf.alpha', 0)

elseif curStep == 512 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Peter.alpha', 1)
removeLuaSprite('peter2', true)
setProperty('Peter.x', 880)
setProperty('Peter.y', 400)

triggerEvent('Change Character', 'bf', 'stewieduo')

Beat = true
elseif curStep == 768 then
Beat = false
cameraFlash('camOther', 'ffffff', 1, true)

doTweenAlpha('iconP1', 'iconP1', 0, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'quadInOut')
doTweenColor('odjdh', 'Peter', '000000', 0.01, 'quadInOut')

setProperty('white.visible', true)
setProperty('bg2_Anm.visible', false)
setProperty('stuff.visible', false)
setProperty('Peter.visible', false)
setProperty('boyfriend.alpha', 0)
camspeed = 0.3
doTweenZoom('cam2', 'camGame', 0.9, 0.01, 'linear')
setProperty('defaultCamZoom', 0.9)
cutscene = false
triggerEvent('Change Character', 'bf', 'stewiedark')

triggerEvent('Change Character', 'dad', 'loisdark')

elseif curStep == 800 then
doTweenAlpha('ap93', 'dad', 0, 1, 'quadInOut')
setProperty('Peter.visible', true)
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')
cutscene = 1
cameraFlash('camOther', 'ffffff', 1, true)

elseif curStep == 824 then
doTweenAlpha('ic3', 'Peter', 0, 1, 'quadInOut')

elseif curStep == 832 then
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')
cutscene = false


elseif curStep == 896 then
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')
setProperty('dad.alpha', 1)
triggerEvent('Change Character', 'dad', 'briandark')
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
cameraFlash('camOther', 'ffffff', 1, true)
doTweenZoom('cam2', 'camGame', 2, 0.1, 'linear')
camspeed = 2

elseif curStep == 912 then
triggerEvent('Change Character', 'dad', 'loisdark')
cameraFlash('camOther', 'ffffff', 1, true)
elseif curStep == 928 then
triggerEvent('Change Character', 'dad', 'briandark')
cameraFlash('camOther', 'ffffff', 1, true)
elseif curStep == 936 then
triggerEvent('Change Character', 'dad', 'loisdark')
cameraFlash('camOther', 'ffffff', 1, true)
elseif curStep == 944 then
triggerEvent('Change Character', 'dad', 'briandark')
cameraFlash('camOther', 'ffffff', 1, true)
elseif curStep == 960 then
triggerEvent('Change Character', 'dad', 'loisdark')
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ic3', 'Peter', 1, 1, 'quadInOut')
elseif curStep == 1008 then
cutscene = 1
doTweenZoom('cam2', 'camGame', 0.6, 0.4, 'linear')
unzoomyoufuckingdickhead = true
elseif curStep == 1020 then
nowM = false
elseif curStep == 1024 then
Beat = true


setProperty('defaultCamZoom', 0.6)
setProperty('effectd_Anm.alpha', 0.25)
cutscene = 2
setProperty('white.visible', false)
setProperty('Peter.visible', false)
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Change Character', 'bf', 'peterrooten')
doTweenColor('odjdh', 'Peter', 'ffffff', 0.01, 'quadInOut')
setProperty('boyfriend.alpha', 1)
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('bg3_Anm.visible', true)
setProperty('stuff.visible', true)
setProperty('effect.visible', true)

doTweenAlpha('iconP1', 'iconP1', 1, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 1, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 1, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 1, 0.1, 'quadInOut')

elseif curStep == 1152 then
cutscene = 2

elseif curStep == 1280 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('CorruptFluttershy.alpha', 1)
elseif curStep == 1344 then
unzoomyoufuckingdickhead = false
cutscene = false
nowM = true
triggerEvent('Change Character', 'dad', 'brianrooten')
triggerEvent('Change Character', 'bf', 'stewieduo')
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('Peter.visible', true)
setProperty('Peter.alpha', 1)
setProperty('effectd_Anm.alpha', 0.5)

elseif curStep == 1408 then
Beat = false
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('effectd_Anm.alpha', 0.75)
doTweenAlpha('iconP1', 'iconP1', 0, 0.1, 'quadInOut')
doTweenAlpha('healthBar', 'healthBar', 0, 0.1, 'quadInOut')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('timeBar', 'timeBar', 0, 0.1, 'quadInOut')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.1, 'quadInOut')
doTweenAlpha('iconP2', 'iconP2', 0, 0.1, 'quadInOut')
setProperty('white.visible', true)
setProperty('black.visible', false)
setProperty('bg3_Anm.visible', false)
setProperty('stuff.visible', false)
setProperty('effect.visible', false)
setProperty('bg2_Anm.visible', false)
setProperty('did.alpha', 0.5)

setProperty('CorruptFluttershy.alpha', 0)
triggerEvent('Change Character', 'dad', 'briandark')
doTweenColor('00', 'boyfriend', '000000', 0.01, 'linear')
doTweenColor('odjdh', 'Peter', '000000', 0.01, 'linear')

doTweenAlpha('ap93', 'dad', 0, 0.1, 'quadInOut')
doTweenAlpha('ic2', 'Peter', 0, 0.1, 'quadInOut')

triggerEvent('changeLyrics', 'We need another victim who is made of tougher stuff', '9EDBF8')

elseif curStep == 1436 then
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')

elseif curStep == 1440 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')
triggerEvent('changeLyrics', 'So, whos it gonna be', '9EDBF8')

elseif curStep == 1460 then
triggerEvent('changeLyrics', 'Oh (laughs), ive got someone in mind', 'F2B2CC')

elseif curStep == 1472 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 0, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 1, 1, 'quadInOut')

elseif curStep == 1493 then
triggerEvent('changeLyrics', '(laughs) The toughest around', 'F2B2CC')

elseif curStep == 1517 then
triggerEvent('changeLyrics', 'Oh, awesome, who, who, do i know them?', '9EDBF8')

elseif curStep == 1536 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('ap93', 'dad', 1, 1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 1, 'quadInOut')
doTweenAlpha('ic2', 'Peter', 0, 1, 'quadInOut')

elseif curStep == 1552 then
doTweenAlpha('ic2', 'Peter', 1, 1, 'quadInOut')

elseif curStep == 1544 then
triggerEvent('changeLyrics', '(laughs) Oh yes (laughs), you are every close (laughs with Rainbow Dash)', 'F2B2CC')

elseif curStep == 1600 then
nowM = false
doTweenAlpha('ap93', 'dad', 0, 1, 'quadInOut')
doTweenAlpha('white', 'white', 0, 6, 'quadInOut')
doTweenZoom('cam2', 'camGame', 2, 8, 'linear')

elseif curStep == 1607 then
triggerEvent('changeLyrics', 'Good one, Pinkie Pie', '9EDBF8')

elseif curStep == 1624 then
triggerEvent('changeLyrics', '(Laughs together)', '9EDBF8')

elseif curStep == 1664 then
nowM = true
Beat = true
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('effectd_Anm.alpha', 0.5)
setProperty('did.alpha', 0)
doTweenZoom('cam2', 'camGame', 1.4, 0.01, 'linear')
triggerEvent('changeLyrics', '', '9EDBF8')
setProperty('white.visible', false)
setProperty('bg3_Anm.visible', true)
setProperty('stuff.visible', true)
setProperty('effect.visible', true)
setProperty('CorruptRarity.visible', true)
triggerEvent('Change Character', 'dad', 'brianrooten')
doTweenColor('5c', 'dad', 'ffffff', 0.01, 'linear')
doTweenColor('00', 'boyfriend', 'ffffff', 0.01, 'linear')
doTweenColor('odjdh', 'Peter', 'ffffff', 0.01, 'quadInOut')
doTweenAlpha('ap93', 'dad', 1, 0.1, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 1, 0.1, 'quadInOut')

elseif curStep == 1665 then
doTweenAlpha('effectd_Anm', 'effectd_Anm', 1, 40, 'quadInOut')
doTweenAlpha('ic4', 'boyfriend', 0, 40, 'quadInOut')
doTweenAlpha('stylist', 'CorruptRarity', 1, 40, 'quadInOut')

elseif curStep == 1728 then
cameraFlash('camOther', 'ffffff', 1, true)

elseif curStep == 1792 then
unzoomyoufuckingdickhead = true
cutscene = 2
nowM = false
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('CorruptFluttershy.alpha', 1)
setProperty('defaultCamZoom', 0.6)

elseif curStep == 1808 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('CorruptScoot.alpha', 1)

elseif curStep == 1824 then
cameraFlash('camOther', 'ffffff', 1, true)
setProperty('CorruptFluttershy.alpha', 0)
setProperty('FlutterBelle.alpha', 1)

elseif curStep == 1856 then
cameraFlash('camOther', 'ffffff', 1, true)

elseif curStep == 1920 then
Beat = false
cameraFlash('camOther', 'ffffff', 1, true)
cameraShake('camGame', 0.1, 3)
cutscene = false
doTweenZoom('cam2', 'camGame', 2, 3, 'linear')
setProperty('defaultCamZoom', 2)
camspeed = 3

elseif curStep == 1936 then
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
