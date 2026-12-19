function onCreate()
        precacheImage('characters/loq/rootenrarity_loq')
    	precacheImage('characters/loq/rootenpinkiepie_loq')
    	precacheImage('characters/loq/corruptrainbowdash_loq')
    	precacheImage('characters/loq/corruptrootenpinkiepie_loq')
        precacheImage('characters/stewiedark')
    	precacheImage('characters/briandark')
    	precacheImage('characters/Loisdark')
    	precacheImage('animated/rootenloq/bg2');
    	precacheImage('animated/rootenloq/bg3');
        if not lowQuality then
        precacheImage('animated/rooten/line');
   		precacheImage('animated/speed');
        end
    	--precacheImage('animated/rootenloq/white');
    	precacheImage('animated/rootenloq/whitebg2');

		--makeLuaSprite('stuff', 'animated/rootenloq/stuff', -700, -300);
		--setLuaSpriteScrollFactor('stuff',1, 1);
		--scaleObject('stuff', 0.85, 0.85);
		--addLuaSprite('stuff', true);

        makeLuaSprite('loq', 'animated/airborneloq/loq', -1075, -300);
		setLuaSpriteScrollFactor('loq',1, 1);
		scaleObject('loq', 1.25, 1.25);
		addLuaSprite('loq', true);

		makeLuaSprite('bedroom', 'animated/rootenloq/bedroom', -700, -300);
		setLuaSpriteScrollFactor('bedroom',1, 1);
		scaleObject('bedroom', 0.85, 0.85);
		addLuaSprite('bedroom', false);

		makeAnimatedLuaSprite('bg2_Anm', 'animated/rootenloq/bg2', -700, -300);
		addAnimationByPrefix('bg2_Anm','bg2anm','bg2 idle',24,true)
		scaleObject('bg2_Anm', 0.85, 0.85);
		addLuaSprite('bg2_Anm', false);

		makeAnimatedLuaSprite('bg3_Anm', 'animated/rootenloq/bg3', -700, -300);
		addAnimationByPrefix('bg3_Anm','bg3anm','bg3 idle',24,true)
		scaleObject('bg3_Anm', 0.85, 0.85);
		addLuaSprite('bg3_Anm', false);

		makeAnimatedLuaSprite('effect', 'animated/rootenloq/bgeffect', -600, -300);
		addAnimationByPrefix('effect','bgeffectanm','bgeffect idle',24,true)
		setLuaSpriteScrollFactor('effect',0, 0);
		scaleObject('effect', 0.85, 0.85);
		addLuaSprite('effect',true)
        if not lowQuality then
        makeAnimatedLuaSprite('speed', 'animated/speed', -800, -300);
    	addAnimationByPrefix('speed', 'spreadxd', 'speed idle',24, true)
		scaleObject('speed', 6.00, 6.00);
		setProperty('speed.alpha', 0)
		addLuaSprite('speed',false);
        end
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

        makeAnimatedLuaSprite('effectd_Anm', 'animated/effect', -550, -300);
		addAnimationByPrefix('effectd_Anm','effectdanm','effect animation',24,true)
		setObjectCamera('effectd_Anm', 'other')
		setProperty('effectd_Anm.alpha', 0)
		scaleObject('effectd_Anm', 1.73, 1.73);
		addLuaSprite('effectd_Anm', false)
        end
		--makeAnimatedLuaSprite('white', 'animated/rootenloq/whitebg', -1075, -650); --900 --500
		--addAnimationByPrefix('white','whiteanm','whitebg idle',24,true)
		--setLuaSpriteScrollFactor('effect',1, 1);
		--scaleObject('white', 2.5, 2.5);
		--addLuaSprite('white',false)

        makeAnimatedLuaSprite('whitebg2', 'animated/rooten/whitebg2', -1075, -650);
		addAnimationByPrefix('whitebg2','whiteanm','whitebg idle',24,true)
		setProperty('whitebg2.alpha', 0);
		scaleObject('whitebg2', 2.5, 2.5);
		addLuaSprite('whitebg2',false);
end

function onCreatePost()
setObjectOrder('loq', 1000000000)
setProperty('effect.visible', false)
setProperty('white.visible', false)
setProperty('bg2_Anm.visible', false)
setProperty('bg3_Anm.visible', false)
end