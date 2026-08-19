-- Flex UI v6.2 - GitHub Loadstring Edition
-- Guarda esto en GitHub y usa loadstring

if not game:IsLoaded() then game.Loaded:Wait() end
local Players,ReplicatedStorage,TweenService,VIM,TeleportService,HttpService,RunService,UIS = game:GetService("Players"),game:GetService("ReplicatedStorage"),game:GetService("TweenService"),game:GetService("VirtualInputManager"),game:GetService("TeleportService"),game:GetService("HttpService"),game:GetService("RunService"),game:GetService("UserInputService")
local LP = Players.LocalPlayer
local Char = LP.Character or LP.CharacterAdded:Wait()
local HRP = Char:WaitForChild("HumanoidRootPart")
local Hum = Char:WaitForChild("Humanoid")

-- Config
local Config = {AutoBounty=false,AutoBountyTarget=nil,MinLevel=2400,HitboxExpander=false,AutoAim=false,FastAttack=false,AutoSkills=false,AutoCombat=false,AutoFruitSkills=false,TriangleMovement=false,SafeZoneCheck=false,SafeZoneHealth=2000,ReturnHealth=9000,PvPCheck=false,AutoPvPOnDeath=false,ESPName=false,ESPBounty=false,ESPLevel=false,ESPTeam=false,ESPHealth=false,ESPInfiniteRange=true,ServerHop=false,ServerHopInterval=360,AutoHaki=false,AutoBuso=false,AutoKen=false,HakiRange=1000,AutoV3=false,AutoV4=false,V4Interval=30,AutoDodge=false,DodgeRange=30}
local CF,CFf = "FlexUI_Config","FlexUI_Config_v6.json"
pcall(function() if isfolder(CF) then local f=readfile(CF.."/"..CFf) if f then local s=HttpService:JSONDecode(f) for k,v in pairs(s) do Config[k]=v end end end end)
local function SC() pcall(function() if not isfolder(CF) then makefolder(CF) end writefile(CF.."/"..CFf,HttpService:JSONEncode(Config)) end) end

-- Vars
local Running,IsMin,Target,Selected,ESPObjs,PLBtns = true,false,nil,nil,{},{}
local MeleeSk,FruitSk,CurSk,SkIdx,LastSk,IsSk,SHTime,InSafe,MovAng,IsDead = {"Z","X","C"},{"F","V","C","X","Z"},MeleeSk,1,0,false,tick(),false,0,false
local DodgeAb = {"Dragon","Dough","Ice","Light","Flame","Dark","Sand","String","Rumble","Magma","Blizzard","Spirit","Venom","Shadow","Phoenix","Buddha","Portal","Talon","Superhuman","Death Step","Sharkman","Electric Claw","Godhuman","Sanguine"}

-- Funcs
local function AB() pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso") end) end
local function AK() pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("Ken") end) end
local function EP() pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("EnablePvP") end) end

-- Auto Haki
spawn(function() while Running do if Config.AutoHaki then for _,p in pairs(Players:GetPlayers()) do if p~=LP and p.Team~=LP.Team and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then if (p.Character.HumanoidRootPart.Position-HRP.Position).Magnitude<Config.HakiRange then if Config.AutoBuso then AB() end if Config.AutoKen then AK() end break end end end end wait(1) end end)

-- Auto V3/V4
spawn(function() while Running do if Config.AutoV3 then pcall(function() ReplicatedStorage.Remotes.CommE:FireServer("ActivateAbility",LP.Data.Race.Value.."V3") end) end if Config.AutoV4 then local t=tick() if t-LastV4>=Config.V4Interval then pcall(function() ReplicatedStorage.Remotes.CommE:FireServer("ActivateAbility","V4") end) LastV4=t end end wait(5) end end)

-- Auto Dodge
local function AD() if not Config.AutoDodge then return end for _,p in pairs(Players:GetPlayers()) do if p~=LP and p.Team~=LP.Team and p.Character then local h=p.Character:FindFirstChild("Humanoid") if h then for _,a in pairs(h:GetPlayingAnimationTracks()) do for _,d in pairs(DodgeAb) do if a.Name:find(d) then VIM:SendKeyEvent(true,Enum.KeyCode.Q,false,game) wait(0.1) VIM:SendKeyEvent(false,Enum.KeyCode.Q,false,game) return end end end end for _,o in pairs(workspace:GetChildren()) do if o:IsA("BasePart") and (o.Name:find("Projectile") or o.Name:find("Attack")) then if (o.Position-HRP.Position).Magnitude<Config.DodgeRange then HRP.CFrame=HRP.CFrame+Vector3.new(math.random(-1,1),0,math.random(-1,1)).Unit*50 return end end end end end

