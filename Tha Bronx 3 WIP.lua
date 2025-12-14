local p_d_1 = game:GetService("Players").LocalPlayer
local i_c_3 = game.Workspace:GetChildren()
local p_d_2 = p_d_1:GetAttributes()
local p_char = p_d_1.Character
local offsets = {
	["ProxPrompt"] = {
		["Duration"]="0x140",
		["MaxActDist"] = "0x148"
}

}

local function formatPos(pos)
	local posTable = {
		["X"]="" ,
		["Y"]="",
		["Z"]=""
	}
	v=0
	for split in string.gmatch(pos,"([^, ]+)") do
		v+=1
		if v==1 then
		posTable["X"]=split
		elseif v==2 then
		posTable["Y"]=split
		elseif v==3 then
		posTable["Z"]=split
		else 
			return error("Failed to format position")
		end
	end
	return posTable
end

local pos_list = {
    ["CARDealer"] = "-397.98, 254.67, -1240.34",
    ["TS2_Zotic"] = "-1519.52, 274.41, -986.95",
	["TS3_GPGN1"] = "60831.79, 87609.97, -358.54",
	["TS4_MRGRN"] = "-354.77, 254.99, -394.95",
	["TS5_GPGN2"] = "-1447.79, 255.72, 2190.56",
	["GLD_SLLR1"] = "-406.65, 334.62, -542.46",	
	["GRND_IFS1"] = "-67.41, 286.92, -320.62"
}

local proxPrompt = {
["GRND_IFS2"] = "game.Workspace.IceFruit Sell.ProximityPrompt"
}


local function pos_update(pos)
	local vPos = formatPos(pos)
	if vPos then
 if p_char["HumanoidRootPart"] then
		p_char["HumanoidRootPart"].Position = Vector3.new(vPos["X"],vPos["Y"],vPos["Z"])
 else
	return 0
 end

		return 1
else
		return 0
	end
end




local function pos_display()
if p_char["HumanoidRootPart"] then
	return p_char["HumanoidRootPart"].Position
else
	return 0
end
end
 

for v, x in ipairs(p_d_2) do
	if x then
		av = p_d_1:GetAttribute(x)
		if av then
			print(string.format("\nAttribute #%d: %s\nValue:%s", v,x,tostring(av)))
		end	
	end
end

for v, x in ipairs(i_c_3) do
    if string.find(x.Name, "Safe") then
        print("Found in workspace, Fullname: "..x.Name)
		if x.Path then
			print("Path found:"..x.Path)
		end
			
    end
end

--local X,Y,Z=""
--local v_l_1 = Vector3.new(X,Y,Z)
--local v_l_2 = Vector3.new(X,Y,Z)
