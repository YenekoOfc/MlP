function onCreate()
precacheSound('shotgun')

	for i = 0, getProperty('unspawnNotes.length')-1 do
		if getPropertyFromGroup('unspawnNotes', i, 'noteType') == 'shotgun2' then --Check if the note on the chart is a Bullet Note
		if songName == 'sbohloq' then
        setPropertyFromGroup('unspawnNotes', i, 'texture', 'PinkiePoints'); --Change texture
		else
        setPropertyFromGroup('unspawnNotes', i, 'texture', 'PinkieShotgunNotes'); --Change texture
        end
		setPropertyFromGroup('unspawnNotes', i, 'noAnimation', true); -- make it so original character doesn't sing these notes

		setPropertyFromGroup('unspawnNotes', i, 'ignoreNote', false); --Miss has penalties

			end
		end
	end

function goodNoteHit(id, direction, noteType, isSustainNote)
if noteType == 'shotgun2' then
setProperty('health', getProperty('health') + 0.5)
objectPlayAnimation('qug2', 'haha', false)
playSound('shotgun')
cameraShake('camGame', 0.05, 0.2)
cameraShake('camHUD', 0.05, 0.2)
end
end
