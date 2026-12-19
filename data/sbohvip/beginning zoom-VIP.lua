local shot = 0
local happy = 0
function onCreate()
setPropertyFromClass("openfl.Lib", "application.window.title", "Please... Help me, Apple Bloom. What did I do?")
precacheSound('switch off')
precacheSound('Radio Static')
addCharacterToList('CorruptCleveland', 'dad')
addCharacterToList('CorruptCleveland2', 'dad')
addCharacterToList('CorruptClevelanddark', 'dad')
addCharacterToList('Retep and Cleveland', 'dad')
addCharacterToList('QuagmireShotgunFV', 'boyfriend')

addLuaScript('custom_events/Black effect')
end

i = 1

function onDestroy()
	setPropertyFromClass("openfl.Lib", "application.window.title", "Spike, if you can hear me, stay strong. It's never the end.")
	end

function onCreatePost()
makeAnimatedLuaSprite('sweetie', 'characters/SweetieBell_Uncorrupting', getProperty('dad.x') + 375, getProperty('dad.y') + 425);
    addAnimationByPrefix('sweetie', 'Idle', 'Sweetie Idle', 24, true);
    setProperty('sweetie.flipX', false)
    --setProperty('sweetie.visible', false)
    setProperty('sweetie.alpha', 0)
    scaleObject('sweetie', 1.05, 1.05);
    addLuaSprite('sweetie', false);

setPropertyFromClass('ClientPrefs', 'pauseMusic','breakfast')
makeAnimatedLuaSprite('eyeplace', 'characters/QuagmireShotgunFV', getProperty('dad.x'), getProperty('dad.y'))
addAnimationByPrefix('eyeplace', 'eyefixpos', 'QuagmireShotgunFV idle', 24, false)

setProperty('eyeplace.visible', false)
setProperty('eyeplace.color', getColorFromHex ('000000'))
setProperty('eyeplace.scale.x', 1.2)
setProperty('eyeplace.scale.y', 1.2)
addLuaSprite('eyeplace', false)

if not downscroll then
makeLuaSprite('thebullet', 'pain', 150, 565)
else
makeLuaSprite('thebullet', 'pain', 150, 5)
end

if not downscroll then
makeLuaSprite('thebullet2', 'pain2', 150, 565)
else
makeLuaSprite('thebullet2', 'pain2', 150, 5)
end

setObjectCamera('thebullet', 'hud')
scaleObject('thebullet', 1.5, 1.5)
setProperty('thebullet.alpha', 0)
setProperty('thebullet.angle', 90)
addLuaSprite('thebullet', true);

setObjectCamera('thebullet2', 'hud')
scaleObject('thebullet2', 1.5, 1.5)
setProperty('thebullet2.alpha', 0)
setProperty('thebullet2.angle', 90)
setObjectOrder('thebullet2', 1)
addLuaSprite('thebullet2', true);

	   makeLuaSprite('did', '', 0, 0);
        makeGraphic('did',1280,720,'000000')
              setObjectCamera('did', 'other')
setProperty('did.alpha', 0.7)
	      addLuaSprite('did', false);
doTweenColor('009', 'Cleveland', '000000', 0.01, 'linear')
doTweenColor('00100', 'quagmire', '000000', 0.01, 'linear')
doTweenColor('00200', 'sweetie', '000000', 0.01, 'linear')

doTweenColor('00', 'boyfriend', '000000', 0.01, 'linear')
doTweenColor('0023', 'gf', '000000', 0.01, 'linear')

doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')

	makeLuaSprite('eye', 'Death', 485, 545)
scaleObject('eye', 0.07, 0.07)
setProperty('eye.alpha', 0)
	addLuaSprite('eye', true)

	makeLuaSprite('eye2', 'Death', 420, 545)
setProperty('eye2.alpha', 0)
scaleObject('eye2', 0.07, 0.07)
	addLuaSprite('eye2', true)

	makeLuaSprite('eye3', 'Death', 890, 405)
scaleObject('eye3', 0.07, 0.07)
setProperty('eye3.alpha', 0)
	addLuaSprite('eye3', false)

	makeLuaSprite('eye4', 'Death', 830, 405)
setProperty('eye4.alpha', 0)
scaleObject('eye4', 0.07, 0.07)
	addLuaSprite('eye4', false)
