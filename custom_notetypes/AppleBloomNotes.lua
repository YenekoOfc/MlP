function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'AppleBloomNotes' then --Check if the note on the chart is a Bullet Note
        	if songName == 'loq' or songName == 'loqvip' or songName == 'loqbad' or songName == 'loqbadvip' or songName == 'sbohloq' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'AppleBloomNotesLoq'); --Change texture
            else
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'AppleBloomNotes'); --Change texture
            end
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
            end
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'AppleBloomNotes' then
if boyfriendName == 'QuagmireFV' or boyfriendName == 'QuagmireShotgunFV' or boyfriendName == 'QuagmireShotgunFVTwo' or boyfriendName == 'Applebloom-yside' or boyfriendName == 'Applebloom-yside-hC' or boyfriendName == 'AppleBloomSBOHloq' or boyfriendName == 'AppleScootDuoloq' or boyfriendName == 'AppleScooterFlutterTrioloq' then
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

function opponentNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'AppleBloomNotes' then
if boyfriendName == 'QuagmireFV' or boyfriendName == 'QuagmireShotgunFV' or boyfriendName == 'QuagmireShotgunFVTwo' or boyfriendName == 'Applebloom-yside' or boyfriendName == 'Applebloom-yside-hC' or boyfriendName == 'AppleBloomSBOHloq' or boyfriendName == 'AppleScootDuoloq' or boyfriendName == 'AppleScooterFlutterTrioloq' then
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
