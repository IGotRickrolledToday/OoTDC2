--!strict
--!optimize 2

local profileTemplate = {
	Stage = 0,
}

-- Loading modules
local profileService = require(game.ServerScriptService.ServerPackages.ProfileService)
local cache = require(script.Cache)

-- Variables
local players = game:GetService("Players")
local profileStore = profileService.GetProfileStore("PlayerData", profileTemplate)
local profiles = {}

local function moveStage(profile, stageToMoveTo)
	if profile.Data.Stage == nil then
		profile.Data.Stage = 0
	end
	profile.Data.Stage = stageToMoveTo
end

local function loadedProfileOperations(profile, player) end
