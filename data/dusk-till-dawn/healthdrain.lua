--function onCreatePost()
            --for i = 0,3 do
                    --setPropertyFromGroup('strumLineNotes',i,'x',-330)
                            --end
       -- Set textures for opponent strums
    --for i = 0, getProperty('opponentStrums.length') - 1 do
        --setPropertyFromGroup('opponentStrums', i, 'texture', 'PS_Notes')
    --end

    -- Change unspawned note textures
    --for i = 0, getProperty('unspawnNotes.length') - 1 do
        --if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
            --setPropertyFromGroup('unspawnNotes', i, 'texture', 'PS_Notes')
        --end

        --local noteType = getPropertyFromGroup('unspawnNotes', i, 'noteType')
        --if noteType == 'RainbowNotes' then
            --setPropertyFromGroup('unspawnNotes', i, 'texture', 'RainbowDashNotes')
        --elseif noteType == 'FluttersHaven' then
            --setPropertyFromGroup('unspawnNotes', i, 'texture', 'CleveLandNotes')
        --elseif noteType == 'TwilightNotes' then
            --setPropertyFromGroup('unspawnNotes', i, 'texture', 'GiggityNotes')
        --elseif noteType == 'ApplejackNotes' then
            --setPropertyFromGroup('unspawnNotes', i, 'texture', 'ApplejackNotes')
        --elseif noteType == 'RarityNotes' then
            --setPropertyFromGroup('unspawnNotes', i, 'texture', 'RarityNotes')
        --end
    --end
--end

function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.2 then
if dadName == 'twilight-p' then
        setProperty('health', health- 0.020);
elseif dadName == 'twilight-pL' then
        setProperty('health', health- 0.030);
elseif dadName == 'twilight-pS' then
        setProperty('health', health- 0.015);
elseif dadName == 'CorruptCleveland' then
        setProperty('health', health- 0.010);
elseif dadName == 'CorruptCleveland-Rara' then
        setProperty('health', health- 0.020);
elseif dadName == 'brianrooten' then
        setProperty('health', health- 0.020);
elseif dadName == 'brianrooten-apple' then
        setProperty('health', health- 0.030);

end
end
end

function onUpdate(elapsed)
	setProperty('iconP2.antialiasing', false)
	health = getProperty('health')
	if health >= 0 then
		for i=0,4,1 do
			setPropertyFromGroup('opponentStrums', i, 'texture', 'PS_Notes')
			setPropertyFromGroup('opponentStrums', i, 'antialiasing', false)
		end
	end
end
