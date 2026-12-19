--function onEvent(name,value1,value2)
    --if name == 'changeLyrics' then
    --makeLuaText('bruhtxt', value1, 1250 , 0, 540)
    --setTextSize('bruhtxt', 30)
    --addLuaText('bruhtxt')
    --setObjectCamera('bruhtxt', 'other')
    --setTextColor('bruhtxt', value2)
    --setTextString(value1)
    --end

lyricNumber = 0

function onEvent(name, value1, value2)
    if name == 'changeLyrics' then
        lyricNumber = lyricNumber + 1
        lyricNumber2 = lyricNumber -1
        lyricNumber3 = lyricNumber -2
        lyricNumber4 = lyricNumber -3
        makeLuaText(lyricNumber, '', screenWidth, 0, 550)
        addLuaText(lyricNumber)
        setTextSize(lyricNumber, 40)
        setTextString(lyricNumber, value1)
        setTextColor(lyricNumber, value2)
        setTextFont(lyricNumber, 'vcr.ttf')
        doTweenY(lyricNumber, lyricNumber, 500, 0.5, 'QuadOut')
        doTweenY(lyricNumber2, lyricNumber2, 450, 0.5, 'QuadOut')
        doTweenY(lyricNumber3, lyricNumber3, 400, 0.5, 'QuadOut')
        setProperty(lyricNumber2 .. '.alpha', 0.45)
        setProperty(lyricNumber3 .. '.alpha', 0)
        setProperty(lyricNumber4 .. '.visible', false)
    end
    if name == 'Laser' then
        --setObjectX('laser', getCharacterX('dad') + 100);    unused
        setProperty('laser.x', getCharacterX('dad') + 100);
        triggerEvent('Play Animation', 'shoot', 'dad');
        addLuaSprite('laser', true);
        --setObjectOrder('laser',4);  unsued
        doTweenX('laser shoot', 'laser', 2000, 0.2, 'linear');
        doTweenColor('wallColorl', 'wall', '800080', 0.2, 'quadIn');
        doTweenColor('floorColor', 'midground', '800080', 0.2, 'quadIn');
        doTweenColor('inkfellColor', 'inkfall', '800080', 0.2, 'quadIn');
        doTweenColor('pillarColor', 'pillar', '800080', 0.2, 'quadIn');

        doTweenAlpha('filterAlphal', 'glitch', 0.8, 0.1, 'linear');
    end
end

function onCreatePost()

    addCharacterToList('brianrooten-apple')
    addCharacterToList('brianrooten')
    addCharacterToList('CorruptCleveland-Rara')
    addCharacterToList('CorruptCleveland')
    addCharacterToList('twilight-p')
    addCharacterToList('twilight-pL') -- laser
    addCharacterToList('twilight-pS') -- sad
    addCharacterToList('bf-p')
    addCharacterToList('bf-pD') -- dodge
    addCharacterToList('bf-pS') -- smile
    addCharacterToList('pinkie-p') -- with pibby
    addCharacterToList('pinkie-pC') -- cannon

    ---Hides some backgrounds
    setProperty('sky.visible', false)
    setProperty('glitch.visible', false)
    setProperty('wall.visible', false)
    setProperty('midground.visible', false)
    setProperty('inkfall.visible', false)
    setProperty('pillar.visible', false)

    setProperty('dad.color', '000000')
    setProperty('boyfriend.color', '000000')

    doTweenAlpha('iconP1', 'iconP1', 0, 0.001, 'linear')
doTweenAlpha('healthBar', 'healthBar', 0, 0.001, 'linear')
doTweenAlpha('timeTxt', 'timeTxt', 0, 0.001, 'linear')
doTweenAlpha('timeBar', 'timeBar', 0, 0.001, 'linear')
doTweenAlpha('scoreTxt', 'scoreTxt', 0, 0.001, 'linear')
doTweenAlpha('iconP2', 'iconP2', 0, 0.001, 'linear')
doTweenAlpha('healthBarBG', 'healthbarBG', 0, 0.001, 'linear')
doTweenAlpha('timeBarBG', 'timeBarBG', 0, 0.001, 'linear')

    ---HealthBar Invisibility
    --setProperty('healthBar.visible', false);
    --setProperty('healthBarBG.visible', false);
    --setProperty('iconP1.visible', false);
    --setProperty('iconP2.visible', false);

    ---TimeBar Invisibility
    --setProperty('timeBar.visible', false);
    --setProperty('timeBarBG.visible', false);

    --setProperty('gf.flipX', true)
    setProperty('gf.visible', false)
    setProperty('pibby2.visible', false)
    setProperty('pibby.alpha', 0)

