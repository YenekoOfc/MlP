function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.2 then
if dadName == 'CorruptClevelanddark' then
        setProperty('health', health- 0.010);
elseif dadName == 'CorruptCleveland' then
        setProperty('health', health- 0.010);
elseif dadName == 'CorruptCleveland2' then
        setProperty('health', health- 0.010);
elseif dadName == 'Retep' then
        setProperty('health', health- 0.015);
elseif dadName == 'Retep and Cleveland' then
        setProperty('health', health- 0.020);
elseif dadName == 'brianrooten' then
        setProperty('health', health- 0.030);


if noteType == 'AppleBloomNotes' then
        setProperty('health', health+ 0.0075);
end
if noteType == 'JoeNotes' then
        setProperty('health', health+ 0.0075);
end
if noteType == 'CleveLandNotes' then
        setProperty('health', health+ 0.0075);
end
if noteType == 'GiggityNotes' then
        setProperty('health', health+ 0.0075);
end

elseif dadName == 'CorruptCleveland2' then
        setProperty('health', health- 0.002);
elseif dadName == 'Retep' then
        setProperty('health', health- 0.01);


if noteType == 'ApplebloomNotes' then
        setProperty('health', health+ 0.013);
end
if noteType == 'JoeNotes' then
        setProperty('health', health+ 0.013);
end
if noteType == 'CleveLandNotes' then
        setProperty('health', health+ 0.013);
end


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
        elseif noteType == 'FluttersHaven' or noteType == 'CleveLandNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'CleveLandNotes')
        elseif noteType == 'AppleBloomNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'AppleBloomNotes')
        elseif noteType == 'JoeNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'JoeNotes')
        elseif noteType == 'SweetieBellBoth' or noteType == 'SweetieBellNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'SweetieBellNotes')
        end
    end
end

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




