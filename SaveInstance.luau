-- SaveInstance Universal
-- Работает на большинстве экзекьюторов (Synapse X, ScriptWare, Delta, etc.)
-- Автоматически выбирает доступный метод сохранения

local Options = {
    SaveTerrain = true,      -- Сохранять ландшафт
    SaveModels = true,       -- Сохранять модели
    SaveScripts = true,      -- Сохранять локальные/модульные скрипты
    SaveTextures = true,     -- Сохранять текстуры (если возможно)
    SaveMeshes = true,       -- Сохранять меши
    SaveDecals = true,       -- Сохранять декали
    SaveTags = true,         -- Сохранять теги коллекций
    SaveProperties = true,   -- Сохранять свойства объектов (Position, Size, etc.)
    SavePlayers = false,     -- Сохранять игроков (только модели, не данные аккаунтов)
    SaveLighting = true,     -- Сохранять настройки освещения
    SaveCamera = false       -- Сохранять камеру
}

local function getSaveFunction()
    -- Synapse X
    if syn and syn.saveinstance then
        return syn.saveinstance
    end
    -- ScriptWare
    if saveinstance then
        return saveinstance
    end
    -- Krnl / другие с функцией saveinstance
    if getgenv().saveinstance then
        return getgenv().saveinstance
    end
    -- Попытка через game:GetService("RunService"):SavePlace()
    if game:GetService("RunService").SavePlace then
        return function(opts)
            game:GetService("RunService"):SavePlace(opts)
        end
    end
    error("No saveinstance method found. Your executor may not support it.")
end

local save = getSaveFunction()

local params = {
    saveTerrain = Options.SaveTerrain,
    saveModels = Options.SaveModels,
    saveScripts = Options.SaveScripts,
    saveTextures = Options.SaveTextures,
    saveMeshes = Options.SaveMeshes,
    saveDecals = Options.SaveDecals,
    saveTags = Options.SaveTags,
    saveProperties = Options.SaveProperties,
    savePlayers = Options.SavePlayers,
    saveLighting = Options.SaveLighting,
    saveCamera = Options.SaveCamera
}

save(params)

print("Game saved successfully! File location: " .. (syn and syn.getexecutordirectory and syn.getexecutordirectory() or "executor folder"))
