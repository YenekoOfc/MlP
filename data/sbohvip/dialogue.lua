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
    if curStep == 1190 then
        triggerEvent('changeLyrics', 'No pony pushes the new Fluttershy around', 'F3B6CF')
    elseif curStep == 1218 then
        triggerEvent('changeLyrics', 'NO PONYY!!!', 'F3B6CF')
    elseif curStep == 1232 or curStep == 1233 then
        triggerEvent('changeLyrics', '', 'F3B6CF')
    end
end