-- Equip
local function EC() pcall(function() local b=LP:FindFirstChild("Backpack") if b then for _,t in pairs(b:GetChildren()) do if t:IsA("Tool") and (t.Name:find("Combat") or t.Name:find("Melee")) then LP.Character.Humanoid:EquipTool(t) break end end end end) end
local function EF() pcall(function() local b=LP:FindFirstChild("Backpack") if b then for _,t in pairs(b:GetChildren()) do if t:IsA("Tool") and (t.Name:find("Fruit") or t.Name:find("Blox")) then LP.Character.Humanoid:EquipTool(t) CurSk=FruitSk break end end end end) end
local function EM() pcall(function() local b=LP:FindFirstChild("Backpack") if b then for _,t in pairs(b:GetChildren()) do if t:IsA("Tool") and (t.Name:find("Combat") or t.Name:find("Melee")) then LP.Character.Humanoid:EquipTool(t) CurSk=MeleeSk break end end end end) end

-- Respawn
LP.CharacterAdded:Connect(function(c) Char=c HRP=c:WaitForChild("HumanoidRootPart") Hum=c:WaitForChild("Humanoid") IsDead=false wait(2) if Config.AutoHaki then if Config.AutoBuso then AB() end if Config.AutoKen then AK() end end if Config.AutoCombat then EC() end if Config.AutoPvPOnDeath then EP() end Hum.Died:Connect(function() IsDead=true Target=nil InSafe=false end) end)
Hum.Died:Connect(function() IsDead=true Target=nil InSafe=false end)

-- UI
local SG = Instance.new("ScreenGui") SG.Name="FlexUI_v6" SG.ResetOnSpawn=false SG.Parent=game.CoreGui
local MF = Instance.new("Frame") MF.Size=UDim2.new(0,600,0,400) MF.Position=UDim2.new(0.5,-300,0.5,-200) MF.BackgroundColor3=Color3.fromRGB(20,20,30) MF.BackgroundTransparency=0.1 MF.BorderSizePixel=0 MF.Parent=SG
Instance.new("UICorner",MF).CornerRadius=UDim.new(0,15) Instance.new("UIStroke",MF).Color=Color3.fromRGB(150,70,220)

local TB = Instance.new("Frame") TB.Size=UDim2.new(1,0,0,50) TB.BackgroundColor3=Color3.fromRGB(30,30,45) TB.BorderSizePixel=0 TB.Parent=MF Instance.new("UICorner",TB).CornerRadius=UDim.new(0,15)
local Ti = Instance.new("TextLabel",TB) Ti.Size=UDim2.new(0.4,0,1,0) Ti.Position=UDim2.new(0,15,0,0) Ti.BackgroundTransparency=1 Ti.Text="Flex_UI v6.2" Ti.TextColor3=Color3.fromRGB(255,215,0) Ti.TextSize=26 Ti.Font=Enum.Font.GothamBlack Ti.TextXAlignment=Enum.TextXAlignment.Left
local Mi = Instance.new("TextButton",TB) Mi.Size=UDim2.new(0,40,0,40) Mi.Position=UDim2.new(1,-90,0,5) Mi.BackgroundColor3=Color3.fromRGB(255,200,0) Mi.Text="-" Mi.TextColor3=Color3.fromRGB(0,0,0) Mi.TextSize=28 Mi.Font=Enum.Font.GothamBold Instance.new("UICorner",Mi).CornerRadius=UDim.new(0,10)
local Cl = Instance.new("TextButton",TB) Cl.Size=UDim2.new(0,40,0,40) Cl.Position=UDim2.new(1,-45,0,5) Cl.BackgroundColor3=Color3.fromRGB(255,50,100) Cl.Text="X" Cl.TextColor3=Color3.fromRGB(255,255,255) Cl.TextSize=20 Cl.Font=Enum.Font.GothamBold Instance.new("UICorner",Cl).CornerRadius=UDim.new(0,10)

local Co = Instance.new("Frame") Co.Size=UDim2.new(1,-20,1,-70) Co.Position=UDim2.new(0,10,0,60) Co.BackgroundTransparency=1 Co.Parent=MF
local TC = Instance.new("Frame") TC.Size=UDim2.new(1,0,0,40) TC.BackgroundTransparency=1 TC.Parent=Co

