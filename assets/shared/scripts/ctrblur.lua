if not shadersEnabled then return close() end

local shaderName = "crtBlur"
local timeElapsed = 0

function onCreatePost()
    initLuaShader(shaderName)
    
    makeLuaSprite("crtShaderSprite")
    setSpriteShader("crtShaderSprite", shaderName)
    
    runHaxeCode([[
        var shaderFilter = new ShaderFilter(game.getLuaObject('crtShaderSprite').shader);
        game.camGame.setFilters([shaderFilter]);
        game.camHUD.setFilters([shaderFilter]);
        game.camOther.setFilters([shaderFilter]);
    ]])
end

function onUpdate(elapsed)
    timeElapsed = timeElapsed + elapsed
    setShaderFloat("crtShaderSprite", "iTime", timeElapsed)
    
    runHaxeCode([[
        var shaderFilter = new ShaderFilter(game.getLuaObject('crtShaderSprite').shader);
        if (game.camGame.filters == null || game.camGame.filters.length == 0) game.camGame.setFilters([shaderFilter]);
        if (game.camHUD.filters == null || game.camHUD.filters.length == 0) game.camHUD.setFilters([shaderFilter]);
        if (game.camOther.filters == null || game.camOther.filters.length == 0) game.camOther.setFilters([shaderFilter]);
    ]])
end