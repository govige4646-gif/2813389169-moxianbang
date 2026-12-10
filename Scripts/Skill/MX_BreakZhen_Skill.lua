-- local tbTable = GameMain:GetMod("_SkillScript");
-- local tbSkill = tbTable:GetSkill("MX_GuNaLa");

-- function tbSkill:FightBodyApply(skilldef, fightbody, from)
-- 	local z = ZhenMgr:GetZhen(fightbody.Npc)
-- 	print(z)
-- 	if (z == nil) then
-- 		return
-- 	end

-- 	local v = skilldef.Value
-- 	if (skilldef.Value2 > skilldef.Value) then
-- 		v = WorldLua:RandomFloat(v, skilldef.Value2)
-- 	end

-- 	ZhenMgr:ReduceStability(z, v)
-- end

