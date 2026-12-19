function onEvent(name, value1, value2)
	if name == 'Bopping CAM' then
		cameraFlash('camGame', 'FFFFFF', v2, false)
		cameraFlash('camHUD', 'FFFFFF', v2, false)

		v1 = value1
		v2 = value2
	end
end

function onBeatHit()
	if curBeat % 2 == 0 then
		setProperty('camGame.angle', v1*12)
		doTweenAngle('hudTween', 'camGame', 0, 0.5, 'sineInOut')
	else
		setProperty('camGame.angle', v1*-12)
		doTweenAngle('hudTween', 'camGame', 0, 0.5, 'sineInOut')
	end
end