function onCreate()
	precacheImage('characters/loq/applebloomloq')
    precacheImage('characters/loq/corruptfluttershy_loq')
    precacheImage('characters/loq/FlutterBelleloq')
    precacheImage('characters/loq/scootalooloq')
    precacheImage('characters/loq/halfcorruptsweetiebelle_loq')
    precacheImage('characters/loq/SurvivorFluttershyloq')
    precacheImage('characters/loq/SurvivorTwilightTeaser_loq')
    precacheImage('animated/fvloq/clam2');
    precacheImage('animated/fvloq/clam3');
    if not lowQuality then
    precacheImage('animated/rooten/line');
    precacheImage('animated/speed');
    end
    --precacheImage('animated/rootenloq/white');
    precacheImage('animated/rootenloq/whitebg2');

    -- clam
	makeLuaSprite('clam', 'animated/fvloq/clam', -500, -200);
	scaleObject('clam', 1.5, 1.5);
	addLuaSprite('clam',false);

    -- loq
    makeLuaSprite('loq', 'animated/airborneloq/loq', -1075, -300);
	setLuaSpriteScrollFactor('loq',1, 1);
	scaleObject('loq', 1.25, 1.25);
	addLuaSprite('loq', true);

    -- clam2
	makeAnimatedLuaSprite('clam2', 'animated/fvloq/clam2',-700,-170)
	addAnimationByPrefix('clam2', 'Anim', 'clam2 Anim',24, true)
	scaleObject('clam2', 1.5, 1.5);
	setProperty('clam2.visible', false)
	addLuaSprite('clam2',false);

    -- clam3
	makeAnimatedLuaSprite('clam3', 'animated/fvloq/clam3',-700,-170)
	addAnimationByPrefix('clam3', 'Anim', 'clam3 Anim',24, true)
	scaleObject('clam3', 3, 3);
	setProperty('clam3.visible', false)
	addLuaSprite('clam3',false);

    -- speed
    if not lowQuality then
    makeAnimatedLuaSprite('speed', 'animated/speed', -1075, -360);
    addAnimationByPrefix('speed', 'spreadxd', 'speed idle',24, true)
	scaleObject('speed', 6.00, 6.00);
	setProperty('speed.alpha', 0)
	addLuaSprite('speed',false);
    end
    -- C2
    makeLuaSprite('C2', 'animated/C2', 0, 0)
	setObjectCamera('C2', 'hud')
	setProperty('C2.alpha',0)
	addLuaSprite('C2')

    -- line
    if not lowQuality then
	makeAnimatedLuaSprite('line', 'animated/rooten/line', 0, 0);
	addAnimationByPrefix('line','line','line line',24,true)
	setObjectCamera('line', 'other')
	setProperty('line.alpha', 0)
	scaleObject('line', 1, 1);
	addLuaSprite('line', true)
    end
    -- white
	--makeAnimatedLuaSprite('white', 'animated/rootenloq/whitebg', -1075, -650); --900 --500
	--addAnimationByPrefix('white','whiteanm','whitebg idle',24,true)
	--setProperty('white.visible', false)
	--setLuaSpriteScrollFactor('effect',1, 1);
	--scaleObject('white', 2.5, 2.5);
	--addLuaSprite('white',false)

    -- whitebg2
    makeAnimatedLuaSprite('whitebg2', 'animated/rootenloq/whitebg2', -1075, -650);
	addAnimationByPrefix('whitebg2','whiteanm','whitebg idle',24,true)
	setProperty('whitebg2.visible', false)
	scaleObject('whitebg2', 2.5, 2.5);
	addLuaSprite('whitebg2',false);

    -- effect
	makeAnimatedLuaSprite('effect', 'animated/rooten/bgeffect', -630, -300);
	addAnimationByPrefix('effect','bgeffectanm','bgeffect idle',24,true)
	scaleObject('effect', 2, 2);
	addLuaSprite('effect',true)

    -- effectd_Anm
    if not lowQuality then
    makeAnimatedLuaSprite('effectd_Anm', 'animated/effect', -550, -300);
	addAnimationByPrefix('effectd_Anm','effectdanm','effect animation',24,true)
	setObjectCamera('effectd_Anm', 'other')
	setProperty('effectd_Anm.alpha', 0)
	scaleObject('effectd_Anm', 1.73, 1.73);
	addLuaSprite('effectd_Anm', false)
    end
    -- Manehatten
	makeLuaSprite('bg1', 'animated/twinkleloq/Manehatten',-2100,-950)
	scaleObject('bg1', 1, 1);
	setProperty('bg1.alpha', 0)
	addLuaSprite('bg1', false)
end

function onCreatePost()
setObjectOrder('loq', 1000000000)
end