local angleshit = 1;
local anglevar = 12;
function onStartCountdown()
	setTextFont('scoreTxt', 'vcr.ttf')
	setTextFont('timeTxt', 'vcr.ttf')
	setTextFont('botplayTxt', 'vcr.ttf')
	if not downscroll then
		setProperty('timeTxt.y', 10)
	else
		setProperty('timeTxt.y', screenHeight*0.9 + 20)
	end
	--for i = 0, getProperty('unspawnNotes.length')-1 do
		--if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
			--setPropertyFromGroup('unspawnNotes', i, 'texture', 'glitchnotes'); --Change texture
			--setPropertyFromGroup('unspawnNotes', i, 'antialiasing', false)
		--end
	--end
end

--function onBeatHit()
	--if curBeat % 2 == 0 then
		--angleshit = anglevar;
	--else
		--angleshit = -anglevar;
	--end
	--setGraphicSize('iconP1', angleshit*10)
	--setGraphicSize('iconP2', angleshit*-10)
	--setProperty('iconP1.angle',angleshit*3)
	--setProperty('iconP2.angle',angleshit*-3)
	--doTweenAngle('turn', 'iconP1', 0, stepCrochet*0.004, 'circOut')
	--doTweenX('tuin', 'iconP1', -angleshit*8, crochet*0.001, 'linear')
	--doTweenAngle('tt', 'iconP2', 0, stepCrochet*0.004, 'circOut')
	--doTweenX('ttrn', 'iconP2', -angleshit*8, crochet*0.001, 'linear')
	--end

function onUpdate(elapsed)
	setProperty('iconP2.antialiasing', false)
	health = getProperty('health')
	if health >= 0 then
		for i=0,4,1 do
			setPropertyFromGroup('opponentStrums', i, 'texture', 'glitchnotes')
			setPropertyFromGroup('opponentStrums', i, 'antialiasing', false)
		end
	end
end

function onCreatePost()
 -- Properly set note positions without repeating
    --setPropertyFromGroup('strumLineNotes', 0, 'x', 92)
    --setPropertyFromGroup('strumLineNotes', 1, 'x', 204)
    --setPropertyFromGroup('strumLineNotes', 2, 'x', 316)
    --setPropertyFromGroup('strumLineNotes', 3, 'x', 428)

    -- Set textures for opponent strums
    for i = 0, getProperty('opponentStrums.length') - 1 do
        setPropertyFromGroup('opponentStrums', i, 'texture', 'glitchnotes')
    end

     -- Change unspawned note textures
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'glitchnotes')
        end

        local noteType = getPropertyFromGroup('unspawnNotes', i, 'noteType')
        if noteType == 'RainbowNotes' then
        	setPropertyFromGroup('unspawnNotes', i, 'texture', 'RainbowDashNotes')
        elseif noteType == 'StewieNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'StewieNotes')
        elseif noteType == 'PinkieEvil' or noteType == 'PeterNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'PinkieNotes')
        elseif noteType == 'FluttersHaven' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'CleveLandNotes')
        elseif noteType == 'JoeNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'JoeNotes')
        elseif noteType == 'SweetieBellBoth' or noteType == 'SweetieBellNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'SweetieBellNotes')
        elseif noteType == 'TwilightNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'GiggityNotes')
        end
    end
end