local function CT(n,p) local t=Instance.new("TextButton") t.Size=UDim2.new(0.19,-4,1,0) t.Position=p t.BackgroundColor3=Color3.fromRGB(60,40,90) t.Text=n t.TextColor3=Color3.fromRGB(255,255,255) t.TextSize=12 t.Font=Enum.Font.GothamBold t.Parent=TC Instance.new("UICorner",t).CornerRadius=UDim.new(0,8) return t end
local TA,TE,TP,TH,TS = CT("Auto",UDim2.new(0,0,0,0)),CT("ESP",UDim2.new(0.2,0,0,0)),CT("Players",UDim2.new(0.4,0,0,0)),CT("Haki/V4",UDim2.new(0.6,0,0,0)),CT("Settings",UDim2.new(0.8,0,0,0))

local Scr = {}
local function CS(n) local s=Instance.new("ScrollingFrame") s.Name=n s.Size=UDim2.new(1,0,1,-45) s.Position=UDim2.new(0,0,0,45) s.BackgroundColor3=Color3.fromRGB(40,30,60) s.BackgroundTransparency=0.3 s.BorderSizePixel=0 s.ScrollBarThickness=6 s.CanvasSize=UDim2.new(0,0,0,1000) s.Visible=false s.Parent=Co Instance.new("UICorner",s).CornerRadius=UDim.new(0,10) Scr[n]=s return s end
CS("Auto") CS("ESP") CS("Players") CS("Haki") CS("Settings")

local Tg = {}
local function CTg(p,n,y,k) local f=Instance.new("Frame") f.Size=UDim2.new(1,-20,0,45) f.Position=UDim2.new(0,10,0,y) f.BackgroundTransparency=1 f.Parent=p local l=Instance.new("TextLabel",f) l.Size=UDim2.new(0.65,0,1,0) l.BackgroundTransparency=1 l.Text=n l.TextColor3=Color3.fromRGB(255,255,255) l.TextSize=14 l.Font=Enum.Font.GothamBold l.TextXAlignment=Enum.TextXAlignment.Left local b=Instance.new("TextButton",f) b.Size=UDim2.new(0,80,0,32) b.Position=UDim2.new(1,-85,0.5,-16) b.BackgroundColor3=Config[k] and Color3.fromRGB(0,255,100) or Color3.fromRGB(120,120,120) b.Text=Config[k] and "ON" or "OFF" b.TextColor3=Color3.fromRGB(255,255,255) b.TextSize=14 b.Font=Enum.Font.GothamBlack Instance.new("UICorner",b).CornerRadius=UDim.new(0,8) Tg[k]=b b.MouseButton1Click:Connect(function() Config[k]=not Config[k] b.BackgroundColor3=Config[k] and Color3.fromRGB(0,255,100) or Color3.fromRGB(120,120,120) b.Text=Config[k] and "ON" or "OFF" end) end

local function CSl(p,n,y,mi,ma,k,su) local f=Instance.new("Frame") f.Size=UDim2.new(1,-20,0,50) f.Position=UDim2.new(0,10,0,y) f.BackgroundTransparency=1 f.Parent=p local l=Instance.new("TextLabel",f) l.Size=UDim2.new(1,0,0,20) l.BackgroundTransparency=1 l.Text=n..": "..Config[k]..(su or "") l.TextColor3=Color3.fromRGB(255,215,0) l.TextSize=13 l.Font=Enum.Font.GothamBold l.TextXAlignment=Enum.TextXAlignment.Left local sb=Instance.new("Frame",f) sb.Size=UDim2.new(1,0,0,8) sb.Position=UDim2.new(0,0,0,30) sb.BackgroundColor3=Color3.fromRGB(60,60,80) Instance.new("UICorner",sb).CornerRadius=UDim.new(0,4) local sf=Instance.new("Frame",sb) sf.Size=UDim2.new((Config[k]-mi)/(ma-mi),0,1,0) sf.BackgroundColor3=Color3.fromRGB(150,70,220) Instance.new("UICorner",sf).CornerRadius=UDim.new(0,4) local ib=Instance.new("TextBox",f) ib.Size=UDim2.new(0,80,0,25) ib.Position=UDim2.new(1,-85,0,0) ib.BackgroundColor3=Color3.fromRGB(50,50,70) ib.Text=tostring(Config[k]) ib.TextColor3=Color3.fromRGB(255,255,255) ib.TextSize=12 ib.Font=Enum.Font.GothamBold Instance.new("UICorner",ib).CornerRadius=UDim.new(0,6) ib.FocusLost:Connect(function() local num=tonumber(ib.Text) if num then Config[k]=math.clamp(num,mi,ma) l.Text=n..": "..Config[k]..(su or "") sf.Size=UDim2.new((Config[k]-mi)/(ma-mi),0,1,0) end ib.Text=tostring(Config[k]) end) end

