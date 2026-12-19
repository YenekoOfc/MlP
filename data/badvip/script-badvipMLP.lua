function onCreate()
    setPropertyFromClass("openfl.Lib", "application.window.title", "I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry ")

    function onDestroy()
    setPropertyFromClass("openfl.Lib", "application.window.title", "A new beginning emerges from the depths of the castle. It's time.")
    end

addCharacterToList('Corruptgmire', 'dad')
addCharacterToList('CorruptRarityNew', 'dad')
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


	doTweenAlpha('5', 'sky', 0, 0.5, 'linear');
	doTweenAlpha('60', 'skystill', 0, 0.5, 'linear');
	doTweenAlpha('6', 'Bg1', 0, 0.5, 'linear');
    doTweenAlpha('850', 'inkfall', 0, 0.5, 'linear');
	doTweenAlpha('350', 'pillar', 0, 0.5, 'linear');
	setProperty('boyfriend.alpha', 0);
	doTweenAlpha('12', 'dad', 0, 0.5, 'linear');
    setProperty('Peter.alpha', 0);
	setProperty('ClevelandRara.alpha', 0);
	setProperty('gf.alpha', 0);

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
if dadName == 'Corruptgmire' or dadName == 'CorruptRarityNew' then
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
effect = false
effect2 = false
movecamer = false
follow = false
shake = false
shake2 = false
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
if effect2 == true then
triggerEvent('Add Camera Zoom', '0.3', '0.1')
triggerEvent('Weffect', '0.6')
doTweenAngle('2', 'camGame', 0, 0.4, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.4, 'quadInOut')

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

elseif curStep == 9 or curStep == 24 or curStep == 44 or curStep == 57 or curStep == 72 or curStep == 92 or curStep == 108 or curStep == 120 or curStep == 136 or curStep == 152 or curStep == 168 or curStep == 185 or curStep == 201 or curStep == 217 or curStep == 233 or curStep == 248 or curStep == 552 or curStep == 568 then
stp = 2

elseif curStep == 16 or curStep == 32 or curStep == 48 or curStep == 112 or curStep == 144 or curStep == 160 or curStep == 176 or curStep == 192 or curStep == 208 or curStep == 224 or curStep == 240 or curStep == 544 or curStep == 560 then
stp = 3

elseif curStep == 1 then
doTweenAlpha('8', 'boyfriend', 1, 7, 'linear');

elseif curStep == 64 then
stp = 3
doTweenAlpha('9', 'ClevelandRara', 1, 0.5, 'linear');
cutscene = 4

elseif curStep == 80 then
stp = 3
doTweenAlpha('92', 'Peter', 1, 0.5, 'linear');
cutscene = 2

elseif curStep == 96 then
stp = 3
doTweenAlpha('7', 'gf', 1, 0.5, 'linear');
doTweenAlpha('12', 'dad', 1, 0.5, 'linear');
cutscene = false
setProperty('defaultCamZoom', 0.2);

elseif curStep == 128 then
stp = 3
effect = true

doTweenAlpha('850', 'inkfall', 1, 0.5, 'quadInOut');
doTweenAlpha('350', 'pillar', 1, 0.5, 'quadInOut');
doTweenAlpha('5', 'sky', 1, 0.5, 'linear');
doTweenAlpha('60', 'skystill', 1, 0.5, 'linear');
doTweenAlpha('6', 'Bg1', 1, 0.5, 'linear');
doTweenAlpha('12', 'dad', 1, 0.5, 'linear');
setProperty('defaultCamZoom', 0.71);

elseif curStep == 256 then
stp = 5
effect = false

doTweenAngle('2', 'camGame', 0, 0.5, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.5, 'quadInOut')
movecamer = true

setProperty('skystill.alpha', 0)
setProperty('sky.alpha', 1)

doTweenZoom('4', 'camGame', 1.5, 4, 'linear')
doTweenAlpha('850', 'inkfall', 0, 0.5, 'linear');
doTweenAlpha('350', 'pillar', 0, 0.5, 'linear');
doTweenAlpha('8', 'boyfriend', 0, 0.5, 'linear');
doTweenAlpha('7', 'gf', 0, 0.5, 'linear');
doTweenAlpha('9', 'ClevelandRara', 0, 0.5, 'linear');
doTweenAlpha('5', 'sky', 0, 0.5, 'linear');
doTweenAlpha('60', 'skystill', 0, 0.5, 'linear');
doTweenAlpha('6', 'Bg1', 0, 0.5, 'linear');
cutscene = 2

