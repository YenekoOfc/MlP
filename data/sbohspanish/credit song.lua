--by latter
function onCreatePost()

if songName == 'sbohspanish' then
makeLuaSprite('the_thing', 'songtags/fashionvaluespanish', -800, -95)
scaleObject('the_thingicon', 0.65, 0.65)

end
setObjectCamera('the_thing', 'other')
setObjectCamera('the_thingicon', 'other')
scaleObject('the_thing', 1.5, 1.5)
addLuaSprite('the_thing', true)
addLuaSprite('the_thingicon', true)
end

function onStepHit()

if curStep == 384 then
doTweenX('move the THING', 'the_thing', 300, 0.7, 'quadInOut')
doTweenX('move the THINGicon', 'the_thingicon', 583, 0.7, 'quadInOut')-- i should've used function onUpdate() setProperty('the_thingicon.x', getProperty('the_thing')) but whatever
end
end


function onTweenCompleted(tag)
if tag == 'move the THING' then
doTweenX('move the THING2', 'the_thing', 400, 2, 'linear')
doTweenX('move the THINGicon2', 'the_thingicon', 683, 2, 'linear')
elseif tag == 'move the THING2' then
doTweenX('move the THING3', 'the_thing', 1300, 0.4, 'quadInOut')
doTweenX('move the THINGicon3', 'the_thingicon', 1583, 0.4, 'quadInOut')
elseif tag == 'move the THING3' then
removeLuaSprite('the_thing', true)
removeLuaSprite('the_thingicon', true)
end
end