-- Tab Auto
local SA = Scr["Auto"]
CTg(SA,"Auto Bounty",10,"AutoBounty")
CTg(SA,"Target Only Mode",60,"AutoBountyTarget")
CTg(SA,"Hitbox Expander",110,"HitboxExpander")
CTg(SA,"Auto Aim",160,"AutoAim")
CTg(SA,"Fast Attack",210,"FastAttack")
CTg(SA,"Auto Skills",260,"AutoSkills")
CTg(SA,"Auto Fruit Skills",310,"AutoFruitSkills")
CTg(SA,"Auto Combat Equip",360,"AutoCombat")
CTg(SA,"360 Movement",410,"TriangleMovement")
CTg(SA,"Auto Dodge",460,"AutoDodge")
CTg(SA,"Safe Zone Check",510,"SafeZoneCheck")
CTg(SA,"PvP Check",560,"PvPCheck")
CTg(SA,"Server Hop",610,"ServerHop")
CSl(SA,"Safe Zone HP",670,100,5000,"SafeZoneHealth"," HP")
CSl(SA,"Return HP",730,1000,20000,"ReturnHealth"," HP")

-- Tab ESP
local SE = Scr["ESP"]
CTg(SE,"ESP Name",10,"ESPName")
CTg(SE,"ESP Bounty",60,"ESPBounty")
CTg(SE,"ESP Level",110,"ESPLevel")
CTg(SE,"ESP Team",160,"ESPTeam")
CTg(SE,"ESP Health",210,"ESPHealth")
CTg(SE,"Infinite ESP Range",260,"ESPInfiniteRange")

-- Tab Players
local SP = Scr["Players"]
local Pt = Instance.new("TextLabel",SP) Pt.Size=UDim2.new(1,-20,0,30) Pt.Position=UDim2.new(0,10,0,10) Pt.BackgroundTransparency=1 Pt.Text="Select Player for Auto Bounty" Pt.TextColor3=Color3.fromRGB(255,215,0) Pt.TextSize=16 Pt.Font=Enum.Font.GothamBlack
local Pc = Instance.new("Frame",SP) Pc.Size=UDim2.new(1,-20,1,-100) Pc.Position=UDim2.new(0,10,0,50) Pc.BackgroundColor3=Color3.fromRGB(30,30,45) Instance.new("UICorner",Pc).CornerRadius=UDim.new(0,10) Instance.new("UIListLayout",Pc).SortOrder=Enum.SortOrder.Name Padding=UDim.new(0,5)

local function UPL()
    for _,b in pairs(PLBtns) do if b then b:Destroy() end end PLBtns={}
    for _,p in pairs(Players:GetPlayers()) do if p~=LP then local pb=Instance.new("TextButton") pb.Size=UDim2.new(1,-10,0,40) pb.Position=UDim2.new(0,5,0,0) pb.BackgroundColor3=(Selected==p) and Color3.fromRGB(150,70,220) or Color3.fromRGB(50,50,70) pb.BorderSizePixel=0 local lvl,bty=0,0 pcall(function() lvl=p.Data.Level.Value bty=p.Data.Bounty.Value end) local bt=bty>=1000000 and string.format("%.1fM",bty/1000000) or bty>=1000 and string.format("%.1fK",bty/1000) or tostring(bty) pb.Text=p.Name.." | Lv."..lvl.." | $"..bt pb.TextColor3=Color3.fromRGB(255,255,255) pb.TextSize=13 pb.Font=Enum.Font.GothamBold pb.Parent=Pc Instance.new("UICorner",pb).CornerRadius=UDim.new(0,8) pb.MouseButton1Click:Connect(function() if Selected==p then Selected=nil Config.AutoBountyTarget=nil else Selected=p Config.AutoBountyTarget=p.Name end UPL() end) table.insert(PLBtns,pb) end end
end

local Rf=Instance.new("TextButton",SP) Rf.Size=UDim2.new(0.45,-5,0,35) Rf.Position=UDim2.new(0,10,1,-45) Rf.BackgroundColor3=Color3.fromRGB(100,100,150) Rf.Text="Refresh List" Rf.TextColor3=Color3.fromRGB(255,255,255) Rf.TextSize=14 Rf.Font=Enum.Font.GothamBold Instance.new("UICorner",Rf).CornerRadius=UDim.new(0,8) Rf.MouseButton1Click:Connect(UPL)
local Clr=Instance.new("TextButton",SP) Clr.Size=UDim2.new(0.45,-5,0,35) Clr.Position=UDim2.new(0.55,0,1,-45) Clr.BackgroundColor3=Color3.fromRGB(255,100,100) Clr.Text="Clear Selection" Clr.TextColor3=Color3.fromRGB(255,255,255) Clr.TextSize=14 Clr.Font=Enum.Font.GothamBold Instance.new("UICorner",Clr).CornerRadius=UDim.new(0,8) Clr.MouseButton1Click:Connect(function() Selected=nil Config.AutoBountyTarget=nil UPL() end)