elseif curStep == 287 then
doTweenAlpha('92', 'Peter', 0, 1, 'quadInOut')
doTweenAlpha('7', 'gf', 1, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
cutscene = 3

elseif curStep == 320 then
doTweenAlpha('9', 'gf', 0, 1, 'quadInOut')
doTweenAlpha('8', 'boyfriend', 1, 1, 'quadInOut')
cutscene = false
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')

elseif curStep == 351 then
doTweenAlpha('9', 'boyfriend', 0, 1, 'quadInOut')
doTweenAlpha('8', 'ClevelandRara', 1, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
cutscene = 4

elseif curStep == 384 then

doTweenZoom('4', 'camGame', 1.3, 1, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
doTweenAlpha('8', 'ClevelandRara', 0, 1, 'quadInOut')
stp = 3
effect = true
cutscene = 1

elseif curStep == 399 then
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenAlpha('850', 'inkfall', 1, 0.5, 'quadInOut');
doTweenAlpha('350', 'pillar', 1, 0.5, 'quadInOut');
doTweenAlpha('5', 'sky', 1, 0.5, 'quadInOut')
doTweenAlpha('6', 'Bg1', 1, 0.5, 'quadInOut')

doTweenAlpha('7', 'gf', 1, 0.5, 'quadInOut')
doTweenAlpha('8', 'boyfriend', 1, 0.5, 'quadInOut')
doTweenAlpha('9', 'ClevelandRara', 1, 0.5, 'quadInOut')
doTweenAlpha('10', 'Peter', 1, 0.5, 'quadInOut')
cutscene = 0

elseif curStep == 416 then

doTweenZoom('4', 'camGame', 1.3, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
stp = 3
cutscene = 3

elseif curStep == 432 then
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)

elseif curStep == 448 then
cutscene = false
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)

elseif curStep == 464 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)

elseif curStep == 480 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
follow = bf
cutscene = 2
elseif curStep == 486 then
stp = 4
elseif curStep == 496 then
cutscene = 3
elseif curStep == 512 then
stp = 0
cameraFlash('camOther', 'ffffff', 1, true)
follow = false
effect = false
cutscene = false

elseif curStep == 575 then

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


elseif curStep == 640 then
triggerEvent('Black effect', '1')
setProperty('ClevelandRara.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('boyfriend.alpha', 0.5)
setProperty('quagmirecool.x', originalbfx + 500)

elseif curStep == 648 then
doTweenAlpha('9', 'ClevelandRara', 0.5, 0.5, 'quadInOut');
setProperty('ClevelandRara.x', originalClevx + 650)

elseif curStep == 696 then
doTweenAlpha('92', 'Peter', 0.5, 0.5, 'quadInOut');
setProperty('Peter.x', originalPeterx + 100)

elseif curStep == 703 then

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

elseif curStep == 750 then
doTweenAlpha('9', 'ClevelandRara', 0.5, 0.5, 'quadInOut');
doTweenX('sagacious', 'ClevelandRara', 1733, 2.5, 'linear')

elseif curStep == 768 then
triggerEvent('Black effect', '0.5')
setProperty('ClevelandRara.alpha', 0)
setProperty('ClevelandRara.x', originalClevx)

elseif curStep == 888 then
doTweenAlpha('ii', 'WBG', 1, 0.8, 'linear')

elseif curStep == 896 then

setProperty('WBG.visible', false)
cameraFlash('camOther', 'ffffff', 1, true)
stp = 3
follow = false
effect = true
setProperty('boo.visible', false)

setProperty('quagmirecool.alpha', 0)
setProperty('sky.alpha', 1)
setProperty('effectd_Anm.alpha', 0)
setProperty('inkfall.alpha', 1)
setProperty('pillar.alpha', 1)
setProperty('Bg1.alpha', 1)
setProperty('boyfriend.alpha', 1)
setProperty('gf.alpha', 1)
setProperty('Peter.alpha', 1)
setProperty('ClevelandRara.alpha', 1)
setProperty('dad.alpha', 1)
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

elseif curStep == 960 then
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

elseif curStep == 1056 then
cutscene = 2
elseif curStep == 1064 then
cutscene = 4
setProperty('defaultCamZoom', 0.75)
elseif curStep == 1072 then
cutscene = 2
setProperty('defaultCamZoom', 0.91)
elseif curStep == 1088 then
cutscene = false
elseif curStep == 1120 then
cutscene = 2
elseif curStep == 1136 then
cutscene = false
setProperty('WBG.alpha', 0)
setProperty('WBG.visible', true)
doTweenZoom('4', 'camGame', 0.81, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.81)
stp = 0
effect = false
elseif curStep == 1144 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)
elseif curStep == 1148 then
doTweenZoom('4', 'camGame', 1.1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1.1)

elseif curStep == 1152 then
doTweenZoom('4', 'camGame', 0.81, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.81)
cameraFlash('camOther', 'ffffff', 1, true)
stp = 5
elseif curStep == 1168 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
elseif curStep == 1184 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)
cutscene = false --4
elseif curStep == 1200  then
doTweenZoom('4', 'camGame', 1.1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1.1)
elseif curStep == 1216 then
doTweenZoom('4', 'camGame', 0.81, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.81)
effect = true
cutscene = false
elseif curStep == 1224 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1228 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1231 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')

