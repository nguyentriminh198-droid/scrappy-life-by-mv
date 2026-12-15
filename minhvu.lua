local src1=[==[
local P,R,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local L=P.LocalPlayer or P.PlayerAdded:Wait()
local GP=L:FindFirstChildOfClass("PlayerGui")or L:WaitForChild("PlayerGui",8)or(pcall(function()return game:GetService("CoreGui")end)and game:GetService("CoreGui"))
if not GP then return end
pcall(function()if GP:FindFirstChild("SL_P1")then GP.SL_P1:Destroy()end end)
local S={hb=0,mh=0,mOg={},sz=15,hs={},og={},tl=0,tn="",rid=0}
local function u(c,p,a)local o=Instance.new(c)for k,v in pairs(p)do pcall(function()o[k]=v end)end if a then pcall(function()o.Parent=a end)end return o end
local g=u("ScreenGui",{Name="SL_P1",Enabled=true,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=99999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},GP)
local function dr(h,t)local d,sp,sf
h.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,sp,sf=1,i.Position,t.Position end end)
h.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d=nil end end)
U.InputChanged:Connect(function(i)if d==1 and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local x=i.Position-sp t.Position=UDim2.new(sf.X.Scale,sf.X.Offset+x.X,sf.Y.Scale,sf.Y.Offset+x.Y)end end)end
local function bt(p,s,ps,bg,tx,lo)return u("TextButton",{Size=s,Position=ps or UDim2.new(),BackgroundColor3=bg,Text=tx,TextColor3=Color3.new(1,1,1),TextSize=11,Font=Enum.Font.SourceSansBold,LayoutOrder=lo or 0,ZIndex=10},p)end
local mb=bt(g,UDim2.new(0,44,0,44),UDim2.new(.03,0,.18,0),Color3.fromRGB(0,130,255),"P1")dr(mb,mb)
local mf=u("Frame",{Size=UDim2.new(0,264,0,285),Position=UDim2.new(.5,-132,.5,-142),BackgroundColor3=Color3.fromRGB(22,24,30),Visible=true,Active=true,ZIndex=4},g)
local tbL=u("TextLabel",{Size=UDim2.new(1,-42,0,24),BackgroundColor3=Color3.fromRGB(35,38,48),Text=" P1: HITBOX & TELE",TextColor3=Color3.new(1,1,1),TextSize=12,Font=Enum.Font.SourceSansBold,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=5},mf)dr(tbL,mf)
bt(mf,UDim2.new(0,42,0,24),UDim2.new(1,-42,0,0),Color3.fromRGB(190,55,55),"ẨN").Activated:Connect(function()mf.Visible=false end)
mb.Activated:Connect(function()mf.Visible=not mf.Visible end)
local function sw(b,t,v)b.Text=t..(v==1 and": BẬT"or": TẮT")b.BackgroundColor3=v==1 and Color3.fromRGB(45,180,90)or Color3.fromRGB(190,55,55)end
local function mkS(p,ps,sz)local s=u("ScrollingFrame",{Size=sz,Position=ps,BackgroundColor3=Color3.fromRGB(16,18,23),BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new(),ZIndex=8},p)return s,u("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder},s)end
local t1,t2=bt(mf,UDim2.new(.49,-2,0,22),UDim2.new(0,4,0,26),Color3.fromRGB(0,130,255),"Hitbox"),bt(mf,UDim2.new(.49,-2,0,22),UDim2.new(.51,0,0,26),Color3.fromRGB(45,49,62),"Tele")
local p1=u("Frame",{Size=UDim2.new(1,-10,1,-52),Position=UDim2.new(0,5,0,50),BackgroundTransparency=1,Visible=true,ZIndex=6},mf)
local p2=u("Frame",{Size=UDim2.new(1,-10,1,-52),Position=UDim2.new(0,5,0,50),BackgroundTransparency=1,Visible=false,ZIndex=6},mf)
local hbB=bt(p1,UDim2.new(.49,0,0,24),nil,Color3.fromRGB(190,55,55),"Hitbox: TẮT")
local mhB=bt(p1,UDim2.new(.49,0,0,24),UDim2.new(.51,0,0,0),Color3.fromRGB(190,55,55),"Hitbox Mobs: TẮT")
local sL=u("TextLabel",{Size=UDim2.new(1,0,0,15),Position=UDim2.new(0,0,0,25),BackgroundTransparency=1,Text="1-40: 15",TextColor3=Color3.new(1,1,1),TextSize=12,Font=Enum.Font.SourceSansBold,TextXAlignment=Enum.TextXAlignment.Left,ZIndex=8},p1)
local sBg=bt(p1,UDim2.new(1,0,0,14),UDim2.new(0,0,0,40),Color3.fromRGB(48,52,66),"")
local sFl=u("Frame",{Size=UDim2.new(14/39,0,1,0),BackgroundColor3=Color3.fromRGB(0,145,255),ZIndex=11},sBg)
local sl=0 local function setS(x)local v=math.clamp((x-sBg.AbsolutePosition.X)/math.max(sBg.AbsoluteSize.X,1),0,1)S.sz=math.floor(1+v*39+.5)sFl.Size=UDim2.new((S.sz-1)/39,0,1,0)sL.Text="1-40: "..S.sz end
sBg.MouseButton1Down:Connect(function()sl=1 setS(U:GetMouseLocation().X)end)
sBg.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then sl=1 setS(i.Position.X)end end)
U.InputChanged:Connect(function(i)if sl==1 and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then setS(i.Position.X)end end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sl=0 end end)
local hbS,hbL=mkS(p1,UDim2.new(0,0,0,56),UDim2.new(1,0,1,-56))
local tlB=bt(p2,UDim2.new(1,0,0,24),nil,Color3.fromRGB(190,55,55),"Tele: TẮT")
local tlS,tlL=mkS(p2,UDim2.new(0,0,0,26),UDim2.new(1,0,1,-26))

