function onCreate()
	setPropertyFromClass("openfl.Lib", "application.window.title", "I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry I'm sorry ")

	function onDestroy()
	setPropertyFromClass("openfl.Lib", "application.window.title", "A new beginning emerges from the depths of the castle. It's time.")
	end

addCharacterToList('Corruptgmire', 'dad')
addCharacterToList('quagmire2', 'boyfriend')
addCharacterToList('quagmirediff', 'boyfriend')
addCharacterToList('quagmire', 'boyfriend')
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

addLuaScript('data/Equestria-Laments/white effect')
addLuaScript('custom_events/Black effect')
		makeLuaSprite('WBG', nil, 0, 0)
		makeGraphic('WBG',1280,720,'ffffff')
		addLuaSprite('WBG', false)
scaleObject('WBG', 1, 1);
setObjectCamera('WBG', 'other')
setProperty('WBG.alpha',0)
addLuaSprite('WBG', true)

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

makeLuaSprite('1Bar', nil, 0, -190)
	makeGraphic('1Bar', 1280, 180, '000000')
	setObjectCamera('1Bar', 'other')
	addLuaSprite('1Bar', false)

	makeLuaSprite('2Bar', nil, 0, 750)
	makeGraphic('2Bar', 1280, 180, '000000')
	setObjectCamera('2Bar', 'other')
	addLuaSprite('2Bar', false)

doTweenZoom('cam', 'camGame', 50, 0.01, 'linear')

setProperty('boyfriend.colorTransform.greenOffset', 0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)
setProperty('gf.colorTransform.greenOffset', 0)
setProperty('gf.colorTransform.redOffset', 0)
setProperty('gf.colorTransform.blueOffset', 0)
setProperty('dad.colorTransform.greenOffset', 0)
setProperty('dad.colorTransform.redOffset', 0)
setProperty('dad.colorTransform.blueOffset', 0)
setProperty('Peter.colorTransform.greenOffset', 0)
setProperty('Peter.colorTransform.redOffset', 0)
setProperty('Peter.colorTransform.blueOffset', 0)
setProperty('ClevelandRara.colorTransform.greenOffset', 0)
setProperty('ClevelandRara.colorTransform.redOffset', 0)
setProperty('ClevelandRara.colorTransform.blueOffset', 0)
setProperty('quagmirecool.colorTransform.greenOffset', 0)
setProperty('quagmirecool.colorTransform.redOffset', 0)
setProperty('quagmirecool.colorTransform.blueOffset', 0)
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
setProperty('camFollow.x', 1150)
setProperty('camFollow.y', 920)
elseif cutscene == 3 then--joe
setProperty('camFollow.x', 1700)
setProperty('camFollow.y', 850)
elseif cutscene == 4 then--clev
setProperty('camFollow.x', 1350)
setProperty('camFollow.y', 875)

end
end

stp = 3
N = 0
C = false
Beat = false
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

elseif curStep == 9 or curStep == 24 or curStep == 44 or curStep == 58 or curStep == 72 or curStep == 92 or curStep == 108 or curStep == 120 or curStep == 136 or curStep == 152 or curStep == 168 or curStep == 184 or curStep == 200 or curStep == 216 or curStep == 232 or curStep == 248 or curStep == 456 or curStep == 472 or curStep == 488 or curStep == 504 then
stp = 2

elseif curStep == 16 or curStep == 32 or curStep == 48 or curStep == 64 or curStep == 80 or curStep == 96 or curStep == 112 or curStep == 144 or curStep == 160 or curStep == 176 or curStep == 192 or curStep == 208 or curStep == 224 or curStep == 240 or curStep == 448 or curStep == 464 or curStep == 480 or curStep == 496 then
stp = 3

elseif curStep == 128 then
stp = 3
effect = true
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('850', 'inkfall', 1, 0.1, 'quadInOut');
doTweenAlpha('350', 'pillar', 1, 0.1, 'quadInOut');
doTweenAlpha('5', 'sky', 1, 0.1, 'quadInOut');
doTweenAlpha('60', 'skystill', 1, 0.1, 'quadInOut');
doTweenAlpha('6', 'Bg1', 1, 0.1, 'quadInOut');
doTweenAlpha('12', 'dad', 1, 0.1, 'quadInOut');
doTweenAlpha('9', 'boyfriend', 1, 0.1, 'quadInOut');
doTweenAlpha('10', 'ClevelandRara', 1, 0.1, 'quadInOut');
doTweenAlpha('92', 'Peter', 1, 0.1, 'quadInOut');
doTweenAlpha('7', 'gf', 1, 0.1, 'quadInOut');
doTweenZoom('cam', 'camGame', 0.71, 0.01, 'linear')
setProperty('defaultCamZoom', 0.71)

