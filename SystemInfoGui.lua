-- =========================================================
-- 📜 POP-UP SISTEM INFORMASI (REMASTERED LOGIC)
-- 📍 Masukkan di: StarterPlayerScripts
-- =========================================================
print("🔄 Memuat Sistem Informasi dengan Struktur Toggle Baru...")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local player = Players.LocalPlayer
local guiRoot = player:WaitForChild("PlayerGui")
-- Variable Status
local hasReceivedTool = false 
local currentTabBtn = nil
-- =========================================================
-- 🛠️ GUI PETUNJUK (HINT SAAT PEGANG BUKU)
-- =========================================================
local instructionScreen = Instance.new("ScreenGui")
instructionScreen.Name = "InstructionGui"
instructionScreen.Parent = guiRoot
instructionScreen.Enabled = false 
local instructionLabel = Instance.new("TextLabel")
instructionLabel.Name = "HintLabel"
instructionLabel.Size = UDim2.new(0.6, 0, 0, 40) 
instructionLabel.AnchorPoint = Vector2.new(0.5, 1)
instructionLabel.Position = UDim2.new(0.5, 0, 0.85, 0) 
instructionLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
instructionLabel.BackgroundTransparency = 0.6
instructionLabel.Text = "👆 Ketuk Layar / Klik untuk Membaca"
instructionLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
instructionLabel.Font = Enum.Font.GothamBold
instructionLabel.TextSize = 16 
instructionLabel.Parent = instructionScreen
Instance.new("UICorner", instructionLabel).CornerRadius = UDim.new(1, 0)
-- Animasi Kedap-kedip Hint
task.spawn(function()
 while true do
  TweenService:Create(instructionLabel, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {TextTransparency = 0.3}):Play()
  task.wait(2)
 end
end)
-- =========================================================
-- 🎨 UI UTAMA (THEME: INFO CENTER)
-- =========================================================
local InfoGui = Instance.new("ScreenGui")
InfoGui.Name = "SystemInfoGui"
InfoGui.ResetOnSpawn = false
InfoGui.IgnoreGuiInset = true
InfoGui.DisplayOrder = 100
InfoGui.Parent = guiRoot
-- 1. MAIN FRAME
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.fromScale(0.5, 0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.Visible = false
MainFrame.ClipsDescendants = true
MainFrame.Parent = InfoGui
local SizeConstraint = Instance.new("UISizeConstraint")
SizeConstraint.Parent = MainFrame
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 18)
local Stroke = Instance.new("UIStroke", MainFrame)
Stroke.Color = Color3.fromRGB(255, 255, 255)
Stroke.Transparency = 0.9
Stroke.Thickness = 1
-- 2. HEADER
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundTransparency = 1
Header.Parent = MainFrame
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -30, 1, 0)
Title.Position = UDim2.new(0, 25, 0, 0)
Title.Text = "BUKU PANDUAN"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header
local Divider = Instance.new("Frame")
Divider.Size = UDim2.new(1, 0, 0, 1)
Divider.Position = UDim2.new(0, 0, 1, -1)
Divider.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Divider.BackgroundTransparency = 0.9
Divider.BorderSizePixel = 0
Divider.Parent = Header
-- 3. BODY (SIDEBAR & CONTENT)
local Body = Instance.new("Frame")
Body.Name = "Body"
Body.Position = UDim2.new(0, 0, 0, 60)
Body.Size = UDim2.new(1, 0, 1, -120)
Body.BackgroundTransparency = 1
Body.Parent = MainFrame
-- A. SIDEBAR
local Sidebar = Instance.new("ScrollingFrame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0.3, 0, 1, 0) 
Sidebar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Sidebar.BackgroundTransparency = 0.8
Sidebar.ScrollBarThickness = 2
Sidebar.CanvasSize = UDim2.new(0,0,0,0)
Sidebar.Parent = Body
local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
SidebarLayout.Padding = UDim.new(0, 8)
SidebarLayout.Parent = Sidebar
local SidePad = Instance.new("UIPadding")
SidePad.PaddingTop, SidePad.PaddingLeft, SidePad.PaddingRight = UDim.new(0, 15), UDim.new(0, 10), UDim.new(0, 5)
SidePad.Parent = Sidebar
-- B. CONTENT CONTAINER
local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Position = UDim2.new(0.3, 0, 0, 0) 
ContentContainer.Size = UDim2.new(0.7, 0, 1, 0) 
ContentContainer.BackgroundTransparency = 1
ContentContainer.ClipsDescendants = true
ContentContainer.Parent = Body
-- 4. FOOTER
local Footer = Instance.new("Frame")
Footer.Name = "Footer"
Footer.AnchorPoint = Vector2.new(0, 1)
Footer.Position = UDim2.new(0, 0, 1, 0)
Footer.Size = UDim2.new(1, 0, 0, 60)
Footer.BackgroundTransparency = 1
Footer.Parent = MainFrame
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0.95, 0, 0, 40)
CloseBtn.AnchorPoint = Vector2.new(0.5, 0.5)
CloseBtn.Position = UDim2.new(0.5, 0, 0.5, 0)
CloseBtn.Text = "TUTUP & SIMPAN"
CloseBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
CloseBtn.TextColor3 = Color3.new(1, 1, 1)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.TextSize = 14
CloseBtn.Parent = Footer
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)
-- =========================================================
-- 📱 RESPONSIVE LOGIC (SMART SCALING)
-- =========================================================
local function updateResponsiveLayout()
 local screenWidth = Camera.ViewportSize.X
 local screenHeight = Camera.ViewportSize.Y
 local isMobile = UserInputService.TouchEnabled or screenWidth < 600
 local BaseWidth = 700
 local BaseHeight = 450
 local targetWidth, targetHeight
 if isMobile then
  local idealMobileWidth = BaseWidth * 0.85
  local maxScreenWidth = screenWidth * 0.95 
  targetWidth = math.min(idealMobileWidth, maxScreenWidth)
  local idealMobileHeight = BaseHeight * 0.75
  local maxScreenHeight = screenHeight * 0.85
  targetHeight = math.min(idealMobileHeight, maxScreenHeight)
 else
  targetWidth = BaseWidth
  targetHeight = BaseHeight
 end
 MainFrame.Size = UDim2.new(0, targetWidth, 0, targetHeight)
 SizeConstraint.MinSize = Vector2.new(280, 250) 
 SizeConstraint.MaxSize = Vector2.new(9999, 9999)
