function onCreate()
    precacheImage('characters/AppleBloom_Survivor')
    precacheImage('characters/Corrupted_Fluttershy')
    precacheImage('characters/FlutterBelle')
    if songName == 'sbohvip' then
    precacheImage('characters/LamentsPinkie')
    else
    precacheImage('characters/SurvivorTwilightTeaser')
    end
    precacheImage('characters/Scootie_Survivor')
    precacheImage('characters/SurvivorFluttershy')
    precacheImage('characters/SweetieBell_Uncorrupting')
    if songName == 'sbohfern' then
    precacheImage('characters/SurvivorFluttershyIce')
    precacheImage('characters/brianrooten')
    precacheImage('characters/Survivor_Sweetie')
    if not lowQuality then
	precacheImage('animated/bfbg/leftCorner');
    precacheImage('animated/bfbg/rightCorner');
    end
    precacheImage('animated/bfbg/bottomFloor');
    end
    precacheImage('animated/fv/clam2');
    precacheImage('animated/fv/clam3');
    precacheImage('animated/rooten/white');

	makeLuaSprite('clam', 'animated/fv/clam', -500, -200);
	scaleObject('clam', 1.5, 1.5);
	addLuaSprite('clam',false);

	makeAnimatedLuaSprite('clam2', 'animated/fv/clam2',-700,-170)
	addAnimationByPrefix('clam2', 'Anim', 'clam2 Anim',24, true)
	scaleObject('clam2', 1.5, 1.5);
	setProperty('clam2.visible', false)
	addLuaSprite('clam2',false);

	makeAnimatedLuaSprite('clam3', 'animated/fv/clam3',-700,-170)
	addAnimationByPrefix('clam3', 'Anim', 'clam3 Anim',24, true)
	scaleObject('clam3', 3, 3);
	setProperty('clam3.visible', false)
	addLuaSprite('clam3',false);

	makeAnimatedLuaSprite('white', 'animated/rooten/whitebg', -1075, -650); --900 --500
	addAnimationByPrefix('white','whiteanm','whitebg idle',24,true)
	setProperty('white.visible', false)
	setLuaSpriteScrollFactor('effect',1, 1);
	scaleObject('white', 2.5, 2.5);
	addLuaSprite('white',false)

	makeAnimatedLuaSprite('effect', 'animated/rooten/bgeffect', -630, -300);
	addAnimationByPrefix('effect','bgeffectanm','bgeffect idle',24,true)
	scaleObject('effect', 2, 2);
	addLuaSprite('effect',true)
    if not lowQuality then
    makeAnimatedLuaSprite('effectd_Anm', 'animated/effect', -550, -300);
	addAnimationByPrefix('effectd_Anm','effectdanm','effect animation',24,true)
	setObjectCamera('effectd_Anm', 'other')
	setProperty('effectd_Anm.alpha', 0)
	scaleObject('effectd_Anm', 1.73, 1.73);
	addLuaSprite('effectd_Anm', false)
    end
	makeLuaSprite('bg1', 'animated/twinkle/Manehatten',-2100,-950)
	scaleObject('bg1', 1, 1);
	setProperty('bg1.alpha', 0)
	addLuaSprite('bg1', false)

    if songName == 'sbohfern' then
    makeLuaSprite('cottage', 'animated/fv/cottage', -700, -550);
	scaleObject('cottage', 3, 3);
	setProperty('cottage.alpha', 0)
	addLuaSprite('cottage',false);

    makeAnimatedLuaSprite('bottomFloor', 'animated/bfbg/bottomFloor', -1200, 650);
	addAnimationByPrefix('bottomFloor','Idle', 'Idle', 20, true);
	addAnimationByPrefix('bottomFloor','Spreading', 'Spreading', 20, true);
	scaleObject('bottomFloor', 2, 2);
	setProperty('bottomFloor.alpha', 0)
	addLuaSprite('bottomFloor', false);
    if not lowQuality then
	makeAnimatedLuaSprite('leftCorner', 'animated/bfbg/leftCorner', 900, 450);
	addAnimationByPrefix('leftCorner','Idle', 'Idle', 20, true);
	addAnimationByPrefix('leftCorner','Spreading', 'Spreading', 20, true);
	scaleObject('leftCorner', 1.5, 1.5);
	setProperty('leftCorner.alpha', 0)
	addLuaSprite('leftCorner', false);

	makeAnimatedLuaSprite('rightCorner', 'animated/bfbg/rightCorner', 900, 0);
	addAnimationByPrefix('rightCorner','Idle', 'Idle', 20, true);
	addAnimationByPrefix('rightCorner','Spreading', 'Spreading', 20, true);
	scaleObject('rightCorner', 1.5, 1.5);
	setProperty('rightCorner.alpha', 0)
	addLuaSprite('rightCorner', false);
    end
    makeAnimatedLuaSprite('rain', 'rain', -900, -325);
	setLuaSpriteScrollFactor('rain', 0.3, 0.3);
	scaleObject('rain', 1.5, 1.5);

	makeAnimatedLuaSprite('splash', 'splash', -450, -25);
    scaleObject('splash', 1.5, 1.5);

	addLuaSprite('splash', false);
	addAnimationByPrefix('splash', 'loop', 'splash loop', 15, true);
	addLuaSprite('rain', false);
	addAnimationByPrefix('rain', 'loop', 'rain loop', 15, true);
    setProperty('rain.flipX', false)
    setProperty('splash.flipX', false)
    setProperty('splash.alpha', 0);
    setProperty('rain.alpha', 0);

    --makeLuaSprite('TheEnd', 'Castle/TheEnd', 100, 200) -- UNUSED
    --setProperty('TheEnd.visible', false)
	--scaleObject('TheEnd', 0.85, 0.85);
	--setLuaSpriteScrollFactor('TheEnd',0.9, 0.9);
	--setProperty('TheEnd.alpha', 0);
    --addLuaSprite('TheEnd', false);
    end
end