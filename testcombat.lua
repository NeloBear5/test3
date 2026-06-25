---@version 0.0.1
---@description Tiny combat test: Punish -> Adaptive Strike

local API = require("api")

math.randomseed(os.time())

local abilities = {
    "Punish",
    "Adaptive Strike"
}

local function randomDelay()
    API.RandomSleep2(math.random(40, 200), 0, 0)
end

local function useAbility(name)
    randomDelay()

    if API.GetABs_name(name, false) and API.isAbilityAvailable(name) then
        return API.DoAction_Ability(name, 1, API.OFF_ACT_GeneralInterface_route, true)
    end

    return false
end

while API.Read_LoopyLoop() do
    useAbility(abilities[1])

    API.Sleep_tick(3)

    useAbility(abilities[2])

    API.Sleep_tick(3)

    API.Write_LoopyLoop(false)
end