for i = 0,50 do
tagn = ('eyehud'..i)
	makeLuaSprite(tagn, 'Death', 830, 405)
setProperty(tagn..'.alpha', 0)
scaleObject(tagn, 0.1, 0.1)
setObjectCamera(tagn, 'other')
	addLuaSprite(tagn, true)
end

	makeLuaSprite('eyebig', 'Death', 100, -250)
setProperty('eyebig.alpha', 0)
scaleObject('eyebig', 1, 1)
setObjectCamera('eyebig', 'other')
setProperty('eyebig.color', getColorFromHex('FF0030'))
	addLuaSprite('eyebig', true)

	makeLuaSprite('1Bar', nil, 0, -190)
	makeGraphic('1Bar', 1280, 180, '000000')
	setObjectCamera('1Bar', 'other')
	addLuaSprite('1Bar', false)

	makeLuaSprite('2Bar', nil, 0, 750)
	makeGraphic('2Bar', 1280, 180, '000000')
	setObjectCamera('2Bar', 'other')
	addLuaSprite('2Bar', false)

setProperty('camHUD.alpha', 0)
setProperty('camGame.alpha', 0)
setProperty('clam.alpha', 0.5)
setProperty('gf.flipX', false)
end

local r = false
die = false
function onUpdatePost()
setProperty('eyeplace.offset.x', 59)
setProperty('eyeplace.offset.y', 0)
setProperty('eyeplace.x', getProperty('boyfriend.x'))
setProperty('eyeplace.y', getProperty('boyfriend.y'))
setProperty('iconP1.offset.x', -5)
setTextString('col', ''..shot)
setTextString('col2', ''..happy)


if die == true and getPropertyFromClass('flixel.FlxG', 'keys.justPressed.R') then
r = true
end
if shake == true then
cameraShake('camGame', 0.0025, 1)
cameraShake('camHUD', 0.0025, 1)
end
if shake2 == true then
cameraShake('camGame', 0.005, 1)
cameraShake('camHUD', 0.005, 1)
end
if shake3 == true then
cameraShake('camGame', 0.0075, 1)
cameraShake('camHUD', 0.0075, 1)
end
end

bet = 0
stp = 0
intense = false
intense2 = false
shake = false
shake2 = false
shake3 = false
cutscene = false
camspeed = 0.7
keeplag = true
scary = false

function onUpdate()
setProperty('cameraSpeed', camspeed)
setProperty('eyebig.offset.x', getRandomFloat(-5, 5))
setProperty('eyebig.offset.y', getRandomFloat(-5, 5))
if cutscene == 1 then
setProperty('camFollow.x', 500)
setProperty('camFollow.y', 400)
elseif cutscene == 2 then
setProperty('camFollow.x', 650)
setProperty('camFollow.y', 390)
elseif cutscene == death_is_coming then
setProperty('camFollow.x', 900)
setProperty('camFollow.y', 500)
end
if scary then
	setPropertyFromClass('flixel.FlxG', 'sound.music.time', getPropertyFromClass('Conductor', 'songPosition'))

	setProperty('vocals.time', getPropertyFromClass('Conductor', 'songPosition'))

	setPropertyFromClass('flixel.FlxG', 'sound.music.volume', 1)
	setProperty('vocals.volume', 1)
end
end

function onStepHit()
if die == false then
if curStep %stp == 0 then
triggerEvent('Add Camera Zoom', '0.03', '0.02')
end

if curStep == 1 then

makeLuaText('col', '', 0, getProperty('thebullet.x'), getProperty('thebullet.y') + 56)
setTextSize('col', 80)
setObjectCamera('col', 'hud')
setProperty('col.alpha', 0)
setTextBorder('col', 2, '000000')
addLuaText('col', true)

makeLuaText('col2', '', 0, getProperty('thebullet2.x'), getProperty('thebullet2.y') + 56)
setTextSize('col2', 80)
setObjectCamera('col2', 'hud')
setProperty('col2.alpha', 0)
setTextBorder('col2', 2, '000000')
addLuaText('col2', true)
setObjectOrder('col2', 2)

setObjectOrder('col', 2)
setObjectOrder('thebullet', 1)