local KN={"npc","shop","vendor","merchant","quest","job","clerk","cashier","guard","police","citizen","civilian","dummy","dialog","giver","wash"}
local KM={"rat","chuột","lizard","thằn lằn","roach","cockroach","gián","mob","monster","enemy","mutant","boss","zombie","spider","nhện"}
local function has(s,t)for _,w in ipairs(t)do if s:find(w)then return true end end return false end
local function hrp(c)return c and c:FindFirstChild("HumanoidRootPart")end
local function hum(c)return c and c:FindFirstChildOfClass("Humanoid")end
local function isMob(m)if not m or not m:IsA("Model")or m==L.Character then return false end for _,p in ipairs(P:GetPlayers())do if p.Character==m then return false end end local h,r=hum(m),m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart if not(h and r and h.Health>0)then return false end local n=(m.Name.." "..m:GetFullName()):lower()if has(n,KN)or m:FindFirstChildWhichIsA("Dialog",true)or m:FindFirstChildWhichIsA("ProximityPrompt",true)then return false end return has(n,KM)end
local function applyP(p,o)local h=hrp(p.Character)if h and o then pcall(function()h.Size,h.Transparency,h.BrickColor,h.Material=o[1],o[2],o[3],o[4]end)end end
local function rstM()for h,o in pairs(S.mOg)do if h and h.Parent then pcall(function()h.Size,h.Transparency,h.BrickColor,h.Material,h.CanCollide=o[1],o[2],o[3],o[4],o[5]end)end S.mOg[h]=nil end end
local function rst()pcall(function()local c=L.Character local h=hum(c)if h and h.Health>0 then h:ChangeState(Enum.HumanoidStateType.Dead)h.Health=0 for _,v in ipairs(c:GetChildren())do if v:IsA("BasePart")and(v.Name=="Head"or v.Name=="Torso"or v.Name=="UpperTorso")then pcall(v.BreakJoints,v)end end L.CharacterAdded:Wait()c:WaitForChild("HumanoidRootPart",10)task.wait(.2)end end)end
local function doT()if S.tl~=1 or S.tn==""then return end pcall(function()local tp0=P:FindFirstChild(S.tn)local tr,th=hrp(tp0 and tp0.Character),hum(tp0 and tp0.Character)local mr,mh=hrp(L.Character),hum(L.Character)if not(tr and th and th.Health>0 and mr and mh and mh.Health>0)then return end if mh.Sit then mh.Sit=false end mr.AssemblyLinearVelocity,mr.AssemblyAngularVelocity=Vector3.zero,Vector3.zero mr.CFrame=tr.CFrame*CFrame.new(0,0,2.5)end)end
local function stopT()S.rid+=1 end
local function startT()S.rid+=1 local id=S.rid task.spawn(function()pcall(function()if S.tl~=1 or S.tn==""then stopT()return end rst()if id~=S.rid or S.tl~=1 or S.tn==""then return end local dead=false while g.Parent and id==S.rid and S.tl==1 and S.tn~=""do local tpp=P:FindFirstChild(S.tn)local tc=tpp and tpp.Parent and tpp.Character local th,tr=hum(tc),hrp(tc)if not tr or not th or th.Health<=0 then dead=true task.wait(.12)else if dead then dead=false rst()if id~=S.rid or S.tl~=1 or S.tn==""then break end end doT()task.wait(.12)end end end)end)end