elseif curStep == 256 then
stp = 5
effect = true
Beat = false
cameraFlash('camOther', 'F4F49B', 1, true)

doTweenAngle('2', 'camGame', 0, 0.5, 'quadInOut')
doTweenAngle('3', 'camHUD', 0, 0.5, 'quadInOut')
movecamer = true

setProperty('skystill.alpha', 0)
setProperty('sky.alpha', 1)

doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
doTweenAlpha('5', 'inkfall', 0, 0.5, 'quadInOut')
doTweenAlpha('6', 'sky', 0, 0.5, 'quadInOut')
doTweenAlpha('7', 'Bg1', 0, 0.5, 'quadInOut')
doTweenAlpha('8', 'gf', 0, 0.5, 'quadInOut')
doTweenAlpha('9', 'boyfriend', 0, 0.5, 'quadInOut')
doTweenAlpha('10', 'ClevelandRara', 0, 0.5, 'quadInOut')

cutscene = 2

doTweenColor('2000c', 'C2', 'F4F49B', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 1, 0.5, 'quadInOut')
doTweenColor('2500c', 'speed', 'F4F49B', 0.01, 'linear')
doTweenAlpha('500', 'speed', 1, 0.5, 'quadInOut')
doTweenColor('1000c', 'line', 'F4F49B', 0.01, 'linear')
doTweenAlpha('1000', 'line', 1, 0.5, 'quadInOut')

elseif curStep == 288 then
cameraFlash('camOther', 'FFC261', 1, true)

