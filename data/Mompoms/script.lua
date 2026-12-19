function onCreatePost()
    setProperty('gf.visible', false)

    -- Opponent strums
    for i = 0, getProperty('opponentStrums.length') - 1 do
        setPropertyFromGroup('opponentStrums', i, 'texture', 'SillyNotes')
    end

    -- All notes (player + opponent)
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        setPropertyFromGroup('unspawnNotes', i, 'texture', 'CleveLandNotes')
    end
end


function onUpdate()
if cutscene == 1 then -- dad
setProperty('camFollow.x', 400)
setProperty('camFollow.y', 550)
end
end

cutscene = false
lyricNumber = 0

function onEvent(name, value1, value2)
    if name == 'changeLyrics' then
        lyricNumber = lyricNumber + 1
        lyricNumber2 = lyricNumber -1
        lyricNumber3 = lyricNumber -2
        lyricNumber4 = lyricNumber -3
        makeLuaText(lyricNumber, '', screenWidth, 0, 550)
        addLuaText(lyricNumber)
        setTextSize(lyricNumber, 40)
        setTextString(lyricNumber, value1)
        setTextColor(lyricNumber, value2)
        setTextFont(lyricNumber, 'vcr.ttf')
        doTweenY(lyricNumber, lyricNumber, 500, 0.5, 'QuadOut')
        doTweenY(lyricNumber2, lyricNumber2, 450, 0.5, 'QuadOut')
        doTweenY(lyricNumber3, lyricNumber3, 400, 0.5, 'QuadOut')
        setProperty(lyricNumber2 .. '.alpha', 0.45)
        setProperty(lyricNumber3 .. '.alpha', 0)
        setProperty(lyricNumber4 .. '.visible', false)
	end
end

function onStepHit()
if curStep == 1133 then
cutscene = 1
doTweenZoom('zoom', 'camGame', 1.3, (12/5.5), 'cubeOut')
triggerEvent('changeLyrics', '[Laughs]', 'F3B6AF')
elseif curStep == 1139 then
triggerEvent('changeLyrics', 'Thats how you do it!', 'F3B6AF')
elseif curStep == 1150 then
triggerEvent('changeLyrics', '', 'F3B6AF')
elseif curStep == 1152 then
cameraFlash('camOther', 'FFFFFF', 1, true)
doTweenZoom('zoom', 'camGame', 0.7, 0.01, 'linear')
setProperty('defaultCamZoom', 0.7)
cutscene = false
triggerEvent('changeLyrics', '', 'FDF6AF')
--elseif curStep == 128 or curStep == 256 or curStep == 384 or curStep == 512 or curStep == 1280 or curStep == 1408 or curStep == 1536 or curStep == 1664 or curStep == 1792 or curStep == 1920 then
--cameraFlash('camOther', 'FFFFFF', 1, true)
--elseif curStep == 640 then
--cameraFlash('camOther', 'FFFFFF', 3, true)
elseif curStep == 2064 then
triggerEvent('changeLyrics', '[Laughs]', 'FDF6AF')
elseif curStep == 2074 then
triggerEvent('changeLyrics', 'Thanks!', 'FDF6AF')
elseif curStep == 2080 or curStep == 2084 then
triggerEvent('changeLyrics', '', 'FDF6AF')
end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
if getProperty('health') >= 0.1 then
setProperty('health', getProperty('health') - 0.0075)
end
end