end
updateResponsiveLayout()
Camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateResponsiveLayout)
-- =========================================================
-- 📄 PAGE CREATION
-- =========================================================
local function createScrollPage(name, parent)
 local page = Instance.new("ScrollingFrame")
 page.Name = name
 page.Size = UDim2.new(1, 0, 1, 0)
 page.BackgroundTransparency = 1
 page.ScrollBarThickness = 4
 page.ScrollBarImageColor3 = Color3.fromRGB(255,255,255)
 page.Visible = false
 page.Parent = parent
 local layout = Instance.new("UIListLayout")
 layout.Padding = UDim.new(0, 10)
 layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
 layout.Parent = page
 local pad = Instance.new("UIPadding")
 pad.PaddingTop, pad.PaddingBottom, pad.PaddingLeft, pad.PaddingRight = UDim.new(0,10), UDim.new(0,15), UDim.new(0,10), UDim.new(0,10)
 pad.Parent = page
 layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
  page.CanvasSize = UDim2.new(0,0,0, layout.AbsoluteContentSize.Y + 25)
 end)
 return page
end

-- =========================================================
-- 📄 HORIZONTAL SCROLL PAGE (FOR MISSIONS)
-- =========================================================
local function createHorizontalScrollPage(name, parent)
 local page = Instance.new("ScrollingFrame")
 page.Name = name
 page.Size = UDim2.new(1, 0, 1, 0)
 page.BackgroundTransparency = 1
 page.ScrollBarThickness = 4
 page.ScrollBarImageColor3 = Color3.fromRGB(255,255,255)
 page.Visible = false
 page.Parent = parent
 
 -- KEY CHANGE: Enable horizontal scrolling
 page.ScrollingDirection = Enum.ScrollingDirection.X
 page.CanvasSize = UDim2.new(0, 0, 1, 0) -- Width will be dynamic
 
 -- Horizontal layout instead of vertical
 local layout = Instance.new("UIListLayout")
 layout.FillDirection = Enum.FillDirection.Horizontal -- HORIZONTAL
 layout.Padding = UDim.new(0, 15) -- Gap between cards
 layout.VerticalAlignment = Enum.VerticalAlignment.Center
 layout.Parent = page
 
 local pad = Instance.new("UIPadding")
 pad.PaddingTop = UDim.new(0, 10)
 pad.PaddingBottom = UDim.new(0, 10)
 pad.PaddingLeft = UDim.new(0, 15)
 pad.PaddingRight = UDim.new(0, 15)
 pad.Parent = page
 
 -- Auto-update canvas width based on content
 layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
  page.CanvasSize = UDim2.new(0, layout.AbsoluteContentSize.X + 30, 1, 0)
 end)
 
 return page
