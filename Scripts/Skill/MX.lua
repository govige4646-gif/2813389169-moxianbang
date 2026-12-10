local HuiZhi = GameMain:GetMod("MX_Lua_HUIZHI")
local tbEvent = GameMain:GetMod("_Event");
local sevelist = sevelist or {}
local LinShi1,LinShi2,LinShi3 = 0,0,0


function HuiZhi:Skill_FightBodyApply(skilldef, fightbody, npc)		--武器公用的法术击中身体伤害
	local enpc = fightbody.Npc
	-- print(enpc)
	if enpc == nil or npc == nil then
		return nil
	end
	local epncMaxLing = enpc:GetProperty("NpcLingMaxValue")
	-- local wuqi = npc.Equip:GetWeapon()
	-- if wuqi == nil or not string.find(wuqi.def.Name,"_Sword") then
	-- 	return nil
	-- end
	-- local quality = wuqi:GetQuality()
	-- local rate = wuqi.Rate
	-- local beauty = wuqi.Beauty
	local skill_Name = skilldef.Name
	local shanghai_skill = skilldef.Value
	--local Random = WorldLua:RandomFloat(0.001,0.004)
	-- local shanghai = (rate/12+beauty/36)*quality*Random*skilldef.Value
	-- enpc:ReduceLingDamage(shanghai, skilldef.Element, false, "", npc)
	if enpc.IsDisciple then
		local dun = enpc:GetProperty("NpcFight_ShieldConversionRateAddP")+enpc:GetProperty("NpcFight_ShieldConversionRate")+1	--获取护盾加成
		if  not string.find(skill_Name,"MXB_")  then   --技能的伤害
			local Random_skill= WorldLua:RandomFloat(0.0005,0.001)
			shanghai_skill = epncMaxLing*Random_skill*skilldef.Value
			npc:AddLing(shanghai_skill)
			enpc:AddLing(-shanghai_skill)
			local jiyi = npc.LuaHelper:ParseNpcStory("“急急如律令"..skilldef.DisplayName.."！”"..npc:GetName().."对"..enpc:GetName().."造成并且自身回复了"..string.format("%.2f",shanghai_skill).."点灵气伤害")
			npc.LuaHelper:AddMemery(jiyi)
		end

		if  string.find(skill_Name,"MXB_")  then  --武器的伤害
			if  epncMaxLing <= 1000000   then  
				local Random_weapon= WorldLua:RandomFloat(0.005,0.008)
				shanghai_weapon = epncMaxLing*Random_weapon*skilldef.Value
			end 
			if  1000000< epncMaxLing and epncMaxLing<= 10000000   then  	
				local Random_weapon= WorldLua:RandomFloat(0.0005,0.0008)
				shanghai_weapon = epncMaxLing*Random_weapon*skilldef.Value
			end
			if  10000000< epncMaxLing    then 
				local Random_weapon= WorldLua:RandomFloat(0.00005,0.00008)
				shanghai_weapon = epncMaxLing*Random_weapon*skilldef.Value
			end
			npc:AddLing(shanghai_weapon)
			enpc:AddLing(-shanghai_weapon)
			-- local jiyi = npc.LuaHelper:ParseNpcStory("“急急如律令！”"..npc:GetName().."对"..enpc:GetName().."释放了"..skilldef.DisplayName.."造成了并且自身回复了"..string.format("%.2f",shanghai_weapon).."点灵气伤害")
			-- npc.LuaHelper:AddMemery(jiyi)		
		end
		
		--[[GameMain:GetMod("ThingHelper"):GetThing("MX_Lua_Item_TianDi_Sword"):ShangHaiJiSuan(wuqi,shanghai)--]]
	end
end


function HuiZhi:Zhen_Skill_FightBodyApply(skilldef, fightbody, npc)		--阵法的法术击中身体伤害
	local z = ZhenMgr:GetZhen(fightbody.Npc)
	if not (z == nil) then
		local v = skilldef.Value
		-- if (skilldef.Value2 > skilldef.Value) then
		-- 	v = WorldLua:RandomFloat(v, skilldef.Value2)
		-- 	
		-- end
		ZhenMgr:ReduceStability(z, v)
		local jiyi = npc.LuaHelper:ParseNpcStory("“急急如律令！削弱了敌方阵法稳定度”"..v.."%")
		npc.LuaHelper:AddMemery(jiyi)
		return nil
	end
	
	local enpc = fightbody.Npc
	if enpc == nil or npc == nil then
		return nil
	end
	local skill_Name = skilldef.Name
	--enpc:ReduceLingDamage(shanghai, skilldef.Element, false, "", npc)
	if enpc.IsDisciple then
		local dun = enpc:GetProperty("NpcFight_ShieldConversionRateAddP")+enpc:GetProperty("NpcFight_ShieldConversionRate")+1	--获取护盾加成
		local shanghai = enpc:GetProperty("NpcLingMaxValue")/10
		local jiyi = npc.LuaHelper:ParseNpcStory("急急如律令”"..npc:GetName().."对"..enpc:GetName().."释放了"..skilldef.DisplayName.."造成了"..string.format("%.2f",shanghai).."点灵气伤害，并且自身回复了"..string.format("%.2f",shanghai).."点灵气。")
		npc.LuaHelper:AddMemery(jiyi)
		npc:AddLing(shanghai)
		enpc:AddLing(-shanghai)
	end
end
