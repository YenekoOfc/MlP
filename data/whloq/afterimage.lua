
local Intensity = 100
local BlendMode = 'add'
local afterimageEnabled = false --Options: add,alpha,darken,difference,erase,hardlight,invert,layer,lighten,multiply,normal,overlay,screen,shader,subtract

-- I don't know how to apply the afterimage effects on extra characters (applebloom/peter & rarity/cleveland)

function onCreatePost()

	BfHealthBarColor = RGBtoHex(getProperty('boyfriend.healthColorArray'))
    gfHealthBarColor = RGBtoHex(getProperty('gf.healthColorArray'))
	DadHealthBarColor = RGBtoHex(getProperty('dad.healthColorArray'))

	Colors ={ --choose a color here lol
		NoColor = {'FFFFFF','FFFFFF','FFFFFF','FFFFFF'},
        Pinkie = {'F3B6CF','F3B6CF','F3B6CF','F3B6CF'},
        Apple = {'FFC261','FFC261','FFC261','FFC261'},
        Flutter = {'F3B6CF','F3B6CF','F3B6CF','F3B6CF'},
        Rainbow = {'9EDBF9','9EDBF9','9EDBF9','9EDBF9'},
        Twilight = {'B689C8','B689C8','B689C8','B689C8'},
        Rarity = {'5E4FA2','5E4FA2','5E4FA2','5E4FA2'},
        AppleBloom = {'F4F49B','F4F49B','F4F49B','F4F49B'},
        Scootaloo = {'FBBA64','FBBA64','FBBA64','FBBA64'},
        Sweetie = {'B28DC0','B28DC0','B28DC0','B28DC0'},
		CMYK = {'00FFFF','FF00FF','FFFF00','000000'},
		Strums = {'C24B99','00FFFF','12FA05','F9393F'},
		StrumsPixel = {'E276FF','3DCAFF','71E300','FF884E'},
		BfHPBar = {BfHealthBarColor,BfHealthBarColor,BfHealthBarColor,BfHealthBarColor},
        gfHPBar = {gfHealthBarColor,gfHealthBarColor,gfHealthBarColor,gfHealthBarColor},
		DadHPBar = {DadHealthBarColor,DadHealthBarColor,DadHealthBarColor,DadHealthBarColor},
        PeterHPBar = {PeterHealthBarColor,PeterHealthBarColor,PeterHealthBarColor,PeterHealthBarColor},
        ClevelandRaraHPBar = {ClevelandRaraHealthBarColor,ClevelandRaraHealthBarColor,ClevelandRaraHealthBarColor,ClevelandRaraHealthBarColor}
	}


	bfTag = 'GhostPlayer'
 	bfColor = Colors.Rarity

    gfTag = 'GhostGF'
	gfColor = Colors.Pinkie

 	dadTag = 'GhostOpponent'
 	dadColor = Colors.Rainbow

    PeterTag = 'GhostPeter'
	PeterColor = Colors.Pinkie

    ClevelandRaraTag = 'GhostClevelandRara'
	ClevelandRaraColor = Colors.Rarity

end

