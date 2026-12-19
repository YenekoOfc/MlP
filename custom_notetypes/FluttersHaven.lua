function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'FluttersHaven' then --Check if the note on the chart is a Bullet Note
        	if songName == 'whloq' or songName == 'sbohloq' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'FluttersNotesLoq'); --Change texture
            else
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'CleveLandNotes'); --Change texture
            end
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
            end
        end
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'FluttersHaven' then
if dadName == 'CorruptClevelanddark' or dadName == 'CorruptCleveland' or dadName == 'Retep and Cleveland' or dadName == 'loisdark' or dadName == 'CorruptCleveland-Rara' or dadName == 'CorruptFluttershyloq' or dadName == 'FlutterBelleloq' then
if direction == 0 then
triggerEvent('Play Animation', 'singLEFT', 'dad')
elseif direction == 1 then
triggerEvent('Play Animation', 'singDOWN', 'dad')
elseif direction == 2 then
triggerEvent('Play Animation', 'singUP', 'dad')
elseif direction == 3 then
triggerEvent('Play Animation', 'singRIGHT', 'dad')
end
end
end
end