local function mkB(par,on,col,txt,fn)local b=bt(par,UDim2.new(1,-4,0,22),nil,on and col or Color3.fromRGB(36,39,48),txt)b.TextXAlignment=Enum.TextXAlignment.Left b.Activated:Connect(fn)end
local function ref()for _,s in ipairs({hbS,tlS})do for _,x in ipairs(s:GetChildren())do if x:IsA("TextButton")then x:Destroy()end end end for _,p in ipairs(P:GetPlayers())do if p~=L then local t=p.DisplayName.." (@"..p.Name..")" mkB(hbS,S.hs[p.Name],Color3.fromRGB(0,155,95),(S.hs[p.Name]and"[BẬT] "or"[TẮT] ")..t,function()S.hs[p.Name]=not S.hs[p.Name]or nil if not S.hs[p.Name]then applyP(p,S.og[p.Name])end ref()end) mkB(tlS,S.tn==p.Name,Color3.fromRGB(145,75,220),(S.tn==p.Name and"[TELE] "or"[    ] ")..t,function()S.tn=(S.tn==p.Name)and""or p.Name if S.tl==1 then startT()else stopT()end ref()end) end end for _,x in ipairs({{hbS,hbL},{tlS,tlL}})do x[1].CanvasSize=UDim2.new(0,0,0,x[2].AbsoluteContentSize.Y+6)end end
P.PlayerAdded:Connect(function(p)if p~=L then S.hs[p.Name]=true end task.wait(.2)ref()end)
P.PlayerRemoving:Connect(function(p)S.hs[p.Name],S.og[p.Name]=nil,nil if S.tn==p.Name then S.tn=""stopT()end ref()end)
ref()

