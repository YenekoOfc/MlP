
offsetX = 20--offset for the X
offsetY = 20--offset for the Y

--i stole this lol

CLO = false--original cam switch from false or true
CLX = nil--original cam but X
CLY = nil--original cam but Y

P = nil-- detect if it's player or opponent

CPX = nil--this is the cam movement it self supported by the offsetX
CPY = nil--this is the cam movement it self supported by the offsetY

function onCreate()
if songName == 'Equestria Laments' or songName == 'yside' or songName == 'golden closure' or songName == 'ratified' or songName == 'loqbadvip' or songName == 'loqvip' or songName == 'loqbad' or songName == 'loq' or songName == 'zs' or songName == 'bad' or songName == 'bside' or songName == 'vip' or songName == 'badvip' or songName == 'good' then--prevent airborne to have this screen movement because it's not necessary
EquestriaLaments = true
bad = true
good = true
badvip = true
loq = true
loqbad = true
vip = true
bside = true
zs = true
loqvip = true
loqbadvip = true
ratified = true
goldenclosure = true
yside = true
else
EquestriaLaments = false
bad = false
good = false
badvip = false
loq = true
loqbad = false
vip = false
bside = false
zs = false
loqvip = false
loqbadvip = false
ratified = false
goldenclosure = false
yside = false
end
if songName == 'fragmented-royalty' then
offsetX = 90--offset for the X
offsetY = 90--offset for the Y
end

if songName == 'fulguration-of-harmony' then
offsetX = 40--offset for the X
offsetY = 40--offset for the Y
end
end

function onMoveCamera(focus)
if not Equestria-Laments or vip or loq or loqbad or bad or badvip or good or bside or zs or loqvip or loqbadvip or ratified or yside or golden-closure then--i don't want this for airborne
	CPX = getProperty('camFollow.x')
	CPY = getProperty('camFollow.y')

	if focus == 'boyfriend' then
		CLO = false
		P = 1

	elseif focus == 'dad' then
		CLO = false
		P = 2

	elseif focus == 'gf' then
		CLO = false

		if mustHitSection then--camera focus for gf, it depends if it's mustHitSection gf focus or other
			P = 1
		else
			P = 2
		end
	end
end
end

function onUpdatePost()
if not Equestria-Laments or vip or loq or loqbad or bad or badvip or good or bside or zs or loqvip or loqbadvip or ratified or yside or golden-closure then
--this is reset the offset without changing the actual tag it self
	if CLO == true then
		setProperty('camFollow.x', CLX)
		setProperty('camFollow.y', CLY)
	end
end
end


--bf and gf if camera focus on gf
function goodNoteHit(id, direction, noteType, isSustainNote)
if not Equestria-Laments or vip or loq or loqbad or bad or badvip or good or bside or zs or loqvip or loqbadvip or ratified or yside or golden-closure then
	if P == 1 then

		CLO = true
	if direction == 0 then
		CLX = CPX - offsetX
		CLY = CPY
	elseif direction == 1 then
		CLX = CPX
		CLY = CPY + offsetY
	elseif direction == 2 then
		CLX = CPX
		CLY = CPY - offsetY
	elseif direction == 3 then
		CLX = CPX + offsetX
		CLY = CPY
	else
		CLX = CPX
		CLY = CPY
end
end
end
end


--dad and gf if camera focus on gf
function opponentNoteHit(id, direction, noteType, isSustainNote)
if not Equestria-Laments or vip or loq or loqbad or bad or badvip or good or bside or zs or loqvip or loqbadvip or ratified or yside or olden-closure then
	if P == 2 then

		CLO = true
	if direction == 0 then
		CLX = CPX - offsetX
		CLY = CPY
	elseif direction == 1 then
		CLX = CPX
		CLY = CPY + offsetY
	elseif direction == 2 then
		CLX = CPX
		CLY = CPY - offsetY
	elseif direction == 3 then
		CLX = CPX + offsetX
		CLY = CPY
	else
		CLX = CPX
		CLY = CPY
end
end
end
end