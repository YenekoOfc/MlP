function onCreate()
	precacheImage('characters/LamentsPinkie')
	precacheImage('characters/LamentsTwilight')
    precacheImage('characters/AppleBloom_Survivor')
    precacheImage('characters/LamentsApplejack')
    precacheImage('characters/Survivor Rarity Laments')
    if songName == 'yside' then
    precacheImage('characters/AppleBloom_Uncorrupting')
    precacheImage('characters/PibbyApplebloom')
    else
    precacheImage('characters/CorruptedPinkamena')
    precacheImage('characters/HalfCorruptedPinkie')
    end
    if songName == 'good' then
    precacheImage('characters/HalfCorruptedTwilight')
    end
    if songName == 'golden closure' then
    precacheImage('characters/Pibby-Spike')
	precacheImage('characters/Scootie_Survivor')
    precacheImage('characters/Survivor Dash Laments')
    precacheImage('characters/Survivor Spike')
    precacheImage('characters/Survivor_Sweetie')
    precacheImage('characters/SurvivorFluttershyLaments')
    precacheImage('characters/Survivor Twilight Laments')
    end
    if songName == 'bside' or songName == 'zs' then
    precacheImage('characters/Peter')
    end
    if not lowQuality then
	precacheImage('Castle/Inkfall');
    end
	precacheImage('Castle/Sky');
	precacheImage('Castle/Wall');
	precacheImage('Castle/Midground');
	precacheImage('Castle/Foreground');
    if songName ~= 'badvip' then
	precacheImage('Castle/Twiggie');
    end
	precacheImage('Castle/DashZaza');
	precacheImage('Castle/TheEnd');
	precacheImage('animated/airborne/bg2');
    if songName == 'ratified' then
    if not lowQuality then
    precacheImage('animated/speed');
    precacheImage('animated/rooten/line');
    end
    precacheImage('animated/rooten/whitebg2');
    else
    precacheImage('animated/rooten/whitebg');
    end

    if not lowQuality then
	makeAnimatedLuaSprite('inkfall', 'Castle/Inkfall', 2210, 100);
	setScrollFactor('inkfall', 0.95, 0.95);
	addAnimationByPrefix('inkfall', 'idle', 'ink waterfall', 15, true);
	objectPlayAnimation('inkfall', 'idle');
	setProperty('inkfall.flipX',true)
    end
	makeLuaSprite('pillar', 'Castle/Foreground', 3200, 100);
	setScrollFactor('pillar', 1, 1);
    if songName ~= 'badvip' then
	makeLuaSprite('twiggie', 'Castle/Twiggie', 1530, 930)
	scaleObject('twiggie', 1.28, 1.28);
	setProperty('twiggie.alpha', 0);
	setLuaSpriteScrollFactor('twiggie',1, 1);
    end
	makeAnimatedLuaSprite('DashZaza', 'Castle/DashZaza', 2400, 600);
	setScrollFactor('DashZaza', 1, 1);
	scaleObject('DashZaza', 0.66, 0.66)
	addAnimationByPrefix('DashZaza', 'idle', 'Dash', 24, true);
	objectPlayAnimation('DashZaza', 'idle');
	setProperty('DashZaza.alpha', 0);

	makeLuaSprite('TheEnd', 'Castle/TheEnd', 200, 30)
	scaleObject('TheEnd', 1.2, 1.2);
	setProperty('TheEnd.alpha', 1);
	setLuaSpriteScrollFactor('TheEnd',0.9, 0.9);
	setProperty('TheEnd.alpha', 0);