end

function onStepHit()
    if curStep == 356 then
        noteTweenAlpha('dad1', 0, 0, 2, 'linear')
        noteTweenAlpha('dad2', 1, 0, 2, 'linear')
        noteTweenAlpha('dad3', 2, 0, 2, 'linear')
        noteTweenAlpha('dad4', 3, 0, 2, 'linear')
        setProperty('white.visible', false)
        setProperty('dad.visible', false)
        setProperty('boyfriend.visible', false)
    elseif curStep == 442 then
    setProperty('sky.visible', true)
    setProperty('wall.visible', true)
    setProperty('midground.visible', true)
    setProperty('inkfall.visible', true)
    setProperty('pillar.visible', true)

    --setObjectOrder('gfGroup', 20);
    setProperty('pibby.alpha', 1)
    setProperty('dad.visible', true)
    setProperty('boyfriend.visible', true)

    if middlescroll then
    noteTweenAlpha('dad1', 0, 0.5, 20, 'linear')
    noteTweenAlpha('dad2', 1, 0.5, 20, 'linear')
    noteTweenAlpha('dad3', 2, 0.5, 20, 'linear')
    noteTweenAlpha('dad4', 3, 0.5, 20, 'linear')
    else
    noteTweenAlpha('dad1', 0, 1, 20, 'linear')
    noteTweenAlpha('dad2', 1, 1, 20, 'linear')
    noteTweenAlpha('dad3', 2, 1, 20, 'linear')
    noteTweenAlpha('dad4', 3, 1, 20, 'linear')
    end

     doTweenAlpha('iconP1', 'iconP1', 1, 0.001, 'linear')
    doTweenAlpha('healthBar', 'healthBar', 1, 0.001, 'linear')
    doTweenAlpha('timeTxt', 'timeTxt', 1, 0.001, 'linear')
    doTweenAlpha('timeBar', 'timeBar', 1, 0.001, 'linear')
    doTweenAlpha('scoreTxt', 'scoreTxt', 1, 0.001, 'linear')
    doTweenAlpha('iconP2', 'iconP2', 1, 0.001, 'linear')
    doTweenAlpha('healthBarBG', 'healthbarBG', 1, 0.001, 'linear')
    doTweenAlpha('timeBarBG', 'timeBarBG', 1, 0.001, 'linear')

    --setProperty('healthBar.visible', true);
    --setProperty('healthBarBG.visible', true);
    --setProperty('iconP1.visible', true);
    --setProperty('iconP2.visible', true);

    --setProperty('timeBar.visible', true);
    --setProperty('timeBarBG.visible', true);

    triggerEvent('Change Character', 'dad', 'twilight-p')

    doTweenColor('01', 'boyfriend', 'ffffff', 0.0001, 'linear')
    doTweenColor('02', 'dad', '000000', 0.0001, 'linear')

    --doTweenAngle('screenTilt', 'camGame', 5, 8, 'quadInOut');
    --doTweenZoom('screenZoom', 'camGame', 0.8, 8, 'quadInOut');
    --elseif curStep == 401 then
        --doTweenAngle('screenTilt', 'camGame', 0, 1.5, 'backOut');
        --doTweenZoom('screenZoom', 'camGame', 0.7, 1, 'quadInOut');
    elseif curStep == 570 then
        cameraFlash('camOther', 'ffffff', 1, true)
        doTweenColor('01', 'boyfriend', 'ffffff', 0.0001, 'linear')
        doTweenColor('02', 'dad', 'ffffff', 0.0001, 'linear')
        --doTweenAngle('screenTilt', 'camGame', 0, 1.5, 'backOut');
        --doTweenZoom('screenZoom', 'camGame', 1, 4, 'quadIn');
    elseif curStep == 575 then
        triggerEvent('changeLyrics', 'The Clock Is Ticking, Twilight', 'BC7FCE')
    elseif curStep == 584 then
        triggerEvent('changeLyrics', 'The - Clock - Is - T-T-T-Ticking-ng-ng-ng', 'BC7FCE')
    elseif curStep == 616 then
        triggerEvent('changeLyrics', '', 'FFFFFF')
        triggerEvent('Add Camera Zoom', '0.02', '')
    elseif curStep == 872 then
        --doTweenX('05', 'pinkiepopup', 0, 1, 'linear')
        setProperty('pibby.alpha', 0)
        setProperty('gf.visible', true)
        triggerEvent('Play Animation', 'scared', 'bf')
    elseif curStep == 888 then
        doTweenX('05', 'pinkiepopup', -500, 1, 'linear')
    elseif curStep == 996 then
        removeLuaSprite('pinkiepopup')
        triggerEvent('Change Character', 'bf', 'bf-pS')
    elseif curStep == 1112 then
        triggerEvent('changeLyrics', 'H-H-i-i gi-ir-ls', 'BC7FCE')
    elseif curStep == 1128 then
        triggerEvent('changeLyrics', '', 'FFFFFF')
        triggerEvent('Add Camera Zoom', '-0.015', '')
    elseif curStep == 1160 or curStep == 1192 or curStep == 1224 then
        triggerEvent('Add Camera Zoom', '-0.015', '')
    elseif curStep == 1384 then
        triggerEvent('Play Animation', 'fp', 'dad')
        triggerEvent('changeLyrics', 'If-If i cant find a friendship pro-pro-problem-m-m', 'BC7FCE')
        --doTweenAngle('screenTilt', 'camGame', 0, 1.5, 'backOut');
        --doTweenZoom('screenZoom', 'camGame', 1, 4, 'quadIn');
    elseif curStep == 1411 then
        triggerEvent('changeLyrics', 'Ill ma-a-ake a friendship pro-pro-problem-m-m', 'BC7FCE')
        triggerEvent('Alt Idle Animation', 'gf', '-alt')
    elseif curStep == 1432 then
        triggerEvent('changeLyrics', '', 'FFFFFF')
        triggerEvent('Change Character', 'bf', 'bf-pD')
        triggerEvent('Change Character', 'dad', 'twilight-pL')
    elseif curStep == 1488 then
        triggerEvent('Play Animation', 'hehehe', 'dad')
    elseif curStep == 1492 or curStep == 1616 then
        triggerEvent('Play Animation', 'charge', 'dad')
    elseif curStep == 1496 then
        setProperty('glitch.visible', true)
        triggerEvent('Play Animation', 'shoot', 'dad')
        triggerEvent('Laser', '', '')
    elseif curStep == 1500 or curStep == 1504 or curStep == 1508 or curStep == 1512 or curStep == 1516 or curStep == 1520 or curStep == 1522 or curStep == 1524 or curStep == 1526 or curStep == 1532 or curStep == 1536 or curStep == 1540 or curStep == 1544 or curStep == 1548 then
        triggerEvent('Play Animation', 'shoot', 'dad')
        triggerEvent('Laser', '', '')
        -- shooting phase 1`
    elseif curStep == 1551 then
        triggerEvent('changeLyrics', 'Awesome', 'FFFFC5')
        triggerEvent('Play Animation', 'awesome', 'gf')
    elseif curStep == 1560 then
        triggerEvent('changeLyrics', '', 'FFFFFF')
    elseif curStep == 1624 or curStep == 1626 or curStep == 1627 or curStep == 1628 or curStep == 1630 or curStep == 1632 or curStep == 1636 or curStep == 1637 or curStep == 1638 or curStep == 1639 or curStep == 1640 or curStep == 1644 or curStep == 1646 or curStep == 1650 or curStep == 1651 or curStep == 1652 or curStep == 1656 or curStep == 1660 or curStep == 1664 or curStep == 1668 or curStep == 1676 or curStep == 1680 or curStep == 1684 or curStep == 1685 or curStep == 1686 then
        triggerEvent('Play Animation', 'shoot', 'dad')
        triggerEvent('Laser', '', '')
        -- shooting phase 2
    elseif curStep == 1688 then
        cameraFlash('camOther', 'ffffff', 1, true)
        triggerEvent('Change Character', 'dad', 'CorruptCleveland')
        triggerEvent('Alt Idle Animation', 'gf', '')
    elseif curStep == 1752 then
        setProperty('rarity.alpha', 1)
        triggerEvent('Change Character', 'dad', 'CorruptCleveland-Rara')
    elseif curStep == 1784 then
        setProperty('pibby2.visible', true)
        triggerEvent('Change Character', 'bf', 'bf-pS')
        triggerEvent('Change Character', 'gf', 'pinkie-pC')
        --doTweenX('06', 'pibbypopup', 0, 1, 'linear')
    --elseif curStep == 1800 then
        --doTweenX('05', 'pibbypopup', -500, 1, 'linear')
    elseif curStep == 1816 then
        removeLuaSprite('pibbypopup')
    elseif curStep == 2456 then
        cameraFlash('camOther', 'ffffff', 1, true)
        setProperty('pibby2.visible', false)
        setProperty('rarity.alpha', 0)
        triggerEvent('Change Character', 'dad', 'brianrooten')
        triggerEvent('Change Character', 'gf', 'pinkie-p')
    elseif curStep == 2584 then
        setProperty('applejack.alpha', 1)
        triggerEvent('Change Character', 'dad', 'brianrooten-apple')
    elseif curStep == 3224 then
        cameraFlash('camOther', 'ffffff', 1, true)
        setProperty('pibby2.visible', true)
        setProperty('applejack.alpha', 0)
        triggerEvent('Change Character', 'dad', 'twilight-pS')
        triggerEvent('Change Character', 'gf', 'pinkie-pC')
    elseif curStep == 3736 then
        cameraFlash('camOther', 'ffffff', 1, true)
        setProperty('pibby2.visible', false)
        triggerEvent('Change Character', 'gf', 'pinkie-p')
    	triggerEvent('Alt Idle Animation', 'dad', '-alt')
    elseif curStep == 3864 then
        setProperty('pibby2.visible', true)
        triggerEvent('Alt Idle Animation', 'dad', '')
        triggerEvent('Change Character', 'gf', 'pinkie-pC')
    elseif curStep == 3992 then
        triggerEvent('changeLyrics', 'You three look like you are doing greater too', 'BC7FCE')
    elseif curStep == 4017 then
        triggerEvent('changeLyrics', 'Looks like three good friends who obviously dont need the help of another will glow', 'BC7FCE')
    elseif curStep == 4064 then
        triggerEvent('changeLyrics', '[Screams]', 'BC7FCE')
        triggerEvent('Add Camera Zoom', '0.5', '')
        --triggerEvent('Screen Shake', '0.02', '')
        cameraShake('camGame',0.1,0.5)
    elseif curStep == 4072 then
        cameraFlash('camOther', 'ffffff', 1, true)
        triggerEvent('changeLyrics', '', 'FFFFFF')
    elseif curStep == 4108 or curStep == 4140 or curStep == 4188 then
        --triggerEvent('Screen Shake', '0.5', '0.02')
        cameraShake('camGame',0.1,0.25)
    elseif curStep == 4200 then
        setProperty('pibby2.visible', false)
        triggerEvent('Change Character', 'gf', 'pinkie-p')
    elseif curStep == 4328 then
        triggerEvent('Play Animation', 'scream', 'gf')
    elseif curStep == 4360 then
    cameraFlash('camOther', 'ffffff', 5, true)
    setProperty('sky.alpha', 0)
    setProperty('Bg2.alpha', 0)
    setProperty('sparks.alpha', 0)
    setProperty('hue.alpha', 0)
    setProperty('twiggie.alpha', 0)
    setProperty('DashZaza.alpha', 0)
    setProperty('FlutterZaza.alpha', 0)
    setProperty('TheEnd.alpha', 0)
    setProperty('dad.alpha', 0)
    setProperty('boyfriend.alpha', 0)
    setProperty('gf.alpha', 0)
    setProperty('pibby.alpha', 0)
    setProperty('effectd_Anm.alpha', 0.5)
    removeLuaSprite('boo', true)
    removeLuaSprite('Bg1', true)
    removeLuaSprite('inkfall', true)
    removeLuaSprite('sky', true)
    removeLuaSprite('wall', true)
    removeLuaSprite('midground', true)
    removeLuaSprite('inkfall', true)
    removeLuaSprite('pillar', true)
    setProperty('skystill.alpha', 0)
    elseif curStep == 617 or curStep == 1129 or curStep == 1433 or curStep == 1561 or curStep == 4073 then
    triggerEvent('changeLyrics', '', 'FFFFFF')
    end
end

function onUpdatePost(elapsed)
    if curStep > 92100 and curStep < 101400 then
        function noteMiss(id, direction, noteType, isSustainNote)
            setProperty('health', getProperty('health') - 0.10)
        end
    end
end

function onTweenCompleted(tag)
    -- A tween you called has been completed, value "tag" is it's tag
    -- setObjectX('laser', getCharacterX('dad') + 100);
    --doTweenX('laser return', 'laser', getCharacterX('dad') + 100, 0.001, 'linear');
    if tag == 'laser shoot' then
    removeLuaSprite('laser', false);
    end

    if tag == 'wallColorl' then

        doTweenColor('wallColor', 'wall', 'FFFFFF', 1, 'quadIn');
        doTweenColor('floorColor', 'midground', 'FFFFFF', 1, 'quadIn');
        doTweenColor('inkfellColor', 'inkfall', 'FFFFFF', 1, 'quadIn');
        doTweenColor('pillarColor', 'pillar', 'FFFFFF', 1, 'quadIn');

        --doTweenAlpha('filterAlpha', 'glitch', 0, 0.7, 'quadIn');
        end

        if tag == 'filterAlphal' then

        doTweenAlpha('filterAlpha', 'glitch', 0, 2, 'quadOut');
        end
end