function goodNoteHit(id, direction, noteType, isSustainNote)
  if not afterimageEnabled then return end

 local bfAnimName = getProperty('boyfriend.animation.curAnim.name')
    if bfAnimName ~= nil and bfAnimName:sub(1, 4) == 'sing' then
        local bfImage = getProperty('boyfriend.imageFile')
        local bfFrame = getProperty('boyfriend.animation.frameName')
        local bfTag = 'bfAfterimage'..direction

        makeAnimatedLuaSprite(bfTag, bfImage, getProperty('boyfriend.x'), getProperty('boyfriend.y'))
        addAnimationByPrefix(bfTag, 'AnyPose', bfFrame, 0, false)
        setObjectOrder(bfTag, getObjectOrder('boyfriendGroup')-1)
        setProperty(bfTag..'.offset.x', getProperty('boyfriend.offset.x'))
        setProperty(bfTag..'.offset.y', getProperty('boyfriend.offset.y'))
        setProperty(bfTag..'.color', getColorFromHex(bfColor[direction+1])) -- Assuming bf uses gfColor
        setProperty(bfTag..'.flipX', getProperty('boyfriend.flipX'))
        setProperty(bfTag..'.scale.x', getProperty('boyfriend.scale.x'))
        setProperty(bfTag..'.scale.y', getProperty('boyfriend.scale.y'))
        setProperty(bfTag..'.antialiasing', getProperty('boyfriend.antialiasing'))
        setBlendMode(bfTag, BlendMode)
        addLuaSprite(bfTag)

        -- Movement
        if direction == 0 then
            doTweenX('MoveTween'..bfTag, bfTag, getProperty('boyfriend.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..bfTag, bfTag, getProperty('boyfriend.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..bfTag, bfTag, getProperty('boyfriend.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..bfTag, bfTag, getProperty('boyfriend.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..bfTag, bfTag, 0, 0.5)
    end

    -- Check Girlfriend
    local gfAnimName = getProperty('gf.animation.curAnim.name')
    if gfAnimName ~= nil and gfAnimName:sub(1, 4) == 'sing' then
        local gfImage = getProperty('gf.imageFile')
        local gfFrame = getProperty('gf.animation.frameName')
        local gfTag = 'gfAfterimage'..direction

        makeAnimatedLuaSprite(gfTag, gfImage, getProperty('gf.x'), getProperty('gf.y'))
        addAnimationByPrefix(gfTag, 'AnyPose', gfFrame, 0, false)
        setObjectOrder(gfTag, getObjectOrder('gfGroup')-1)
        setProperty(gfTag..'.offset.x', getProperty('gf.offset.x'))
        setProperty(gfTag..'.offset.y', getProperty('gf.offset.y'))
        setProperty(gfTag..'.color', getColorFromHex(gfColor[direction+1]))
        setProperty(gfTag..'.flipX', getProperty('gf.flipX'))
        setProperty(gfTag..'.scale.x', getProperty('gf.scale.x'))
        setProperty(gfTag..'.scale.y', getProperty('gf.scale.y'))
        setProperty(gfTag..'.antialiasing', getProperty('gf.antialiasing'))
        setBlendMode(gfTag, BlendMode)
        addLuaSprite(gfTag)

        if direction == 0 then
            doTweenX('MoveTween'..gfTag, gfTag, getProperty('gf.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..gfTag, gfTag, getProperty('gf.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..gfTag, gfTag, getProperty('gf.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..gfTag, gfTag, getProperty('gf.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..gfTag, gfTag, 0, 0.5)
    end

    local PeterAnimName = getProperty('Peter.animation.curAnim.name')
    if PeterAnimName ~= nil and PeterAnimName:sub(1, 4) == 'sing' then
        local PeterImage = getProperty('applebloomloq.imageFile')
        local PeterFrame = getProperty('Peter.animation.frameName')
        local PeterTag = 'PeterAfterimage'..direction

        makeAnimatedLuaSprite(PeterTag, Character_Image_Name, getProperty('Peter.x'), getProperty('Peter.y'))
        addAnimationByPrefix(PeterTag, 'AnyPose', PeterFrame, 0, false)
        setObjectOrder(PeterTag, getObjectOrder('PeterGroup')-1)
        setProperty(PeterTag..'.offset.x', getProperty('Peter.offset.x'))
        setProperty(PeterTag..'.offset.y', getProperty('Peter.offset.y'))
        setProperty(PeterTag..'.color', getColorFromHex(PeterColor[direction+1]))
        setProperty(PeterTag..'.flipX', getProperty('Peter.flipX'))
        setProperty(PeterTag..'.scale.x', getProperty('Peter.scale.x'))
        setProperty(PeterTag..'.scale.y', getProperty('Peter.scale.y'))
        setProperty(PeterTag..'.antialiasing', getProperty('Peter.antialiasing'))
        setBlendMode(PeterTag, BlendMode)
        addLuaSprite(PeterTag)

        -- Movement
        if direction == 0 then
            doTweenX('MoveTween'..PeterTag, PeterTag, getProperty('Peter.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..PeterTag, PeterTag, getProperty('Peter.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..PeterTag, PeterTag, getProperty('Peter.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..PeterTag, PeterTag, getProperty('Peter.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..PeterTag, PeterTag, 0, 0.5)
    end

    local ClevelandRaraAnimName = getProperty('ClevelandRara.animation.curAnim.name')
    if ClevelandRaraAnimName ~= nil and ClevelandRaraAnimName:sub(1, 4) == 'sing' then
        local ClevelandRaraImage = getProperty('rarityloq.imageFile')
        local ClevelandRaraFrame = getProperty('ClevelandRara.animation.frameName')
        local ClevelandRaraTag = 'ClevelandRaraAfterimage'..direction

        makeAnimatedLuaSprite(ClevelandRaraTag, Character_Image_Name, getProperty('ClevelandRara.x'), getProperty('ClevelandRara.y'))
        addAnimationByPrefix(ClevelandRaraTag, 'AnyPose', PeterFrame, 0, false)
        setObjectOrder(ClevelandRaraTag, getObjectOrder('ClevelandRaraGroup')-1)
        setProperty(ClevelandRaraTag..'.offset.x', getProperty('ClevelandRara.offset.x'))
        setProperty(ClevelandRaraTag..'.offset.y', getProperty('ClevelandRara.offset.y'))
        setProperty(ClevelandRaraTag..'.color', getColorFromHex(ClevelandRaraColor[direction+1]))
        setProperty(ClevelandRaraTag..'.flipX', getProperty('ClevelandRara.flipX'))
        setProperty(ClevelandRaraTag..'.scale.x', getProperty('ClevelandRara.scale.x'))
        setProperty(ClevelandRaraTag..'.scale.y', getProperty('ClevelandRara.scale.y'))
        setProperty(ClevelandRaraTag..'.antialiasing', getProperty('ClevelandRara.antialiasing'))
        setBlendMode(ClevelandRaraTag, BlendMode)
        addLuaSprite(ClevelandRaraTag)

        -- Movement
        if direction == 0 then
            doTweenX('MoveTween'..ClevelandRaraTag, ClevelandRaraTag, getProperty('ClevelandRara.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..ClevelandRaraTag, ClevelandRaraTag, getProperty('ClevelandRara.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..ClevelandRaraTag, ClevelandRaraTag, getProperty('ClevelandRara.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..ClevelandRaraTag, ClevelandRaraTag, getProperty('ClevelandRara.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..ClevelandRaraTag, ClevelandRaraTag, 0, 0.5)
    end
end

function opponentNoteHit(id, direction, noteType, isSustainNote)
    if not afterimageEnabled then return end

	local dadAnimName = getProperty('dad.animation.curAnim.name')
    if dadAnimName ~= nil and dadAnimName:sub(1, 4) == 'sing' then
        local dadImage = getProperty('dad.imageFile')
        local dadFrame = getProperty('dad.animation.frameName')
        local dadTag = 'dadAfterimage'..direction

        makeAnimatedLuaSprite(dadTag, dadImage, getProperty('dad.x'), getProperty('dad.y'))
        addAnimationByPrefix(dadTag, 'AnyPose', dadFrame, 0, false)
        setObjectOrder(dadTag, getObjectOrder('dadGroup')-1)
        setProperty(dadTag..'.offset.x', getProperty('dad.offset.x'))
        setProperty(dadTag..'.offset.y', getProperty('dad.offset.y'))
        setProperty(dadTag..'.color', getColorFromHex(dadColor[direction+1])) -- Assuming bf uses gfColor
        setProperty(dadTag..'.flipX', getProperty('dad.flipX'))
        setProperty(dadTag..'.scale.x', getProperty('dad.scale.x'))
        setProperty(dadTag..'.scale.y', getProperty('dad.scale.y'))
        setProperty(dadTag..'.antialiasing', getProperty('dad.antialiasing'))
        setBlendMode(dadTag, BlendMode)
        addLuaSprite(dadTag)

        -- Movement
        if direction == 0 then
            doTweenX('MoveTween'..dadTag, dadTag, getProperty('dad.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..dadTag, dadTag, getProperty('dad.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..dadTag, dadTag, getProperty('dad.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..dadTag, dadTag, getProperty('dad.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..dadTag, dadTag, 0, 0.5)
    end

    local bfAnimName = getProperty('boyfriend.animation.curAnim.name')
    if bfAnimName ~= nil and bfAnimName:sub(1, 4) == 'sing' then
        local bfImage = getProperty('boyfriend.imageFile')
        local bfFrame = getProperty('boyfriend.animation.frameName')
        local bfTag = 'bfAfterimage'..direction

        makeAnimatedLuaSprite(bfTag, bfImage, getProperty('boyfriend.x'), getProperty('boyfriend.y'))
        addAnimationByPrefix(bfTag, 'AnyPose', bfFrame, 0, false)
        setObjectOrder(bfTag, getObjectOrder('boyfriendGroup')-1)
        setProperty(bfTag..'.offset.x', getProperty('boyfriend.offset.x'))
        setProperty(bfTag..'.offset.y', getProperty('boyfriend.offset.y'))
        setProperty(bfTag..'.color', getColorFromHex(bfColor[direction+1])) -- Assuming bf uses gfColor
        setProperty(bfTag..'.flipX', getProperty('boyfriend.flipX'))
        setProperty(bfTag..'.scale.x', getProperty('boyfriend.scale.x'))
        setProperty(bfTag..'.scale.y', getProperty('boyfriend.scale.y'))
        setProperty(bfTag..'.antialiasing', getProperty('boyfriend.antialiasing'))
        setBlendMode(bfTag, BlendMode)
        addLuaSprite(bfTag)

        -- Movement
        if direction == 0 then
            doTweenX('MoveTween'..bfTag, bfTag, getProperty('boyfriend.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..bfTag, bfTag, getProperty('boyfriend.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..bfTag, bfTag, getProperty('boyfriend.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..bfTag, bfTag, getProperty('boyfriend.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..bfTag, bfTag, 0, 0.5)
    end

      local gfAnimName = getProperty('gf.animation.curAnim.name')
    if gfAnimName ~= nil and gfAnimName:sub(1, 4) == 'sing' then
        local gfImage = getProperty('gf.imageFile')
        local gfFrame = getProperty('gf.animation.frameName')
        local gfTag = 'gfAfterimage'..direction

        makeAnimatedLuaSprite(gfTag, gfImage, getProperty('gf.x'), getProperty('gf.y'))
        addAnimationByPrefix(gfTag, 'AnyPose', gfFrame, 0, false)
        setObjectOrder(gfTag, getObjectOrder('gfGroup')-1)
        setProperty(gfTag..'.offset.x', getProperty('gf.offset.x'))
        setProperty(gfTag..'.offset.y', getProperty('gf.offset.y'))
        setProperty(gfTag..'.color', getColorFromHex(gfColor[direction+1]))
        setProperty(gfTag..'.flipX', getProperty('gf.flipX'))
        setProperty(gfTag..'.scale.x', getProperty('gf.scale.x'))
        setProperty(gfTag..'.scale.y', getProperty('gf.scale.y'))
        setProperty(gfTag..'.antialiasing', getProperty('gf.antialiasing'))
        setBlendMode(gfTag, BlendMode)
        addLuaSprite(gfTag)

        if direction == 0 then
            doTweenX('MoveTween'..gfTag, gfTag, getProperty('gf.x') - Intensity, 0.5, 'linear')
        elseif direction == 1 then
            doTweenY('MoveTween'..gfTag, gfTag, getProperty('gf.y') + Intensity, 0.5, 'linear')
        elseif direction == 2 then
            doTweenY('MoveTween'..gfTag, gfTag, getProperty('gf.y') - Intensity, 0.5, 'linear')
        elseif direction == 3 then
            doTweenX('MoveTween'..gfTag, gfTag, getProperty('gf.x') + Intensity, 0.5, 'linear')
        end

        doTweenAlpha('AlphaTween'..gfTag, gfTag, 0, 0.5)
    end
end

function onTweenCompleted(tag)
    if tag == 'AlphaTweenBf1' then
        setProperty(bfTag..'1.visible', false)
    elseif tag == 'AlphaTweenBf2' then
        setProperty(bfTag..'2.visible', false)
    elseif tag == 'AlphaTweenBf3' then
        setProperty(bfTag..'3.visible', false)
    elseif tag == 'AlphaTweenBf4' then
        setProperty(bfTag..'4.visible', false)
    end

     if tag == 'AlphaTweengf1' then
        setProperty(gfTag..'1.visible', false)
    elseif tag == 'AlphaTweengf2' then
        setProperty(gfTag..'2.visible', false)
    elseif tag == 'AlphaTweengf3' then
        setProperty(gfTag..'3.visible', false)
    elseif tag == 'AlphaTweengf4' then
        setProperty(gfTag..'4.visible', false)
    end

      if tag == 'AlphaTweenPeter1' then
        setProperty(PeterTag..'1.visible', false)
    elseif tag == 'AlphaTweenPeter2' then
        setProperty(PeterTag..'2.visible', false)
    elseif tag == 'AlphaTweenPeter3' then
        setProperty(PeterTag..'3.visible', false)
    elseif tag == 'AlphaTweenPeter4' then
        setProperty(PeterTag..'4.visible', false)
    end

        if tag == 'AlphaTweenClevelandRara1' then
        setProperty(ClevelandRaraTag..'1.visible', false)
    elseif tag == 'AlphaTweenClevelandRara2' then
        setProperty(ClevelandRaraTag..'2.visible', false)
    elseif tag == 'AlphaTweenClevelandRara3' then
        setProperty(ClevelandRaraTag..'3.visible', false)
    elseif tag == 'AlphaTweenClevelandRara4' then
        setProperty(ClevelandRaraTag..'4.visible', false)
    end

    if tag == 'AlphaTweenDad1' then
        setProperty(dadTag..'1.visible', false)
    elseif tag == 'AlphaTweenDad2' then
        setProperty(dadTag..'2.visible', false)
    elseif tag == 'AlphaTweenDad3' then
        setProperty(dadTag..'3.visible', false)
    elseif tag == 'AlphaTweenDad4' then
        setProperty(dadTag..'4.visible', false)
    end
end

function RGBtoHex(RGB) -- behold, the most mid RGB to Hex converter to exist LMAO

    Decimal1 = math.floor(RGB[1]/16)
    Decimal2 = ((RGB[1]/16)%1)*16

    Decimal3 = math.floor(RGB[2]/16)
    Decimal4 = ((RGB[2]/16)%1)*16

    Decimal5 = math.floor(RGB[3]/16)
    Decimal6 = ((RGB[3]/16)%1)*16

    LetterValues = 'ABCDEF'

-- testing "string.sub" shit lol
    if Decimal1 == 10 then
        Decimal1 = string.sub(LetterValues, 1,1)
    elseif Decimal1 == 11 then
        Decimal1 = string.sub(LetterValues, 2,2)
    elseif Decimal1 == 12 then
        Decimal1 = string.sub(LetterValues, 3,3)
    elseif Decimal1 == 13 then
        Decimal1 = string.sub(LetterValues, 4,4)
    elseif Decimal1 == 14 then
        Decimal1 = string.sub(LetterValues, 5,5)
    elseif Decimal1 == 15 then
        Decimal1 = string.sub(LetterValues, 6,6)
    end
    if Decimal2 == 10 then
        Decimal2 = string.sub(LetterValues, 1,1)
    elseif Decimal2 == 11 then
        Decimal2 = string.sub(LetterValues, 2,2)
    elseif Decimal2 == 12 then
        Decimal2 = string.sub(LetterValues, 3,3)
    elseif Decimal2 == 13 then
        Decimal2 = string.sub(LetterValues, 4,4)
    elseif Decimal2 == 14 then
        Decimal2 = string.sub(LetterValues, 5,5)
    elseif Decimal2 == 15 then
        Decimal2 = string.sub(LetterValues, 6,6)
    end
    if Decimal3 == 10 then
        Decimal3 = string.sub(LetterValues, 1,1)
    elseif Decimal3 == 11 then
        Decimal3 = string.sub(LetterValues, 2,2)
    elseif Decimal3 == 12 then
        Decimal3 = string.sub(LetterValues, 3,3)
    elseif Decimal3 == 13 then
        Decimal3 = string.sub(LetterValues, 4,4)
    elseif Decimal3 == 14 then
        Decimal3 = string.sub(LetterValues, 5,5)
    elseif Decimal3 == 15 then
        Decimal3 = string.sub(LetterValues, 6,6)
    end
    if Decimal4 == 10 then
        Decimal4 = string.sub(LetterValues, 1,1)
    elseif Decimal4 == 11 then
        Decimal4 = string.sub(LetterValues, 2,2)
    elseif Decimal4 == 12 then
        Decimal4 = string.sub(LetterValues, 3,3)
    elseif Decimal4 == 13 then
        Decimal4 = string.sub(LetterValues, 4,4)
    elseif Decimal4 == 14 then
        Decimal4 = string.sub(LetterValues, 5,5)
    elseif Decimal4 == 15 then
        Decimal4 = string.sub(LetterValues, 6,6)
    end
    if Decimal5 == 10 then
        Decimal5 = string.sub(LetterValues, 1,1)
    elseif Decimal5 == 11 then
        Decimal5 = string.sub(LetterValues, 2,2)
    elseif Decimal5 == 12 then
        Decimal5 = string.sub(LetterValues, 3,3)
    elseif Decimal5 == 13 then
        Decimal5 = string.sub(LetterValues, 4,4)
    elseif Decimal5 == 14 then
        Decimal5 = string.sub(LetterValues, 5,5)
    elseif Decimal5 == 15 then
        Decimal5 = string.sub(LetterValues, 6,6)
    end
    if Decimal6 == 10 then
        Decimal6 = string.sub(LetterValues, 1,1)
    elseif Decimal6 == 11 then
        Decimal6 = string.sub(LetterValues, 2,2)
    elseif Decimal6 == 12 then
        Decimal6 = string.sub(LetterValues, 3,3)
    elseif Decimal6 == 13 then
        Decimal6 = string.sub(LetterValues, 4,4)
    elseif Decimal6 == 14 then
        Decimal6 = string.sub(LetterValues, 5,5)
    elseif Decimal6 == 15 then
        Decimal6 = string.sub(LetterValues, 6,6)
    end
        Hex1 = Decimal1
        Hex2 = Decimal2
        Hex3 = Decimal3
        Hex4 = Decimal4
        Hex5 = Decimal5
        Hex6 = Decimal6
        local HexCode = table.concat{Hex1,Hex2,Hex3,Hex4,Hex5,Hex6}
    return HexCode
end

function onStepHit()
    if curStep == 128 or curStep == 448 or curStep == 1024 then
        afterimageEnabled = true

    elseif curStep == 320 or curStep == 768 then
        afterimageEnabled = false
    end
end
