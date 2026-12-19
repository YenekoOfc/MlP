function opponentNoteHit()
    health = getProperty('health')
    if getProperty('health') > 0.1 then
if dadName == 'CorruptClevelanddark' then
        setProperty('health', health- 0.015);
elseif dadName == 'CorruptCleveland' then
        setProperty('health', health- 0.015);
elseif dadName == 'CorruptCleveland2' then
        setProperty('health', health- 0.015);
elseif dadName == 'Retep' then
        setProperty('health', health- 0.020);
elseif dadName == 'Retep and Cleveland' then
        setProperty('health', health- 0.025);


if noteType == 'GiggityNotes' then
        setProperty('health', health+ 0.0075);
end
if noteType == 'JoeNotes' then
        setProperty('health', health+ 0.0075);
end
if noteType == 'CleveLandNotes' then
        setProperty('health', health+ 0.0075);
end
if noteType == 'TwilightNotes' then
        setProperty('health', health+ 0.0075);
end

elseif dadName == 'CorruptCleveland2' then
        setProperty('health', health- 0.002);
elseif dadName == 'Retep' then
        setProperty('health', health- 0.01);


if noteType == 'GiggityNotes' then
        setProperty('health', health+ 0.013);
end
if noteType == 'JoeNotes' then
        setProperty('health', health+ 0.013);
end
if noteType == 'CleveLandNotes' then
        setProperty('health', health+ 0.013);
end


end
end
end

function onCreate()
	setPropertyFromClass("openfl.Lib", "application.window.title", "Please... Help me, Apple Bloom. What did I do?")
        end
	function onDestroy()
	setPropertyFromClass("openfl.Lib", "application.window.title", "Spike, if you can hear me, stay strong. It's never the end.")
	end


