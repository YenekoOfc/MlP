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
    if curStep == 56 then
        triggerEvent('changeLyrics', 'Fluttershy?', 'F4F49B')
    elseif curStep == 160 then
        triggerEvent('changeLyrics', 'AppleBloom?', 'F3B6CF')
    elseif curStep == 178 then
        triggerEvent('changeLyrics', 'Is That You?', 'F3B6CF')
    elseif curStep == 224 then
        triggerEvent('changeLyrics', 'Hey!', 'FBBA64')
    elseif curStep == 232 then
        triggerEvent('changeLyrics', 'AppleBloom!', 'FBBA64')
    elseif curStep == 246 then
        triggerEvent('changeLyrics', 'Look Out!', 'FBBA64')
    elseif curStep == 672 then
        triggerEvent('changeLyrics', 'AppleBloom...', 'B28DC0')
    elseif curStep == 680 then
        triggerEvent('changeLyrics', 'Scootaloo...', 'B28DC0')
    elseif curStep == 690 then
        triggerEvent('changeLyrics', 'Please... Help Me...', 'B28DC0')
    elseif curStep == 64 or curStep == 168 or curStep == 192 or curStep == 240 or curStep == 256 or curStep == 704 then
        triggerEvent('changeLyrics', '', 'F4F49B')
    elseif curStep == 65 or curStep == 169 or curStep == 193 or curStep == 241 or curStep == 257 or curStep == 705 then
        triggerEvent('changeLyrics', '', 'F4F49B')
    end
end