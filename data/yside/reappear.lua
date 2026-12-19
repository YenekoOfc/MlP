cover = true

function onStepHit()
if curStep == 64 or curStep == 384 or curStep == 800 or curStep == 896 then
cover = false
elseif curStep == 320 or curStep == 640 or curStep == 832 then
cover = true
end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
    if not cover then return end
    if noteType ~= 'AppleBloomNotes' then return end

    -- fade out
    doTweenAlpha('pinkieFadeOut', 'ClevelandRara', 0.5, 0.1, 'linear')

    -- start a timer to fade back in
    runTimer('pinkieFadeBack', 0.5)
end

function onTimerCompleted(tag, loops, loopsLeft)
    if tag == 'pinkieFadeBack' then
        doTweenAlpha('pinkieFadeIn', 'ClevelandRara', 1, 0.1, 'linear')
    end
end

--function goodNoteHit(id, direction, noteType, isSustainNote)
--if cover == true then
--if noteType == 'AppleBloomNotes' then
--doTweenAlpha('pinkie', 'ClevelandRara', 0.5, 0.1, 'linear')
--else
--doTweenAlpha('pinkie', 'ClevelandRara', 1, 0.1, 'linear')
--end
--end
--end