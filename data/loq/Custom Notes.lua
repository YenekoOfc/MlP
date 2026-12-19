function onCreatePost()
            for i = 0,3 do
                    setPropertyFromGroup('strumLineNotes',i,'x',-330)
                            end
        for i = 0, getProperty('opponentStrums.length')-1 do
            setPropertyFromGroup('opponentStrums', i, 'texture', 'DankNotes');
        end
         --for i = 0, getProperty('playerStrums.length')-1 do
            --setPropertyFromGroup('playerStrums', i, 'texture', 'LoqNotes');
        --end
        for i = 0, getProperty('unspawnNotes.length')-1 do
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') == false then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'DankNotes');
            end

end
end