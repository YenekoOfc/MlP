function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'RainbowNotes' then --Check if the note on the chart is a Bullet Note
        	if songName == 'whloq' then
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'RainbowDashNotesLoq'); --Change texture
			else
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'RainbowDashNotes'); --Change texture
            end
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties


            end
        end
    end
end

function goodNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'RainbowNotes' then
if songName == 'fragmented-royalty' then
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
if noteType == 'RainbowNotes' then
if dadName == 'briandark' or dadName == 'brianrooten' or dadName == 'PinkieHome' or dadName == 'brianrooten-apple' or dadName == 'brianrootenloq' or dadName == 'PinkieHomeloq' then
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