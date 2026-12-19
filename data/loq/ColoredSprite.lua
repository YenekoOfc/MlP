function onCreatePost()
local resetColor = 'ffffff'
local pinkiepieColor = 'f3b6cf'
local applejackColor = 'ffc261'
local applebloomColor = 'f4f49b'
local rarityColor = '5e4fa2'
local twilightsparkleColor = 'b689c8'
--setProperty('boyfriend.color', getColorFromHex(pinkiepieColor)) -- sets them the shade of pink but not fully pink
end

-- these codes can set any of the sprites of your choice a certain color by this event command
function rgbToHex(array)
    return (array[1] * 65536) + (array[2] * 256) + array[3]
end

function onEvent(n,v1,v2)
    if n == 'GBG' then
        if v1 == 'on' then
			setProperty("boyfriend.colorTransform.color", 0xf3b6cf)
            setProperty("gf.colorTransform.color", 0xffc261)
            setProperty("dad.colorTransform.color", 0xb689c8)
            setProperty("Peter.colorTransform.color", 0xf4f49b)
            setProperty("ClevelandRara.colorTransform.color", 0x5e4fa2)
            setProperty("quagmirecool.colorTransform.color", 0xf3b6cf)

        elseif v1 == 'off' then
        	resetColor('boyfriend')
            resetColor('gf')
            resetColor('dad')
            resetColor('Peter')
            resetColor('ClevelandRara')
            resetColor('quagmirecool')
        end
    end
end

function resetColor(spr)
setProperty(spr..".colorTransform", nil)
local oa = getProperty(spr..".alpha")
setProperty(spr..".alpha", 0)
setProperty(spr..".alpha", oa)
end