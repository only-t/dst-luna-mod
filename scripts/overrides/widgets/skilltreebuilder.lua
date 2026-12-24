require("util")

local CURSOR_SCALE = 0.3

local TILESIZE = 40
local ATLAS = "images/skilltree/luna_skilltree.xml"
local IMAGE_SELECTED = "selected.tex"
local IMAGE_SELECTED_OVER = "selected_over.tex"
local IMAGE_UNSELECTED = "unselected.tex"
local IMAGE_UNSELECTED_OVER = "unselected_over.tex"
local IMAGE_SELECTABLE = "selectable.tex"
local IMAGE_SELECTABLE_OVER = "selectable_over.tex"

local IMAGE_FRAME = "frame.tex"

local SkillTreeBuilder = require("widgets/redux/skilltreebuilder")
local old_RefreshTree = SkillTreeBuilder.RefreshTree
SkillTreeBuilder.RefreshTree = function(self, ...)
    old_RefreshTree(self, ...)

    local skilltreeupdater = _G.TheSkillTree
    if not self.fromfrontend then
        skilltreeupdater = _G.ThePlayer and _G.ThePlayer.components.skilltreeupdater or nil
    end
    
    if skilltreeupdater == nil then
        _G.LUN.modprint(_G.LUN.WARN, "Weird state for skilltreebuilder missing skilltreeupdater component?")

        return
    end

    local characterprefab = self.readonly and self.targetdata.prefab or self.target
    local availableskillpoints = 0
    if not self.readonly then
        availableskillpoints = skilltreeupdater:GetAvailableSkillPoints(characterprefab)
    end
    
    if self.target == "luna" then
	    for skill, graphics in pairs(self.skillgraphics) do
            graphics.button:SetTextures(ATLAS, IMAGE_SELECTED, IMAGE_SELECTED, IMAGE_SELECTED, IMAGE_SELECTED, IMAGE_SELECTED)
            graphics.button:ForceImageSize(TILESIZE, TILESIZE)

            -- Looking for a very specific image child
            for _, child in pairs(graphics.button:GetChildren()) do
                if child.atlas == _G.resolvefilepath("images/skilltree/luna_skilltree_icons.xml") then
                    child:ScaleToSize(TILESIZE - 6, TILESIZE - 6)
                end
            end

            graphics.frame:SetTexture(ATLAS, IMAGE_FRAME)
            graphics.frame:ScaleToSize(TILESIZE + 6, TILESIZE + 6)
                
            if graphics.status.activated then
			    if not graphics.status.infographic then
                    graphics.button:SetTextures(ATLAS, IMAGE_SELECTED, IMAGE_SELECTED_OVER, IMAGE_SELECTED, IMAGE_SELECTED, IMAGE_SELECTED)
                end
            elseif graphics.status.activatable and availableskillpoints > 0 then
                graphics.button:SetTextures(ATLAS, IMAGE_SELECTABLE, IMAGE_SELECTABLE_OVER, IMAGE_SELECTABLE, IMAGE_SELECTABLE, IMAGE_SELECTABLE)
            else
			    graphics.button:SetTextures(ATLAS, IMAGE_UNSELECTED, IMAGE_UNSELECTED_OVER, IMAGE_UNSELECTED, IMAGE_UNSELECTED, IMAGE_UNSELECTED)
            end
        end
    end
end

local old_LearnSkill = SkillTreeBuilder.LearnSkill
SkillTreeBuilder.LearnSkill = function(self, ...)
    old_LearnSkill(self, ...)

    if self.root.lunar_cursor and self.selectedskill then
        if _G.TheInput:ControllerAttached() and self.skillgraphics[self.selectedskill].status.lock then
            return
        end

        self.root.lunar_cursor:GetAnimState():PlayAnimation("chomp")
        self.root.lunar_cursor:GetAnimState():PushAnimation("idle")
    end
end

local old_CreateTree = SkillTreeBuilder.CreateTree
SkillTreeBuilder.CreateTree = function(self, prefabname, ...)
	if prefabname == "luna" then
		self:SpawnLunarCursor()
	end

    old_CreateTree(self, prefabname, ...)

    if self.root.lunar_cursor then
        self.root.lunar_cursor:MoveToFront()
    end
