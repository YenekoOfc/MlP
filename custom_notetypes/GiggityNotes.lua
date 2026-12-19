function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'GiggityNotes' then --Check if the note on the chart is a Bullet Note
        	if songName == 'sbohloq' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'TwilightNotesLoq'); --Change texture
			else
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'GiggityNotes'); --Change texture
            end
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
            end
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'GiggityNotes' then
if boyfriendName == 'QuagmireTwinkleTwi' or boyfriendName == 'SurvivorTwilightTeaserloq' then
if direction == 0 then
triggerEvent('Play Animation', 'singLEFT', 'boyfriend')
elseif direction == 1 then
triggerEvent('Play Animation', 'singDOWN', 'boyfriend')
elseif direction == 2 then
triggerEvent('Play Animation', 'singUP', 'boyfriend')
elseif direction == 3 then
triggerEvent('Play Animation', 'singRIGHT', 'boyfriend')
end
end
end
end