elseif curStep == 1232 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
elseif curStep == 1248 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
cutscene = false --4
elseif curStep == 1256 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1260 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')
elseif curStep == 1262 then
triggerEvent('Add Camera Zoom', '0.4', '0.2')

elseif curStep == 1264 then
doTweenZoom('4', 'camGame', 1.1, 5, 'quadInOut')
setProperty('defaultCamZoom', 1.1)
elseif curStep == 1270 then
triggerEvent('Change Character', 'boyfriend', 'quagmire')
triggerEvent('Play Animation', 'grab', 'bf')

elseif curStep == 1274 then
triggerEvent('Change Character', 'boyfriend', 'cannon')
effect = false
stp = 0
shake = false
cutscene = false

elseif curStep == 1280 then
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
removeLuaSprite('inkfall', true)
removeLuaSprite('Bg1', true)
removeLuaSprite('sky', true)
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
elseif curStep == 1335 then
setProperty('Peter.visible', true)
setProperty('gf.visible', true)
setProperty('gf.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('dad.x', originalbfx + 0)

elseif curStep == 1339 then
doTweenAlpha('c1', 'Peter', 1, 2, 'linear')

elseif curStep == 1372 then
doTweenAlpha('c2', 'gf', 1, 2, 'linear')

elseif curStep == 1404 then
doTweenAlpha('c2', 'gf', 0, 1, 'linear')
doTweenAlpha('c1', 'Peter', 0, 1, 'linear')
doTweenAlpha('c4', 'ClevelandRara', 0, 1, 'linear')
--setProperty('dad.x', originalbfx - 125)
--setProperty('dad.y', originalbfy - 50)
elseif curStep == 1407 then
doTweenAlpha('c5', 'dad', 1, 1, 'linear')
elseif curStep == 1468 then
doTweenAlpha('c5', 'dad', 0, 1, 'linear')
elseif curStep == 1472 then
doTweenAlpha('c4', 'ClevelandRara', 1, 1, 'linear')
elseif curStep == 1476 then
setProperty('dad.x', originalbfx - 400)
setProperty('dad.y', originalbfy - 50)
elseif curStep == 1477 then
doTweenAlpha('c5', 'dad', 0.5, 1, 'linear')
elseif curStep == 1483 then
doTweenAlpha('c5', 'dad', 0, 0.5, 'linear')
elseif curStep == 1506 then
doTweenAlpha('c4', 'ClevelandRara', 0, 0.5, 'linear')
doTweenAlpha('c9', 'Peter', 1, 0.5, 'linear')
elseif curStep == 1510 then
doTweenAlpha('c9', 'Peter', 0, 0.5, 'linear')
doTweenAlpha('c7', 'gf', 1, 0.5, 'linear')
elseif curStep == 1514 then
doTweenAlpha('c9', 'ClevelandRara', 1, 0.5, 'linear')
doTweenAlpha('c7', 'gf', 0, 0.5, 'linear')
elseif curStep == 1518 then
doTweenAlpha('c4', 'ClevelandRara', 0, 0.5, 'linear')
doTweenAlpha('c9', 'Peter', 1, 0.5, 'linear')
elseif curStep == 1522 then
doTweenAlpha('c9', 'Peter', 0, 0.5, 'linear')
doTweenAlpha('c7', 'gf', 1, 0.5, 'linear')
elseif curStep == 1526 then
doTweenAlpha('c9', 'Peter', 1, 0.5, 'linear')
doTweenAlpha('c4', 'ClevelandRara', 1, 0.5, 'linear')
setProperty('dad.x', originaldadx)
setProperty('dad.y', originalbfy)
elseif curStep == 1536 then
doTweenAlpha('ii', 'WBG', 1, 2.5, 'linear')
elseif curStep == 1589 then
setProperty('camGame.alpha', 0)
triggerEvent('Change Character', 'dad', 'Corruptgmire')
triggerEvent('Change Character', 'boyfriend', 'quagmirediff')
setProperty('sky.alpha', 1)
setProperty('Bg2.alpha', 1)
setProperty('sparks.alpha', 1)
setProperty('hue.alpha', 1)
setProperty('twiggie.alpha', 0)
setProperty('DashZaza.alpha', 1)
setProperty('FlutterZaza.alpha', 1)
setProperty('TheEnd.alpha', 1)

follow = false

elseif curStep == 1598 then
cameraShake('camOther', 0.03, 2)
setProperty('boyfriend.alpha', 0)
setProperty('boyfriend.x', originalbfx)
elseif curStep == 1599 then
setProperty('camGame.alpha', 1)
setProperty('dad.alpha', 1)
removeLuaSprite('WBG', true)
removeLuaSprite('white', true)
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')
setProperty('effectd_Anm.alpha', 0.5)
effect = true
stp = 3
shake = true
cutscene = false
doTweenColor('1c', 'ClevelandRara', '5B5B5B', 0.01, 'linear')
doTweenColor('3c', 'gf', '5B5B5B', 0.01, 'linear')
doTweenColor('4c', 'Peter', '5B5B5B', 0.01, 'linear')

-- new cutscenes animations during the end to make it more dramatic and intense

elseif curStep == 1664 or curStep == 1696 or curStep == 2176 or curStep == 2208 or curStep == 2304 or curStep == 2336 then -- zooms in on peter
cutscene = 2
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 1680 or curStep == 1712 or curStep == 2192 or curStep == 2224 or curStep == 2320 or curStep == 2352 then -- zooms a bit out on peter
cutscene = 2
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')

elseif curStep == 1728 or curStep == 1760 or curStep == 1856 or curStep == 2240 then -- zooms the camera to default when camera is on corrupt quagmire
cutscene = false
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')

elseif curStep == 1744 or curStep == 1776 or curStep == 2368 or curStep == 2400 then -- zooms in on joe
cutscene = 3
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 2384 or curStep == 2416 then -- zooms a bit out on joe
cutscene = 3
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')

elseif curStep == 1792 or curStep == 1824 or curStep == 2432 or curStep == 2464 then -- zooms in on cleveland
cutscene = 4
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 1808 or curStep == 1840 or curStep == 2448 or curStep == 2480 then -- zooms a bit out on cleveland
cutscene = 4
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')

elseif curStep == 1920 then
cutscene = 2
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')
elseif curStep == 1936 then
cutscene = 4
elseif curStep == 1952 then
cutscene = 3

elseif curStep == 1968 or curStep == 2032 or curStep == 2096 then
cutscene = false
setProperty('WBG.alpha', 0)
setProperty('WBG.visible', true)
doTweenZoom('4', 'camGame', 0.55, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.55)
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')
elseif curStep == 1976 or curStep == 2040 or curStep == 2104 then
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
elseif curStep == 1980 or curStep == 2044 or curStep == 2108 then
doTweenZoom('4', 'camGame', 0.91, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.91)
elseif curStep == 1984 then
cameraFlash('camOther', 'ffffff', 1, true)
cutscene = 2
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')

elseif curStep == 2000 then
cutscene = 4
elseif curStep == 2016 then
cutscene = 3
elseif curStep == 2048 then
cameraFlash('camOther', 'ffffff', 1, true)
cutscene = 2
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')
elseif curStep == 2064 then
cutscene = 4
elseif curStep == 2080 then
cutscene = 3
elseif curStep == 2112 then
cameraFlash('camOther', 'ffffff', 5, true)
setProperty('effectd_Anm.alpha', 0.75)
cutscene = false
effect = false
shake = false
effect2 = true
shake2 = true
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')

elseif curStep == 2496 then
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('camGame.visible', true)
setProperty('effectd_Anm.alpha', 1)
setProperty('camHUD.alpha', 0.5)
stp = 0
setProperty('oringpiss.alpha', 0)
setProperty('sky.alpha', 0)
setProperty('sparks.alpha', 0)
setProperty('pillar.alpha', 0)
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
setProperty('Peter.alpha', 0)
triggerEvent('Change Character', 'dad', 'CorruptRarityNew')
doTweenColor('5c', 'dad', '5B5B5B', 0.01, 'linear')
cutscene = false
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 750, 0.5, 'linear')
elseif curStep == 2624 then
setProperty('defaultCamZoom', 1.3)
doTweenAlpha('9', 'ClevelandRara', 1, 0.5, 'quadInOut')
cutscene = 4
elseif curStep == 2688 then
doTweenAlpha('12', 'dad', 1, 0.5, 'quadInOut')
cutscene = false
elseif curStep == 2754 then
doTweenAlpha('12', 'dad', 0, 0.5, 'quadInOut')
doTweenAlpha('9', 'ClevelandRara', 0, 0.5, 'quadInOut')
elseif curStep == 2768 then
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
if shake2 == true then
cameraShake('camGame', 0.0075, 1)
cameraShake('camHUD', 0.0075, 1)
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

doTweenX('move3', 'quagmirecool', 300, 27, 'linear')
doTweenX('move4', 'gf', 2130, 27, 'linear')
doTweenX('move5', 'Peter', 2130, 27, 'linear')

end
end

function onTweenCompleted(t)
if t == 'b' then
doTweenAlpha('b1', 'boo', 0, 1, 'linear')
gost = true
end
end
