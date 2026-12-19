function onCreate()

	makeLuaSprite('spilt', 'animated/Mompoms/spilt', -500, -200);
    scaleObject('spilt', 0.75, 0.75);
    addLuaSprite('spilt',false);

    makeLuaSprite('fade', 'animated/Mompoms/fade', -500, -200);
    scaleObject('fade', 1, 1);
    scaleObject('fade', 0.75, 0.75);
    addLuaSprite('fade',true);
    setProperty('fade.alpha', 0.75)

	--makeLuaSprite('clam', 'animated/fv/clam', -500, -200);
	--scaleObject('clam', 0.75, 0.75);
	--addLuaSprite('clam',false);

    --makeLuaSprite('cottage', 'animated/Mompoms/cottage', -500, -200);
    --setLuaSpriteScrollFactor('cottage', 0.9, 0.9);
    --addLuaSprite('cottage', false);

    makeAnimatedLuaSprite('separater', 'animated/Mompoms/separater', 650, -200)
    addAnimationByPrefix('separater', 'separateranm', 'dividerbitch instance', 24, true)
    scaleObject('separater', 1, 1);
    addLuaSprite('separater', false);
    setProperty('separater.visible', true)
	--setObjectCamera('separater', 'hud') -- or 'game'

	--screenCenter('separater')
	--addRel('separater.y', -50)
	--addRel('separater.scale.y', 0.4)
	--addLuaSprite("separater");

	--close(true); --For performance reasons, close this script once the stage is fully loaded, as this script won't be used anymore after loading the stage

	precacheImage('characters/BOYFRIEND')
	precacheImage('characters/newfs')
end

function updatePrecamera()
	if songName == 'Mompoms' then
		if curBeat <= 1 then
			setProperty('camFollowPos.x',   545.818)
			setProperty('camFollowPos.y',  339.705)
		end
	end
end