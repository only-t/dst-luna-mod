local SkinsPuppet = require("widgets/skinspuppet")
local old_SkinsPuppet_ctor = SkinsPuppet._ctor
SkinsPuppet._ctor = function(self, ...)
    old_SkinsPuppet_ctor(self, ...)

    local player_emotes_to_choose = _G.LUN.LunaUpvalueHacker(self.DoIdleEmote, "player_emotes_to_choose")
    if player_emotes_to_choose then
        player_emotes_to_choose.luna = "idle_luna"
    end
end