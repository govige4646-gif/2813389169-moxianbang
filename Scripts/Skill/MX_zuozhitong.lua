--灼之瞳
local tbTable = GameMain:GetMod("_SkillAction");
local tbSkill = tbTable:GetSkill(" ");

local DAMGEBASE = 0.1;--伤害基础只
local DAMAGEADD = 0.05;--伤害增加值/秒
local DAMAGEADD2 = 0.02;--附加直接伤害 最大伤害的百分比/秒
function tbSkill:Init()
	self.data = {};
end

function tbSkill:GetAnimation()
	return "hit";
end

function tbSkill:GetSingTime()
	return 1;
end

function tbSkill:GetName()
	return XT("灼之瞳");
end


function tbSkill:Enter()
	local tbEvent = GameMain:GetMod("_Event");
	tbEvent:RegisterEvent(g_emEvent.FightDriverEvent, self.OnFightDriverEvent, self)
	self.quit = false;
	self.bind:AddModifier("Boss_Xiongfeng_yishang", 1, false, 1, -1);	
end

function tbSkill:OnFightDriverEvent(npc,objs)
	local name = objs[0];	
	if name == CS.XiaWorld.g_emFightDriverEvent.WeatherShowAdd then
		local sP1 = objs[3];
		if sP1 == "Rain" then
			self.quit = true;
		end
	end
end

function tbSkill:Cast()
	local npc = self.bind;
	self.data.cast = true;
	self:AddEffect();
end
function tbSkill:AddEffect()
	local npc = self.bind;
	if self.EventFromID > 0 then
		local target = ThingMgr:FindThingByID(self.EventFromID);
		if target ~= nil and target.ViewRealdy then
			self.bind:Face2Pos(target.Key);
			local bip1 = npc:GetBip("bone_eyeL");
			local bip2 = npc:GetBip("bone_eyeR");
			self.line1 =  WorldLua:BeamRenderEffect(bip1.position,  target.Pos, 0, nil, bip1, target:GetBip("Root"), nil, 
			"Effect/A/Prefabs/Beams/Start/LightBeamStart", 
			"Effect/A/Prefabs/Beams/Beam/Light Beam Small",
			"Effect/A/Prefabs/Beams/Impact/LightBeamImpact");
			self.line2 = WorldLua:BeamRenderEffect(bip2.position,  target.Pos, 0, nil, bip2, target:GetBip("Root"), nil, 
			"Effect/A/Prefabs/Beams/Start/LightBeamStart", 
			"Effect/A/Prefabs/Beams/Beam/Light Beam Small",
			"Effect/A/Prefabs/Beams/Impact/LightBeamImpact");
		end
	end	
end

function tbSkill:Step(dt,duration)	
	if self.data.cast and self.line1 == nil and self.bind.ViewRealdy then
		self:AddEffect();
	end
	local ok = true;
	local target = nil;
	if self.EventFromID > 0 then
		target = ThingMgr:FindThingByID(self.EventFromID);
	end
	if target~= nil then
		if target.IsDeath == false then
			ok = false;
		end
	end
	if ok or self.quit == true then	
		return 1;
	end	
	if target~= nil then
		local hit = target:ReduceLingDamage(self.bind:GetMagicValueFix(DAMGEBASE + DAMAGEADD * (duration - 1)) +  target.MaxLing * DAMAGEADD2 * dt, g_emElementKind.Huo, true, XT("灼之瞳"), self.bind);
		if target.LingV <= 0 then
			self.bind:DoCastSkillLua("Xiongfeng_penhuo", self.bind.Key, target.ID, {target.ID});
		end
		if hit == false and duration >= 20 then
			WorldLua:UnLockAchievement(2034);
		end
	end
	return 0;
end

function tbSkill:Leave(did)	
	local tbEvent = GameMain:GetMod("_Event");
	tbEvent:UnRegisterEvent(g_emEvent.FightDriverEvent, self)
	self.bind:RemoveModifier("Boss_Xiongfeng_yishang");	
	if self.line1 ~= nil then
		self.line1:Kill();
	end
	if self.line2 ~= nil then
		self.line2:Kill();
	end
end

function tbSkill:OnGetSaveData()
	return self.data;
end

function tbSkill:OnLoadData(tbData)
	self.data = tbData;
	local tbEvent = GameMain:GetMod("_Event");
	tbEvent:RegisterEvent(g_emEvent.FightDriverEvent, self.OnFightDriverEvent, self)
end