function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'TwilightNotes' then --Check if the note on the chart is a Bullet Note
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'GiggityNotes'); --Change texture
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
            end
        end
    end
end

Memories = false -- used in dusk till dawn vip to make twilight do her alt animation (Well, not anymore)

function opponentNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'TwilightNotes' then
if Memories == true then
if dadName == 'twilight-pS' then
if direction == 0 then
triggerEvent('Play Animation', 'singLEFT-alt', 'dad')
elseif direction == 1 then
triggerEvent('Play Animation', 'singDOWN-alt', 'dad')
elseif direction == 2 then
triggerEvent('Play Animation', 'singUP-alt', 'dad')
elseif direction == 3 then
triggerEvent('Play Animation', 'singRIGHT-alt', 'dad')
end
end
else
if dadName == 'worried twilight' or dadName == 'twilight-p' or dadName == 'twilight-pL' or dadName == 'twilight-pS' then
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
end

function onStepHit()
if songName == 'dtdvip' then
if curStep == 4072 then
Memories = true
elseif curStep == 4200 then
Memories = false
end
end
end
