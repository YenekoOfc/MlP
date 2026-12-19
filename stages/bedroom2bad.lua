function onCreate()
        precacheImage('characters/stewierooten')
        precacheImage('characters/peterrooten')
        precacheImage('characters/brianrooten')
        precacheImage('characters/Peter')
        precacheImage('characters/stewiedark')
        precacheImage('characters/Corrupted Rarity')
        precacheImage('characters/Corrupted_Fluttershy')
        precacheImage('characters/LamentsTwilight')
        precacheImage('characters/FlutterBelle')
        precacheImage('characters/SweetieBell_Uncorrupting')
        precacheImage('animated/rooten/bg2');
        precacheImage('animated/rooten/bg3');
        if not lowQuality then
        precacheImage('animated/bfbg/leftCorner');
        precacheImage('animated/bfbg/rightCorner');
        precacheImage('animated/speed');
        end
        precacheImage('animated/bfbg/bottomFloor');
        precacheImage('animated/rooten/white');
        precacheImage('animated/rooten/whitebg2');

		--makeLuaSprite('stuff', 'animated/rooten/stuff', -700, -300);
		--setLuaSpriteScrollFactor('stuff',1, 1);
		--scaleObject('stuff', 1, 1);
		--addLuaSprite('stuff', true);

		makeLuaSprite('bedroom', 'animated/rooten/bedroom', -700, -300);
		setLuaSpriteScrollFactor('bedroom',1, 1);
		scaleObject('bedroom', 2, 2);
		addLuaSprite('bedroom', false);

		makeAnimatedLuaSprite('bg2_Anm', 'animated/rooten/bg2', -700, -300);
		addAnimationByPrefix('bg2_Anm','bg2anm','bg2 idle',24,true)
		scaleObject('bg2_Anm', 2, 2);
		addLuaSprite('bg2_Anm', false);

		makeAnimatedLuaSprite('bg3_Anm', 'animated/rooten/bg3', -700, -300);
		addAnimationByPrefix('bg3_Anm','bg3anm','bg3 idle',24,true)
		scaleObject('bg3_Anm', 4, 4);
		addLuaSprite('bg3_Anm', false);

        makeLuaSprite('PonyvilleNight', 'animated/rooten/PonyvilleNight', -750, -350);
        setLuaSpriteScrollFactor('PonyvilleNight',1, 1);
		scaleObject('PonyvilleNight', 3, 3);
        setProperty('PonyvilleNight.alpha', 0)
		addLuaSprite('PonyvilleNight', false);

		makeAnimatedLuaSprite('bottomFloor', 'animated/bfbg/bottomFloor', -1200, 775);
		addAnimationByPrefix('bottomFloor','Idle', 'Idle', 20, true);
		addAnimationByPrefix('bottomFloor','Spreading', 'Spreading', 20, true);
		scaleObject('bottomFloor', 2.5, 2.5);
		setProperty('bottomFloor.alpha', 0)
		addLuaSprite('bottomFloor', false);
        if not lowQuality then
		makeAnimatedLuaSprite('leftCorner', 'animated/bfbg/leftCorner', 500, 775);
		addAnimationByPrefix('leftCorner','Idle', 'Idle', 20, true);
		addAnimationByPrefix('leftCorner','Spreading', 'Spreading', 20, true);
		scaleObject('leftCorner', 1.2, 1.2);
		setProperty('leftCorner.alpha', 0)
		addLuaSprite('leftCorner', false);

		makeAnimatedLuaSprite('rightCorner', 'animated/bfbg/rightCorner', 800, 300);
		addAnimationByPrefix('rightCorner','Idle', 'Idle', 20, true);
		addAnimationByPrefix('rightCorner','Spreading', 'Spreading', 20, true);
		scaleObject('rightCorner', 1.3, 1.3);
		setProperty('rightCorner.alpha', 0)
		addLuaSprite('rightCorner', false);

		makeLuaSprite('TheEnd', 'Castle/TheEnd', 400, 300)
		scaleObject('TheEnd', 1, 1);
		setLuaSpriteScrollFactor('TheEnd',0.9, 0.9);
		setProperty('TheEnd.alpha', 0);
    	addLuaSprite('TheEnd', false);
        end
        makeAnimatedLuaSprite('rain', 'rain', -750, -425);
		setLuaSpriteScrollFactor('rain', 0.3, 0.3);
		scaleObject('rain', 1.8, 1.8);

		makeAnimatedLuaSprite('splash', 'splash', -300, 75);
    	scaleObject('splash', 1.8, 1.8);

		addLuaSprite('splash', false);
		addAnimationByPrefix('splash', 'loop', 'splash loop', 15, true);
		addLuaSprite('rain', false);
		addAnimationByPrefix('rain', 'loop', 'rain loop', 15, true);
    	setProperty('rain.flipX', false)
    	setProperty('splash.flipX', false)
    	setProperty('splash.alpha', 0);
    	setProperty('rain.alpha', 0);

		makeAnimatedLuaSprite('effect', 'animated/rooten/bgeffect', -600, -300);
		addAnimationByPrefix('effect','bgeffectanm','bgeffect idle',24,true)
		setLuaSpriteScrollFactor('effect',0, 0);
		scaleObject('effect', 1.7, 1.7);
		addLuaSprite('effect',true)
        if not lowQuality then
        makeAnimatedLuaSprite('effectd_Anm', 'animated/effect', -550, -300);
		addAnimationByPrefix('effectd_Anm','effectdanm','effect animation',24,true)
		setObjectCamera('effectd_Anm', 'other')
		setProperty('effectd_Anm.alpha', 0)
		scaleObject('effectd_Anm', 1.87, 1.87);
		addLuaSprite('effectd_Anm', false)

   		makeAnimatedLuaSprite('speed', 'animated/speed', -800, -300);
    	addAnimationByPrefix('speed', 'spreadxd', 'speed idle',24, true)
		scaleObject('speed', 6.25, 6.25);
		setProperty('speed.alpha', 0)
		addLuaSprite('speed',false);
        end
		makeAnimatedLuaSprite('white', 'animated/rooten/whitebg', -1075, -525); --900 --500
		addAnimationByPrefix('white','whiteanm','whitebg idle',24,true)
		setLuaSpriteScrollFactor('effect',1, 1);
		scaleObject('white', 2.75, 2.75);
		addLuaSprite('white',false)

        makeAnimatedLuaSprite('whitebg2', 'animated/rooten/whitebg2', -1075, -525);
		addAnimationByPrefix('whitebg2','whiteanm','whitebg idle',24,true)
		setProperty('whitebg2.alpha', 0);
		scaleObject('whitebg2', 2.75, 2.75);
		addLuaSprite('whitebg2',false);
end

function onCreatePost()
setProperty('effect.visible', false)
setProperty('white.visible', false)
setProperty('bg2_Anm.visible', false)
setProperty('bg3_Anm.visible', false)
end