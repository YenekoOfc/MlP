function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'PinkieNotes' then --Check if the note on the chart is a Bullet Note
        	if songName == 'loq' or songName == 'loqvip' or songName == 'loqbad' or songName == 'loqbadvip' or songName == 'whloq' then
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

ALT = false -- used in dusk till dawn vip to make pinkie to do her dodge/alt animation

function goodNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'PinkieNotes' then
if boyfriendName == 'quagmire' or boyfriendName == 'quagmire2' or boyfriendName == 'peterrooten' or boyfriendName == 'pinkiepieloq' or boyfriendName == 'corruptpinkiepieloq' or boyfriendName == 'RootenPinkiePieloq' then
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
if ALT == true then
if gfName == 'pinkie-p' then
if direction == 0 then
triggerEvent('Play Animation', 'singLEFT-alt', 'gf')
elseif direction == 1 then
triggerEvent('Play Animation', 'singDOWN-alt', 'gf')
elseif direction == 2 then
triggerEvent('Play Animation', 'singUP-alt', 'gf')
elseif direction == 3 then
triggerEvent('Play Animation', 'singRIGHT-alt', 'gf')
end
end
else
if gfName == 'pinkie-p' or gfName == 'pinkie-pC' then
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
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'PinkieNotes' then
if boyfriendName == 'quagmire' or boyfriendName == 'quagmire2' or boyfriendName == 'peterrooten' or boyfriendName == 'pinkiepieloq' or boyfriendName == 'corruptpinkiepieloq' or boyfriendName == 'RootenPinkiePieloq' then
if direction == 0 then
triggerEvent('Play Animation', 'singLEFT', 'boyfriend')
elseif direction == 1 then
triggerEvent('Play Animation', 'singDOWN', 'boyfriend')
elseif direction == 2 then
triggerEvent('Play Animation', 'singUP', 'boyfriend')
elseif direction == 3 then
triggerEvent('Play Animation', 'singRIGHT', 'boyfriend')
end
elseif gfName == 'peter' then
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

function onStepHit()
if songName == 'dtdvip' then
if curStep == 1496 then
ALT = true
elseif curStep == 1688 then
ALT = false
end
end
if songName == 'Dusk Till Dawn' then
if curStep == 1056 then
ALT = true
elseif curStep == 1248 then
ALT = false
end
end
end