doTweenAlpha('92', 'Peter', 0, 1, 'quadInOut')
doTweenAlpha('7', 'gf', 1, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
cutscene = 3

doTweenColor('2000c', 'C2', 'FFC261', 0.01, 'linear')
doTweenColor('2500c', 'speed', 'FFC261', 0.01, 'linear')
doTweenColor('1000c', 'line', 'FFC261', 0.01, 'linear')

elseif curStep == 320 then
cameraFlash('camOther', 'F3B6CF', 1, true)

doTweenAlpha('9', 'gf', 0, 1, 'quadInOut')
doTweenAlpha('8', 'boyfriend', 1, 1, 'quadInOut')
cutscene = false
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')

doTweenColor('2000c', 'C2', 'F3B6CF', 0.01, 'linear')
doTweenColor('2500c', 'speed', 'F3B6CF', 0.01, 'linear')
doTweenColor('1000c', 'line', 'F3B6CF', 0.01, 'linear')

elseif curStep == 352 then
cameraFlash('camOther', '5E4FA2', 1, true)

doTweenAlpha('9', 'boyfriend', 0, 1, 'quadInOut')
doTweenAlpha('8', 'ClevelandRara', 1, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 1.5, 4, 'quadInOut')
cutscene = 4

doTweenColor('2000c', 'C2', '5E4FA2', 0.01, 'linear')
doTweenColor('2500c', 'speed', '5E4FA2', 0.01, 'linear')
doTweenColor('1000c', 'line', '5E4FA2', 0.01, 'linear')

elseif curStep == 384 then
cameraFlash('camOther', 'B689C8', 1, true)

doTweenZoom('4', 'camGame', 1.3, 1, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
doTweenAlpha('8', 'ClevelandRara', 0, 1, 'quadInOut')
stp = 3
Beat = false
effect = true
cutscene = 1

doTweenColor('2000c', 'C2', 'B689C8', 0.01, 'linear')
doTweenColor('2500c', 'speed', 'B689C8', 0.01, 'linear')
doTweenColor('1000c', 'line', 'B689C8', 0.01, 'linear')

elseif curStep == 400 then
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenAlpha('5', 'sky', 1, 0.5, 'quadInOut')
doTweenAlpha('6', 'inkfall', 1, 0.5, 'quadInOut')
doTweenAlpha('7', 'Bg1', 1, 0.5, 'quadInOut')

doTweenAlpha('8', 'gf', 1, 0.5, 'quadInOut')
doTweenAlpha('9', 'boyfriend', 1, 0.5, 'quadInOut')
doTweenAlpha('10', 'ClevelandRara', 1, 0.5, 'quadInOut')
doTweenAlpha('11', 'Peter', 1, 0.5, 'quadInOut')
cutscene = 0

doTweenAlpha('C2', 'C2', 0, 0.5, 'quadInOut')
doTweenAlpha('500', 'speed', 0, 0.5, 'quadInOut')
doTweenAlpha('1000', 'line', 0, 0.5, 'quadInOut')

elseif curStep == 416 then
stp = 3
cutscene = false
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)

elseif curStep == 512 then
Beat = true
effect = false
triggerEvent('Black effect', '1')
stp = 4
setProperty('pillar.alpha', 0)
setProperty('iconP2.alpha', 0)
setProperty('iconP1.alpha', 0)
setProperty('scoreTxt.alpha', 0)
setProperty('timeBar.alpha', 0)
setProperty('healthBar.alpha', 0)
setProperty('sky.alpha', 0)
setProperty('inkfall.alpha', 0)
setProperty('Bg1.alpha', 0)
setProperty('boyfriend.alpha', 0.5)
setProperty('gf.alpha', 0)
setProperty('Peter.alpha', 0)
setProperty('ClevelandRara.alpha', 0)
setProperty('dad.alpha', 0)
follow = bf
doTweenZoom('4', 'camGame', 0.91, 0.01, 'quadInOut')
setProperty('defaultCamZoom', 0.91)

setProperty('Peter.x', originalPeterx - 150)
setProperty('quagmirecool.x', originalbfx + 500)

doTweenColor('2000c', 'C2', 'F3B6CF', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.5, 'quadInOut')
--doTweenColor('3000c', 'whitebg2', 'F3B6CF', 0.01, 'linear')
--doTweenAlpha('1500', 'whitebg2', 0.5, 0.5, 'quadInOut')

elseif curStep == 513 then
setProperty('boyfriend.colorTransform.greenOffset', 255)
setProperty('boyfriend.colorTransform.redOffset', 255)
setProperty('boyfriend.colorTransform.blueOffset', 255)
setProperty('Peter.colorTransform.greenOffset', 255)
setProperty('Peter.colorTransform.redOffset', 255)
setProperty('Peter.colorTransform.blueOffset', 255)
setProperty('quagmirecool.colorTransform.greenOffset', 255)
setProperty('quagmirecool.colorTransform.redOffset', 255)
setProperty('quagmirecool.colorTransform.blueOffset', 255)

elseif curStep == 576 then
triggerEvent('Black effect', '0.5')
setProperty('Peter.alpha', 0.5)
setProperty('quagmirecool.alpha', 0.5)
setProperty('boyfriend.alpha', 0)

runTimer('moveo', 0.1)

doTweenColor('2000c', 'C2', 'F4F49B', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.5, 'quadInOut')
doTweenColor('2500c', 'speed', 'F4F49B', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.5, 'quadInOut')
doTweenColor('1000c', 'line', 'F4F49B', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.5, 'quadInOut')
--doTweenColor('3000c', 'whitebg2', 'F4F49B', 0.01, 'linear')
--doTweenAlpha('1500', 'whitebg2', 0.5, 0.5, 'quadInOut')

elseif curStep == 577 then
setProperty('C2.alpha', 0.5)
setProperty('speed.alpha', 0.5)
setProperty('line.alpha', 0.5)
--setProperty('whitebg2.alpha', 0.5)

elseif curStep == 632 then
doTweenAlpha('ii', 'WBG', 1, 0.8, 'linear')

elseif curStep == 640 then
setProperty('WBG.visible', false)
cameraFlash('camOther', 'ffffff', 1, true)
stp = 3
follow = false
Beat = false
effect = true
setProperty('boo.visible', true)

setProperty('quagmirecool.alpha', 0)
setProperty('C2.alpha', 0)
setProperty('speed.alpha', 0)
setProperty('whitebg2.alpha', 0)
setProperty('line.alpha', 1)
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
doTweenX('move5', 'Peter', originalPeterx, 0.01, 'linear')
shake = true
change = true
doTweenColor('1000c', 'line', 'F3B6CF', 0.01, 'linear')

	for i = 0, getProperty('playerStrums.length')-1 do
				setPropertyFromGroup('playerStrums', i, 'texture', 'CorruptedNotes');
			end

elseif curStep == 641 then
doTweenAlpha('iconP1', 'iconP1', 1, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 1, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 1, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 1, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 1, 0.001, 'linear')

setProperty('boyfriend.colorTransform.greenOffset', 0)
setProperty('boyfriend.colorTransform.redOffset', 0)
setProperty('boyfriend.colorTransform.blueOffset', 0)
setProperty('Peter.colorTransform.greenOffset', 0)
setProperty('Peter.colorTransform.redOffset', 0)
setProperty('Peter.colorTransform.blueOffset', 0)
setProperty('quagmirecool.colorTransform.greenOffset', 0)
setProperty('quagmirecool.colorTransform.redOffset', 0)
setProperty('quagmirecool.colorTransform.blueOffset', 0)

elseif curStep == 672 then
doTweenColor('1000c', 'line', 'B689C8', 0.01, 'linear')

elseif curStep == 704 or curStep == 800 then -- applejack/joe
cutscene = 3
doTweenZoom('cam', 'camGame', 0.71, 0.5, 'linear')
setProperty('defaultCamZoom', 0.71)
doTweenColor('1000c', 'line', 'FFC261', 0.01, 'linear')

elseif curStep == 720 or curStep == 864 then -- rarity/cleveland
cutscene = 4
doTweenZoom('cam', 'camGame', 0.71, 0.5, 'linear')
setProperty('defaultCamZoom', 0.71)
doTweenColor('1000c', 'line', '5E4FA2', 0.01, 'linear')

elseif curStep == 736 or curStep == 928 or curStep == 992 then -- pinkiepie/quagmire
cutscene = false
doTweenZoom('cam', 'camGame', 0.71, 0.5, 'linear')
setProperty('defaultCamZoom', 0.71)
doTweenColor('1000c', 'line', 'F3B6CF', 0.01, 'linear')

elseif curStep == 752 or curStep == 896 then -- applebloom/peter
cutscene = 2
doTweenZoom('cam', 'camGame', 0.91, 0.5, 'linear')
setProperty('defaultCamZoom', 0.91)
doTweenColor('1000c', 'line', 'F4F49B', 0.01, 'linear')

elseif curStep == 768 then
cameraFlash('camOther', 'ffffff', 1, true)
cutscene = false
doTweenZoom('cam', 'camGame', 0.71, 0.5, 'linear')
setProperty('defaultCamZoom', 0.71)
doTweenColor('1000c', 'line', 'F3B6CF', 0.01, 'linear')

elseif curStep == 832 or curStep == 960 then
cameraFlash('camOther', 'ffffff', 1, true)
cutscene = false
doTweenZoom('cam', 'camGame', 0.71, 0.5, 'linear')
setProperty('defaultCamZoom', 0.71)
doTweenColor('1000c', 'line', 'B689C8', 0.01, 'linear')

elseif curStep == 1015 then
triggerEvent('Change Character', 'boyfriend', 'quagmire')
triggerEvent('Play Animation', 'grab', 'bf')

elseif curStep == 1019 then
triggerEvent('Change Character', 'boyfriend', 'cannon')
effect = false
stp = 0
shake = false
cutscene = false

elseif curStep == 1024 then
doTweenZoom('4', 'camGame', 1.3, 0.01, 'quadInOut')
setProperty('defaultCamZoom', 1.3)
cameraFlash('camOther', 'ffffff', 5, true)
change = false
cutscene = 2
removeLuaSprite('boo', true)
removeLuaSprite('inkfall', true)
removeLuaSprite('Bg1', true)
removeLuaSprite('sky', true)
removeLuaSprite('skystill', true)
removeLuaSprite('quagmirecool', true)
follow = bf
setProperty('effectd_Anm.alpha', 0)
setProperty('line.alpha', 0)

setProperty('ClevelandRara.visible', false)
setProperty('gf.visible', false)

setProperty('boyfriend.alpha', 0)
setProperty('dad.alpha', 0)
setProperty('dad.x', originalbfx - 400)
setProperty('dad.y', originalbfy - 50)

elseif curStep == 1026 then
doTweenColor('2000c', 'C2', 'F4F49B', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.5, 'quadInOut')
doTweenColor('3000c', 'whitebg2', 'F4F49B', 0.01, 'linear')
doTweenAlpha('1500', 'whitebg2', 0.5, 0.5, 'quadInOut')

elseif curStep == 1025 then
doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')

setProperty('gf.colorTransform.greenOffset', 255)
setProperty('gf.colorTransform.redOffset', 255)
setProperty('gf.colorTransform.blueOffset', 255)
setProperty('dad.colorTransform.greenOffset', 255)
setProperty('dad.colorTransform.redOffset', 255)
setProperty('dad.colorTransform.blueOffset', 255)
setProperty('Peter.colorTransform.greenOffset', 255)
setProperty('Peter.colorTransform.redOffset', 255)
setProperty('Peter.colorTransform.blueOffset', 255)
setProperty('ClevelandRara.colorTransform.greenOffset', 255)
setProperty('ClevelandRara.colorTransform.redOffset', 255)
setProperty('ClevelandRara.colorTransform.blueOffset', 255)

elseif curStep == 1088 then
doTweenZoom('4', 'camGame', 0.91, 1, 'quadInOut')
setProperty('defaultCamZoom', 0.91)
cutscene = 3
setProperty('gf.visible', true)
doTweenAlpha('c1', 'Peter', 0, 1, 'linear')
doTweenAlpha('c2', 'gf', 1, 1, 'linear')

doTweenColor('2000c', 'C2', 'FFC261', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.5, 'quadInOut')
doTweenColor('3000c', 'whitebg2', 'FFC261', 0.01, 'linear')
doTweenAlpha('1500', 'whitebg2', 0.5, 0.5, 'quadInOut')

elseif curStep == 1152 then
Beat = true
cameraFlash('camOther', 'ffffff', 1, true)
cutscene = 4
setProperty('ClevelandRara.visible', true)
doTweenAlpha('c2', 'gf', 0, 1, 'linear')
doTweenAlpha('c4', 'ClevelandRara', 1, 1, 'linear')

doTweenColor('2000c', 'C2', '5E4FA2', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.5, 'quadInOut')
doTweenColor('2500c', 'speed', '5E4FA2', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.5, 'quadInOut')
doTweenColor('1000c', 'line', '5E4FA2', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.5, 'quadInOut')
doTweenColor('3000c', 'whitebg2', '5E4FA2', 0.01, 'linear')
doTweenAlpha('1500', 'whitebg2', 0.5, 0.5, 'quadInOut')

elseif curStep == 1216 then
cameraFlash('camOther', 'ffffff', 1, true)
doTweenAlpha('c5', 'dad', 0.5, 1, 'linear')

doTweenColor('2000c', 'C2', 'B689C8', 0.01, 'linear')
doTweenAlpha('C2', 'C2', 0.5, 0.5, 'quadInOut')
doTweenColor('2500c', 'speed', 'B689C8', 0.01, 'linear')
doTweenAlpha('500', 'speed', 0.5, 0.5, 'quadInOut')
doTweenColor('1000c', 'line', 'B689C8', 0.01, 'linear')
doTweenAlpha('1000', 'line', 0.5, 0.5, 'quadInOut')
doTweenColor('3000c', 'whitebg2', 'B689C8', 0.01, 'linear')
doTweenAlpha('1500', 'whitebg2', 0.5, 0.5, 'quadInOut')

elseif curStep == 1272 then
Beat = false
cameraShake('camOther', 0.05, 2)
doTweenAlpha('c4', 'ClevelandRara', 0, 1, 'linear')
doTweenAlpha('c5', 'dad', 0, 1, 'linear')
doTweenAlpha('C2', 'C2', 0, 1, 'quadInOut')
doTweenAlpha('500', 'speed', 0, 1, 'quadInOut')
doTweenAlpha('1000', 'line', 0, 1, 'quadInOut')
doTweenAlpha('1500', 'whitebg2', 0, 1, 'quadInOut')
doTweenZoom('4', 'camGame', 10, 2, 'quadInOut')
setProperty('defaultCamZoom', 10)

elseif curStep == 1280 then
cutscene = false
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('camGame.alpha', 0)
triggerEvent('Change Character', 'dad', 'Corruptgmire')
triggerEvent('Change Character', 'boyfriend', 'quagmirediff')
setProperty('sky.alpha', 1)
setProperty('Bg2.alpha', 1)
setProperty('sparks.alpha', 1)
setProperty('hue.alpha', 1)
setProperty('twiggie.alpha', 1)
setProperty('DashZaza.alpha', 1)
setProperty('FlutterZaza.alpha', 1)
setProperty('TheEnd.alpha', 1)

follow = false

elseif curStep == 1281 then
setProperty('boyfriend.alpha', 0)
setProperty('boyfriend.x', originalbfx)
doTweenZoom('4', 'camGame', 0.71, 0.01, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
setProperty('camGame.alpha', 1)
setProperty('dad.alpha', 1)
removeLuaSprite('C2', true)
removeLuaSprite('speed', true)
removeLuaSprite('whitebg2', true)
setProperty('effectd_Anm.alpha', 0.5)
setProperty('line.alpha', 0.5) -- this becomes 1 instead of 0.5 cause we changed its color
doTweenColor('1000c', 'line', 'F3B6CF', 0.01, 'linear')
effect = true
stp = 3
shake = true

doTweenAlpha('c1', 'Peter', 1, 0.01, 'linear')
doTweenAlpha('c2', 'gf', 1, 0.01, 'linear')
doTweenAlpha('c4', 'ClevelandRara', 1, 0.01, 'linear')
doTweenAlpha('c5', 'dad', 1, 0.01, 'linear')

elseif curStep == 1282 then
doTweenColor('1c', 'ClevelandRara', '5B5B5B', 0.01, 'linear')
doTweenColor('3c', 'gf', '5B5B5B', 0.01, 'linear')
doTweenColor('4c', 'Peter', '5B5B5B', 0.01, 'linear')

doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')

setProperty('gf.colorTransform.greenOffset', 0)
setProperty('gf.colorTransform.redOffset', 0)
setProperty('gf.colorTransform.blueOffset', 0)
setProperty('dad.colorTransform.greenOffset', 0)
setProperty('dad.colorTransform.redOffset', 0)
setProperty('dad.colorTransform.blueOffset', 0)
setProperty('Peter.colorTransform.greenOffset', 0)
setProperty('Peter.colorTransform.redOffset', 0)
setProperty('Peter.colorTransform.blueOffset', 0)
setProperty('ClevelandRara.colorTransform.greenOffset', 0)
setProperty('ClevelandRara.colorTransform.redOffset', 0)
setProperty('ClevelandRara.colorTransform.blueOffset', 0)

elseif curStep == 1344 or curStep == 1376 then -- zooms in on peter
cutscene = 2
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')
doTweenColor('1000c', 'line', 'F4F49B', 0.01, 'linear')

elseif curStep == 1360 or curStep == 1392 then -- zooms a bit out on peter
cutscene = 2
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')
doTweenColor('1000c', 'line', 'F4F49B', 0.01, 'linear')

elseif curStep == 1408 or curStep == 1440 then -- zooms in on joe
cutscene = 3
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')
doTweenColor('1000c', 'line', 'FFC261', 0.01, 'linear')

elseif curStep == 1424 or curStep == 1456 then -- zooms a bit out on joe
cutscene = 3
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')
doTweenColor('1000c', 'line', 'FFC261', 0.01, 'linear')

elseif curStep == 1472 or curStep == 1504 then -- zooms in on cleveland
cutscene = 4
doTweenZoom('4', 'camGame', 1, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 1)
doTweenY('i', '1Bar', -125, 0.5, 'linear')
doTweenY('i2', '2Bar', 685, 0.5, 'linear')
doTweenColor('1000c', 'line', '5E4FA2', 0.01, 'linear')

elseif curStep == 1488 or curStep == 1520 then -- zooms a bit out on cleveland
cutscene = 4
doTweenZoom('4', 'camGame', 0.71, 0.5, 'quadInOut')
setProperty('defaultCamZoom', 0.71)
doTweenY('i', '1Bar', -145, 0.5, 'linear')
doTweenY('i2', '2Bar', 705, 0.5, 'linear')
doTweenColor('1000c', 'line', '5E4FA2', 0.01, 'linear')

elseif curStep == 1534 then
cameraFlash('camOther', 'ffffff', 3, true)
setProperty('camGame.visible', false)
setProperty('camHUD.alpha', 0.5)
stp = 0
setProperty('oringpiss.alpha', 0)
setProperty('sky.alpha', 0)
setProperty('line.alpha', 0)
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
cutscene = false
doTweenY('i', '1Bar', -190, 0.5, 'linear')
doTweenY('i2', '2Bar', 745, 0.5, 'linear')

elseif curStep == 1600 then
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
doTweenX('move3', 'quagmirecool', 300, 8.5, 'linear')
doTweenX('move5', 'Peter', 2130, 8.5, 'linear')

elseif t == 'moveo2' then

doTweenX('move3', 'quagmirecool', 300, 9, 'linear')
doTweenX('move4', 'gf', 2130, 9, 'linear')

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