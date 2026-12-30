local library = loadstring(game:GetObjects("rbxassetid://7657867786")[1].Source)()
local Wait = library.subs.Wait -- คืนค่าเฉพาะตอน GUI ยังไม่ถูกปิด ใช้กับ while Wait() do

local UserInputService = game:GetService("UserInputService")
-- มือถือ: มีจอสัมผัส แต่ไม่มีคีย์บอร์ด
local isMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local PepsisWorld = library:CreateWindow({
	Name = "โลกของเป๊ปซี่",
	-- ขนาดหน้าต่างบนมือถือ (library อาจไม่รองรับ key นี้ ต้องเช็คซอร์ส)
	Size = isMobile and UDim2.fromOffset(460, 300) or UDim2.fromOffset(620, 420),
	Themeable = {
		Info = "เซิร์ฟเวอร์ดิสคอร์ด: VzYTJ7Y"
	}
})

local GeneralTab = PepsisWorld:CreateTab({
	Name = "ทั่วไป"
})

---------------------------------------------------------------
-- การฟาร์ม
---------------------------------------------------------------
local FarmingSection = GeneralTab:CreateSection({
	Name = "การฟาร์ม"
})
FarmingSection:AddToggle({
	Name = "ฟาร์ม EXP",
	Flag = "FarmingSection_EXPGrinder"
})
FarmingSection:AddToggle({
	Name = "สแปมท่า",
	Flag = "FarmingSection_TrickSpammer",
	Keybind = not isMobile and 1 or nil,
	Callback = print
})
FarmingSection:AddSlider({
	Name = "อัตราการทำท่า",
	Flag = "FarmingSection_TrickRate",
	Value = 0.15,
	Precise = 2,
	Min = 0,
	Max = 1
})
FarmingSection:AddToggle({
	Name = "วาร์ปไปหาเหรียญ",
	Flag = "FarmingSection_TPCoins"
})
FarmingSection:AddToggle({
	Name = "เก็บเหรียญ",
	Flag = "FarmingSection_CollectCoins",
	Callback = print
})
FarmingSection:AddSlider({
	Name = "ระยะเก็บเหรียญ",
	Flag = "FarmingSection_CoinDistance",
	Value = 175,
	Min = 0,
	Max = 200,
	Format = function(Value)
		if Value == 0 then
			return "ระยะเก็บเหรียญ: ไม่จำกัด"
		else
			return "ระยะเก็บเหรียญ: " .. tostring(Value)
		end
	end
})

---------------------------------------------------------------
-- ควบคุมบอร์ด
---------------------------------------------------------------
local BoardControlSection = GeneralTab:CreateSection({
	Name = "ควบคุมบอร์ด"
})
BoardControlSection:AddToggle({
	Name = "กันล้ม (Ragdoll)",
	Flag = "BoardControlSection_AntiTripRagdoll",
	Callback = print
})
BoardControlSection:AddToggle({
	Name = "ไม่สึกหรอ",
	Flag = "BoardControlSection_NoWearTear"
})
BoardControlSection:AddToggle({
	Name = "ไม่มีคูลดาวน์ท่า",
	Flag = "BoardControlSection_NoTrickCooldown",
	Callback = print
})
BoardControlSection:AddToggle({
	Name = "ยืดเวลาคอมโบ",
	Flag = "BoardControlSection_ExtendComboTimeout"
})
BoardControlSection:AddSlider({
	Name = "ระยะยืดเวลาคอมโบ",
	Flag = "BoardControlSection_TimeoutExtension", -- เดิมซ้ำกับ CoinDistance
	Value = 3,
	Min = 0,
	Max = 20,
	Format = function(Value)
		if Value == 0 then
			return "เวลาคอมโบ: ไม่หมดเวลา"
		else
			return "เวลาคอมโบ: " .. tostring(Value) .. " วินาที"
		end
	end
})

---------------------------------------------------------------
-- เบ็ดเตล็ด
---------------------------------------------------------------
local MiscSection = GeneralTab:CreateSection({
	Name = "เบ็ดเตล็ด",
	Side = "Right"
})
MiscSection:AddToggle({
	Name = "ปลดล็อกเกมพาส",
	Flag = "MiscSection_UnlockGamepasses",
	Callback = print
})
MiscSection:AddToggle({
	Name = "แข่งอัตโนมัติ",
	Flag = "MiscSection_AutoCompete",
	Callback = print
})
MiscSection:AddButton({
	Name = "ซ่อมบอร์ด",
	Callback = function()
		print("ซ่อมแล้ว")
	end
})
if not isMobile then
	MiscSection:AddKeybind({
		Name = "ปุ่มทดสอบ",
		Callback = print
	})
end
MiscSection:AddToggle({
	Name = "ทดสอบ เปิด/ปิด",
	Keybind = not isMobile and {
		Mode = "Dynamic" -- Dynamic = กดค้างเกิน 0.65 วินาทีจะทำงานแบบกดค้าง ถ้าไม่ถึงจะเป็นแบบสลับ
	} or nil,
	Callback = print
})

