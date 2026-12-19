function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'PinkieEvil' then --Check if the note on the chart is a Bullet Note
            if songName == 'whloq' then
        	setPropertyFromGroup('unspawnNotes', i, 'texture', 'PinkieNotesLoq'); --Change texture
			else
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'PinkieNotes'); --Change texture
            end
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
            end
        end
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'PinkieEvil' then
if gfName == 'peter' or gfName == 'CorruptRootenPinkiePieloq' then
if direction == 0 then
triggerEvent('Play Animation', 'singLEFT', 'gf')
elseif direction == 1 then
triggerEvent('Play Animation', 'singDOWN', 'gf')
elseif direction == 2 then
triggerEvent('Play Animation', 'singUP', 'gf')
elseif direction == 3 then
triggerEvent('Play Animation', 'singRIGHT', 'gf')
end
end
end
end
