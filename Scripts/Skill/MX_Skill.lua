local tbTable = GameMain:GetMod("_SkillScript");
local tbSkill = tbTable:GetSkill("MX_BaLaLa");

local FEIYU_NUM = 1;

function tbSkill:Enter()
	
end

function tbSkill:PreApply(skilldef, key, from)
	self:CreateMissile("Fire", key, from)
	self:CreateMissile("Feng", key, from)
	self:CreateMissile("An", key, from)
	self:CreateMissile("Thunder", key, from)
	self:CreateMissile("MXB_HeiMo", key, from)
end
--技能在key点生效
function tbSkill:Apply(skilldef, key, from)
	-- self:CreateMissile("MXB_Fire", key, from)
	-- self:CreateMissile("MXB_Feng", key, from)
	-- self:CreateMissile("MXB_An", key, from)
	-- self:CreateMissile("MXB_Thunder", key, from)
	-- self:CreateMissile("FightSkill_Zhen_ZhuXian_Missile2_my", key, from)
	-- self:CreateMissile("FightSkill_Zhen_ZhuXian_Missile3_my", key, from)
	-- self:CreateMissile("Fire1", key, from)

end

function tbSkill:CreateMissile(skillname, key, from)
	local def = FightMgr:GetSkillDef(skillname)
	if (def == nil) then
		return
	end
	FightMgr.MissileMgr:CreateMissile(def, from, key);
end

--技能开始引导（仅限引导技能）
function tbSkill:PreCast(skilldef, from)
	-- local npc = from;
	-- for i=0, FEIYU_NUM/2, 1 do
	-- 	print(i)
	-- 	local fabao = ItemRandomMachine.RandomFabao(g_emItemLable.FightFabao, 0, 12, 0, "Item_Boss_Fenghuanghuoyu");
	-- 	npc.Bag:AddItem(fabao);
	-- 	fabao:AddLing(fabao.MaxLing);
	-- 	npc.FightBody:CastFaboFromBagAll(g_emFaBaoMode.Boss, npc:GetBipPosition("Root"), CS.UnityEngine.Vector3(5,5,0));
	-- end
	
	
	-- WorldLua:CameraShake(0.5, 0.2);
	
end
--技能被释放
function tbSkill:Cast(skilldef, from)

end

--技能产生的子弹在pos点爆炸
function tbSkill:MissileBomb(skilldef, pos, from)
	-- local skill_Name = skilldef.Name
	-- if  string.find(skill_Name,"Fire") then
	-- 	WorldLua:PlayAudio("skill_sound/Fire.wav");
	-- end
	-- if  string.find(skill_Name,"An") then
	-- 	WorldLua:PlayAudio("skill_sound/An.wav");
	-- end
	-- if  string.find(skill_Name,"Feng") then
	-- 	WorldLua:PlayAudio("skill_sound/Feng.wav");
	-- end
	-- if  string.find(skill_Name,"Thunder") then
	-- 	WorldLua:PlayAudio("skill_sound/Thunder.wav");
	-- end
	-- if  string.find(skill_Name,"Health") then
	-- 	WorldLua:PlayAudio("skill_sound/Health.wav");
	-- end
	WorldLua:PlayAudio("skill_sound/An.wav");
end

--技能在fightbody身上生效
function tbSkill:FightBodyApply(skilldef, fightbody, from)
	GameMain:GetMod("MX_Lua_HUIZHI"):Skill_FightBodyApply(skilldef, fightbody, from)
	
end


function tbSkill:FlyCheck(skilldef, keys, from)
	local npc = from
	if not npc.IsDisciple then
		npc:AddModifier("XXZ_Modifier_LinShi_FeiXing")
	end
	--[[
	local enpc = ThingMgr:FindThingByID(npc.FightBody.TargetID)
	for i =0,keys.Count-1 do
		local key = keys[i]
		local npcs = Map.Things:GetNpcByKey(key);
		if npcs then
			for k,v in pairs(npcs) do
				if enpc and v.Camp == npc.Camp then
					WorldLua:FlyLineEffect(v.Pos,enpc.ViewPos,3,
					function(p)
					end, nil, nil, nil, "Effect/A/Prefabs/Projectiles/Water/WaterProjectileTiny")
				end
	 	 	end
		end
	end]]--
end

--数值加值
function tbSkill:GetValueAddv(skilldef, fightbody, from)
end
