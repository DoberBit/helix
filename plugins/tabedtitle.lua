local PLUGIN = PLUGIN

PLUGIN.name = "Tabed Indicator"
PLUGIN.description = "Shows an indicator when someone in Tab menu.(depends from typing plugin)"
PLUGIN.author = "Drone1950"

if SERVER then return end

function PLUGIN:InitializedPlugins()
    local typingExist, err = pcall(net.Start, "ixTypeClass")
    if !typingExist then return end
    net.Abort()

    local menuPanel = vgui.GetControlTable("ixMenu")
    if menuPanel.pathed then return end

    local origInit = menuPanel.Init
    local origRemove = menuPanel.Remove
    local origOnSelected = menuPanel.TransitionSubpanel

    menuPanel.Init = function(self)
        origInit(self)
        net.Start("ixTypeClass")
			net.WriteString("@In Tab")
		net.SendToServer()
    end

    menuPanel.TransitionSubpanel = function(self, id)
        origOnSelected(self, id)

        net.Start("ixTypeClass")
			net.WriteString("@Tabed in " .. L(self:GetActiveTab()))
		net.SendToServer()
    end

    menuPanel.Remove = function(self)
        origRemove(self)

        net.Start("ixTypeClass")
			net.WriteString("")
		net.SendToServer()
    end

    menuPanel.pathed = true
end