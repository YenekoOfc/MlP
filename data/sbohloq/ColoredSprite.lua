function onCreatePost()
local resetColor = 'ffffff'
local fluttershyColor = 'fdf6af'
local scootalooColor = 'fbba64'
local applebloomColor = 'f64360' --630f41
local sweetiebelleColor = 'b28dc0'
--setProperty('boyfriend.color', getColorFromHex(pinkiepieColor)) -- sets them the shade of pink but not fully pink
end

-- these codes can set any of the sprites of your choice a certain color by this event command
function rgbToHex(array)
    return (array[1] * 65536) + (array[2] * 256) + array[3]
end

function onEvent(n,v1,v2)
    if n == 'GBG' then
        if v1 == 'on' then
			setProperty("boyfriend.colorTransform.color", 0xf64360)
            setProperty("gf.colorTransform.color", 0xfbba64)
            setProperty("dad.colorTransform.color", 0xf3b6cf)

        elseif v1 == 'off' then
        	resetColor('boyfriend')
            resetColor('gf')
            resetColor('dad')
        end
    end
end

function resetColor(spr)
setProperty(spr..".colorTransform", nil)
local oa = getProperty(spr..".alpha")
setProperty(spr..".alpha", 0)
setProperty(spr..".alpha", oa)
end