spawn(function() while Running do UPL() wait(5) end end)

-- Tab Haki
local SH = Scr["Haki"]
CTg(SH,"Auto Haki (Smart)",10,"AutoHaki")
CTg(SH,"Auto Buso (Armor)",60,"AutoBuso")
CTg(SH,"Auto Ken (Vision)",110,"AutoKen")
CTg(SH,"Auto PVP on Death",160,"AutoPvPOnDeath")
CTg(SH,"Auto V3",210,"AutoV3")
CTg(SH,"Auto V4",260,"AutoV4")
CSl(SH,"Haki Range",320,100,5000,"HakiRange"," studs")
CSl(SH,"V4 Interval",380,10,120,"V4Interval"," sec")

-- Tab Settings
local SS = Scr["Settings"]
local St=Instance.new("TextLabel",SS) St.Size=UDim2.new(1,-20,0,30) St.Position=UDim2.new(0,10,0,10) St.BackgroundTransparency=1 St.Text="Settings & Configuration" St.TextColor3=Color3.fromRGB(255,215,0) St.TextSize=18 St.Font=Enum.Font.GothamBlack
local Sv=Instance.new("TextButton",SS) Sv.Size=UDim2.new(1,-20,0,50) Sv.Position=UDim2.new(0,10,0,50) Sv.BackgroundColor3=Color3.fromRGB(0,150,255) Sv.Text="SAVE CONFIGURATION" Sv.TextColor3=Color3.fromRGB(255,255,255) Sv.TextSize=18 Sv.Font=Enum.Font.GothamBlack Instance.new("UICorner",Sv).CornerRadius=UDim.new(0,12)
Sv.MouseButton1Click:Connect(function() SC() Sv.Text="CONFIG SAVED!" Sv.BackgroundColor3=Color3.fromRGB(0,255,100) wait(2) Sv.Text="SAVE CONFIGURATION" Sv.BackgroundColor3=Color3.fromRGB(0,150,255) end)
local Rs=Instance.new("TextButton",SS) Rs.Size=UDim2.new(1,-20,0,40) Rs.Position=UDim2.new(0,10,0,110) Rs.BackgroundColor3=Color3.fromRGB(255,100,100) Rs.Text="Reset to Defaults" Rs.TextColor3=Color3.fromRGB(255,255,255) Rs.TextSize=16 Rs.Font=Enum.Font.GothamBold Instance.new("UICorner",Rs).CornerRadius=UDim.new(0,10)
Rs.MouseButton1Click:Connect(function() Config={AutoBounty=false,AutoBountyTarget=nil,MinLevel=2400,HitboxExpander=false,AutoAim=false,FastAttack=false,AutoSkills=false,AutoCombat=false,AutoFruitSkills=false,TriangleMovement=false,SafeZoneCheck=false,SafeZoneHealth=2000,ReturnHealth=9000,PvPCheck=false,AutoPvPOnDeath=false,ESPName=false,ESPBounty=false,ESPLevel=false,ESPTeam=false,ESPHealth=false,ESPInfiniteRange=true,ServerHop=false,ServerHopInterval=360,AutoHaki=false,AutoBuso=false,AutoKen=false,HakiRange=1000,AutoV3=false,AutoV4=false,V4Interval=30,AutoDodge=false,DodgeRange=30} SC() Rs.Text="Reset Complete!" wait(1) Rs.Text="Reset to Defaults" end)

-- Switch tabs
local function SwT(tn) for n,s in pairs(Scr) do s.Visible=(n==tn) end TA.BackgroundColor3=(tn=="Auto") and Color3.fromRGB(150,70,220) or Color3.fromRGB(60,40,90) TE.BackgroundColor3=(tn=="ESP") and Color3.fromRGB(150,70,220) or Color3.fromRGB(60,40,90) TP.BackgroundColor3=(tn=="Players") and Color3.fromRGB(150,70,220) or Color3.fromRGB(60,40,90) TH.BackgroundColor3=(tn=="Haki") and Color3.fromRGB(150,70,220) or Color3.fromRGB(60,40,90) TS.BackgroundColor3=(tn=="Settings") and Color3.fromRGB(150,70,220) or Color3.fromRGB(60,40,90) end
TA.MouseButton1Click:Connect(function() SwT("Auto") end) TE.MouseButton1Click:Connect(function() SwT("ESP") end) TP.MouseButton1Click:Connect(function() SwT("Players") end) TH.MouseButton1Click:Connect(function() SwT("Haki") end) TS.MouseButton1Click:Connect(function() SwT("Settings") end)
SwT("Auto")

