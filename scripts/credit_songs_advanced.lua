-- Song tag data
local songTags = {
    ['pegasus-device-dx'] = {'songtags/pegasusdevicedx', -700, -95, 0.65},
    ['welcome-home'] = {'songtags/rootenfamily', -700, -95, 0.65},
    ['whvip'] = {'songtags/rootenfamilyvip', -700, -95, 0.65},
    ['whloq'] = {'songtags/loq/rootenfamilyloq', -700, -95, 0.65},
    ['whbad'] = {'songtags/rootenfamilybad', -700, -95, 0.65},

    ['Malus'] = {'songtags/malus', -700, 140, 0.65},

    ['fragmented-royalty'] = {'songtags/finalfight', -750, -95, 0.6},
    ['sanguine-rainboom'] = {'songtags/deathlives', -750, -95, 0.65},
    ['small-beacon-of-hope'] = {'songtags/fashionedvalues', -750, -95, 0.65},
    ['sbohvip'] = {'songtags/fashionvaluevip', -750, -95, 0.65},
    ['sbohLX'] = {'songtags/fashionvalueLX', -750, -95, 0.65},
    ['sbohloq'] = {'songtags/loq/fashionvalueloq', -750, -95, 0.65},
    ['sbohfern'] = {'songtags/fashionvaluefern', -750, -95, 0.65},
    ['fulguration-of-harmony'] = {'songtags/twinkle', -750, -95, 0.65},

    ['luna-game'] = {'songtags/lunagame', -900, 230, 0.65},

    ['Equestria-Laments'] = {'songtags/airborne', -750, -95, 0.65},
    ['vip'] = {'songtags/airbornevip', -750, -95, 0.65},
    ['loq'] = {'songtags/loq/airborneloq', -750, -95, 0.65},
    ['loqbad'] = {'songtags/loq/airborneloqbad', -750, -95, 0.65},
    ['bad'] = {'songtags/airbornebad', -750, -95, 0.65},
    ['badvip'] = {'songtags/airbornebadvip', -750, -95, 0.65},
    ['good'] = {'songtags/airbornegood', -750, -95, 0.65},
    ['bside'] = {'songtags/airbornebside', -750, -95, 0.65},
    ['zs'] = {'songtags/airbornezs', -750, -95, 0.65},
    ['loqvip'] = {'songtags/loq/airborneloqvip', -750, -95, 0.65},
    ['loqbadvip'] = {'songtags/loq/airborneloqbadvip', -750, -95, 0.65},
    ['ratified'] = {'songtags/airborneratified', -750, -95, 0.65},
    ['yside'] = {'songtags/airborneyside', -750, -95, 0.65},

    ['Mompoms'] = {'songtags/Mompoms', -750, -95, 0.65},
    ['Dusk Till Dawn'] = {'songtags/dusktilldawn', -750, -95, 0.65},
    ['dtdvip'] = {'songtags/dusktilldawnvip', -750, -95, 0.65},
    ['golden closure'] = {'songtags/golden-closure', -750, -95, 0.65}
}

function onCreatePost()
    --setProperty('showRating', false)
    --setProperty('showComboNum', false)

    local data = songTags[songName]
    if not data then return end

    local path, x, y, iconScale = unpack(data)

    makeLuaSprite('the_thing', path, x, y)
    scaleObject('the_thing', 1.5, 1.5)

    scaleObject('the_thingicon', iconScale, iconScale)

    setObjectCamera('the_thing', 'other')
    setObjectCamera('the_thingicon', 'other')

    addLuaSprite('the_thing', true)
    addLuaSprite('the_thingicon', true)
end

function onSongStart()
    if songName == 'whspanish' or songName == 'sbohspanish'
    or songName == 'sbohbside' or songName == 'whbside' then
        return
    end

    doTweenX('move1', 'the_thing', 300, 0.7, 'quadInOut')
    doTweenX('move1icon', 'the_thingicon', 583, 0.7, 'quadInOut')
end

function onTweenCompleted(tag)
    if tag == 'move1' then
        doTweenX('move2', 'the_thing', 400, 2, 'linear')
        doTweenX('move2icon', 'the_thingicon', 683, 2, 'linear')

    elseif tag == 'move2' then
        doTweenX('move3', 'the_thing', 1300, 0.4, 'quadInOut')
        doTweenX('move3icon', 'the_thingicon', 1583, 0.4, 'quadInOut')

    elseif tag == 'move3' then
        removeLuaSprite('the_thing', true)
        removeLuaSprite('the_thingicon', true)
    end
end
