function onCreatePost()
    -- Properly set note positions without repeating
    setPropertyFromGroup('strumLineNotes', 0, 'x', 92)
    setPropertyFromGroup('strumLineNotes', 1, 'x', 204)
    setPropertyFromGroup('strumLineNotes', 2, 'x', 956)
    setPropertyFromGroup('strumLineNotes', 3, 'x', 1068)

    -- Set textures for opponent strums
    --for i = 0, getProperty('opponentStrums.length') - 1 do
        --setPropertyFromGroup('opponentStrums', i, 'texture', 'NOTE_assets')
    --end

    -- Change unspawned note textures
    for i = 0, getProperty('unspawnNotes.length') - 1 do
        if not getPropertyFromGroup('unspawnNotes', i, 'mustPress') then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'GiggityNotes')
        end

        local noteType = getPropertyFromGroup('unspawnNotes', i, 'noteType')
        if noteType == 'ApplejackNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'JoeNotes')
        elseif noteType == 'AppleBloomABNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'RainbowDashNotes')
        elseif noteType == 'RarityNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'SweetieBellNotes')
        elseif noteType == 'PinkieNotes' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'CleveLandNotes')
        end
    end
end