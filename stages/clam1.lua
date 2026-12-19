function onCreate()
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




makeLuaSprite('bg1', 'animated/twinkle/Manehatten',-2100,-950)
scaleObject('bg1', 2, 2);
setProperty('bg1.alpha', 0)
addLuaSprite('bg1', false)

precacheImage('animated/fv/clam3')
precacheImage('FlutterBelle')

end