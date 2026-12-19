function onCreate()
    setPropertyFromClass("openfl.Lib", "application.window.title", "I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry ")

    function onDestroy()
    setPropertyFromClass("openfl.Lib", "application.window.title", "A new beginning emerges from the depths of the castle. It's time.")
    end

addCharacterToList('Corruptgmire', 'dad')
addCharacterToList('ScaryPinkie', 'dad')
addCharacterToList('quagmire2', 'boyfriend')
addCharacterToList('quagmirediff', 'boyfriend')
addCharacterToList('cannon', 'boyfriend')

end

function onCreatePost()
makeAnimatedLuaSprite('boo', 'characters/HalfCorruptedPinkie', getProperty('boyfriend.x') - 200, getProperty('boyfriend.y') - 300);
	addAnimationByPrefix('boo', 'IDLE', 'Idle', 24, true);

doTweenColor('b', 'boo', '000000', 0.01, 'linear')
setProperty('boo.flipX', true)
setProperty('boo.visible', false)
	scaleObject('boo', 1.5, 1.5);
	addLuaSprite('boo', false);

setProperty('boyfriend.alpha', 0);
doTweenAlpha('12', 'dad', 0, 0.5, 'linear');
setProperty('ClevelandRara.alpha', 0);
setProperty('Peter.alpha', 0);
setProperty('gf.alpha', 0);
doTweenAlpha('5', 'sky', 0, 0.5, 'linear');
doTweenAlpha('60', 'skystill', 0, 0.5, 'linear');
doTweenAlpha('6', 'Bg1', 0, 0.5, 'linear');
doTweenAlpha('850', 'inkfall', 0, 0.5, 'linear');
doTweenAlpha('350', 'pillar', 0, 0.5, 'linear');
doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')

addLuaScript('data/airborne/white effect')
addLuaScript('custom_events/Black effect')
		makeLuaSprite('WBG', nil, 0, 0)
		makeGraphic('WBG',1280,720,'ffffff')
		addLuaSprite('WBG', false)
scaleObject('WBG', 1, 1);
setObjectCamera('WBG', 'other')
setProperty('WBG.alpha',0)
addLuaSprite('WBG', true)

makeLuaSprite('1Bar', nil, 0, -190)
	makeGraphic('1Bar', 1280, 180, '000000')
	setObjectCamera('1Bar', 'other')
	addLuaSprite('1Bar', false)

	makeLuaSprite('2Bar', nil, 0, 750)
	makeGraphic('2Bar', 1280, 180, '000000')
	setObjectCamera('2Bar', 'other')
	addLuaSprite('2Bar', false)

doTweenZoom('cam', 'camGame', 50, 0.01, 'linear')
end

function onSongStart()


originaldadx = getProperty('dad.x')
originaldady = getProperty('dad.y')

originalbfx = getProperty('boyfriend.x')

originalgfx = getProperty('gf.x')
originalgfy = getProperty('gf.y')

originalPeterx = getProperty('Peter.x')

originalClevx = getProperty('ClevelandRara.x')

doTweenZoom('cam', 'camGame', 0.71, 1, 'linear')
setProperty('boo.alpha', 0)
oy1 = getPropertyFromGroup('strumLineNotes', 4, 'y')
ox1 = getPropertyFromGroup('strumLineNotes', 4, 'x')
oy2 = getPropertyFromGroup('strumLineNotes', 5, 'y')
ox2 = getPropertyFromGroup('strumLineNotes', 5, 'x')
oy3 = getPropertyFromGroup('strumLineNotes', 6, 'y')
ox3 = getPropertyFromGroup('strumLineNotes', 6, 'x')
oy4 = getPropertyFromGroup('strumLineNotes', 7, 'y')
ox4 = getPropertyFromGroup('strumLineNotes', 7, 'x')

end

cutscene = 0

function onUpdate()

for n = 0,3 do
setPropertyFromGroup('strumLineNotes', n, 'alpha', 0)
end

if curStep < 1 then
setPropertyFromGroup('strumLineNotes', 4, 'x', 415)
setPropertyFromGroup('strumLineNotes', 5, 'x', 525)
setPropertyFromGroup('strumLineNotes', 6, 'x', 635)
setPropertyFromGroup('strumLineNotes', 7, 'x', 745)
end
if dadName == 'Corruptgmire' then
	setProperty('songLength', getProperty('songLength')+getRandomInt(11000, -10000))