end

local Page_Info = createScrollPage("Page_Info", ContentContainer)
local Page_Misi = createHorizontalScrollPage("Page_Misi", ContentContainer) -- CHANGED: Now uses horizontal scroll
local function addInfoCard(title, text)
 local card = Instance.new("Frame")
 card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
 card.BackgroundTransparency = 0.95
 card.Size = UDim2.new(1, 0, 0, 0)
 card.AutomaticSize = Enum.AutomaticSize.Y
 card.Parent = Page_Info
 Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
 local pad = Instance.new("UIPadding")
 pad.PaddingTop, pad.PaddingBottom, pad.PaddingLeft, pad.PaddingRight = UDim.new(0,10), UDim.new(0,10), UDim.new(0,10), UDim.new(0,10)
 pad.Parent = card
 local tLabel = Instance.new("TextLabel")
 tLabel.Text = title
 tLabel.Font = Enum.Font.GothamBlack
 tLabel.TextSize = 14
 tLabel.TextColor3 = Color3.fromRGB(255, 215, 100) 
 tLabel.Size = UDim2.new(1, 0, 0, 20)
 tLabel.BackgroundTransparency = 1
 tLabel.TextXAlignment = Enum.TextXAlignment.Left
 tLabel.Parent = card
 local cLabel = Instance.new("TextLabel")
 cLabel.Text = text
 cLabel.Font = Enum.Font.Gotham
 cLabel.TextSize = 12
 cLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
 cLabel.Size = UDim2.new(1, 0, 0, 0)
 cLabel.Position = UDim2.new(0, 0, 0, 25)
 cLabel.AutomaticSize = Enum.AutomaticSize.Y
 cLabel.BackgroundTransparency = 1
 cLabel.TextWrapped = true
 cLabel.TextXAlignment = Enum.TextXAlignment.Left
 cLabel.Parent = card
