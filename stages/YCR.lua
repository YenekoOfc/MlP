function onCreatePost()
    precacheImage('NormalDash')
addCharacterToList('ycr_sonicPIXEL', 'dad');
precacheImage('NormalScoot')
addCharacterToList('ycr_bfPIXEL', 'bf');
precacheImage('Rainbow Remade')
addCharacterToList('ycr_sonicPIXEL2', 'dad');
precacheImage('Scootaloo Factory Mid')
addCharacterToList('ycr_bfPIXEL2', 'bf');

    precacheImage('brim')
precacheImage('ice cap floor')
precacheImage('ice cap floor')
precacheImage('ice cap bg')
precacheImage('scrapbrainfloor2')
precacheImage('scrapbrainfloor1')
precacheImage('shaderscrapbrain')
precacheImage('shaderscrapbrain2')
precacheImage('scrapbrain')
precacheImage('minion')
precacheImage('minion2')
precacheImage('static')

precacheImage('3')

precacheImage('2')

precacheImage('1')

precacheImage('go')

precacheImage('Phase3Static')

precacheImage('pixelNotes')



precacheImage('bg')

precacheImage('bg2')

precacheImage('grass')


precacheImage('encoreBFRTX')
precacheImage('ycr_boyfriend_sprite_sheet')
precacheImage('Sonic_EXE_Pixel')
precacheImage('ycr_sonic_sheet')
precacheImage('YCR_EncoreRTX')


end


function onCreate()

makeLuaSprite('bg', 'YCR/bg', -400, 0)
addLuaSprite('bg', false)
scaleObject('bg', 1, 1)
setScrollFactor('bg', 0.9, 0.9);

makeLuaSprite('bg2', 'YCR/bg2', -400, -30)
addLuaSprite('bg2', false)
scaleObject('bg2', 1, 1)
setScrollFactor('bg2', 0.8, 0.8)

makeLuaSprite('brim', 'YCR/brimRTX', -50, -60)
addLuaSprite('brim', false)
scaleObject('brim', 1, 1.1)


makeLuaSprite('grass', 'YCR/grassRTX', -300, 0)
addLuaSprite('grass', false)
scaleObject('grass', 1, 1)

makeLuaSprite('scrapbrain', 'YCR/scrapbrain', -230, -300)
addLuaSprite('scrapbrain', false)
scaleObject('scrapbrain', 1, 1)
setScrollFactor('scrapbrain', 0.9, 0.9);

makeLuaSprite('shaderscrapbrain', 'YCR/shaderscrapbrain', -230, 0)
addLuaSprite('shaderscrapbrain', false)
scaleObject('shaderscrapbrain', 1, 1)
setScrollFactor('shaderscrapbrain', 0.9, 0.9);

makeLuaSprite('shaderscrapbrain2', 'YCR/shaderscrapbrain2', -230, 0)
addLuaSprite('shaderscrapbrain2', false)
scaleObject('shaderscrapbrain2', 1, 1)
setScrollFactor('shaderscrapbrain2', 0.9, 0.9);

makeLuaSprite('scrapbrainfloor2', 'YCR/scrapbrainfloorRTX', -50, -60)
addLuaSprite('scrapbrainfloor2', false)
scaleObject('scrapbrainfloor2', 1, 1.1)


makeLuaSprite('scrapbrainfloor1', 'YCR/scrapbrainfloorRTX', -50, -60)
addLuaSprite('scrapbrainfloor1', false)
scaleObject('scrapbrainfloor1', 1, 1.1)


makeLuaSprite('ice cap bg', 'YCR/ice cap bg', -50, -150)
addLuaSprite('ice cap bg', false)
scaleObject('ice cap bg', 1, 1)
setScrollFactor('ice cap bg', 0.9, 0.9);


makeLuaSprite('ice cap floor', 'YCR/ice cap floor', -50, -150)
addLuaSprite('ice cap floor', false)
scaleObject('ice cap floor', 0.9, 0.9)

makeLuaSprite('minion', 'YCR/minion', -100, 100)
addLuaSprite('minion', true)
scaleObject('minion', 1.2, 1.2)
setScrollFactor('minion', 0.9, 0.9);

makeLuaSprite('minion2', 'YCR/minion2', -100, 100)
addLuaSprite('minion2', true)
scaleObject('minion2', 1.2, 1.2)
setScrollFactor('minion2', 0.9, 0.9);


setProperty('scrapbrain.visible',false)
setProperty('bg2.visible',false)
setProperty('shaderscrapbrain2.visible',false)
setProperty('shaderscrapbrain.visible',false)
setProperty('scrapbrainfloor1.visible',false)
setProperty('scrapbrainfloor2.visible',false)
setProperty('ice cap bg.visible',false)
setProperty('ice cap floor.visible',false)
setProperty('brim.visible',false)
setProperty('minion2.visible',false)


setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'ThisStinks')
setPropertyFromClass('GameOverSubstate', 'loopSoundName', 'RainbowDeath')
setPropertyFromClass('GameOverSubstate', 'endSoundName', 'ScootalooRetry')

end
