function onCreatePost()
    initLuaShader("glitch")
    --icons shaders
        setSpriteShader('iconP2', 'glitch');
    --adds notes shaders 
        setSpriteShader('opponentStrums.members[0]', 'glitch')
        setSpriteShader('opponentStrums.members[1]', 'glitch')
        setSpriteShader('opponentStrums.members[2]', 'glitch')
        setSpriteShader('opponentStrums.members[3]', 'glitch')
end
--removed example script because it works without it
function onUpdate()
    setShaderFloat("iconP2", "iTime", os.clock())
    setShaderFloat("opponentStrums.members[0]", "iTime", os.clock())
    setShaderFloat("opponentStrums.members[1]", "iTime", os.clock())
    setShaderFloat("opponentStrums.members[2]", "iTime", os.clock())
    setShaderFloat("opponentStrums.members[3]", "iTime", os.clock())
end