end
addInfoCard("📝 Cara Membuka", "Gunakan item 'Buku Panduan' di tasmu ATAU ketik 'catatan' di chat.")
addInfoCard("🛒 Cara Beli Koin", "Ketik 'buy 10 koin' di chat tanpa tanda kurung.")
addInfoCard("🏷️ Harga Koin", "Setiap 1 Koin harganya 1000 Rp.")
addInfoCard("⏱️ Hadiah Waktu", "Setiap 1 Menit berada di Map, kamu mendapatkan 1000 Rp.")
addInfoCard("💸 Kirim Koin", "Ketik 'kirimkoin usernameteman 10' di chat.")
addInfoCard("⚠️ Terjatuh?", "Jika jatuh di ketinggian, lebih baik Respawn/Reset agar kembali ke Checkpoint.")
addInfoCard("🐛 Lapor Bug", "Jika ada kendala, silakan laporkan melalui tombol laporan.")
local npcText = [[
**SPAWN & DASAR**
• temeninaku [user] : Spawn NPC
• hapusclone : Hapus NPC
**MUSIK**
• nyanyidong manis : Siap main gitar
• mau manis : Putar lagu
• makasihlagunya manis : Stop lagu
**GERAKAN**
• akugendong manis : Gendong
• kamuturun yah : Turun
]]
addInfoCard("📜 NPC Interaksi", npcText)
addInfoCard("🏠 Tempat Galau", "Sekarang semua orang bisa memutar musik di tempat galau belakang panggung.")

-- =========================================================
-- 🎯 ENHANCED MISSION CARD (HORIZONTAL CAROUSEL STYLE)
-- =========================================================
local function addMissionCard(imgId, title, desc, keterangan)
 -- Card container - larger carousel style
 local card = Instance.new("Frame")
 card.Size = UDim2.new(0, 160, 1, -20) -- Fixed width, full height minus padding
 card.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
 card.BackgroundTransparency = 0.3
 card.Parent = Page_Misi
 
 Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
 
 -- Card internal padding
 local cardPad = Instance.new("UIPadding")
 cardPad.PaddingTop = UDim.new(0, 12)
 cardPad.PaddingBottom = UDim.new(0, 12)
 cardPad.PaddingLeft = UDim.new(0, 10)
 cardPad.PaddingRight = UDim.new(0, 10)
 cardPad.Parent = card
 
 -- Vertical layout for card contents
 local cardLayout = Instance.new("UIListLayout")
 cardLayout.SortOrder = Enum.SortOrder.LayoutOrder
 cardLayout.Padding = UDim.new(0, 8)
 cardLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
 cardLayout.Parent = card
 
 -- 1. IMAGE (Top)
 local iconContainer = Instance.new("Frame")
 iconContainer.Size = UDim2.new(1, 0, 0, 80)
 iconContainer.BackgroundTransparency = 1
 iconContainer.LayoutOrder = 1
 iconContainer.Parent = card
 
 local icon = Instance.new("ImageLabel")
 icon.Size = UDim2.new(0, 70, 0, 70)
 icon.Position = UDim2.new(0.5, 0, 0.5, 0)
 icon.AnchorPoint = Vector2.new(0.5, 0.5)
 icon.Image = "rbxassetid://" .. imgId
 icon.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
 icon.BackgroundTransparency = 0.5
 icon.Parent = iconContainer
 Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 10)
 
 -- 2. TITLE (Judul)
 local titleLbl = Instance.new("TextLabel")
 titleLbl.Text = title
 titleLbl.Font = Enum.Font.GothamBlack
 titleLbl.TextSize = 13
 titleLbl.TextColor3 = Color3.fromRGB(100, 200, 255)
 titleLbl.Size = UDim2.new(1, 0, 0, 18)
 titleLbl.BackgroundTransparency = 1
 titleLbl.TextXAlignment = Enum.TextXAlignment.Center
 titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
 titleLbl.LayoutOrder = 2
 titleLbl.Parent = card
 
 -- 3. DESCRIPTION (Deskripsi)
 local descLbl = Instance.new("TextLabel")
 descLbl.Text = desc
 descLbl.Font = Enum.Font.Gotham
 descLbl.TextSize = 10
 descLbl.TextColor3 = Color3.fromRGB(200, 200, 200)
 descLbl.Size = UDim2.new(1, 0, 0, 36) -- ~3 lines
 descLbl.BackgroundTransparency = 1
 descLbl.TextXAlignment = Enum.TextXAlignment.Center
 descLbl.TextYAlignment = Enum.TextYAlignment.Top
 descLbl.TextWrapped = true
 descLbl.LayoutOrder = 3
 descLbl.Parent = card
 
 -- 4. KETERANGAN (Status/Info)
 local ketContainer = Instance.new("Frame")
 ketContainer.Size = UDim2.new(1, 0, 0, 24)
 ketContainer.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
 ketContainer.BackgroundTransparency = 0.7
 ketContainer.LayoutOrder = 4
 ketContainer.Parent = card
 Instance.new("UICorner", ketContainer).CornerRadius = UDim.new(0, 6)
 
 local ketLbl = Instance.new("TextLabel")
 ketLbl.Text = keterangan
 ketLbl.Font = Enum.Font.GothamBold
 ketLbl.TextSize = 10
 ketLbl.TextColor3 = Color3.fromRGB(255, 255, 150)
 ketLbl.Size = UDim2.new(1, 0, 1, 0)
 ketLbl.BackgroundTransparency = 1
 ketLbl.TextXAlignment = Enum.TextXAlignment.Center
 ketLbl.Parent = ketContainer
