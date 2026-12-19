local squishFramesPerSecond = 36 -- 36 is default
local squishMultiplier = 1
local squishDuration
local defy = 0.7
local mode = 'no choices currently'
local prefs = {
	opponentDoesIt = true,
	onSickHit = false
}

local isPixelStage
local daPixelZoom
function onCreatePost()
	isPixelStage = getPropertyFromClass('PlayState', 'isPixelStage')
	keyCount = (keyCount == nil and 4 or keyCount)
	if isPixelStage then
		squishMultiplier = squishMultiplier * daPixelZoom
		squishFramesPerSecond = 36 * 2
		defy = defy * daPixelZoom + 2
	end
end

function goodNoteHit(membersIndex, noteData, noteType, isSustainNote)
	if prefs.onSickHit == true and getPropertyFromGroup('notes', membersIndex, 'rating') == 'sick' then
		triggerGoofyThing(true, noteData)
	elseif prefs.onSickHit == false then
		triggerGoofyThing(true, noteData)
	end
end

function onGhostTap(key)
	triggerGoofyThing(true, key)
end

function opponentNoteHit(membersIndex, noteData, noteType, isSustainNote)
	if prefs.opponentDoesIt and getPropertyFromGroup('notes', membersIndex, 'visible') then
		triggerGoofyThing(false, noteData)
	end
end

function onTimerCompleted(tag)
	for i = 0, (keyCount - 1) + keyCount do
		if tag == 'noteFrame1' .. i then
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', (defy*1.2)*squishMultiplier)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', (defy*0.8)/squishMultiplier)
			runTimer('noteFrame2' .. i, squishDuration)
		end
		if tag == 'noteFrame2' .. i then
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', (defy*1.05)*squishMultiplier)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', (defy*0.95)/squishMultiplier)
			runTimer('noteFrame3' .. i, squishDuration)
		end
		if tag == 'noteFrame3' .. i then
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', defy)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', defy)
			runTimer('noteFrame4' .. i, squishDuration)
		end
		if tag == 'noteFrame4' .. i then
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', (defy*0.95)/squishMultiplier)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', (defy*1.05)*squishMultiplier)
			runTimer('noteFrame5' .. i, squishDuration)
		end
		if tag == 'noteFrame5' .. i then
			setPropertyFromGroup('strumLineNotes', i, 'scale.x', defy)
			setPropertyFromGroup('strumLineNotes', i, 'scale.y', defy)
		end
	end
end

-- I love extra keys! -- Rodney
function onEvent(name, value1, value2)
	for i = 0, (keyCount - 1) do
		local hatelovematt = (getRandomBool(50) and getPropertyFromGroup('strumLineNotes', i, 'scale.x') or getPropertyFromGroup('strumLineNotes', i, 'scale.y'))
		if name == 'Set Key Count' then
			defy = hatelovematt * (isPixelStage and daPixelZoom or 0)
		end
		if name == 'Change Mania' then
			defy = hatelovematt * (isPixelStage and daPixelZoom or 0)
		end
	end
end

function onUpdate()
	daPixelZoom = getPropertyFromClass('PlayState', 'daPixelZoom')
	squishDuration = squishFramesPerSecond*0.001
end

---@param mustPress boolean
---@param noteData number
---@param curMode string
function triggerGoofyThing(mustPress, noteData, curMode)
	local daKeyBois = (mustPress and keyCount or 0)
	local noteDataMaths = (mustPress and (noteData + daKeyBois) or noteData)
	-- debugPrint(mustPress, {noteData, noteDataMaths}, {keyCount, daKeyBois})
	-- debugPrint('should return note ', noteDataMaths)
	for i = 1, 5 do cancelTimer('noteFrame' .. i .. noteDataMaths) end
	setPropertyFromGroup('strumLineNotes', noteDataMaths, 'scale.x', defy*1.1)
	setPropertyFromGroup('strumLineNotes', noteDataMaths, 'scale.y', defy*0.9)
	runTimer('noteFrame1' .. noteDataMaths, squishDuration)
end