t1.Activated:Connect(function()p1.Visible,p2.Visible=true,false t1.BackgroundColor3,t2.BackgroundColor3=Color3.fromRGB(0,130,255),Color3.fromRGB(45,49,62)end)
t2.Activated:Connect(function()p1.Visible,p2.Visible=false,true t2.BackgroundColor3,t1.BackgroundColor3=Color3.fromRGB(0,130,255),Color3.fromRGB(45,49,62)end)
local function tog(btn,key,lbl,cb)S[key]=S[key]==1 and 0 or 1 sw(btn,lbl,S[key])tbL.Text=" "..lbl..": "..(S[key]==1 and"BẬT"or"TẮT")if cb then cb(S[key])end end
hbB.Activated:Connect(function()tog(hbB,"hb","Hitbox",function(v)if v==1 then local h=false for _ in pairs(S.hs)do h=true break end if not h then for _,p in ipairs(P:GetPlayers())do if p~=L then S.hs[p.Name]=true end end ref()end else for _,p in ipairs(P:GetPlayers())do if p~=L then applyP(p,S.og[p.Name])end end end end)end)
mhB.Activated:Connect(function()tog(mhB,"mh","Hitbox Mobs",function(v)if v==0 then rstM()end end)end)
tlB.Activated:Connect(function()tog(tlB,"tl","Tele",function(v)if v==1 then startT()else stopT()end end)end)
L.CharacterAdded:Connect(function(c)task.spawn(function()pcall(function()c:WaitForChild("HumanoidRootPart",10)task.wait(.15)if S.tl==1 and S.tn~=""then doT()end end)end)end)

local function sHit(part,sz,col,nc)if not part or not part:IsA("BasePart")then return end pcall(function()if part.Size~=sz then part.Size=sz end part.Transparency,part.BrickColor,part.Material=.65,BrickColor.new(col),Enum.Material.Neon if nc~=nil then part.CanCollide=nc end end)end
R.RenderStepped:Connect(function()pcall(function()
	local s=math.min(S.sz,25)local sz=Vector3.new(s,s,s)
	for _,p in ipairs(P:GetPlayers())do if p~=L and p.Character then local h,hm=hrp(p.Character),hum(p.Character)if h and hm and hm.Health>0 then if S.hb==1 and S.hs[p.Name]then if not S.og[p.Name]then S.og[p.Name]={h.Size,h.Transparency,h.BrickColor,h.Material}end sHit(h,sz,"Bright blue")elseif S.og[p.Name]and h.Size~=S.og[p.Name][1]then applyP(p,S.og[p.Name])end end end end
	if S.mh==1 then for _,m in ipairs(workspace:GetDescendants())do if m:IsA("Model")and isMob(m)then local h=m:FindFirstChild("HumanoidRootPart")or m.PrimaryPart if h then if not S.mOg[h]then S.mOg[h]={h.Size,h.Transparency,h.BrickColor,h.Material,h.CanCollide}end sHit(h,sz,"Bright red",false)end end end elseif next(S.mOg)then
local src2=[==[
local P,R,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local L=P.LocalPlayer or P.PlayerAdded:Wait()
local V=pcall(function()return game:GetService("VirtualInputManager")end)and game:GetService("VirtualInputManager")
local GP=L:FindFirstChildOfClass("PlayerGui")or L:WaitForChild("PlayerGui",8)or(pcall(function()return game:GetService("CoreGui")end)and game:GetService("CoreGui"))
if not GP then return end
pcall(function()if GP:FindFirstChild("SL_P2")then GP.SL_P2:Destroy()end end)
local S={jp=0,nc=0,cl={},atk=0,blk=0,cw=0,blkCd=0,kat=0,mq=0,qt=1}
local function u(c,p,a)local o=Instance.new(c)for k,v in pairs(p)do pcall(function()o[k]=v end)end if a then pcall(function()o.Parent=a end)end return o end
local g=u("ScreenGui",{Name="SL_P2",Enabled=true,ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=99999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},GP)
local function dr(h,t)local d,sp,sf
h.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d,sp,sf=1,i.Position,t.Position end end)
h.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then d=nil end end)
U.InputChanged:Connect(function(i)if d==1 and(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)then local x=i.Position-sp t.Position=UDim2.new(sf.X.Scale,sf.X.Offset+x.X,sf.Y.Scale,sf.Y.Offset+x.Y)end end)end
local function bt(p,s,ps,bg,tx,lo)return u("TextButton",{Size=s,Position=ps or UDim2.new(),BackgroundColor3=bg,Text=tx,TextColor3=Color3.new(1,1,1),TextSize=11,Font=Enum.Font.SourceSansBold,LayoutOrder=lo or 0,ZIndex=10