setProperty('sweetie.alpha', 0)
setProperty('quagmire.alpha', 0)
setProperty('Cleveland.alpha', 0)
setProperty('camHUD.alpha', 0.5)
setProperty('camGame.alpha', 1)
cameraShake('camGame', 1, 0.1)
cameraShake('camHUD', 1, 0.1)
doTweenY('i', '1Bar', -100, 7, 'linear')
doTweenY('i2', '2Bar', 660, 7, 'linear')
doTweenZoom('cam', 'camGame', 1.5, 10, 'quadInOut')
elseif curStep == 80 then
doTweenY('i', '1Bar', -190, 0.01, 'linear')
doTweenY('i2', '2Bar', 750, 0.01, 'linear')
removeLuaSprite('did', true)
cameraFlash('camOther','ffffff', 1, true)
doTweenAlpha('iconP1', 'iconP1', 1, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.001, 'linear')
doTweenZoom('cam', 'camGame', 0.8, 0.0001, 'quadInOut')
setProperty('camHUD.alpha', 1)
setProperty('clam.alpha', 1)
doTweenColor('00', 'boyfriend', 'ffffff', 0.01, 'linear')
doTweenColor('0023', 'gf', 'ffffff', 0.01, 'linear')

doTweenColor('0000', 'iconP2', '000000', 0.01, 'linear')
camspeed = 1.7
clearUnusedMemory()
elseif curStep == 208 then
cameraFlash('camOther','ffffff', 1, true)
setProperty('effect.alpha', 0.2)
setProperty('clam2.visible', true)
setProperty('clam.visible', false)
triggerEvent('Change Character', 'dad', 'CorruptCleveland')
doTweenColor('0000', 'iconP2', 'ffffff', 0.01, 'linear')
clearUnusedMemory()
elseif curStep == 452 then
doTweenX('gfx', 'gf', getProperty('boyfriend.x') - 129, 1, 'linear')
clearUnusedMemory()
elseif curStep == 496 then
doTweenZoom('cam', 'camGame', 1.5, 3, 'quadInOut')
doTweenAlpha('hidethe', 'clam2', 0, 3, 'linear')
clearUnusedMemory()
elseif curStep == 464 then
cameraFlash('camOther','ffffff', 1, true)
elseif curStep == 512 then
cameraFlash('camOther','ffffff', 1, true)
doTweenZoom('cam', 'camGame', 0.8, 0.0001, 'quadInOut')
doTweenAlpha('hidethe', 'clam2', 1, 0.01, 'linear')
clearUnusedMemory()
elseif curStep == 517 then
doTweenY('i', '1Bar', -100, 5, 'linear')
doTweenY('i2', '2Bar', 660, 5, 'linear')
doTweenZoom('cam', 'camGame', 1, 5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenAlpha('hidethe', 'clam2', 0, 5, 'linear')
doTweenAlpha('911 how can i help you?', 'gf', 0, 5, 'linear')
doTweenAlpha('i hate ni-', 'boyfriend', 0, 5, 'linear')
doTweenAlpha('i hate ni- but with his back up', 'effect', 0, 5, 'linear')
clearUnusedMemory()
elseif curStep == 593 then
doTweenZoom('cam', 'camGame', 0.8, 0.9, 'quadInOut')
setProperty('defaultCamZoom', 0.8)
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')

doTweenAlpha('hidethe', 'clam2', 1, 0.001, 'linear')
setProperty('effectd_Anm.alpha', 0.25)
setProperty('clam2.visible', false)
setProperty('clam3.visible', true)

triggerEvent('Change Character', 'dad', 'Retep and Cleveland')

doTweenAlpha('i hate ni- but with his back up', 'effect', 0.4, 0.001, 'linear')


doTweenColor('00003', 'dad', '7A7A7A', 0.001, 'linear')
doTweenColor('00001', 'gf', '4E4E4E', 0.001, 'linear')
doTweenColor('00002', 'boyfriend', '4E4E4E', 0.001, 'linear')
cameraShake('camGame', 1, 0.15)
cameraShake('camHUD', 1, 0.15)
clearUnusedMemory()
elseif curStep == 640 then
cameraFlash('camOther','ffffff', 1, true)
elseif curStep == 786 then
cameraFlash('camOther','ffffff', 1, true)
cameraShake('camGame',0.02,1)
bet = 1
elseif curStep == 818 then
cameraShake('camGame',0.02,1)
elseif curStep == 820 then
bet = 0
stp = 2
elseif curStep == 830 then
stp = 1

elseif curStep == 840 or curStep == 844 then
triggerEvent('Add Camera Zoom', '0.3', '0.15')

elseif curStep == 848 then

stp = 0
bet = 1
intense = true
cameraFlash('camOther','ffffff', 1, true)
triggerEvent('Change Character', 'boyfriend', 'QuagmireShotgunFV')
setProperty('col.alpha', 1)
setProperty('thebullet.alpha', 1)
doTweenColor('00001', 'qug2', '4E4E4E', 0.001, 'linear')
runTimer('colo', 0.1)
clearUnusedMemory()
elseif curStep == 976 then
cameraFlash('camOther','ffffff', 3, true)
bet = 0
intense = false
setProperty('white.visible', true)
setProperty('effectd_Anm.alpha', 0)
setProperty('effect.alpha', 0.1)
setProperty('clam3.visible', false)

doTweenColor('00003', 'dad', 'ffffff', 0.001, 'linear')
doTweenColor('00001', 'gf', '000000', 0.001, 'linear')
doTweenColor('00002', 'boyfriend', '000000', 0.001, 'linear')

doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')
setProperty('cameraSpeed', 0.1)

doTweenX('the5', 'col.scale', 2.5, 10, 'linear')
doTweenY('the6', 'col.scale', 2.5, 10, 'linear')

doTweenX('the7', 'col', 620, 10, 'linear')
doTweenY('the8', 'col', 295, 10, 'linear')


doTweenX('the', 'thebullet.scale', 3.5, 10, 'linear')
doTweenY('the2', 'thebullet.scale', 3.5, 10, 'linear')

doTweenX('the3', 'thebullet', 580, 10, 'linear')
doTweenY('the4', 'thebullet', 250, 10, 'linear')
clearUnusedMemory()
elseif curStep == 978 then
triggerEvent('Change Character', 'dad', 'CorruptClevelanddark')
setProperty('gf.alpha', 0)
setProperty('boyfriend.alpha', 0)
setProperty('Cleveland.alpha', 1)
camspeed = 0.7
precacheMemory()
elseif curStep == 1023 then
if shot < 0 then
doTweenAlpha('010', 'Cleveland', 0, 8, 'linear')
doTweenAlpha('020', 'dad', 1, 8, 'linear')
else

doTweenAlpha('01', 'Cleveland', 0, 8, 'linear')
doTweenAlpha('02', 'dad', 1, 8, 'linear')
end
doTweenAlpha('03', 'effect', 1, 8, 'linear')
cutscene = 2
doTweenZoom('cam2', 'camGame', 0.6, 0.9, 'linear')
setProperty('defaultCamZoom', 0.6)
elseif curStep == 1102 then
doTweenZoom('cam2', 'camGame', 0.8, 0.9, 'linear')
setProperty('defaultCamZoom', 0.8)
cutscene = false
camspeed = 0.1
doTweenAlpha('01', 'Cleveland', 0, 5, 'linear')

elseif curStep == 1092 then
doTweenColor('o1', 'thebullet', 'FF0000', 0.01, 'linear')
doTweenColor('o2', 'col', 'FF0000', 0.01, 'linear')

elseif curStep == 1101 then
if shot >= -1 then
doTweenZoom('cam2', 'camGame', 1.5, 0.7, 'linear')
doTweenAlpha('cam', 'camGame', 0, 0.7, 'quadInOut')
else
cutscene = death_is_coming
setProperty('boyfriend.visible', false)
setProperty('eyeplace.visible', true)
objectPlayAnimation('eyeplace', 'eyefixpos', true)
clearUnusedMemory()
end

elseif curStep == 1104 or curStep == 1120 or curStep == 1136 or curStep == 1152 or curStep == 1169 or curStep == 1184 or curStep == 1200 or curStep == 1216 then
cameraFlash('camOther','ffffff', 1, true)

elseif curStep == 1232 then
if shot < 0 then
runTimer('die', 0.1)
setProperty('eye.alpha', 1)
setProperty('eye2.alpha', 1)
setProperty('eye3.alpha', 1)
setProperty('eye4.alpha', 1)
setProperty('dad.visible', false)
runTimer('laging', 0.1, 0)
die = true
runTimer('hudgone', 2)
setPropertyFromClass('ClientPrefs', 'pauseMusic',' ')
else
setProperty('health', getProperty('health') + 2)

cameraFlash('camOther','ffffff', 1, true)
doTweenAlpha('cam', 'camGame', 1, 0.001, 'quadInOut')
triggerEvent('Change Character', 'dad', 'Retep and Cleveland')
triggerEvent('Change Character', 'boyfriend', 'QuagmireFV')
setProperty('boyfriend.alpha', 1)
setProperty('dad.alpha', 1)
setProperty('gf.alpha', 1)
setProperty('Cleveland.alpha', 0)
setProperty('white.visible', false)
setProperty('clam3.visible', true)
doTweenColor('009', 'boyfriend', '4E4E4E', 0.001, 'linear')
doTweenColor('009700', 'gf', '4E4E4E', 0.001, 'linear')
doTweenColor('00003', 'dad', '7A7A7A', 0.001, 'linear')
doTweenAlpha('iconP1', 'iconP1', 1, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.001, 'linear')
bet = 1
intense = true
camspeed = 0.7
clearUnusedMemory()
end

elseif curStep == 1233 then
if shot < 15 then
shake2 = true
setProperty('effectd_Anm.alpha', 0.75)
setProperty('effect.alpha', 0.75)
else
shake = true
setProperty('effectd_Anm.alpha', 0.5)
setProperty('effect.alpha', 0.5)
end

--elseif curStep == 1392 or curStep == 1456 then
--cameraShake('camGame',0.05,1)
--doTweenZoom('cam', 'camGame', 0.41, 0.1, 'quadInOut')
--setProperty('defaultCamZoom', 0.41)

--elseif curStep == 1398 or curStep == 1462 then
--doTweenZoom('cam', 'camGame', 0.81, 0.1, 'quadInOut')
--setProperty('defaultCamZoom', 0.81)

elseif curStep == 1490 then
cameraFlash('camOther','ffffff', 3, true)
bet = 1

elseif curStep == 1524 or curStep == 1556 or curStep == 1646 or curStep == 1679 or curStep == 1712 then
cameraFlash('camOther','ffffff', 3, true)

elseif curStep == 1584 then
cameraFlash('camOther','ffffff', 3, true)
doTweenAlpha('c200', 'sweetie', 1, 14, 'linear')
doTweenAlpha('c100', 'quagmire', 1, 14, 'linear')
doTweenAlpha('effect', 'effect', 1, 14, 'linear')
doTweenAlpha('effectd_Anm', 'effectd_Anm', 1, 14, 'linear')
clearUnusedMemory()
elseif curStep == 1617 then
cameraFlash('camOther','ffffff', 3, true)
intense = false
intense2 = true

if shot < 15 then
shake2 = false
shake3 = true
else
shake = false
shake2 = true
end

elseif curStep == 1736 then
cameraFlash('camOther','ffffff', 3, true)
setProperty('effectd_Anm.alpha', 0)
setProperty('effect.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('boyfriend.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('clam3.visible', false)
bet = 0
intense = false
intense2 = false
shake = false
shake2 = false
shake3 = false

elseif curStep == 1744 then
if shot < 15 then
cameraFlash('camOther','ffffff', 3, true)
triggerEvent('Change Character', 'dad', 'CorruptCleveland')
setProperty('gf.alpha', 1)
setProperty('boyfriend.alpha', 1)
setProperty('dad.alpha', 1)
removeLuaSprite('clam2', true)
removeLuaSprite('clam', true)
setProperty('clam3.visible', true)
setProperty('effectd_Anm.alpha', 0.3)
setProperty('effect.alpha', 0.5)
doTweenColor('900', 'quagmire', '4E4E4E', 0.001, 'linear')
doTweenColor('1000', 'sweetie', '7A7A7A', 0.001, 'linear')
doTweenColor('00003', 'dad', '7A7A7A', 0.001, 'linear')
doTweenColor('009', 'boyfriend', '4E4E4E', 0.001, 'linear')
doTweenColor('009700', 'gf', '4E4E4E', 0.001, 'linear')

setProperty('col2.alpha', 1)
setProperty('thebullet2.alpha', 1)
doTweenColor('00001', 'qug2', '4E4E4E', 0.001, 'linear')
runTimer('colo2', 0.1)
clearUnusedMemory()
else
cameraFlash('camOther','ffffff', 3, true)
triggerEvent('Change Character', 'dad', 'CorruptCleveland')
setProperty('gf.alpha', 1)
setProperty('boyfriend.alpha', 1)
setProperty('dad.alpha', 1)
removeLuaSprite('clam3', true)
removeLuaSprite('clam', true)
setProperty('clam2.visible', true)
setProperty('effectd_Anm.alpha', 0)
setProperty('effect.alpha', 0.3)
doTweenColor('900', 'quagmire', 'ffffff', 0.001, 'linear')
doTweenColor('1000', 'sweetie', 'ffffff', 0.001, 'linear')
doTweenColor('00003', 'dad', 'ffffff', 0.001, 'linear')
doTweenColor('009', 'boyfriend', 'ffffff', 0.001, 'linear')
doTweenColor('009700', 'gf', 'ffffff', 0.001, 'linear')

setProperty('col2.alpha', 1)
setProperty('thebullet2.alpha', 1)
doTweenColor('00001', 'qug2', 'ffffff', 0.001, 'linear')
runTimer('colo2', 0.1)
clearUnusedMemory()
end

elseif curStep == 1745 then
if shot < 15 then
doTweenColor('900', 'quagmire', '4E4E4E', 0.001, 'linear')
doTweenColor('1000', 'sweetie', '7A7A7A', 0.001, 'linear')
doTweenColor('00003', 'dad', '7A7A7A', 0.001, 'linear')
doTweenColor('009', 'boyfriend', '4E4E4E', 0.001, 'linear')
doTweenColor('009700', 'gf', '4E4E4E', 0.001, 'linear')
else
doTweenColor('900', 'quagmire', 'ffffff', 0.001, 'linear')
doTweenColor('1000', 'sweetie', 'ffffff', 0.001, 'linear')
doTweenColor('00003', 'dad', 'ffffff', 0.001, 'linear')
doTweenColor('009', 'boyfriend', 'ffffff', 0.001, 'linear')
doTweenColor('009700', 'gf', 'ffffff', 0.001, 'linear')
end

elseif curStep == 2001 then
cameraFlash('camOther','ffffff', 3, true)
bet = 0
intense = false
setProperty('white.visible', true)
setProperty('effectd_Anm.alpha', 0)
setProperty('effect.alpha', 0.1)
setProperty('clam3.visible', false)
setProperty('clam2.visible', false)

doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')
setProperty('cameraSpeed', 0.1)

doTweenX('the5', 'col2.scale', 2.5, 10, 'linear')
doTweenY('the6', 'col2.scale', 2.5, 10, 'linear')

doTweenX('the7', 'col2', 620, 10, 'linear')
doTweenY('the8', 'col2', 295, 10, 'linear')


doTweenX('the', 'thebullet2.scale', 3.5, 10, 'linear')
doTweenY('the2', 'thebullet2.scale', 3.5, 10, 'linear')

doTweenX('the3', 'thebullet2', 580, 10, 'linear')
doTweenY('the10', 'thebullet2', 250, 10, 'linear')

elseif curStep == 2003 then
triggerEvent('Change Character', 'dad', 'CorruptClevelanddark')
setProperty('gf.alpha', 0)
setProperty('quagmire.alpha', 0)
setProperty('boyfriend.alpha', 0)
setProperty('sweetie.alpha', 0)
precacheMemory()
camspeed = 0.7

elseif curStep == 2047 then
	if happy < 15 then
		doTweenAlpha('010', 'Cleveland', 0.5, 8, 'linear')
		doTweenAlpha('020', 'dad', 0.5, 8, 'linear')
        doTweenAlpha('03', 'effect', 1, 8, 'linear')
		else

		doTweenAlpha('01', 'Cleveland', 1, 8, 'linear')
		doTweenAlpha('02', 'dad', 0, 8, 'linear')
        doTweenAlpha('03', 'effect', 0, 8, 'linear')
		end
		cutscene = 2
		doTweenZoom('cam2', 'camGame', 0.6, 0.9, 'linear')
		setProperty('defaultCamZoom', 0.6)
elseif curStep == 2124 then
if happy >= 15 then
-- nothing happens cause you saved Fluttershy and Sweetie Bell Too!
else
cutscene = death_is_coming
setProperty('boyfriend.visible', false)
setProperty('gf.visible', false)
setProperty('eyeplace.visible', true)
objectPlayAnimation('eyeplace', 'eyefixpos', true)
end
elseif curStep == 2128 then
if happy < 15 then
runTimer('die', 0.1)
setProperty('eye.alpha', 1)
setProperty('eye2.alpha', 1)
setProperty('eye3.alpha', 0)
setProperty('eye4.alpha', 0)
setProperty('effect.alpha', 0)
setProperty('dad.visible', false)
runTimer('laging', 0.1, 0)
die = true
runTimer('hudgone', 2)
setPropertyFromClass('ClientPrefs', 'pauseMusic',' ')
end
elseif curStep == 2156 then
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('camGame.visible', false)
doTweenAlpha('camo', 'camHUD', 0, 1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 1, 'quadInOut')
		end
	end
end

function onBeatHit()
if curBeat %bet == 0 then
triggerEvent('Add Camera Zoom', '0.03', '0.02')
if intense == true then
triggerEvent('Add Camera Zoom', '0.05', '0.015')
doTweenAngle('2', 'camGame', 0, 0.3, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.3, 'quadInOut')
if N == 0 then
setProperty('camGame.angle', 10)
setProperty('camHUD.angle', 10)

N = 1
else
setProperty('camGame.angle', -10)
setProperty('camHUD.angle', -10)

N = 0
end
end
if intense2 == true then
triggerEvent('Add Camera Zoom', '0.05', '0.02')
doTweenAngle('2', 'camGame', 0, 0.6, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.6, 'quadInOut')
if N == 0 then
setProperty('camGame.angle', 15)
setProperty('camHUD.angle', 15)

N = 1
else
setProperty('camGame.angle', -15)
setProperty('camHUD.angle', -15)

N = 0
end
end
end
end

function onTimerCompleted(t)
if t == 'i1' then
doTweenAlpha('c1', 'boyfriend', 0.5, 0.4, 'linear')
elseif t == 'reset' then
shot = shot - 1
happy = happy - 1
elseif t == 'colo' then
doTweenColor('00001', 'boyfriend', '4E4E4E', 0.001, 'linear')

elseif t == 'colo2' then
doTweenColor('010101', 'boyfriend', 'ffffff', 0.001, 'linear')

elseif t == 'hudgone' then
setProperty('camHUD.visible', false)
runTimer('bggone', 2)
elseif t == 'bggone' then
setProperty('boyfriend.visible', false)
setProperty('gf.visible', false)
setProperty('Cleveland.visible', false)
removeLuaSprite('white', false)
removeLuaSprite('effect', false)
runTimer('eyepopup', 2)
runTimer('eyepopupbig', 7)
elseif t == 'eyepopup' then
runTimer('eyepopupbegin', 0.1, 0)

playSound('Radio Static', 1)
runTimer('playagian', 17, 0)

elseif t == 'playagian' then
playSound('Radio Static', 1)


elseif t == 'eyepopupbegin' then

if i < 50 then
tagn = ('eyehud'..i)
i = i + 1
setProperty(tagn..'.alpha', 1)
setProperty(tagn..'.x', math.floor(getRandomInt(0, 1000)))
setProperty(tagn..'.y', math.floor(getRandomInt(0, 550)))
end
if i > 44 and i < 49 then
for i = 1,100 do
	tagn = ('eyehud'..i)
playSound('switch off', 1)
removeLuaSprite('eyehud', true)
removeLuaSprite(tagn, true)
end
elseif i >= 50 then

setProperty('camGame.visible', false)

	setPropertyFromClass('flixel.FlxG', 'sound.music.time', getPropertyFromClass('Conductor', 'songPosition'))
	setProperty('vocals.time', getPropertyFromClass('Conductor', 'songPosition'))
	setPropertyFromClass('flixel.FlxG', 'sound.music.volume', 0)
	setProperty('vocals.volume', 0)

end

elseif t == 'eyepopupbig' then
doTweenAlpha('oh,oh..scarry,look,look at my legs and see how they are shaking from how scarry that is', 'eyebig', 1, 7, 'quadInOut')

elseif t == 'jumpshot' then
doTweenX('9262622', 'eyebig.scale', 4, 2, 'linear')
doTweenY('9262622e', 'eyebig.scale', 4, 2, 'linear')
cameraFlash('camOther', 'FBF599',1, true)
cameraShake('camOther', 0.1, 2)
runTimer('dieforreal', 1.5)
scary = true
updateHitbox('eyebig')

elseif t == 'dieforreal' then
r = true
elseif t == 'laging' then
		setPropertyFromClass('Conductor', 'songPosition', getPropertyFromClass('Conductor', 'songPosition') - 100)
		setPropertyFromClass('flixel.FlxG', 'sound.music.time', getPropertyFromClass('Conductor', 'songPosition'))
		setProperty('vocals.time', getPropertyFromClass('Conductor', 'songPosition'))


elseif t == 'die' then
setProperty('health', 0)
end
end

function onTweenCompleted(t)
if t == 'pww' then
doTweenAlpha('pw', 'col2', 0, 1, 'linear')

elseif t == 'pw' then
setTextString('col2', 'hit all the special notes')
doTweenAlpha('p', 'col2', 1, 5, 'linear')

elseif t == 'p' then
doTweenAlpha('p1', 'col2', 0, 1, 'linear')

elseif t == 'p1' then
setTextString('col2', 'hit R twice to restart')
doTweenAlpha('p', 'col2', 1, 5, 'linear')
elseif t == '010' then
doTweenAlpha('01', 'Cleveland', 1, 1, 'linear')
doTweenAlpha('02', 'dad', 1, 1, 'linear')
elseif t == 'the4' then
if shot < 15 then
doTweenColor('o1', 'thebullet', '80FF00', 0.01, 'linear')
doTweenColor('o2', 'col', '80FF00', 0.01, 'linear')
setProperty('thebullet.scale.x', 4)
setProperty('thebullet.scale.y', 4)
setProperty('col.scale.x', 3)
setProperty('col.scale.y', 3)

else
doTweenColor('o1', 'thebullet', '80FF00', 0.01, 'linear')
doTweenColor('o2', 'col', '80FF00', 0.01, 'linear')
setProperty('thebullet.scale.x', 4)
setProperty('thebullet.scale.y', 4)
setProperty('col.scale.x', 3)
setProperty('col.scale.y', 3)
end
elseif t == 'the10' then
if happy < 15 then
doTweenColor('o1', 'thebullet2', 'FF1200', 0.01, 'linear')
doTweenColor('o2', 'col2', 'FF1200', 0.01, 'linear')
setProperty('thebullet2.scale.x', 4)
setProperty('thebullet2.scale.y', 4)
setProperty('col2.scale.x', 3)
setProperty('col2.scale.y', 3)

else
doTweenColor('o1', 'thebullet2', '80FF00', 0.01, 'linear')
doTweenColor('o2', 'col2', '80FF00', 0.01, 'linear')
setProperty('thebullet2.scale.x', 4)
setProperty('thebullet2.scale.y', 4)
setProperty('col2.scale.x', 3)
setProperty('col2.scale.y', 3)
end
elseif t == 'o1' then
doTweenAlpha('o12', 'thebullet', 0, 5, 'linear')
doTweenAlpha('o22', 'col', 0, 5, 'linear')
setProperty('thebullet.scale.x', 3.5)
setProperty('thebullet.scale.y', 3.5)
setProperty('col.scale.x', 2.5)
setProperty('col.scale.y', 2.5)
elseif t == 'oh,oh..scarry,look,look at my legs and see how they are shaking from how scarry that is' then
runTimer('jumpshot', 10)
end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'shotgun' then
shot = shot + 1
end
if noteType == 'shotgun2' then
happy = happy + 1
end
end

function noteMiss(id, direction, noteType, isSustainNote)
if noteType == 'shotgun' then
shot = shot - 0
end
if noteType == 'shotgun2' then
happy = happy - 0
end
end


function onGameOver()
if die == true then
if not r then
	return Function_Stop;
end

if r then

return Function_Continue;

end
end
end