end

-- Mission Cards with enhanced info (Title, Description, Keterangan)
addMissionCard("87138338102685", "Hewan Langka", "Misi mencari hewan langka akan segera hadir kembali.", "🔒 Segera Hadir")
addMissionCard("87138338102685", "Tantangan Baru", "Tunggu update selanjutnya untuk misi baru.", "⏳ Coming Soon")
addMissionCard("87138338102685", "Kolektor Koin", "Kumpulkan 100 koin untuk mendapatkan hadiah spesial.", "💰 0/100 Koin")
addMissionCard("87138338102685", "Penjelajah", "Kunjungi 5 lokasi berbeda di peta.", "🗺️ 0/5 Lokasi")

-- =========================================================
-- ⚡ SIDEBAR NAVIGATION
-- =========================================================
local function switchPage(targetPage, btn)
 Page_Info.Visible = false
 Page_Misi.Visible = false
 targetPage.Visible = true
 if currentTabBtn then
  TweenService:Create(currentTabBtn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
  TweenService:Create(currentTabBtn.TextLabel, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(150,150,150)}):Play()
 end
 currentTabBtn = btn
 TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundTransparency = 0}):Play()
 TweenService:Create(btn.TextLabel, TweenInfo.new(0.2), {TextColor3 = Color3.fromRGB(255,255,255)}):Play()
end
local function createSidebarBtn(text, iconId, targetPage)
 local btn = Instance.new("TextButton")
 btn.Size = UDim2.new(1, 0, 0, 40)
 btn.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
 btn.BackgroundTransparency = 1 
 btn.Text = ""
 btn.Parent = Sidebar
 Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
 local icon = Instance.new("ImageLabel")
 icon.Size = UDim2.new(0, 18, 0, 18)
 icon.Position = UDim2.new(0, 10, 0.5, 0)
 icon.AnchorPoint = Vector2.new(0, 0.5)
 icon.BackgroundTransparency = 1
 icon.Image = "rbxassetid://"..iconId
 icon.ImageColor3 = Color3.fromRGB(255,255,255)
 icon.Parent = btn
 local lbl = Instance.new("TextLabel")
 lbl.Text = text
 lbl.Font = Enum.Font.GothamBold
 lbl.TextSize = 11
 lbl.TextColor3 = Color3.fromRGB(150, 150, 150)
 lbl.Size = UDim2.new(1, -35, 1, 0)
 lbl.Position = UDim2.new(0, 35, 0, 0)
 lbl.BackgroundTransparency = 1
 lbl.TextXAlignment = Enum.TextXAlignment.Left
 lbl.Parent = btn
 btn.MouseButton1Click:Connect(function()
  switchPage(targetPage, btn)
 end)
 return btn
