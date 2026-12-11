
local WidgetContainer = require("ui/widget/container/widgetcontainer")
local InfoMessage = require("ui/widget/infomessage")
local _ = require("gettext")

local Wattpad = WidgetContainer:extend{
    name = "wattpad",
    is_doc_only = false,
}

function Wattpad:init()
    self.ui.menu:registerToMainMenu(self)
end

function Wattpad:addToMainMenu(menu_items)
    menu_items.wattpad = {
        text = _("Wattpad Reader"),
        sorting_hint = "tools",
        sub_item_table = {
            {
                text = _("My Library"),
                callback = function()
                    self:showMessage(
                        _("Your library will appear here.")
                    )
                end,
            },
            {
                text = _("Search Stories"),
                callback = function()
                    self:showMessage(
                        _("Story search is coming soon.")
                    )
                end,
            },
            {
                text = _("Continue Reading"),
                callback = function()
                    self:showMessage(
                        _("Your reading history will appear here.")
                    )
                end,
            },
        },
    }
end

function Wattpad:showMessage(message)
    require("ui/uimanager"):show(
        InfoMessage:new{
            text = message,
        }
    )
end

return Wattpad
