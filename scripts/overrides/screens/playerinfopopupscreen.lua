local PlayerInfoPopup = require("screens/playerinfopopupscreen")

local old_MakeSkillTree = PlayerInfoPopup.MakeSkillTree
PlayerInfoPopup.MakeSkillTree = function(self, ...)
    old_MakeSkillTree(self, ...)

    local prefab = self.data.inst and self.data.inst.prefab or self.data.prefab
    if prefab == "luna" then
        self.root.playerbg:SetTexture("images/skilltree/luna_skilltree.xml", "luna_background_fill.tex")
        self.skilltree.root.infopanel.bg:SetTexture("images/skilltree/luna_skilltree.xml", "background_text.tex")
        self.skilltree.root.scroll_left:Hide()
        self.skilltree.root.scroll_right:Hide()
    end
end

local old_MakePlayerAvatarPopup = PlayerInfoPopup.MakePlayerAvatarPopup
PlayerInfoPopup.MakePlayerAvatarPopup = function(self, ...)
    old_MakePlayerAvatarPopup(self, ...)
    
    local prefab = self.data.inst and self.data.inst.prefab or self.data.prefab
    if prefab == "luna" then
        self.root.playerbg:SetTexture("images/skilltree2.xml", "background.tex")
    end
end