end
local btnInfo = createSidebarBtn("INFORMASI", "111630714337304", Page_Info)
local btnMisi = createSidebarBtn("DAFTAR MISI", "106692406718202", Page_Misi)
-- =========================================================
-- 🛠️ SYSTEM LOGIC (NEW TOGGLE STRUCTURE)
-- =========================================================
-- [MODIFIKASI UTAMA] Menggabungkan Show & Hide menjadi satu fungsi logika
local function toggleMenu(show)
 if show then
  -- >> LOGIKA BUKA (UNHIDE) <<
  updateResponsiveLayout() -- Pastikan ukuran pas sebelum muncul
  MainFrame.Visible = true
  instructionScreen.Enabled = false 
  switchPage(Page_Info, btnInfo) -- Selalu reset ke halaman info saat dibuka
 else
  -- >> LOGIKA TUTUP (HIDE) <<
  MainFrame.Visible = false
  -- [PROSES PEMBERIAN TOOL] -- Hanya terjadi saat menutup jika belum punya
  if not hasReceivedTool then
   local tool = Instance.new("Tool")
   tool.Name = "Buku Panduan" 
   tool.RequiresHandle = true 
   tool.CanBeDropped = false
   tool.TextureId = "rbxassetid://122068187140693" 
   local handle = Instance.new("Part")
   handle.Name = "Handle"
   handle.Size = Vector3.new(0.5, 0.5, 0.5) 
   handle.Transparency = 0 
   handle.CanCollide = false
   handle.Parent = tool
   local mesh = Instance.new("SpecialMesh")
   mesh.MeshId = "rbxassetid://1136139" 
   mesh.TextureId = "rbxassetid://129160244845736"
   mesh.Scale = Vector3.new(0.6, 0.6, 0.6) 
   mesh.Parent = handle
   tool.Grip = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(90), 0)
   -- [MODIFIKASI] Logic Tool Equip/Activate menggunakan toggleMenu
   tool.Equipped:Connect(function()
    if not MainFrame.Visible then instructionScreen.Enabled = true end
   end)
   tool.Unequipped:Connect(function()
    instructionScreen.Enabled = false
    if MainFrame.Visible then toggleMenu(false) end -- Paksa tutup jika unequip
   end)
   tool.Activated:Connect(function()
    -- [MODIFIKASI] Check Kondisi: Jika Terbuka -> Tutup, Jika Tertutup -> Buka
    if MainFrame.Visible then
     toggleMenu(false)
    else
     toggleMenu(true)
    end
   end)
   tool.Parent = player.Backpack
   StarterGui:SetCore("SendNotification", {
    Title = "Info Disimpan";
    Text = "Buku panduan telah masuk ke Tas.";
    Duration = 5;
   })
   hasReceivedTool = true
  else
   -- Cek jika player sudah punya tool tapi belum di equip
   local char = player.Character
   if char and char:FindFirstChild("Buku Panduan") then
    instructionScreen.Enabled = true
   end
  end
 end
end
-- Event Listener Tombol Close (Selalu Tutup / False)
CloseBtn.MouseButton1Click:Connect(function()
 toggleMenu(false)
end)
-- Event Chat (Force Buka / True)
player.Chatted:Connect(function(msg)
 if msg:lower() == "catatan" then toggleMenu(true) end
end)
-- Auto Show Pertama Kali
task.wait(2)
toggleMenu(true)
-- Integrasi Tombol Menu Utama (Opsional)
task.spawn(function()
 local menuUtama = guiRoot:WaitForChild("Menu Utama", 10) 
 if menuUtama then
  local tombolBuku = menuUtama:FindFirstChild("Buku", true)
  if tombolBuku then
   -- [MODIFIKASI] Membuat tombol menu utama juga bisa Toggle
   tombolBuku.MouseButton1Click:Connect(function()
    if MainFrame.Visible then
     toggleMenu(false)
    else
     toggleMenu(true)
    end
   end)
  end
 end
end)