-- PLACE ALL
	if not lowQuality then
	addLuaSprite('inkfall', true);
    end
    if songName ~= 'badvip' then
	addLuaSprite('twiggie',true);
    end
	addLuaSprite('DashZaza',true);
	--addLuaSprite('FlutterZaza',true);
	addLuaSprite('TheEnd',true);
	addLuaSprite('pillar', true);

    makeAnimatedLuaSprite('Bg1', 'animated/airborne/bg', 200, -90);
    addAnimationByPrefix('Bg1', 'Bg1Anim', 'bg anim',24, true)
	scaleObject('Bg1', 1.25, 1.25);

	makeLuaSprite('skystill', 'animated/airborne/skystill',-900,-300)
	scaleObject('skystill', 1.25, 1.25);
	setLuaSpriteScrollFactor('skystill',0, 0);

	--makeAnimatedLuaSprite('sparks', 'animated/airborne/sparks',-600,-300)
	--addAnimationByPrefix('sparks', 'sparksAnim', 'sparks anim',24, true)
	--setProperty('sparks.alpha', 0);
	--scaleObject('sparks', 1.25, 1.25);
	--setLuaSpriteScrollFactor('sparks',0, 0);
	--addLuaSprite('sparks',false);
    if songName ~= 'good' or songName ~= 'golden closure' then
	makeAnimatedLuaSprite('Bg2', 'animated/airborne/bg2', 200, -90);
    addAnimationByPrefix('Bg2', 'Bg2Anim', 'bg2 anim',24, true)
	setProperty('Bg2.alpha', 0);
	scaleObject('Bg2', 1.25, 1.25);
    addLuaSprite('Bg2',false);
    end
	makeLuaSprite('hue', 'animated/airborne/hue',-600,-300)
	scaleObject('hue', 1.25, 1.25);
	setProperty('hue.alpha', 0);
	setLuaSpriteScrollFactor('hue',0, 0);
	addLuaSprite('hue',false);

	makeAnimatedLuaSprite('sky', 'animated/airborne/sky', -900, -300);
    addAnimationByPrefix('sky', 'skyAnim', 'sky anim',24, true);
	scaleObject('sky', 1.25, 1.25);
	setProperty('sky.alpha', 0);
	setLuaSpriteScrollFactor('sky',0, 0);

    if songName ~= 'ratified' then
	makeAnimatedLuaSprite('white', 'animated/rooten/whitebg', 350, -360);
	addAnimationByPrefix('white','whiteanm','whitebg idle',24,true)
	setProperty('white.alpha', 0);
	scaleObject('white', 2.5, 2.5);
    addLuaSprite('white',false);
    end

    addLuaSprite('sky',false);
	addLuaSprite('skystill',false);
    addLuaSprite('Bg1',false);
    if songName ~= 'good' or songName ~= 'golden closure' then
    if not lowQuality then
	makeAnimatedLuaSprite('effectd_Anm', 'animated/effect', -550, -300);
	addAnimationByPrefix('effectd_Anm','effectdanm','effect animation',24,true)
	setObjectCamera('effectd_Anm', 'other')
	setProperty('effectd_Anm.alpha', 0)
	scaleObject('effectd_Anm', 1.73, 1.73);
	addLuaSprite('effectd_Anm', false)
    end
    end
    if songName == 'ratified' then
	makeLuaSprite('C2', 'animated/C2', 0, 0)
	setObjectCamera('C2', 'hud')
	setProperty('C2.alpha',0)
	addLuaSprite('C2')
    if not lowQuality then
	makeAnimatedLuaSprite('line', 'animated/rooten/line', 0, 0);
	addAnimationByPrefix('line','line','line line',24,true)
	setObjectCamera('line', 'other')
	setProperty('line.alpha', 0)
	scaleObject('line', 1, 1);
	addLuaSprite('line', true)

    makeAnimatedLuaSprite('speed', 'animated/speed', 400, 90);
    addAnimationByPrefix('speed', 'spreadxd', 'speed idle',24, true)
	scaleObject('speed', 6.00, 6.00);
	setProperty('speed.alpha', 0)
	addLuaSprite('speed',false);
    end
    makeAnimatedLuaSprite('whitebg2', 'animated/rooten/whitebg2', 350, -360);
	addAnimationByPrefix('whitebg2','whiteanm','whitebg idle',24,true)
	setProperty('whitebg2.alpha', 0);
	scaleObject('whitebg2', 2.5, 2.5);
	addLuaSprite('whitebg2',false);
    end
end

function onCreatePost()
setProperty('iconP2.y', getProperty('iconP2.y') + 30)
end

function onUpdatePost()
    P1Mult = getProperty('healthBar.x') + ((getProperty('healthBar.width') *        getProperty('healthBar.percent') * 0.01) + (150 * getProperty('iconP1.scale.x') - 150) / 2 - 26)
    P2Mult = getProperty('healthBar.x') + ((getProperty('healthBar.width') * getProperty('healthBar.percent') * 0.01) - (150 * getProperty('iconP2.scale.x')) / 2 - 26 * 2)


    setProperty('iconP1.x',P1Mult - 130)
    setProperty('iconP1.flipX',true)

    setProperty('iconP2.x',P2Mult + 130)
    setProperty('iconP2.flipX',true)

    setProperty('healthBar.flipX',true)
    setProperty('healthBarBG.flipX',true)
end