function onBeatHit()
 --GAME EVENTS

    -- Pibby Idle
    if curBeat % 2 == 0 then
		objectPlayAnimation('pibby', 'idle');
	end


    -- Remove Pibby and Bring forward Pinkie & Pibby
    if curBeat == 218 then
    setObjectOrder('gfGroup', 20); --7

    setObjectOrder('pibby', 0);
    end

    if not lowQuality then
        -- Spotlight over Pinkie and BF
        if curBeat == 934 then
            -- move spotlight
            doTweenX('spotlightx', 'spotlight1', -2810, 0.0001, 'linear');
            doTweenY('spotlighty', 'spotlight1', -2020, 0.0001, 'linear');

            -- Flip spotlight
            scaleObject('spotlight1', 0.9, 1);
            setProperty('spotlight1.flipX', false);

            doTweenAlpha('spotlightAlphaTween', 'spotlight1', 0.7, 1, 'linear');
        end

        --Remove Bf and Pinkie Spotlight
        if curBeat == 966 then
            doTweenAlpha('spotlightAlphaTween', 'spotlight1', 0, 1, 'linear');
        end

        -- End Laser Animation
        if curBeat == 358 then
            -- hide animation
            --setObjectOrder('twilightSpeaks', 0);
            --show gameplay sprite
            --setObjectOrder('dadGroup', 15);

            end

end
        -- Make Screen cut to Black
        if curBeat == 1090 then
            if not lowQuality then
            doTweenAlpha('spotlightAlphaTween', 'spotlight1', 1, 0.01, 'linear');
            doTweenX('spotlightx', 'spotlight1', -1000, 0.0001, 'linear');
            cameraFade('game', '000000', 0.005, true);
            doTweenAlpha('turnOff', 'glitch', 0, 0.2, 'linear');
            else
            cameraFade('game', '000000', 0.005, true);
            end
        end
    --end



end





function onStepHit()

    -- Twilight Spotlight Start
    if curStep == 572 then
        if not lowQuality then
        doTweenAlpha('spotlightAlphaTween', 'spotlight1', 1, 0.00001, 'linear');
        end
        doTweenColor('twiBlack', "dad", 'FFFFFF', 0.01, 'linear');
    end

if not lowQuality then
        -- Twilight Spotlight End
        if curStep == 610 then
            doTweenAlpha('spotlightAlphaTween', 'spotlight1', 0, 1, 'linear');
        end

        -- Friendship Problem ZOOM
        if curStep == 1411 then

            doTweenZoom('screenZoom', 'camGame', 1, 1.8, 'quintOut');
        end

    end
end

function noteMiss(id, direction, noteType, isSustainNote)
	-- Damage increase when miss
	if getProperty('dad.animation.curAnim.name') == 'shoot' then
		if difficulty == 2 then
			setProperty('health', getProperty('health') - 0.10);
		elseif difficulty == 1 then
			setProperty('health', getProperty('health') - 0.075);
		else
			setProperty('health', getProperty('health') - 0.05);
		end
	end

	-- Determine color type (shoot = purple / normal = black)
	local isShoot = (getProperty('dad.animation.curAnim.name') == 'shoot')
	local baseColor = isShoot and '800080' or '000080'

	-- === Who gets colored ===
	local bfColor = baseColor
	local gfColor = nil
	local pibbyColor = nil

	-- Only GF for Pinkie notes
	if noteType == 'PinkieNotes' then
		gfColor = baseColor
		bfColor = nil -- Boyfriend ignored for these
	end

	-- Only PIBBY2 for Pibby notes
	if noteType == 'PibbyNotes' then
		pibbyColor = baseColor
		bfColor = nil -- Boyfriend ignored for these
	end

	-- Miss visual effect (rotation)
	local angleTag = ''
	if isShoot then
		angleTag = 'glitch' .. direction
		noteTweenAngle(angleTag, direction + 4, 270, 0.3, 'bounceOut')
	else
		angleTag = 'broke' .. direction
		noteTweenAngle(angleTag, direction + 4, -30, 0.3, 'bounceOut')
	end

	-- Apply tweens only where needed
	if bfColor then
		doTweenColor('missTween', 'boyfriend', bfColor, 0.2, 'quintInOut')
	end
	if gfColor then
		doTweenColor('missTween2', 'gf', gfColor, 0.2, 'quintInOut')
	end
	if pibbyColor then
		doTweenColor('missTween3', 'pibby2', pibbyColor, 0.2, 'quintInOut')
	end

	-- Miss sound per direction
	if direction == 0 then playSound('missleft', 1)
	elseif direction == 1 then playSound('missdown', 1)
	elseif direction == 2 then playSound('missup', 1)
	elseif direction == 3 then playSound('missright', 1)
	end
end

function onTweenCompleted(tag)
	if tag == 'missTween' then
		doTweenColor('normalbf', 'boyfriend', 'FFFFFF', 1, 'quintOut');
	elseif tag == 'missTween2' then
		doTweenColor('normalgf', 'gf', 'FFFFFF', 1, 'quintOut');
	elseif tag == 'missTween3' then
		doTweenColor('normalpibby2', 'pibby2', 'FFFFFF', 1, 'quintOut');
	end

	for i = 0, 3 do
		if tag == 'broke'..i or tag == 'glitch'..i then
			noteTweenAngle('fix'..i, 4 + i, 0, 1, 'quadInOut')
		end
	end
end

function onEvent(name, value1, value2)
    if name == 'Change Character' then
        local charID = tonumber(value1)
        local newChar = value2

        --Reset colors and cancel tweens on old characters
        if charID == 0 then -- Boyfriend
            cancelTween('missTween')
            cancelTween('normalbf')
            setProperty('boyfriend.color', getColorFromHex('FFFFFF'))
        elseif charID == 1 then -- Dad
            --usually not needed, but safe to reset if he can change too
            setProperty('dad.color', getColorFromHex('FFFFFF'))
        elseif charID == 2 then -- Girlfriend
            cancelTween('missTween2')
            cancelTween('normalgf')
            setProperty('gf.color', getColorFromHex('FFFFFF'))
        end
    end
end

