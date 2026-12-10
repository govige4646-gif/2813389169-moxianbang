local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("MX_BaLaLa_YanLei");


function tbSkill:PreApply(skilldef, key, from)
	self:CreateMissile("MXB_Fire", key, from)
end

function tbSkill:Apply(skilldef, key, from)
	-- 龙吟
	-- WorldLua:PlayBossAudio("Sound/Fight/Boss/Long/potu");	
	WorldLua:PlayBossAudio("yanlei.wav"); --女王的眼泪
	WorldLua:CameraShake(5, 0.1);
	WorldLua:PlayEffect("Effect/A/Prefabs/Projectiles/Fire/FireImpactNormal", from.view.Pos,5) 
	WorldLua:PlayEffect("Mod/Prop/Other/SunEye", World:Key2Position(key), 5)
	WorldLua:PlayEffect("Effect/gsq/Zhen/skill/fx_ZhuXianJianZhenCaster", World:Key2Position(key), 5)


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