
local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("MX_BaLaLa_TianDi_Zhen");

function tbSkill:PreApply(skilldef, key, from)
	WorldLua:PlayEffect("Effect/gsq/Zhen/skill/fx_TianDiWuFang01", GridMgr:Grid2Pos(key), 6)
	self:StartSheild(key, from, skilldef.SValue, skilldef.SValue2)
end

function tbSkill:ApplyFail(skilldef, key, from)
	self:EndSheild(from)
end

function tbSkill:Apply(skilldef, key, from)
	self:EndSheild(from)
end

function tbSkill:StartSheild(key, from, value1, value2)
	-- WorldLua:PlayBossAudio("Sound/Fight/Boss/Feng/suneye");
	-- WorldLua:PlayBossAudio("Sound/Fight/Boss/Feng/shiwei")
	-- WorldLua:PlayBossAudio("Sound/Fight/Boss/Feng/suneye");凶凤的声音
	--WorldLua:PlayBossAudio("Sound/Fight/Boss/Feng/dengchang");
	WorldLua:PlayBossAudio("taindi.wav"); 
	WorldLua:CameraShake(2.5, 0.1);
	-- WorldLua:PlayBossAudio("Sound/Fight/Boss/Feng/tunhuo");
	local npc = from
	if (npc == nil) then
		return
	end

	local area = AreaMgr:CreateArea("Sheild", key, npc.map)
	area.Runner = npc
	local r = tonumber(value1)
	GridMgr:DoAroundKeyLua(key, r, function(i, grid) area:AddGrid(grid) return true end)
	npc:SetSpecialFlag(g_emNpcSpecailFlag.RunningAreaId, area.ID)

	area:MakeCenter()
	CS.XiaWorld.SineVFXMgr.Instance:AddSineVFX("Effect/gsq/Zhen/areashield/areashield_prefab", r, "Area", tostring(area.ID), 6)
	CS.XiaWorld.SineVFXMgr.Instance:AddSineVFX("Effect/gsq/Zhen/skill/fx_TianDiWuFangLoop", r, "Area", tostring(area.ID), 6) -- 第一个是主体
end


function tbSkill:EndSheild(from)
	local npc = from
	if (npc == nil) then
		return
	end

	local areaid = npc:CheckSpecialFlag(g_emNpcSpecailFlag.RunningAreaId)
	CS.XiaWorld.SineVFXMgr.Instance:RemoveSineVFX("Area", tostring(areaid))
	npc:SetSpecialFlag(g_emNpcSpecailFlag.RunningAreaId, 0)

	local area = AreaMgr:FindAreaByID(areaid)
	if (area ~= nil) then
		area:RemoveAllGrid()
	end
end


--技能在fightbody身上生效
function tbSkill:FightBodyApply(skilldef, fightbody, from)
	 GameMain:GetMod("MX_Lua_HUIZHI"):Zhen_Skill_FightBodyApply(skilldef, fightbody, from)
end