-- Min/Close
Mi.MouseButton1Click:Connect(function() IsMin=true MF.Visible=false end)
Cl.MouseButton1Click:Connect(function() Running=false SG:Destroy() end)

-- Logo F
local LB=Instance.new("TextButton") LB.Size=UDim2.new(0,60,0,60) LB.Position=UDim2.new(0,20,0.5,-30) LB.BackgroundColor3=Color3.fromRGB(255,215,0) LB.Text="F" LB.TextColor3=Color3.fromRGB(0,0,0) LB.TextSize=36 LB.Font=Enum.Font.GothamBlack LB.Visible=false LB.Active=true LB.Draggable=true LB.Parent=SG Instance.new("UICorner",LB).CornerRadius=UDim.new(1,0) Instance.new("UIStroke",LB).Color=Color3.fromRGB(255,255,255)
LB.MouseButton1Click:Connect(function() IsMin=false MF.Visible=true end)

-- Drag
local drag,ds,sp=false,nil,nil
TB.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=true ds=i.Position sp=MF.Position end end)
UIS.InputChanged:Connect(function(i) if drag and i.UserInputType==Enum.UserInputType.MouseMovement then local d=i.Position-ds MF.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 then drag=false end end)

-- Game funcs
local function ISZ(p) if not Config.SafeZoneCheck then return false end local s,r=pcall(function() if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then local pos=p.Character.HumanoidRootPart.Position local sz={Vector3.new(-7894,5547,-380),Vector3.new(-1186,25,150),Vector3.new(0,1500,0),Vector3.new(-12500,400,-7500)} for _,z in pairs(sz) do if (pos-z).Magnitude<150 then return true end end end return false end) return s and r end
local function HPV(p) if not Config.PvPCheck then return true end local s,r=pcall(function() local d=p:FindFirstChild("Data") if d then local pv=d:FindFirstChild("PvpEnabled") if pv then return pv.Value end end return not ISZ(p) end) return s and r end
local function GL(p) local s,r=pcall(function() local d=p:FindFirstChild("Data") if d then local l=d:FindFirstChild("Level") if l then return l.Value end end return 0 end) return s and r or 0 end
local function GB(p) local s,r=pcall(function() local d=p:FindFirstChild("Data") if d then local b=d:FindFirstChild("Bounty") if b then return b.Value end end return 0 end) return s and r or 0 end
local function GH(p) local s,r=pcall(function() if p.Character and p.Character:FindFirstChild("Humanoid") then return p.Character.Humanoid.Health end return 0 end) return s and r or 0 end
local function GMH(p) local s,r=pcall(function() if p.Character and p.Character:FindFirstChild("Humanoid") then return p.Character.Humanoid.MaxHealth end return 100 end) return s and r or 100 end

-- ESP
local function CE(p) if p==LP or ESPObjs[p] then return end if not p.Character then return end local hrp=p.Character:FindFirstChild("HumanoidRootPart") if not hrp then return end local bb=Instance.new("BillboardGui") bb.Name="ESP_"..p.Name bb.AlwaysOnTop=true bb.Size=UDim2.new(0,280,0,120) bb.StudsOffset=Vector3.new(0,5,0) bb.MaxDistance=Config.ESPInfiniteRange and math.huge or 2000 bb.Parent=SG local nl=Instance.new("TextLabel",bb) nl.Size=UDim2.new(1,0,0,20) nl.BackgroundTransparency=1 nl.TextColor3=Color3.fromRGB(255,255,255) nl.TextSize=16 nl.Font=Enum.Font.GothamBold nl.TextStrokeTransparency=0.3 local bl=Instance.new("TextLabel",bb) bl.Size=UDim2.new(1,0,0,18) bl.Position=UDim2.new(0,0,0,20) bl.BackgroundTransparency=1 bl.TextColor3=Color3.fromRGB(255,215,0) bl.TextSize=14 bl.Font=Enum.Font.GothamBold bl.TextStrokeTransparency=0.3 local ll=Instance.new("TextLabel",bb) ll.Size=UDim2.new(1,0,0,18) ll.Position=UDim2.new(0,0,0,38) ll.BackgroundTransparency=1 ll.TextColor3=Color3.fromRGB(0,255,100) ll.TextSize=14 ll.Font=Enum.Font.GothamBold ll.TextStrokeTransparency=0.3 local hl=Instance.new("TextLabel",bb) hl.Size=UDim2.new(1,0,0,18) hl.Position=UDim2.new(0,0,0,56) hl.BackgroundTransparency=1 hl.TextColor3=Color3.fromRGB(255,100,100) hl.TextSize=14 hl.Font=Enum.Font.GothamBold hl.TextStrokeTransparency=0.3 local tl=Instance.new("TextLabel",bb) tl.Size=UDim2.new(1,0,0,18) tl.Position=UDim2.new(0,0,0,74) tl.BackgroundTransparency=1 tl.TextColor3=Color3.fromRGB(100,200,255) tl.TextSize=14 tl.Font=Enum.Font.GothamBold tl.TextStrokeTransparency=0.3 ESPObjs[p]={Billboard=bb,NameLabel=nl,BountyLabel=bl,LevelLabel=ll,HealthLabel=hl,TeamLabel=tl} end

