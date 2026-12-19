-- giving the original remixers and makers credits that they deserved to their songs/remixes for our covers!
local creditText = {
    --['Dusk Till Dawn'] = 'Original Song By: Jakeneutron',
    ['dtdvip'] = 'Original Song By: Jakeneutron',
	['loq'] = 'Original Song By: WeedNosee',
    ['vip'] = 'Original Remix By: Bananadestroyer1429',
    ['loqvip'] = 'Original Remix By: Bananadestroyer1429',
    ['bad'] = 'Original Remix By: Pizzapog',
    ['loqbad'] = 'Original Remix By: Pizzapog',
    ['badvip'] = 'Original Remix By: Blooged',
    ['loqbadvip'] = 'Original Remix By: Blooged',
    ['good'] = 'Original Remix By: QuahogsLastStand',
    ['bside'] = 'Original Remix By: DT_Bsides',
    ['zs'] = 'Original Remix By: BiliWednesday',
    ['ratified'] = 'Original Remix By: TheLilRat_103',
    ['yside'] = 'Original Remix By: YuddFreakyStuff',
    ['whloq'] = 'Original Song By: WeedNosee',
    --['whvip'] = 'Original Remix By: ???',
    ['whbad'] = 'Original Remix By: Pizzapog',
    ['whbside'] = 'Original Remix By: DT_Bsides',
    ['whspanish'] = 'Original Remix By: Wufis',
    ['sbohloq'] = 'Original Song By: WeedNosee',
    ['sbohvip'] = 'Original Remix By: TheNewMayz',
    ['sbohbside'] = 'Original Remix By: DT_Bsides',
    ['sbohspanish'] = 'Original Remix By: Wufis',
    ['sbohLX'] = 'Original Remix By: LNX7',
    ['sbohfern'] = 'Original Remix By: Mewmiz',
    ['Mompoms'] = 'Original Song By: RetroSpector',
    ['golden closure'] = 'Original Remix By: QuahogsLastStand'
}

function onSongStart()
    local text = creditText[songName]
    if not text then return end

    makeLuaText('songCredit', text, 600, -700, 500)
    setTextSize('songCredit', 32)
    setTextAlignment('songCredit', 'left')
    setObjectCamera('songCredit', 'other')

    addLuaText('songCredit')

    -- Slide in
    doTweenX('creditIn', 'songCredit', 30, 0.7, 'quadOut')
end

function onTweenCompleted(tag)
    if tag == 'creditIn' then
        -- Stay on screen
        runTimer('creditHold', 2)

    elseif tag == 'creditOut' then
        removeLuaText('songCredit', true)
    end
end

function onTimerCompleted(tag)
    if tag == 'creditHold' then
        -- Slide out
        doTweenX('creditOut', 'songCredit', -700, 0.6, 'quadIn')
    end
end
