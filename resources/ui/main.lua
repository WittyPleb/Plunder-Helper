---@class PlunderUIHandle
---@field Destroy fun(self: PlunderUIHandle) Releases the settings container.

---@class PlunderUI
local UI = {}

---Pages
local general = require("resources/ui/pages/general")
local traps = require("resources/ui/pages/traps")
local urns = require("resources/ui/pages/urns")
local doors = require("resources/ui/pages/doors")
local chests = require("resources/ui/pages/chests")
local sarcophagus = require("resources/ui/pages/sarcophagus")
local enemies = require("resources/ui/pages/enemies")
local cat = require("resources/ui/pages/cat")

---Populate the settings container and return its cleanup handle.
---@param settingsBox PrettyUI.SimpleView|PrettyUI.Window
---@param events PlunderEvents
---@return PlunderUIHandle
local CreateUI = function(settingsBox, events)
    local tabs = settingsBox:AddTabs(
        { "General", "Traps", "Urns", "Exits", "Chests", "Sarcophagus", "Enemies", "Cat" },
        { height = -20, heightAnchor = 1.0 }
    )

    local generalPage = tabs:GetPage(1)
    ---@cast generalPage PrettyUI.TabPage
    general.Create(generalPage, events)

    local trapsPage = tabs:GetPage(2)
    ---@cast trapsPage PrettyUI.TabPage
    traps.Create(trapsPage, events)

    local urnsPage = tabs:GetPage(3)
    ---@cast urnsPage PrettyUI.TabPage
    urns.Create(urnsPage, events)

    local exitsPage = tabs:GetPage(4)
    ---@cast exitsPage PrettyUI.TabPage
    doors.Create(exitsPage, events)

    local chestsPage = tabs:GetPage(5)
    ---@cast chestsPage PrettyUI.TabPage
    chests.Create(chestsPage, events)

    local sarcoPage = tabs:GetPage(6)
    ---@cast sarcoPage PrettyUI.TabPage
    sarcophagus.Create(sarcoPage, events)

    local enemiesPage = tabs:GetPage(7)
    ---@cast enemiesPage PrettyUI.TabPage
    enemies.Create(enemiesPage, events)

    local catPage = tabs:GetPage(8)
    ---@cast catPage PrettyUI.TabPage
    cat.Create(catPage, events)
    

    return {
        Destroy = function()
            settingsBox:Destroy()
        end
    }
end

UI.CreateUI = CreateUI

return UI