local function UE()
    for p,o in pairs(ESPObjs) do if not p.Parent or not p.Character then o.Billboard:Destroy() ESPObjs[p]=nil continue end local hrp=p.Character:FindFirstChild("HumanoidRootPart") if not hrp then o.Billboard.Enabled=false continue end o.Billboard.Adornee=hrp o.Billboard.Enabled=true local d=(hrp.Position-HRP.Position).Magnitude if Config.ESPInfiniteRange then local sc=math.clamp(d/100,1,10) o.Billboard.Size=UDim2.new(0,280/sc,0,120/sc) end local is=ISZ(p) local hp=HPV(p) if Config.ESPName then local st="" if is then st=" [SAFE]" end if not hp then st=st.." [NO PVP]" end o.NameLabel.Text=p.Name..st o.NameLabel.TextColor3=is and Color3.fromRGB(255,100,100) or Color3.fromRGB(255,255,255) else o.NameLabel.Text="" end if Config.ESPBounty then local b=GB(p) if b>=1000000 then o.BountyLabel.Text=string.format("Bounty: %.2fM",b/1000000) elseif b>=1000 then o.BountyLabel.Text=string.format("Bounty: %.1fK",b/1000) else o.BountyLabel.Text="Bounty: "..b end else o.BountyLabel.Text="" end if Config.ESPLevel then o.LevelLabel.Text="Level: "..GL(p) else o.LevelLabel.Text="" end if Config.ESPHealth then local h=GH(p) local mh=GMH(p) o.HealthLabel.Text=string.format("HP: %.0f/%.0f",h,mh) local pct=h/mh if pct>0.6 then o.HealthLabel.TextColor3=Color3.fromRGB(0,255,100) elseif pct>0.3 then o.HealthLabel.TextColor3=Color3.fromRGB(255,255,0) else o.HealthLabel.TextColor3=Color3.fromRGB(255,0,0) end else o.HealthLabel.Text="" end if Config.ESPTeam then o.TeamLabel.Text="Team: "..(p.Team and p.Team.Name or "None") else o.TeamLabel.Text="" end end
end

for _,p in pairs(Players:GetPlayers()) do if p~=LP then CE(p) end end
Players.PlayerAdded:Connect(function(p) wait(2) CE(p) end)
spawn(function() while Running do for _,p in pairs(Players:GetPlayers()) do if p~=LP and not ESPObjs[p] then CE(p) end end UE() wait(0.3) end end)

-- Fast Attack
local FAC=nil
local function StFA() if FAC then return end FAC=RunService.Heartbeat:Connect(function() if not Config.FastAttack then return end if not Target then return end pcall(function() for i=1,3 do VIM:SendMouseButtonEvent(0,0,0,true,game,0) VIM:SendMouseButtonEvent(0,0,0,false,game,0) end end) end) end
local function SpFA() if FAC then FAC:Disconnect() FAC=nil end end

if Config.AutoCombat then EC() end

-- GetTarget
local function GT() if Config.AutoBountyTarget and Selected then if Selected.Parent and Selected.Character then local l=GL(Selected) if l>=Config.MinLevel then if not ISZ(Selected) and HPV(Selected) then if Selected.Character:FindFirstChild("Humanoid") then if Selected.Character.Humanoid.Health>0 then if Selected.Character:FindFirstChild("HumanoidRootPart") then return Selected end end end end end else Selected=nil Config.AutoBountyTarget=nil end return nil end for _,p in pairs(Players:GetPlayers()) do if p~=LP and p.Team~=LP.Team then local l=GL(p) if l>=Config.MinLevel then if not ISZ(p) and HPV(p) then if p.Character and p.Character:FindFirstChild("Humanoid") then if p.Character.Humanoid.Health>0 then if p.Character:FindFirstChild("HumanoidRootPart") then return p end end end end end end end return nil end

