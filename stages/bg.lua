function onCreate()
    makeLuaSprite('fakeip', 'fakeip', 609, 480);
    addLuaSprite('fakeip', true);

    setObjectOrder('1')

    setPropertyFromClass('GameOverSubstate', 'deathSoundName', 'ISEEYOU')
setPropertyFromClass('GameOverSubstate', 'loopSoundName', 'CreepyLaugh')
setPropertyFromClass('GameOverSubstate', 'endSoundName', 'HASBRO')

end