---------------------------------------------------------------
-- ตกแต่งสนุกๆ
---------------------------------------------------------------
local FunSection = GeneralTab:CreateSection({
	Name = "ตกแต่งสนุกๆ"
})
FunSection:AddToggle({
	Name = "ราก็อดลอยตัว",
	Flag = "FunSection_AssumesFlight"
})
FunSection:AddToggle({
	Name = "ราก็อดเมื่อชนผู้เล่น",
	Flag = "FunSection_RagdollOnPlayerCollision"
})
FunSection:AddToggle({
	Name = "ลุกขึ้นเมื่อหยุดนิ่ง",
	Flag = "FunSection_UnRagdollWhenMotionless"
})
FunSection:AddToggle({
	Name = "ยืดระยะเวลาราก็อด",
	Flag = "FunSection_ExtendRagdollDuration"
})
FunSection:AddSlider({
	Name = "ระยะยืดราก็อด",
	Flag = "FunSection_RagdollExtension", -- เดิมเป็น FarmingSection_Coin Distance (ก๊อปผิด)
	Value = 4,
	Min = 0,
	Max = 60,
	Textbox = true,
	Format = function(Value)
		if Value == 0 then
			return "ระยะยืดราก็อด: ไม่จำกัด"
		else
			return "ระยะยืดราก็อด: " .. tostring(Value) .. " วินาที"
		end
	end
})

---------------------------------------------------------------
-- เปิด/ปิด UI: แตะ 3 นิ้วพร้อมกัน 2 ครั้ง (มือถือ)
-- 2 นิ้วหรือ 4 นิ้วขึ้นไปจะไม่นับ
-- นิ้วที่ลากจอย (เดิน) อยู่ก่อนแล้วจะไม่ถูกนับรวม จึงแตะ 3 นิ้วตอนเดินได้
---------------------------------------------------------------
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local WINDOW_TEXT = "โลกของเป๊ปซี่"   -- ข้อความที่ใช้หา GUI ของ UI
local TRIPLE_WINDOW = 0.2           -- นิ้วทั้ง 3 ต้องลงภายในกี่วินาที
local TAP_MAX_TIME = 0.35           -- นิ้วต้องยกขึ้นภายในกี่วินาทีถึงนับว่าแตะ
local TAP_MAX_MOVE = 20             -- เลื่อนได้ไม่เกินกี่พิกเซล
local DOUBLE_TAP_GAP = 0.5          -- เวลาสูงสุดระหว่างการแตะ 3 นิ้วสองครั้ง

-- หา ScreenGui ของ UI จากข้อความชื่อหน้าต่าง
local uiGui = nil
task.spawn(function()
	local roots = { CoreGui, Players.LocalPlayer:WaitForChild("PlayerGui") }
	if typeof(gethui) == "function" then
		table.insert(roots, 1, gethui())
	end
	for _ = 1, 50 do
		for _, root in ipairs(roots) do
			for _, obj in ipairs(root:GetDescendants()) do
				if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and string.find(obj.Text, WINDOW_TEXT, 1, true) then
					local g = obj
					while g and not g:IsA("ScreenGui") do
						g = g.Parent
					end
					if g then
						uiGui = g
						return
					end
				end
			end
		end
		task.wait(0.2)
	end
	warn("หา GUI ของ UI ไม่เจอ")
end)

local function toggleUI()
	if uiGui then
		uiGui.Enabled = not uiGui.Enabled
	end
end

local touchRecs = {}        -- [InputObject] = rec ของนิ้วนั้น
local currentGroup = nil    -- กลุ่มนิ้วที่ลงภายในช่วงเวลาเดียวกัน
local lastTripleTap = -math.huge

local function evaluateGroup(g)
	g.done = true
	if #g.members ~= 3 then
		return
	end
	for _, rec in ipairs(g.members) do
		if rec.moved or (rec.endTime - rec.start) > TAP_MAX_TIME then
			return
		end
	end
	-- แตะ 3 นิ้วถูกต้อง
	local now = os.clock()
	if now - lastTripleTap <= DOUBLE_TAP_GAP then
		lastTripleTap = -math.huge
		toggleUI()
	else
		lastTripleTap = now
	end
end

UserInputService.InputBegan:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end
	local t = os.clock()
	if not currentGroup or currentGroup.done or (t - currentGroup.startTime) > TRIPLE_WINDOW then
		currentGroup = { startTime = t, members = {}, ended = 0, done = false }
	end
	local rec = {
		start = t,
		startPos = input.Position,
		moved = false,
		endTime = nil,
		group = currentGroup,
	}
	table.insert(currentGroup.members, rec)
	touchRecs[input] = rec
end)

UserInputService.InputChanged:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end
	local rec = touchRecs[input]
	if rec and not rec.moved and (input.Position - rec.startPos).Magnitude > TAP_MAX_MOVE then
		rec.moved = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Touch then
		return
	end
	local rec = touchRecs[input]
	if not rec then
		return
	end
	touchRecs[input] = nil
	rec.endTime = os.clock()
	local g = rec.group
	g.ended = g.ended + 1
	if g.ended == #g.members and not g.done then
		evaluateGroup(g)
	end
end)