local function EH(t) if not Config.HitboxExpander or not t or not t.Character then return end local hrp=t.Character:FindFirstChild("HumanoidRootPart") if hrp then hrp.Size=Vector3.new(50,50,50) hrp.Transparency=0.8 end end
local function AA(t) if not Config.AutoAim or not t or not t.Character then return end local hrp=t.Character:FindFirstChild("HumanoidRootPart") if not hrp then return end local tp=hrp.Position+Vector3.new(0,3,0) HRP.CFrame=CFrame.lookAt(HRP.Position,tp) end

local function US() if not Config.AutoSkills then return end if IsSk then return end IsSk=true local ct=tick() if ct-LastSk<1.5 then IsSk=false return end local sk=CurSk[SkIdx] VIM:SendKeyEvent(true,Enum.KeyCode[sk],false,game) wait(0.1) VIM:SendKeyEvent(false,Enum.KeyCode[sk],false,game) SkIdx=SkIdx+1 if SkIdx>#CurSk then SkIdx=1 if CurSk==MeleeSk then if Config.AutoFruitSkills then EF() CurSk=FruitSk end else EM() CurSk=MeleeSk end wait(0.5) end LastSk=ct IsSk=false end

local function M360(t) if not Config.TriangleMovement or not t or not t.Character then return end local hrp=t.Character:FindFirstChild("HumanoidRootPart") if not hrp then return end MovAng=MovAng+math.rad(12) local r=8 local h=6 local off=Vector3.new(math.cos(MovAng)*r,math.sin(MovAng*1.5)*h+5,math.sin(MovAng)*r) local ro=Vector3.new(math.sin(tick()*4)*2,math.cos(tick()*3)*2,math.sin(tick()*5)*2) local np=hrp.Position+off+ro if not IsSk then HRP.CFrame=CFrame.new(np,hrp.Position) end end

local function STP(tp) local d=(tp-HRP.Position).Magnitude if d>20 then local sp=math.min(250,d*2) local t=math.max(0.3,d/sp) local tw=TweenService:Create(HRP,TweenInfo.new(t,Enum.EasingStyle.Linear),{CFrame=CFrame.new(tp)}) tw:Play() tw.Completed:Wait() elseif d>8 then HRP.CFrame=CFrame.new(tp) end end

local function CSZ() if not Config.SafeZoneCheck then return end local ch=Hum.Health if ch<=Config.SafeZoneHealth and not InSafe then InSafe=true pcall(function() HRP.CFrame=CFrame.new(0,1500,0) HRP.Anchored=true wait(0.5) HRP.Anchored=false end) end if InSafe and ch>=Config.ReturnHealth then InSafe=false Target=nil end end

-- Main Loop
spawn(function() while Running do if IsDead then wait(1) continue end CSZ() if InSafe then wait(0.5) continue end AD() local el=tick()-SHTime if el>=Config.ServerHopInterval and Config.ServerHop then SHTime=tick() pcall(function() local u="https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100" local r=game:HttpGet(u) local d=HttpService:JSONDecode(r) local s={} for _,sv in pairs(d.data) do if sv.playing<sv.maxPlayers and sv.id~=game.JobId then table.insert(s,sv) end end if #s>0 then local sel=s[math.random(1,#s)] TeleportService:TeleportToPlaceInstance(game.PlaceId,sel.id,LP) end end) end if Config.AutoBounty then Target=GT() if Target and Target.Character then local hrp=Target.Character:FindFirstChild("HumanoidRootPart") if hrp then local d=(hrp.Position-HRP.Position).Magnitude EH(Target) if d>15 then local b=hrp.CFrame*CFrame.new(0,0,8) STP(b.Position+Vector3.new(0,8,0)) end if d<=20 then M360(Target) end AA(Target) if Config.FastAttack then StFA() else SpFA() end if d<25 then US() end end else SpFA() end else SpFA() end wait(0.03) end end)

-- Anti AFK
LP.Idled:Connect(function() game:GetService("VirtualUser"):CaptureController() game:GetService("VirtualUser"):ClickButton2(Vector2.new()) end)

print("Flex_UI v6.2 | GitHub Edition | Loaded!")