end

if cutscene == 1 then
setProperty('camFollow.x', 2600)
setProperty('camFollow.y', 750)
elseif cutscene == 2 then--peter
setProperty('camFollow.x', 1100)
setProperty('camFollow.y', 920)
elseif cutscene == 3 then--joe
setProperty('camFollow.x', 1700)
setProperty('camFollow.y', 850)
elseif cutscene == 4 then--clev
setProperty('camFollow.x', 1365)
setProperty('camFollow.y', 875)

end
end

stp = 3
N = 0
C = false
beat = false
effect = false
movecamer = false
follow = false
shake = false
gost = falseee
valnote = 69
function onStepHit()
if curStep %stp == 0 then
if effect == true then
triggerEvent('Add Camera Zoom', '0.2', '0.1')
triggerEvent('Weffect', '0.3')
doTweenAngle('2', 'camGame', 0, 0.5, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.5, 'quadInOut')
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

noteTweenY('BFY11',4, oy1 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenX('BFX11',4, ox1 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenY('BFY211',5, oy2 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenX('BFX211',5, ox2 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenY('BFY311',6, oy3 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenX('BFX311',6, ox3 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenY('BFY411',7, oy4 - getRandomInt(-valnote, valnote), 0.01, 'linear');
noteTweenX('BFX411',7, ox4 - getRandomInt(-valnote, valnote), 0.01, 'linear');


end
if curStep == 3 then
C = true

elseif curStep == 9 or curStep == 24 or curStep == 40 or curStep == 56 or curStep == 76 or curStep == 88 or curStep == 104 or curStep == 120 or curStep == 136 or curStep == 152 or curStep == 168 or curStep == 184 or curStep == 200 or curStep == 216 or curStep == 232 or curStep == 248 or curStep == 264 or curStep == 280 or curStep == 296 or curStep == 312 or curStep == 328 or curStep == 344 or curStep == 360 or curStep == 664 or curStep == 680 then
stp = 2

elseif curStep == 16 or curStep == 32 or curStep == 48 or curStep == 80 or curStep == 208 or curStep == 224 or curStep == 256 or curStep == 272 or curStep == 288 or curStep == 304 or curStep == 320 or curStep == 336 or curStep == 352 or curStep == 656 or curStep == 672 then
stp = 3

elseif curStep == 64 then
stp = 3
doTweenAlpha('8', 'boyfriend', 1, 5, 'quadInOut');
doTweenAlpha('iconP1', 'iconP1', 1, 5, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 5, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 5, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 5, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 5, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 5, 'linear')

elseif curStep == 96 then
stp = 3
cutscene = 2
doTweenAlpha('92', 'Peter', 1, 3, 'quadInOut');

elseif curStep == 112 then
stp = 3
cutscene = 4
doTweenAlpha('9', 'ClevelandRara', 1, 3, 'quadInOut');

elseif curStep == 128 then
stp = 3
cutscene = 3
doTweenAlpha('7', 'gf', 1, 3, 'quadInOut');

elseif curStep == 144 then
stp = 3
cutscene = 2
setProperty('defaultCamZoom', 0.55);

elseif curStep == 160 then
stp = 3
cutscene = 4
setProperty('defaultCamZoom', 0.40);

elseif curStep == 176 then
stp = 3
cutscene = false
setProperty('defaultCamZoom', 0.25);

elseif curStep == 192 then
stp = 3
doTweenAlpha('8', 'boyfriend', 0, 3, 'quadInOut');
doTweenAlpha('92', 'Peter', 0, 3, 'quadInOut');
doTweenAlpha('9', 'ClevelandRara', 0, 3, 'quadInOut');
doTweenAlpha('7', 'gf', 0, 3, 'quadInOut');
doTweenAlpha('iconP1', 'iconP1', 0, 3, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 3, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 3, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 3, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 3, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 3, 'linear')
doTweenZoom('cam', 'camGame', 2, 6, 'linear')

elseif curStep == 240 then
stp = 3
effect = true
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('8', 'boyfriend', 1, 0.5, 'quadInOut');
doTweenAlpha('92', 'Peter', 1, 0.5, 'quadInOut');
doTweenAlpha('9', 'ClevelandRara', 1, 0.5, 'quadInOut');
doTweenAlpha('7', 'gf', 1, 0.5, 'quadInOut');
doTweenAlpha('12', 'dad', 1, 0.5, 'quadInOut');
doTweenAlpha('iconP1', 'iconP1', 1, 0.5, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.5, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.5, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.5, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.5, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.5, 'linear')
setProperty('defaultCamZoom', 0.71);
doTweenAlpha('5', 'sky', 1, 0.5, 'quadInOut');
doTweenAlpha('60', 'skystill', 1, 0.5, 'quadInOut');
doTweenAlpha('6', 'Bg1', 1, 0.5, 'quadInOut');
doTweenAlpha('850', 'inkfall', 1, 0.5, 'quadInOut');
doTweenAlpha('350', 'pillar', 1, 0.5, 'quadInOut');

elseif curStep == 368 then
stp = 5
effect = false

cameraFlash('camOther', 'ffffff', 1, true)
doTweenAngle('2', 'camGame', 0, 0.5, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.5, 'quadInOut')
movecamer = true

setProperty('skystill.alpha', 0)
setProperty('sky.alpha', 1)

doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
doTweenAlpha('5', 'sky', 0, 0.5, 'quadInOut')
doTweenAlpha('6', 'Bg1', 0, 0.5, 'quadInOut')
doTweenAlpha('850', 'inkfall', 0, 0.5, 'quadInOut');
doTweenAlpha('350', 'pillar', 0, 0.5, 'quadInOut');
doTweenAlpha('7', 'gf', 0, 0.5, 'quadInOut')
doTweenAlpha('8', 'boyfriend', 0, 0.5, 'quadInOut')
doTweenAlpha('9', 'ClevelandRara', 0, 0.5, 'quadInOut')

cutscene = 2

elseif curStep == 400 then
doTweenAlpha('7', 'gf', 1, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
cutscene = 3

elseif curStep == 432 then
doTweenAlpha('92', 'Peter', 0, 1, 'quadInOut');
doTweenAlpha('9', 'gf', 0, 1, 'quadInOut')
doTweenAlpha('8', 'boyfriend', 1, 1, 'quadInOut')
cutscene = false
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')

elseif curStep == 464 then
doTweenAlpha('9', 'boyfriend', 0, 1, 'quadInOut')
doTweenAlpha('8', 'ClevelandRara', 1, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
cutscene = 4

elseif curStep == 496 then

cameraFlash('camOther', 'ffffff', 1, true)
doTweenZoom('4', 'camGame', 1.3, 1, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
doTweenAlpha('8', 'ClevelandRara', 0, 1, 'quadInOut')
stp = 3
effect = true
cutscene = 1

elseif curStep == 512 then
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenAlpha('5', 'sky', 1, 0.5, 'quadInOut')
doTweenAlpha('6', 'Bg1', 1, 0.5, 'quadInOut')
doTweenAlpha('850', 'inkfall', 1, 0.5, 'quadInOut');
doTweenAlpha('350', 'pillar', 1, 0.5, 'quadInOut');

doTweenAlpha('7', 'gf', 1, 0.5, 'quadInOut')
doTweenAlpha('8', 'boyfriend', 1, 0.5, 'quadInOut')
doTweenAlpha('9', 'ClevelandRara', 1, 0.5, 'quadInOut')
doTweenAlpha('10', 'Peter', 1, 0.5, 'quadInOut')
cutscene = 0

elseif curStep == 528 then

doTweenZoom('4', 'camGame', 1.3, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
stp = 3
cutscene = 3

elseif curStep == 544 then
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)

elseif curStep == 560 then
cutscene = false
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)

elseif curStep == 576 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)

elseif curStep == 592 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
follow = bf
cutscene = 2
elseif curStep == 598 then
stp = 4
elseif curStep == 608 then
stp = 3
cutscene = 3
elseif curStep == 624 then
stp = 0
cameraFlash('camOther', 'ffffff', 1, true)
follow = false
effect = false
cutscene = false

elseif curStep == 688 then
stp = 4
triggerEvent('Black effect', '1')

setProperty('iconP2.alpha', 0)
setProperty('iconP1.alpha', 0)
setProperty('scoreTxt.alpha', 0)
setProperty('timeBar.alpha', 0)
setProperty('healthBar.alpha', 0)
setProperty('sky.alpha', 0)
setProperty('Bg1.alpha', 0)
setProperty('inkfall.alpha', 0)
setProperty('pillar.alpha', 0)
setProperty('boyfriend.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('ClevelandRara.alpha', 0.5)
setProperty('ClevelandRara.x', originalClevx - 300)
setProperty('dad.alpha', 0.5)
setProperty('dad.x', 1600)
runTimer('moveo', 0.1)
follow = bf
doTweenZoom('4', 'camGame', 0.91, 0.01, 'quadInOut')
setProperty('defaultCamZoom', 0.91)

elseif curStep == 744 then
doTweenAlpha('8', 'boyfriend', 0.5, 0.5, 'quadInOut');

elseif curStep == 752 then
triggerEvent('Black effect', '1')
setProperty('ClevelandRara.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('boyfriend.alpha', 0.5)
setProperty('quagmirecool.x', originalbfx + 500)

elseif curStep == 764 then
doTweenAlpha('9', 'ClevelandRara', 0.5, 0.5, 'quadInOut');
setProperty('ClevelandRara.x', originalClevx + 650)

elseif curStep == 808 then
doTweenAlpha('92', 'Peter', 0.5, 0.5, 'quadInOut');
setProperty('Peter.x', originalPeterx + 100)

elseif curStep == 816 then

triggerEvent('Black effect', '0.5')
setProperty('gf.alpha', 0.5)
setProperty('ClevelandRara.alpha', 0)
setProperty('quagmirecool.alpha', 0.5)
setProperty('Peter.alpha', 0.5)
setProperty('boyfriend.alpha', 0)
setProperty('gf.x', originalgfx - 650)
setProperty('Peter.x', originalPeterx - 150)
setProperty('ClevelandRara.x', originalClevx - 300)

setProperty('dad.x', originaldadx)

runTimer('moveo2', 0.1)

elseif curStep == 862 then
doTweenAlpha('9', 'ClevelandRara', 0.5, 0.5, 'quadInOut');
doTweenX('sagacious', 'ClevelandRara', 1733, 2.5, 'linear')

elseif curStep == 872 then
doTweenAlpha('ii', 'WBG', 1, 0.8, 'linear')

elseif curStep == 880 then

setProperty('WBG.visible', false)
cameraFlash('camOther', 'ffffff', 1, true)
stp = 3
follow = false
effect = true
setProperty('boo.visible', false)

setProperty('quagmirecool.alpha', 0)
setProperty('sky.alpha', 1)
setProperty('effectd_Anm.alpha', 0)
setProperty('Bg1.alpha', 1)
setProperty('inkfall.alpha', 1)
setProperty('pillar.alpha', 1)
setProperty('boyfriend.alpha', 1)
setProperty('gf.alpha', 1)
setProperty('Peter.alpha', 1)
setProperty('ClevelandRara.alpha', 1)
setProperty('dad.alpha', 1)
doTweenX('move', 'dad', originaldadx, 0.01, 'linear')
doTweenX('move3', 'boyfriend', originalbfx, 0.01, 'linear')
doTweenX('move4', 'gf', originalgfx, 0.01, 'linear')
doTweenY('move42', 'gf', originalgfy, 0.01, 'linear')
doTweenX('move5', 'Peter', originalPeterx, 0.01, 'linear')
doTweenX('sagacious', 'ClevelandRara', originalClevx, 0.01, 'linear')
shake = false
setProperty('boyfriend.x', originalbfx)
setProperty('gf.x', originalgfx)

change = false
doTweenAlpha('iconP1', 'iconP1', 1, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.001, 'linear')

elseif curStep == 944 then

setProperty('WBG.visible', false)
cameraFlash('camOther', 'ffffff', 1, true)
stp = 3
effect = true
follow = false
setProperty('boo.visible', true)

setProperty('quagmirecool.alpha', 0)
setProperty('sky.alpha', 1)
setProperty('effectd_Anm.alpha', 0.3)
setProperty('Bg1.alpha', 1)
setProperty('pillar.alpha', 1)
setProperty('inkfall.alpha', 1)
setProperty('boyfriend.alpha', 1)
setProperty('gf.alpha', 1)
setProperty('Peter.alpha', 1)
setProperty('ClevelandRara.alpha', 1)
setProperty('dad.alpha', 1)
triggerEvent('Change Character', 'boyfriend', 'quagmire2')
doTweenX('move4', 'gf', originalgfx, 0.01, 'linear')
doTweenY('move42', 'gf', originalgfy, 0.01, 'linear')
shake = true
setProperty('gf.x', originalgfx)
		for i = 0, getProperty('playerStrums.length')-1 do
				setPropertyFromGroup('playerStrums', i, 'texture', 'CorruptedNotes');
			end
change = true

elseif curStep == 1040 then
cutscene = 2
elseif curStep == 1048 then
cutscene = 4
setProperty('defaultCamZoom', 0.75)
elseif curStep == 1056 then
cutscene = 2
setProperty('defaultCamZoom', 0.91)
elseif curStep == 1072 then
cutscene = false
elseif curStep == 1104 then
cutscene = 2
elseif curStep == 1120 then
cutscene = 3
setProperty('WBG.alpha', 0)
setProperty('WBG.visible', true)
doTweenZoom('4', 'camGame', 0.81, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.81)
stp = 0
effect = false
elseif curStep == 1128 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)
elseif curStep == 1132 then
doTweenZoom('4', 'camGame', 1.1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1.1)

elseif curStep == 1136 then
doTweenZoom('4', 'camGame', 0.81, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.81)
cameraFlash('camOther', 'ffffff', 1, true)
stp = 5
cutscene = false
elseif curStep == 1152 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
elseif curStep == 1168 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)
cutscene = false --4
elseif curStep == 1184 then
doTweenZoom('4', 'camGame', 1.1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1.1)
elseif curStep == 1200 then
doTweenZoom('4', 'camGame', 0.81, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.81)
effect = true
cutscene = false
elseif curStep == 1208 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1212 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1215 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')

elseif curStep == 1216 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
elseif curStep == 1232 then
cutscene = false --4
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1240 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1244 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1246 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')

elseif curStep == 1248 then
doTweenZoom('4', 'camGame', 1.1, 5, 'quadInOut')
setProperty('defaultCamZoom', 1.1)
elseif curStep == 1255 then
triggerEvent('Change Character', 'boyfriend', 'quagmire')
triggerEvent('Play Animation', 'grab', 'bf')

elseif curStep == 1259 then
triggerEvent('Change Character', 'boyfriend', 'cannon')
effect = false
stp = 0
shake = false
cutscene = false

elseif curStep == 1264 then
doTweenZoom('4', 'camGame', 0.71, 0.01, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
cameraFlash('camOther', 'ffffff', 5, true)
doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')
change = false
removeLuaSprite('boo', true)
setProperty('Bg1.visible', false)
setProperty('sky.visible', false)
removeLuaSprite('inkfall', true)
removeLuaSprite('quagmirecool', true)
follow = bf
setProperty('effectd_Anm.alpha', 0)
setProperty('white.alpha', 1)

doTweenColor('1c', 'ClevelandRara', '000000', 0.01, 'linear')
doTweenColor('2c', 'dad', '000000', 0.01, 'linear')

doTweenColor('3c', 'gf', '000000', 0.01, 'linear')
doTweenColor('4c', 'Peter', '000000', 0.01, 'linear')
setProperty('Peter.visible', false)
setProperty('gf.visible', false)

setProperty('boyfriend.alpha', 0)
elseif curStep == 1324 then
setProperty('Peter.visible', true)
setProperty('gf.visible', true)
setProperty('gf.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('dad.x', originalbfx + 0)

elseif curStep == 1328 then
doTweenAlpha('c1', 'Peter', 1, 2, 'linear')

elseif curStep == 1360 then
doTweenAlpha('c2', 'gf', 1, 2, 'linear')

elseif curStep == 1388 then
doTweenAlpha('c2', 'gf', 0, 1, 'linear')
doTweenAlpha('c1', 'Peter', 0, 1, 'linear')
doTweenAlpha('c4', 'ClevelandRara', 0, 1, 'linear')
--setProperty('dad.x', originalbfx - 125)
--setProperty('dad.y', originalbfy - 50)
elseif curStep == 1392 then
doTweenAlpha('c5', 'dad', 1, 1, 'linear')
elseif curStep == 1452 then
doTweenAlpha('c5', 'dad', 0, 1, 'linear')
elseif curStep == 1456 then
doTweenAlpha('c4', 'ClevelandRara', 1, 1, 'linear')
elseif curStep == 1461 then
setProperty('dad.x', originalbfx - 400)
setProperty('dad.y', originalbfy - 50)
elseif curStep == 1462 then
doTweenAlpha('c5', 'dad', 1, 1, 'linear')
elseif curStep == 1465 then
doTweenAlpha('c5', 'dad', 0, 1, 'linear')
elseif curStep == 1488 then
doTweenAlpha('c4', 'ClevelandRara', 0, 0.5, 'linear')
doTweenAlpha('c7', 'Peter', 1, 0.5, 'linear')
elseif curStep == 1492 then
doTweenAlpha('c7', 'Peter', 0, 0.5, 'linear')
doTweenAlpha('c9', 'gf', 1, 0.5, 'linear')
elseif curStep == 1496 then
doTweenAlpha('c4', 'ClevelandRara', 1, 0.5, 'linear')
doTweenAlpha('c9', 'gf', 0, 0.5, 'linear')
elseif curStep == 1500 then
doTweenAlpha('c4', 'ClevelandRara', 0, 0.5, 'linear')
doTweenAlpha('c7', 'Peter', 1, 0.5, 'linear')
elseif curStep == 1504 then
doTweenAlpha('c7', 'Peter', 0, 0.5, 'linear')
doTweenAlpha('c9', 'gf', 1, 0.5, 'linear')
elseif curStep == 1508 then
doTweenAlpha('c7', 'Peter', 1, 0.5, 'linear')
doTweenAlpha('c4', 'ClevelandRara', 1, 0.5, 'linear')
setProperty('dad.x', originaldadx)
setProperty('dad.y', originalbfy)
elseif curStep == 1528 then
doTweenAlpha('ii', 'WBG', 1, 2.5, 'linear')
elseif curStep == 1576 then
setProperty('camGame.alpha', 0)
triggerEvent('Change Character', 'dad', 'Corruptgmire')
triggerEvent('Change Character', 'boyfriend', 'quagmirediff')
setProperty('sky.alpha', 1)
setProperty('Bg2.alpha', 0)
setProperty('sparks.alpha', 0)
setProperty('hue.alpha', 0)
setProperty('twiggie.alpha', 1)
setProperty('DashZaza.alpha', 0)
setProperty('FlutterZaza.alpha', 0)
setProperty('TheEnd.alpha', 0)

follow = false

elseif curStep == 1583 then
cameraShake('camOther', 0.03, 2)
setProperty('boyfriend.alpha', 0)
setProperty('boyfriend.x', originalbfx)
elseif curStep == 1584 then
setProperty('Bg1.visible', true)
setProperty('sky.visible', true)
setProperty('sky.alpha', 0.5)
setProperty('Bg1.alpha', 0.5)
setProperty('camGame.alpha', 1)
setProperty('dad.alpha', 1)
removeLuaSprite('WBG', true)
removeLuaSprite('white', true)
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('effectd_Anm.alpha', 0.75)
effect = true
stp = 3
shake = false
cutscene = false
doTweenColor('1c', 'ClevelandRara', '5B5B5B', 0.01, 'linear')
doTweenColor('3c', 'gf', '5B5B5B', 0.01, 'linear')
doTweenColor('4c', 'Peter', '5B5B5B', 0.01, 'linear')

elseif curStep == 1648 or curStep == 1680 or curStep == 1776 or curStep == 1808 then -- zooms in on peter
cutscene = 2
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 1664 or curStep == 1696 or curStep == 1792 or curStep == 1824 then -- zooms a bit out on peter
cutscene = 2
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')

elseif curStep == 1840 or curStep == 1872 then -- zooms the camera to default when camera is on corrupt quagmire
cutscene = false
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')

elseif curStep == 1856 or curStep == 1888 then -- zooms in on joe
cutscene = 3
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 9999999999 then -- zooms a bit out on joe (UNUSED)
cutscene = 3
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')

elseif curStep == 1904 or curStep == 1936 then -- zooms in on cleveland
cutscene = 4
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 1920 or curStep == 1952 then -- zooms a bit out on cleveland
cutscene = 4
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')

elseif curStep == 1694 then
doTweenAlpha('92', 'Peter', 0, 2, 'quadInOut');
doTweenAlpha('9', 'ClevelandRara', 0, 2, 'quadInOut');
doTweenAlpha('7', 'gf', 0, 2, 'quadInOut');
doTweenAlpha('5', 'sky', 0, 2, 'quadInOut');
doTweenAlpha('6', 'Bg1', 0, 2, 'quadInOut');
doTweenAlpha('200', 'twiggie', 0, 2, 'quadInOut');

elseif curStep == 1712 then
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('Bg1.visible', false)
setProperty('sky.visible', false)
setProperty('Bg2.alpha', 1)
setProperty('sparks.alpha', 1)
setProperty('hue.alpha', 1)
setProperty('twiggie.alpha', 1)
setProperty('DashZaza.alpha', 1)
setProperty('FlutterZaza.alpha', 1)
setProperty('TheEnd.alpha', 1)
doTweenAlpha('7', 'gf', 1, 0.01, 'quadInOut')
doTweenAlpha('9', 'ClevelandRara', 1, 0.01, 'quadInOut')
doTweenAlpha('10', 'Peter', 1, 0.01, 'quadInOut')
triggerEvent('Change Character', 'dad', 'ScaryPinkie')
doTweenColor('1c', 'ClevelandRara', '5B5B5B', 0.01, 'linear')
doTweenColor('2c', 'dad', '5B5B5B', 0.01, 'linear')
doTweenColor('3c', 'gf', '5B5B5B', 0.01, 'linear')
doTweenColor('4c', 'Peter', '5B5B5B', 0.01, 'linear')
--setProperty('dad.x', originaldadx - 400)
--setProperty('dad.y', originaldady + 200)
setProperty('effectd_Anm.alpha', 0.5)
shake = true
cutscene = false
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')

elseif curStep == 1966 then
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('camGame.visible', false)
setProperty('camHUD.alpha', 0.5)
stp = 0
setProperty('oringpiss.alpha', 0)
setProperty('sparks.alpha', 0)
setProperty('Bg2.alpha', 0)
setProperty('hue.alpha', 0)
setProperty('twiggie.alpha', 0)
setProperty('DashZaza.alpha', 0)
setProperty('FlutterZaza.alpha', 0)
setProperty('TheEnd.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('boyfriend.alpha', 0)
setProperty('gf.alpha', 0)
setProperty('ClevelandRara.alpha', 0)
setProperty('SavedTwilight.alpha', 0)
setProperty('Peter.alpha', 0)
cutscene = false
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')
elseif curStep == 2032 then
doTweenAlpha('camo', 'camHUD', 0, 1, 'quadInOut')
doTweenAlpha('camo2', 'camOther', 0, 1, 'quadInOut')
end
end


function onUpdatePost(elapsed)
if C == true then
noteTweenY('BFY',4, oy1, 0.1, 'linear');
noteTweenX('BFX',4, ox1, 0.1, 'linear');
noteTweenY('BFY2',5, oy2, 0.1, 'linear');
noteTweenX('BFX2',5, ox2, 0.1, 'linear');
noteTweenY('BFY3',6, oy3, 0.1, 'linear');
noteTweenX('BFX3',6, ox3, 0.1, 'linear');
noteTweenY('BFY4',7, oy4, 0.1, 'linear');
noteTweenX('BFX4',7, ox4, 0.1, 'linear');
end


if follow == bf then
cameraSetTarget('boyfriend')
end
if shake == true then
cameraShake('camGame', 0.005, 1)
cameraShake('camHUD', 0.005, 1)
end
end

function goodNoteHit(id, direction, noteType, isSustainNote)

if noteType == 'PinkieNotes' then
doTweenAlpha('b', 'boo', 0.5, 1, 'linear')
end

if change == true then
			for i = 0, getProperty('playerStrums.length')-1 do
if noteType == 'PinkieNotes' then

		setPropertyFromGroup('playerStrums', i, 'texture', 'PibbyNotes');
else
		setPropertyFromGroup('playerStrums', i, 'texture', 'NOTE_assets');
end
end
end
end

function onTimerCompleted(t)
if t == 'moveo' then
doTweenX('move', 'dad', 500, 8.5, 'linear')
doTweenX('move2', 'ClevelandRara', 1733, 8.5, 'linear')

elseif t == 'moveo2' then
doTweenX('move3', 'quagmirecool', 300, 9, 'linear')
doTweenX('move4', 'gf', 2130, 9, 'linear')
doTweenX('move5', 'Peter', 2130, 9, 'linear')

end
end

function onTweenCompleted(t)
if t == 'b' then
doTweenAlpha('b1', 'boo', 0, 1, 'linear')
gost = true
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