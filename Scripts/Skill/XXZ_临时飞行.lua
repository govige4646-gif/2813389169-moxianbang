--妖兽BUFF
local tbTable = GameMain:GetMod("_ModifierScript");
local tbModifier = tbTable:GetModifier("XXZ_Modifier_LUA_LinShi_FeiXing");
local sevelist = sevelist or {}
local FalgList = {
	g_emNpcSpecailFlag.FLAG_ADDTIONFLY,		--飞行
	--g_emNpcSpecailFlag.FLAG_GODMODE,		--无敌
	}

function tbModifier:Enter(modifier, npc)
	sevelist["flaglist"] = {}
	for i=1,#FalgList do
		local check = npc:CheckSpecialFlag(FalgList[i])
		sevelist["flaglist"][i] = check
		if check == 0 then
			npc:SetSpecialFlag(FalgList[i],1)
		end
	end
end

--获取存档数据
function tbModifier:OnGetSaveData()
	local save = sevelist
	return save
end


--载入存档数据
function tbModifier:OnLoadData(modifier, npc, tbData)
	sevelist = tbData or {}
end

--modifier step
function tbModifier:Step(modifier, npc, dt)
	local npcid = npc.ID
	if not npc.FightBody.IsFighting then
		modifier.Duration = 0.1
	end
end



--层数更新

function tbModifier:UpdateStack(modifier, npc, add)
end



--离开modifier

function tbModifier:Leave(modifier, npc)
	for i=1,#FalgList do
		if sevelist["flaglist"][i] ~= nil then
			npc:SetSpecialFlag(FalgList[i],sevelist["flaglist"][i])
		end
	end
	sevelist["flaglist"] = nil
end













