local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("MX_BaLaLa_ZhuXian_Zhen");


function tbSkill:PreApply(skilldef, key, from)
	WorldLua:PlayEffect("Effect/gsq/Zhen/skill/fx_ZhuXianJianZhenCaster", World:Key2Position(key), 6)
	WorldLua:PlayEffect("Effect/gsq/Zhen/skill/fx_ZhuXianJianZhenTarget", World:Key2Position(key), 6)
	
end

function tbSkill:Apply(skilldef, key, from)
	-- 龙吟
	-- WorldLua:PlayBossAudio("Sound/Fight/Boss/Long/potu");	
	WorldLua:PlayBossAudio("zhen.wav"); --女王的愤怒
	WorldLua:CameraShake(6, 0.1);
	-- self:CreateMissile("FightSkill_Zhen_ZhuXian_Missile1_my", key, from)
	-- self:CreateMissile("FightSkill_Zhen_ZhuXian_Missile2_my", key, from)
	-- self:CreateMissile("FightSkill_Zhen_ZhuXian_Missile3_my", key, from)
end

function tbSkill:CreateMissile(skillname, key, from)
	local def = FightMgr:GetSkillDef(skillname)
	if (def == nil) then
		return
	end
	FightMgr.MissileMgr:CreateMissile(def, from, key);
end



--技能在fightbody身上生效
function tbSkill:FightBodyApply(skilldef, fightbody, from)
	GameMain:GetMod("MX_Lua_HUIZHI"):Zhen_Skill_FightBodyApply(skilldef, fightbody, from)
end