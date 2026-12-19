function onEvent(name,value1,value2)
	if name == 'Lyrics' then
	makeLuaText('bruhtxt', value1, 1250 , 0, 540)
	setTextSize('bruhtxt', 40)
	addLuaText('bruhtxt')
	setObjectCamera('bruhtxt', 'other')
    setTextColor('bruhtxt', value2)
	setTextString(value1)
	end
end

function onStepHit()
if curStep == 464 then
triggerEvent('Lyrics', 'Reeeaaaallllyyyy...', '9EDBF9')

elseif curStep == 480 then
triggerEvent('Lyrics', 'Needed it!', '9EDBF9')

elseif curStep == 490 then
triggerEvent('Lyrics', '*Laughs Together*', '7E95CE')

elseif curStep == 514 then
triggerEvent('Lyrics', 'Ah-', '5E4FA2')

elseif curStep == 522 then
triggerEvent('Lyrics', 'To Bad We Wasted Our Day Of Fun...', '5E4FA2')

elseif curStep == 550 then
triggerEvent('Lyrics', 'We Still Have A Little Of Time Left!', '9EDBF9')

elseif curStep == 570 then
triggerEvent('Lyrics', 'You Wanna...', '9EDBF9')

elseif curStep == 580 then
triggerEvent('Lyrics', 'Go Hit The Shops?', '9EDBF9')

elseif curStep == 592 then
triggerEvent('Lyrics', 'I Could Actually Use Your Help Picking Up Some New BuckBall Gear!', '9EDBF9')

elseif curStep == 624 then
triggerEvent('Lyrics', 'Do I!?', '5E4FA2')

elseif curStep == 638 then
triggerEvent('Lyrics', 'Buuuuttt...', '5E4FA2')

elseif curStep == 650 then
triggerEvent('Lyrics', 'Only If You Help Me Choose Some Buckball Fan Attire!', '5E4FA2')

elseif curStep == 678 then
triggerEvent('Lyrics', 'So, I Can Cheer For My Favorite Player At The Drop Of Fablous Hat!', '5E4FA2')

elseif curStep == 720 then
triggerEvent('Lyrics', 'Uhhhhhhh...', '9EDBF9')

elseif curStep == 728 then
triggerEvent('Lyrics', 'YEAH!', '9EDBF9')

elseif curStep == 736 then
triggerEvent('Lyrics', 'Lets Go Alreadly!', '9EDBF9')

elseif curStep == 752 then
triggerEvent('Lyrics', '*Laughs Together*', '7E95CE')

elseif curStep == 760 then
triggerEvent('Lyrics', 'You Know Alreadly-', '5E4FA2')

elseif curStep == 768 then
triggerEvent('Lyrics', '', '7E95CE')

elseif curStep == 769 then
triggerEvent('Lyrics', '', '7E95CE')
end
end
