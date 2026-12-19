function onCreate()

    for i = 0, getProperty('unspawnNotes.length')-1 do
        if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'SweetieBellNotes' then --Check if the note on the chart is a Bullet Note
        	if songName == 'sbohloq' then
        	setPropertyFromGroup('unspawnNotes', i, 'texture', 'SweetieBellNotesLoq'); --Change texture
			else
            setPropertyFromGroup('unspawnNotes', i, 'texture', 'SweetieBellNotes'); --Change texture
            end
			setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes
            if getPropertyFromGroup('unspawnNotes', i, 'mustPress') then --Doesn't let Dad/Opponent notes get ignored
                setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties
            end
        end
    end
end


ENABLE = false -- prevents flutterbelle from spazzing out with fluttershy and sweetie belle sing together

function opponentNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'SweetieBellNotes' then
if ENABLE == true then
if dadName == 'Retep and Cleveland' or dadName == 'Retep' or dadName == 'FlutterBelleloq' or dadName == 'halfcorruptsweetiebelleloq' then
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
if songName == 'sbohloq' then
if curStep == 768 or curStep == 1408 then
ENABLE = true
elseif curStep == 1088 then
ENABLE = false
end
end
if songName == 'sbohvip' then
if curStep == 592 or curStep == 1584 then
ENABLE = true
elseif curStep == 1232 or curStep == 1617 then
ENABLE = false
end
end
if songName == 'sbohbside' then -- they never singed at the same time
if curStep == 640 then
ENABLE = true
end
end
if songName == 'sbohspanish' then
if curStep == 864 or curStep == 1728 then
ENABLE = true
elseif curStep == 1408 then
ENABLE = false
end
end
if songName == 'sbohLX' then
if curStep == 672 or curStep == 1824 then
ENABLE = true
elseif curStep == 1504 then
ENABLE = false
end
end
if songName == 'sbohfern' then
if curStep == 574 or curStep == 912 or curStep == 944 then
ENABLE = true
elseif curStep == 896 or curStep == 928 then
ENABLE = false
end
end
end