end

local UIAnim = require("widgets/uianim")
SkillTreeBuilder.SpawnLunarCursor = function(self)
    self.root.lunar_cursor = self:AddChild(UIAnim())
    self.root.lunar_cursor:GetAnimState():SetBank("luna_cursor")
    self.root.lunar_cursor:GetAnimState():SetBuild("luna_cursor")
    self.root.lunar_cursor:GetAnimState():PlayAnimation("idle")
    self.root.lunar_cursor:GetAnimState():SetScale(CURSOR_SCALE, CURSOR_SCALE)
    self.root.lunar_cursor:SetClickable(false)

    if _G.TheInput:ControllerAttached() then
        self.root.lunar_cursor:SetPosition(0, 0, 0)  		
        self:StartUpdating()
    else
        self:LunarCursorFollowMouse()
        self:StartUpdating()
    end
end

SkillTreeBuilder.LunarCursorFollowMouse = function(self)
    if self.lunarcursor_followhandler == nil then
        self.lunarcursor_followhandler = _G.TheInput:AddMoveHandler(function(x, y) self:UpdateLunarCursorPosition(x, y) end)

        local pos = _G.TheInput:GetScreenPosition()
        self:UpdateLunarCursorPosition(pos.x, pos.y)
    end
end

local function _ScreenToLocal(x, y, xoffs, yoffs, centerjustifed)
    local w, h = _G.TheSim:GetScreenSize()
    
    if w > 0 and h > 0 then
        local propscale = math.max(_G.RESOLUTION_X / w, _G.RESOLUTION_Y / h)

        if centerjustifed then 
        	return (x - w / 2) * propscale - xoffs, (y - h / 2) * propscale - yoffs
        else
			return (x - w) * propscale - xoffs, (y - h / 2) * propscale - yoffs
		end
    end

    return 0, 0
end

SkillTreeBuilder.UpdateLunarCursorPosition = function(self, x, y)
	local x1, y1 = 0, 0
	local parent = self.root:GetParent()
	while parent do
		local x2, y2 = parent:GetPositionXYZ()
		x1 = x1 + x2
		y1 = y1 + y2
		parent = parent:GetParent()
	end

	x1, y1 = _ScreenToLocal(x, y, x1, y1, self.fromfrontend)

    local xnew = math.clamp(x1, -230, 230)
    local ynew = math.clamp(y1, -62, 213)

    if xnew > -230 and xnew < 230 and ynew > -62 and ynew < 213 then
    	self.root.lunar_cursor.cursortarget = { x = xnew, y = ynew }
	end
end

local old_OnUpdate = SkillTreeBuilder.OnUpdate
SkillTreeBuilder.OnUpdate = function(self, dt, ...)
    if self.target ~= "luna" then
        old_OnUpdate(self, dt, ...)

        return
    end

	if _G.TheInput:ControllerAttached() then
		self.root.lunar_cursor.controlpos = self.root.lunar_cursor.buttonpos or { x = 0, y = 0 }
	else
		self.root.lunar_cursor.controlpos = _G.TheInput:GetScreenPosition()
	end

	local newx, newy
	if _G.TheInput:ControllerAttached() then
		for i, item in pairs(self.skillgraphics)do
			if item.button.focus == true then
				local pos = self.root.lunar_cursor:GetPosition()
				local post = item.button:GetPosition()
				self.root.lunar_cursor.buttonpos = item.button:GetPosition()

				newx = pos.x + ((post.x - pos.x) * (5 * dt))
				newy = pos.y + ((post.y - pos.y) * (5 * dt))
			end
		end
	else
		if self.root.lunar_cursor.cursortarget then
			local pos = self.root.lunar_cursor:GetPosition()
			local post = _G.Vector3(self.root.lunar_cursor.cursortarget.x, self.root.lunar_cursor.cursortarget.y, 0)

			newx = pos.x + ((post.x - pos.x) * (15 * dt))
			newy = pos.y + ((post.y - pos.y) * (15 * dt))
		end
	end

	if newx and newy then
		self.root.lunar_cursor:SetPosition(newx, newy, 0)
	end
end