-- ============================================================
--  MBG Server Monitor V8.4 (Ground Anchor + Multi-Tear Position Fix)  |  TIKTOK: @mainbarenggengz 
-- ============================================================

HttpService                = game:GetService("HttpService")
Players                    = game:GetService("Players")
TextChatService            = game:GetService("TextChatService")
ReplicatedStorage          = game:GetService("ReplicatedStorage")
CoreGui                    = game:GetService("CoreGui")
TweenService               = game:GetService("TweenService")
Workspace                  = game:GetService("Workspace")
CollectionService          = game:GetService("CollectionService")

WEBHOOK_URL                = ""
SERVER_NAME                = "BANG DULLL" -- Nama server cukup diubah dari sini
WEBHOOK_STATS              = "" -- NOTE: dipertahankan sebagai fallback URL buat "Check Player On Server"
                                      -- kalau WEBHOOK_CHECKPLAYER kosong. Embed rekap otomatis "Server Stats"
                                      -- yang dulu numpang di sini SUDAH DIHAPUS sesuai request.
WEBHOOK_FISH               = ""
WEBHOOK_EVENT              = ""
WEBHOOK_MUTASI             = ""
WEBHOOK_CHECKPLAYER        = ""
WEBHOOK_BALANCER           = ""
WEBHOOK_AVATAR             = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/MBG.png"
SCRIPT_ACTIVE              = false
MONITOR_SESSION            = 0
SCRIPT_TERMINATED          = false
EVENT_NOTIF_ENABLED        = true -- toggle ON/OFF khusus notifikasi Event Elemental

EVENT_COOLDOWN_SECONDS = 3600
ROLE_NELAYAN_ID            = "1476331948115755210"

BRAND_NAME                 = "MAIN BARENG GENGZZZ"
BRAND_LINK                 = "https://www.tiktok.com/@mainbarenggengz"
BRAND_ICON                 = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/MBGLogo.jpeg"
BRAND_FOOTER_TEXT          = "M B G • Server Monitor"

TierColors = {
    Secret                       = 1752220,
    Forgotten                    = 15263976,
    Ruby                         = 16753920,
    Legendary                    = 3407871,
    Mutasi                       = 16776960,
    Join                         = 65280,
    Leave                        = 16729344,
    NotBack                      = 16711680,
    AFK                          = 8421504,
    Mitos                        = 16711680, -- merah polos buat tier Mitos (Shiny Hammerhead Shark, Cosmic Hammerhead Shark, Cosmic Blobfish)
}

EMOJI_NOTIF                = "<a:notif:1549879003442053140>"
EMOJI_SEPARATOR            = "<a:arrow:1549879103350640650>"
EMOJI_STARTER              = ":fishing_pole_and_fish:"
EMOJI_FORGOTTEN            = "<a:wiu:1549881042150883459>"
EMOJI_MUTASI               = "<a:mutasi:1549883545835536414>"
EMOJI_RUBY                 = "<a:ruby:1549881667445981256>"
EMOJI_LEGENDARY            = "<a:apibiru:1549882097039188168>"
EMOJI_TREASURE             = "<a:treasure:1549882857445523618>"
EMOJI_MEGALODON            = ":shark:" -- masih dipakai di EventHuntData yang di-comment (Dark/Megalodon Hunt), jaga-jaga buat reaktivasi
EMOJI_THUNDER              = "<a:thunder:1549884036787470336>"
EMOJI_CRYSTAL              = "<a:ruby:1549881667445981256>" -- NOTE: sama persis dgn EMOJI_RUBY, cek lagi apakah emoji crystal-nya beneran ini
EMOJI_EVENTTAG             = "📢"
EMOJI_JOIN                 = "<a:join:1549885686843187210>"
EMOJI_LEAVE                = "<a:leave:1549885729017044992>"
EMOJI_NOTBACK              = "<a:jam:1549886341817434254>"
EMOJI_CHECK                = "🔍"
EMOJI_TIKTOK               = "<:tiktok:1562108627056074812>"
EMOJI_LOCATION             = "📍"
EMOJI_AFK                  = "💤"
EMOJI_BLIZZARD             = "❄️"
EMOJI_VOLCANO              = "🌋"
EMOJI_STORM                = "⚡"
SEP                        = EMOJI_SEPARATOR


-- ============================================================
--  MEMBER LIST
-- ============================================================

local MemberList = {
    { username = "bowojan821",       display = "TALON",                id = "219002813806673930" },
    { username = "ariefwibowooooo",  display = "TALON",                id = "219002813806673930" },
    { username = "strawvxntae",      display = "berry",                id = {"1472281518704693349", "219002813806673930"} },
    { username = "aangdul",          display = "Jiikakamulasatu",      id = "248297103971975169" },
    { username = "aangdulre",        display = "VermiOnie",            id = "248297103971975169" },
    { username = "Yokatsusu",        display = "Yoka",                 id = "1393227652806086676" },
    { username = "CoklatttSusuuuu",  display = "Yokanyawit",           id = "1393227652806086676" },
    { username = "starryipi",        display = "ipii",                 id = {"1318926237963391017", "219002813806673930"} },
    { username = "Chihiro_Lily",     display = "Ivy",                  id = {"1318926237963391017", "219002813806673930"} },
    { username = "konagaa",          display = "konagaa",              id = "573600670741954568" },
    { username = "heartymatcha1511", display = "gadis",                id = "760811175503593474" },
    { username = "Mahafii_11",       display = "Yunno",                id = "1032602143363960833" },
    { username = "notericarl",       display = "notericarl",           id = "760811175503593474" },
    { username = "CheeseBrgr7",      display = "bas",                  id = "1437068504456237116" },
    { username = "ItsMe_Nonaaa",     display = "vionique",             id = {"1377239165699231805", "1292331079734132740"} },
    { username = "nonna_naksecret1", display = "ALTNONA2",             id = {"1377239165699231805", "1292331079734132740"} },
    { username = "nonna_naksecret2", display = "ALTNONA3",             id = {"1377239165699231805", "1292331079734132740"} },
    { username = "yowpiaw",          display = "piyapiyopoyo",         id = "1377239165699231805" },
    { username = "flaycassey",       display = "Chizuenao",            id = "1377239165699231805" },
    { username = "Naxel200",         display = "Naxel20",              id = "248297103971975169" },
    { username = "Naxelll20",        display = "Naxelll20",            id = "248297103971975169" },
    { username = "nomxel20",         display = "nomxel20",             id = "248297103971975169" },
    { username = "Cabebandot",       display = "Hakari",               id = "444135915636391939" },
    { username = "Refrain_13",       display = "Ren",                  id = "1465026039666184263" },
    { username = "cizukeik999",      display = "cizukeik999",          id = "760811175503593474" },
    { username = "sweetyavocad0",    display = "Merraki",              id = "760811175503593474" },
    { username = "zzezestt",         display = "vessel",               id = "1111713588520956005" },
    { username = "nonnaimup",        display = "NONA",                 id = {"1377239165699231805", "1292331079734132740"} },
    { username = "awrindu",          display = "Awrinndu",             id = {"1438450607349567488", "219002813806673930"} },
    { username = "Mie_ayam2802",     display = "Xyrooo",               id = {"893896145544282164", "219002813806673930"} },
    { username = "Cherryy0_0i",      display = "viii",                 id = "1454391668793938013" },
    { username = "Rens_1395",        display = "Rens",                 id = "1465026039666184263" },
    { username = "sumeringa",        display = "sumeringa",            id = "697060056163942430" },
    { username = "NolanMcatee",      display = "NolanMKC",             id = "1554445890142478399" },
    { username = "adultzy03",        display = "Arsya",                id = "1514162263563698226" },
    { username = "Aris_syam",        display = "ARIS",                 id = "219002813806673930" },
    { username = "yann02026",        display = "Yann",                 id = "1477349802483257404" },
    { username = "makin2545",        display = "makin2545",            id = "1132125111508541493" },
    { username = "naurakori54",      display = "MICO",                 id = "444135915636391939" },
    { username = "Pacarparksungjin", display = "NIA",                  id = "1132125111508541493" },
    { username = "kakcyn",           display = "kakcyn",               id = "429815854692040717" },
    { username = "canmeee7",         display = "EL",                   id = "1070290091441934416" },
    { username = "satzy307",         display = "Satzy",                id = "485434514449891328" },
    { username = "S4tzyLucu",        display = "Satzy",                id = "485434514449891328" },
    { username = "Liiya2000",        display = "UrQueen",              id = "1519718613685108806" },
    { username = "sesreverie",       display = "LINORA",               id = "1419944094620454944" },
    { username = "hiicyn",           display = "cyn",                  id = "429815854692040717" },
    { username = "abadinanjayaaa",   display = "cyn",                  id = "429815854692040717" },
    { username = "marinaarose",      display = "cyn",                  id = "429815854692040717" },
    { username = "prettygirl_23173", display = "NIA",                  id = "1132125111508541493" },
    { username = "sumimasen87",      display = "NIA",                  id = "1132125111508541493" },
    { username = "USERROBLOX",       display = "NAMA",                 id = "1032602143363960833" },
    { username = "USERROBLOX",       display = "NAMA",                 id = "1032602143363960833" },
    { username = "USERROBLOX",       display = "NAMA",                 id = "1032602143363960833" },
    { username = "USERROBLOX",       display = "NAMA",                 id = "1032602143363960833" },
  
}

-- ============================================================
--  VERIFIED BADGE (KHUSUS Jiikakamulasatu)
--  Hanya untuk tampilan nama pada notif Obtained/webhook.
--  Tidak memengaruhi username, mention, parsing, atau deteksi.
-- ============================================================

VERIFIED_DISPLAY = "Jiikakamulasatu"
VERIFIED_EMOJI   = "<:TALON:1555710652029599894>"

function GetVerifiedName(playerName)
    if not playerName then
        return ""
    end

    playerName = tostring(playerName)

    if string.lower(playerName) == string.lower(VERIFIED_DISPLAY) then
        return playerName .. " " .. VERIFIED_EMOJI
    end

    return playerName
end


-- ============================================================
--  DATABASE
--  SECRET MANUAL + AUTO TIER 7/8 FISH FILTER
-- ============================================================

  local SecretFishList = {
    "Crystal Crab", "Orca", "Zombie Shark", "Zombie Megalodon", "Dead Zombie Shark",
    "Blob Shark", "Ghost Shark", "Skeleton Narwhal", "Ghost Worm Fish", "Worm Fish",
    "Megalodon", "1x1x1x1 Comet Shark", "Bloodmoon Whale", "Lochness Monster",
    "Monster Shark", "Eerie Shark", "Great Whale", "Frostborn Shark", "Thin Armor Shark",
    "Scare", "Queen Crab", "King Crab", "Cryoshade Glider", "Panther Eel",
    "Giant Squid", "Depthseeker Ray", "Robot Kraken", "Mosasaur Shark", "King Jelly",
    "Bone Whale", "Elshark Gran Maja", "Elpirate Gran Maja", "Ancient Whale",
    "Gladiator Shark", "Ancient Lochness Monster", "Talon Serpent", "Hacker Shark",
    "ElRetro Gran Maja", "Strawberry Choc Megalodon", "Krampus Shark",
    "Emerald Winter Whale", "Winter Frost Shark", "Icebreaker Whale", "Leviathan",
    "Pirate Megalodon", "Viridis Lurker", "Cursed Kraken", "Ancient Magma Whale",
    "Rainbow Comet Shark", "Love Nessie", "Broken Heart Nessie",
    "Mutant Runic Koi", "Ketupat Whale", "Cosmic Mutant Shark", "Strawberry Orca",
    "Bonemaw Tyrant", "Deepsea Monster Axolotl", "Blocky Lochness Monster", "Aurelion",
    "Runic Enchant Stone", "Frogalloon", "Coral Whale", "Flame Tyrant", "Withering Core",
    "Sea Eater", "Thunderzilla", "Iridesca", "Frostbite Leviathan", "Fluorivane",
    "Cerulean Dragon", "Machodon", "Scorching Veinmaw", "Crystalline Behemoth",
    "Frostmoon Whale", "Crystal Goliath", "Eggy Enchant Stone", "Dark Megalodon",
    "Elemental Tempestray", "Glacial Serpent", "Caustic Maw", "Coral Reaper",
    "Sunken Hadalith", "Trench Warden", "Caeruleum Razerback", "Two-headed shark", "Ragnarex",
    "Colossal Shipwreck Crab", "Astrelle", "Moonwake Ray", "Astralune", "Starglass Guardian",
    "Pelagon", "Crimson Dreadtusk", "Riftborn Arowana", "Stormshell Brute", "Pyrocoil",
    "Wintertusk Mammofin", "Ashen Kingfish", "Tribunal Withering Core", "ELEMENTAL HYDRA", "OVERLORD HYDRA",
    "Everbloom", "Mr Money Bags", "Shellshock X", "VeloByte", "Cenobyte.EXE", "GigaByte", "Jellybeam", "Charybdis", "KOLOR TALON",
}

ForgottenList = {
    "ELEMENTAL HYDRA", "OVERLORD HYDRA", "Iridesca", "Frostbite Leviathan", "Fluorivane",
    "Cerulean Dragon", "Crystalline Behemoth", "Trench Warden", "Ragnarex",
    "Astralune", "Crimson Dreadtusk", "Sea Eater", "Thunderzilla", "Everbloom", "Cenobyte.EXE",
}

MutasiFallbackList = {
    "Noob", "Fairy Dust", "Holographic", "Gemstone", "Fire", "Color Burn",
    "BloodMoon", "Binary", "Lightning", "Disco", "Festive", "Radioactive",
    "Moon Fragment", "Abyssal", "Cosmic", "Equinox", "Glitch", "Solar", "8-Bit", "Invasion",
    -- FIX 6: Aurora & Midnight itu mutasi beneran (sama kayak Abyssal), makanya harus tetap ada di sini.
    -- Masalahnya BUKAN di list ini, tapi di cara deteksi prefix-nya -- lihat MutasiFalsePositiveSpecies di bawah.
    "Aurora", "Midnight", "Elemental", "Ghost",
    -- TODO: kalo mau nambahin "Albino" tinggal masukin string-nya di sini, contoh: "Albino",
}

-- FIX 6: nama SPESIES ikan yang kebetulan diawali kata yang sama kayak nama mutasi beneran
-- (Abyssal Maw Angler, Aurora Grouper, dst). Bedanya sama FIX 4 lama: dulu whitelist ini
-- dicek pakai EXACT match ke seluruh nama ikan, jadi gagal kalau ada kata tambahan di depan
-- (contoh "STONE Aurora Manatee", "Big Aurora Narwhal" -- ada prefix mutasi/qualifier beneran
-- di depan nama spesiesnya). Sekarang FindMutasi akan MEMBUANG dulu substring nama spesies ini
-- dari teks sebelum nyari kata mutasi, jadi sisa "STONE"/"Big" itu yang dicek ke MutasiList,
-- bukan kata "Aurora"/"Abyssal"/"Midnight" yang nempel di nama spesiesnya sendiri.
MutasiFalsePositiveSpecies = {
    "Abyssal Maw Angler",
    "Aurora Grouper",
    "Aurora Starfish",
    "Aurora Narwhal",
    "Aurora Manatee",
    "Aurora Buterfly Fish",
    "Midnight Star Squid",
}

LegendaryCrystalList = {
    "Blue Sea Dragon", "Star Snail", "Cute Dumbo", "Blossom Jelly", "Bioluminescent Octopus",
}

WitheringCoreList = { ["Withering Core"] = true }
TribunalWitheringCoreList = { ["Tribunal Withering Core"] = true }

-- ============================================================
--  MYTHIC TIER (embed merah, terpisah dari Secret/Ruby/Legendary)
-- ============================================================
MythicFishList = {
    "Shiny Hammerhead Shark", "Cosmic Hammerhead Shark", "Cosmic Blobfish", "Color Burn Basalt Ghost Shark", "Color Burn Hammerhead Shark", 
    -- tinggal nambahin string baru di sini kalau nanti ada ikan mitos lain
}

 -- ============================================================
--  AUTO DATABASE / EVENT-ONLY IMAGES
-- ============================================================

-- Hanya gambar yang memang milik webhook/event khusus yang tetap manual.
-- Tidak ada lagi daftar URL satu per satu untuk seluruh ikan.
EventImageURL = {
    ["Stormshell Brute"]        = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/StormshellBrute.png",
    ["KOLOR TALON"]             = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/testkolor.png",
    ["Wintertusk Mammofin"]     = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/WintertuskMammofin.png",
    ["Pyrocoil"]                = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/Pyrocoil.png",
    ["CharybdisBossEvent"]      = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/CharybdisBossEvent.png",
    ["Sky Winds"]               = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/Kapal-Terbank-2.png",
    ["Stronger Sky Winds"]      = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/Kapal-Terbank.png",
    ["KAPAL PERGI"]             = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/budionosiregar.jpg",
    ["next"]                    = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/NEXTT.png",
    ["treasure hunt"]           = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/treasure.png",
    ["Crystal"]                 = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/crystal.png",
    ["Dark Megalodon"]          = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/megah.png",
    ["Megalodon"]               = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/34.png",
    ["Thunderzilla"]            = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/38.png",
    ["Aurora"]                  = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/99.png",
    ["Glacial Serpent"]         = "https://raw.githubusercontent.com/bowojan8-ctrl/FISH-IT-FOTO-ANJAY-MABAR/main/glaci.png",

}

AutoFishDB = {}
AutoFishDBLower = {}
AutoMutationDBLower = {}
function GetMutationChance(mutasiName)
    local key = string.lower(tostring(mutasiName or "")):match("^%s*(.-)%s*$") or ""

    -- Big/Shiny adalah atribut ikan, bukan bagian nama mutasi.
    -- Bersihkan dari input chance agar lookup tetap menemukan key mutasi aslinya.
    key = (" " .. key .. " ")
        :gsub("%s+big%s+", " ")
        :gsub("%s+shiny%s+", " ")
    key = key:gsub("%s+", " "):match("^%s*(.-)%s*$") or ""

    local entry = AutoMutationDBLower[key]
    local chance = entry and tonumber(entry.Chance)

    -- Fallback: cari nama mutasi yang dikenal sebagai kata utuh di key,
    -- sehingga input seperti "Big Shiny Lightning" tetap mengambil data Lightning.
    if not chance or chance <= 0 then
        for mutationKey, mutationEntry in pairs(AutoMutationDBLower) do
            if type(mutationEntry) == "table" and mutationEntry.Name
                and type(mutationEntry.Chance) ~= "nil" then
                local mk = string.lower(tostring(mutationEntry.Name))
                local startPos = string.find(key, mk, 1, true)
                if startPos then
                    local beforeOk = startPos == 1 or key:sub(startPos - 1, startPos - 1) == " "
                    local afterPos = startPos + #mk
                    local afterOk = afterPos > #key or key:sub(afterPos, afterPos) == " "
                    if beforeOk and afterOk then
                        entry = mutationEntry
                        chance = tonumber(entry.Chance)
                        if chance and chance > 0 then break end
                    end
                end
            end
        end
    end

    if not chance or chance <= 0 then return nil end
    -- Probability.Chance pada data Variant game tersimpan dalam satuan persen.
    local shown = string.format("%.4f", chance):gsub("0+$", ""):gsub("%.$", "")
    return shown .. "%"
end

function FormatMutationLabel(mutasiName)
    if not mutasiName then return "—" end
    local chanceText = GetMutationChance(mutasiName)
    return chanceText and (mutasiName .. " (" .. chanceText .. ")") or mutasiName
end

-- Sesuai request: dua Withering Core ini tetap manual dan tidak diklasifikasikan
-- otomatis dari Tier game.

function NormalizeName(name)
    return string.lower(tostring(name or "")):match("^%s*(.-)%s*$") or ""
end

function IsValidDataTable(data)
    return type(data) == "table"
        and type(data.Data) == "table"
        and type(data.Data.Name) == "string"
        and data.Data.Name ~= ""
end

function RegisterAutoItem(data, source)
    if not IsValidDataTable(data) then return end

    local name = tostring(data.Data.Name)
    local lower = NormalizeName(name)
    if lower == "" then return end

    local probability = type(data.Probability) == "table" and tonumber(data.Probability.Chance) or nil
    local tier = tonumber(data.Data.Tier)
    if not probability and not tier then return end

    local entry = AutoFishDBLower[lower] or {}
    entry.Name = name
    entry.Icon = (type(data.Data.Icon) == "string" and data.Data.Icon ~= "" and data.Data.Icon) or entry.Icon
    entry.Tier = tier or entry.Tier
    entry.Chance = probability or entry.Chance
    entry.Type = data.Data.Type or entry.Type
    entry.Variants = data.Variants or entry.Variants
    entry.Source = source or entry.Source
    AutoFishDBLower[lower] = entry
    AutoFishDB[name] = entry
end

function RegisterAutoMutation(data)
    if not IsValidDataTable(data) then return end
    if tostring(data.Data.Type) ~= "Variant" then return end
    local name = tostring(data.Data.Name)
    local lower = NormalizeName(name)
    if lower ~= "" then
        local chance = type(data.Probability) == "table" and tonumber(data.Probability.Chance) or nil
        AutoMutationDBLower[lower] = { Name = name, Chance = chance }
    end
end

function ScanModuleContainer(container)
    if not container then return end
    for _, inst in ipairs(container:GetDescendants()) do
        if inst:IsA("ModuleScript") then
            local ok, result = pcall(require, inst)
            if ok and type(result) == "table" then
                RegisterAutoItem(result, inst:GetFullName())
                RegisterAutoMutation(result)
            end
        end
    end
end

function BuildAutoDatabase()
    AutoFishDB = {}
    AutoFishDBLower = {}
    AutoMutationDBLower = {}

    local items = ReplicatedStorage:FindFirstChild("Items")
    local variants = ReplicatedStorage:FindFirstChild("Variants")
    if items then ScanModuleContainer(items) end
    if variants then ScanModuleContainer(variants) end

    local fishCount, mutationCount = 0, 0
    for _ in pairs(AutoFishDBLower) do fishCount += 1 end
    for _ in pairs(AutoMutationDBLower) do mutationCount += 1 end
    print(string.format("[M B G AUTO DB] Items=%d | Mutations=%d", fishCount, mutationCount))
end

pcall(BuildAutoDatabase)

function GetAutoEntry(baseName)
    if not baseName then return nil end
    return AutoFishDBLower[NormalizeName(baseName)]
end

-- ============================================================
-- PERFORMANCE CACHE
-- Precompute lookup Secret/Forgotten + auto Fish Tier 7/8.
-- Cache hasil deteksi nama ikan agar deteksi berulang tidak
-- perlu scan list/database dari awal lagi.
-- ============================================================
ManualSecretByLower = {}
ManualForgottenByLower = {}
AutoSecretForgottenDBLower = {}
FishDetectionCache = {}

for _, name in ipairs(SecretFishList) do
    local lower = NormalizeName(name)
    ManualSecretByLower[lower] = name
end

for _, name in ipairs(ForgottenList) do
    ManualForgottenByLower[NormalizeName(name)] = true
end

for dbLower, entry in pairs(AutoFishDBLower) do
    if tostring(entry.Type) == "Fish" then
        local tier = tonumber(entry.Tier)
        if tier == 7 or tier == 8 then
            AutoSecretForgottenDBLower[dbLower] = entry
        end
    end
end

function FormatChanceFromProbability(chance)
    chance = tonumber(chance)
    if not chance or chance <= 0 then return nil end
    local oneIn = 1 / chance
    local suffix, divisor
    if oneIn >= 1000000000 then suffix, divisor = "B", 1000000000
    elseif oneIn >= 1000000 then suffix, divisor = "M", 1000000
    elseif oneIn >= 1000 then suffix, divisor = "K", 1000
    else return "1 in " .. string.format("%.2f", oneIn):gsub("0+$", ""):gsub("%.$", "") end
    local n = oneIn / divisor
    local txt = string.format("%.2f", n):gsub("0+$", ""):gsub("%.$", "")
    return "1 in " .. txt .. suffix
end

function GetFishChance(baseName)
    local entry = GetAutoEntry(baseName)
    if entry and entry.Chance then
        return FormatChanceFromProbability(entry.Chance) or "Unknown"
    end
    return "Unknown"
end

function GetAutoFishImageURL(baseName)
    local entry = GetAutoEntry(baseName)
    local icon = entry and entry.Icon
    if not icon or icon == "" then return nil end
    if entry.ImageURL and entry.ImageURL ~= "" then return entry.ImageURL end

    local assetId = tostring(icon):match("%d+")
    if not assetId then return nil end

    -- Pakai request executor yang sama seperti webhook, bukan HttpService:GetAsync,
    -- karena script ini berjalan dari sisi client/executor.
    local requestFunc = (syn and syn.request)
        or (http and http.request)
        or http_request
        or (fluxus and fluxus.request)
        or request
    if not requestFunc then return nil end

    local ok, response = pcall(function()
        return requestFunc({
            Url = "https://thumbnails.roblox.com/v1/assets?assetIds=" .. assetId ..
                  "&size=420x420&format=Png&isCircular=false",
            Method = "GET",
            Headers = { ["Content-Type"] = "application/json" },
        })
    end)
    if not ok or type(response) ~= "table" then return nil end

    local raw = response.Body or response.body
    if not raw or raw == "" then return nil end
    local ok2, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
    if not ok2 or type(decoded) ~= "table" or type(decoded.data) ~= "table" then return nil end

    local first = decoded.data[1]
    local imageUrl = first and first.imageUrl or nil
    if imageUrl and imageUrl ~= "" then
        entry.ImageURL = imageUrl
        return imageUrl
    end
    return nil
end

-- Forward declaration: foto ikan akan digabung dinamis dengan watermark MBG
-- melalui Cloudinary, tanpa upload file foto ikan baru.
local GetFishCompositeImageURL

function GetFishImageURL(baseName)
    return GetFishCompositeImageURL and GetFishCompositeImageURL(baseName)
        or GetAutoFishImageURL(baseName)
end

function IsManualSecret(baseName)
    return ManualSecretByLower[NormalizeName(baseName)] ~= nil
end

function IsManualForgotten(baseName)
    return ManualForgottenByLower[NormalizeName(baseName)] == true
end

-- Auto classification hanya untuk FISH Tier 7/8.
-- Secret Tier 6 seperti King Crab, Panther Eel, Hacker Shark tetap masuk
-- melalui SecretFishList manual di atas.
function IsAutoSecret(baseName)
    local entry = GetAutoEntry(baseName)
    return entry
        and tostring(entry.Type) == "Fish"
        and tonumber(entry.Tier) == 7
end

function IsAutoForgotten(baseName)
    local entry = GetAutoEntry(baseName)
    return entry
        and tostring(entry.Type) == "Fish"
        and tonumber(entry.Tier) == 8
end

-- ============================================================
--  EVENT HUNT DATABASE
--  Treasure Hunt, Crystal Event, Thunderzilla Hunt, Megalodon Hunt,
--  Aurora Borealis DINONAKTIFKAN.
--  Sekarang Storm, Blizzard, Volcano, dan Charybdis Boss yang aktif.
--  Entry lama dibiarin ke-comment biar gampang diaktifkan lagi kalau perlu.
-- ============================================================

EventHuntData = {
    {
        textTriggers = {
            "a new anomaly tear has opened",
            "anomaly tear has opened",
            "a new anomaly tears has opened",
            "anomaly tears has opened",
        },
        title          = "🌀 Anomaly Tear Terbuka!",
        description    = "Ada Anomaly Tear baru muncul di {nama pulau}, gas cari",
        color          = 9055202,
        emoji          = "🌀",
        thumbUrl       = BRAND_ICON,
        isAnomalySpawn = true,
        customCooldown = 10,
    },
    {
        textTriggers = { "found an anomaly tear" },
        title          = "🌀 Anomaly Tear Ditemukan!",
        description    = "Ada yang nemu Anomaly Tear",
        color          = 9055202,
        emoji          = "🔎",
        thumbUrl       = BRAND_ICON,
        isAnomalyFound = true,
        useRawText     = true,
        noPing         = true,
        customCooldown = 10,
    },
    {
        textTriggers = {
            "storm elemental event event has started",
            "storm elemental event has started",
            "storm elemental event",
        },
        title        = EMOJI_STORM .. " Storm Event Dimulai!",
        description  = "Pindah lekkkkkkk " .. EMOJI_STORM,
        color        = 1146986,
        emoji        = "⚡",
        thumbUrl     = EventImageURL["Stormshell Brute"],
        isElemental  = true,
    },
    {
        textTriggers = {
            "blizzard elemental event event has started",
            "blizzard elemental event has started",
            "blizzard elemental event",
        },
        title        = EMOJI_BLIZZARD .. " Blizzard Event Dimulai!",
        description  = "Pindah lekkkkkkk " .. EMOJI_BLIZZARD,
        color        = 6530531,
        emoji        = "❄️",
        thumbUrl     = EventImageURL["Wintertusk Mammofin"],
        isElemental  = true,
    },
    {
        textTriggers = {
            "volcano elemental event event has started",
            "volcano elemental event has started",
            "volcano elemental event",
        },
        title        = EMOJI_VOLCANO .. " Volcano Event Dimulai!",
        description  = "Pindah lekkkkkkk " .. EMOJI_VOLCANO,
        color        = 16075047,
        emoji        = "🌋",
        thumbUrl     = EventImageURL["Pyrocoil"],
        isElemental  = true,
    },
    {
        textTriggers = {
            "a charybdis has appeared",
            "a charybdis has appeared!",
            "a charybdis has appeared.",
            "a charybdis has appeared?",
            "charybdis boss battle",
            "charybdis boss battle!",
            "charybdis boss battle.",
            "charybdis boss fight",
            "charybdis boss fight!",
            "charybdis boss fight.",
        },
        title        = "🌪️ Charybdis Boss Dimulai!",
        description  = "Charybdis Boss Battle Dimulai! 🌪️",
        color        = 10181046,
        emoji        = "🌪️",
        thumbUrl     = EventImageURL["CharybdisBossEvent"],
    },
    {
        textTriggers = {
            "sky winds",
            "sky winds!",
            "sky winds.",
            "sky winds?",
            "sky winds has started",
            "sky winds is active",
        },
        title        = "🌤️ Sky Winds Dimulai!",
        description  = "Boosts luck and mutations chance at the Voyage event",
        color        = 6724044,
        emoji        = "🌤️",
        thumbUrl     = EventImageURL["Sky Winds"],
        isVoyage     = true,
        isSkyWinds   = true,
    },
    {
        textTriggers = {
            "stronger sky winds",
            "stronger sky winds!",
            "stronger sky winds.",
            "stronger sky winds?",
            "stronger sky winds has started",
            "stronger sky winds has started!",
            "stronger sky winds is active",
            "stronger sky winds is active!",
        },
        title        = "🌬️ Stronger Sky Winds Dimulai!",
        description  = "Stronger Sky Winds aktif — efek mengikuti deskripsi event yang muncul di game.",
        color        = 6724044,
        emoji        = "🌬️",
        thumbUrl     = EventImageURL["Stronger Sky Winds"],
        isVoyage     = true,
        isStrongerSkyWinds = true,
    },
      {
        textTriggers = { "glacial serpent hunt", "glacial serpent" },
        title        = "❄️ Glacial Serpent!",
        description  = "Siapa cepat dia dapat :p",
        color        = 4944093,
        emoji        = "❄️",
        thumbUrl     = EventImageURL["Glacial Serpent"],
    },
      {
        textTriggers = { "dark megalodon hunt", "dark megalodon" },
        title        = "🌑 Dark Megalodon Hunt Dimulai!",
        description  = "Dark Mega guys " .. EMOJI_MEGALODON,
        color        = 2303786,
        emoji        = "🌑",
        thumbUrl     = EventImageURL["Dark Megalodon"],
    },
    --[[ dinonaktifkan -- Treasure Hunt
    {
        textTriggers = { "treasure hunt" },
        title        = EMOJI_TREASURE .. " Treasure Hunt Dimulai!",
        description  = "katakan Peta 🗺️",
        color        = 16766720,
        emoji        = "💰",
        thumbUrl     = EventImageURL["treasure hunt"],
    },
    ]]
    --[[ dinonaktifkan -- Crystal Event
    {
        textTriggers = { "crystals have spawned", "crystals have", "crystal" },
        title        = EMOJI_CRYSTAL .. " Crystal Event Dimulai!",
        description  = "Crystal muncul gas nambang " .. EMOJI_CRYSTAL,
        color        = 1146986,
        emoji        = "💎",
        thumbUrl     = EventImageURL["Crystal"],
    },
    --[[ dinonaktifkan -- Megalodon Hunt
    {
        textTriggers = { "megalodon hunt" },
        title        = EMOJI_MEGALODON .. " Megalodon Hunt Dimulai!",
        description  = "Mega gusy 🎣",
        color        = 3447003,
        emoji        = "🦈",
        thumbUrl     = EventImageURL["Megalodon"],
    },
    ]]
    --[[ dinonaktifkan -- Thunderzilla Hunt
    {
        textTriggers = { "thunderzilla hunt", "thunderzilla" },
        title        = EMOJI_THUNDER .. " Thunderzilla Hunt Dimulai!",
        description  = "zilla oi " .. EMOJI_THUNDER,
        color        = 16776960,
        emoji        = "⚡",
        thumbUrl     = EventImageURL["Thunderzilla"],
    },
    ]]
    --[[ dinonaktifkan -- Aurora Borealis
    {
        textTriggers = { "aurora borealis", "aurora event" },
        title        = "💫 Aurora Borealis!",
        description  = "cantiknyooo",
        color        = 9055202,
        emoji        = "💫",
        thumbUrl     = EventImageURL["Aurora"],
    },
    ]]
}

EventCooldown = {}
AnomalySpawnEventSequence = 0

-- ============================================================
--  STATE / CACHE
-- ============================================================

MentionCache         = {}
FishImageCache       = {}
FishCompositeCache   = {} -- URL hasil gabungan watermark + foto ikan (tanpa upload foto ikan)
AvatarCache          = {}
LeaveTimers     = {}
PlayerStats     = {}
PlayerNameToId  = {}
SpawnPointCache = {} -- {name, position} hasil scan folder "!!! SPAWN LOCATIONS"

-- ============================================================
--  AFK / IDLE DETECTION (tidak ada kenaikan Caught selama 10 menit)
-- ============================================================

AFK_THRESHOLD_SECONDS  = 10 * 60  -- 10 menit tanpa kenaikan Caught dianggap AFK
AFK_CHECK_INTERVAL     = 1 * 60   -- cek statistik setiap 1 menit

-- ============================================================
--  SAVE CONFIG
-- ============================================================

CONFIG_FILE = "bloxgank_config.json"

function SaveConfig(joinUrl, fishUrl, statsUrl, eventUrl, mutasiUrl, checkplayerUrl, balancerUrl)
    if not writefile then return end
    pcall(function()
        writefile(CONFIG_FILE, HttpService:JSONEncode({
            webhook_join        = joinUrl        or "",
            webhook_fish        = fishUrl        or "",
            webhook_stats       = statsUrl       or "",
            webhook_event       = eventUrl       or "",
            webhook_mutasi      = mutasiUrl      or "",
            webhook_checkplayer = checkplayerUrl or "",
            webhook_balancer    = balancerUrl or "",
        }))
    end)
end

function LoadConfig()
    if not readfile or not isfile then return nil end
    local ok, raw = pcall(function() return readfile(CONFIG_FILE) end)
    if not ok or not raw or raw == "" then return nil end
    local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if ok2 and type(data) == "table" then return data end
    return nil
end

-- ============================================================
--  UTILITY
-- ============================================================

function GetRequestFunc()
    return (syn and syn.request)
        or (http and http.request)
        or http_request
        or (fluxus and fluxus.request)
        or request
end

function StripTags(str)
    return string.gsub(str, "<[^>]+>", "")
end

function Trim(s)
    return s:match("^%s*(.-)%s*$") or s
end

-- Format angka besar jadi singkatan K/M/B (mis. 4500000 -> "4.5M"), buat embed Check Player
function FormatNumber(n)
    n = tonumber(n)
    if not n then return "N/A" end
    local sign = n < 0 and "-" or ""
    n = math.abs(n)
    if n >= 1000000000 then return sign .. string.format("%.1fB", n / 1000000000)
    elseif n >= 1000000 then return sign .. string.format("%.1fM", n / 1000000)
    elseif n >= 1000     then return sign .. string.format("%.0fK", n / 1000)
    else return sign .. tostring(n) end
end

function FindPlayer(name)
    if not name then return nil end
    name = Trim(tostring(name))
    if name == "" then return nil end

    -- Exact Roblox username/display name lebih diutamakan.
    local p = Players:FindFirstChild(name)
    if p then return p end

    local lower = string.lower(name)
    for _, player in ipairs(Players:GetPlayers()) do
        if string.lower(player.Name) == lower
        or string.lower(player.DisplayName) == lower then
            return player
        end
    end

    -- Fallback substring untuk format nama yang masih membawa sedikit
    -- tambahan karakter dari pesan server.
    for _, player in ipairs(Players:GetPlayers()) do
        local usernameLower = string.lower(player.Name)
        local displayLower  = string.lower(player.DisplayName)
        if string.find(usernameLower, lower, 1, true)
        or string.find(lower, usernameLower, 1, true)
        or string.find(displayLower, lower, 1, true)
        or string.find(lower, displayLower, 1, true) then
            return player
        end
    end

    return nil
end

-- ============================================================
--  MENTION HELPERS
-- ============================================================

function BuildMentionCache(rbxName, rbxDisplay)
    for _, member in ipairs(MemberList) do
        local uLower = string.lower(member.username)
        local dLower = string.lower(member.display)
        if string.lower(rbxName) == uLower    or string.lower(rbxDisplay) == dLower
        or string.lower(rbxName) == dLower    or string.lower(rbxDisplay) == uLower then
            MentionCache[string.lower(rbxName)]    = member.id
            MentionCache[string.lower(rbxDisplay)] = member.id
        end
    end
end

function GetMention(robloxName)
    if not robloxName then return "" end

    local lower = string.lower(robloxName)

    local function FormatMention(ids)
        if type(ids) == "table" then
            local mentions = {}

            for _, discordId in ipairs(ids) do
                table.insert(mentions, "<@" .. discordId .. ">")
            end

            return table.concat(mentions, " ")
        end

        return "<@" .. tostring(ids) .. ">"
    end

    if MentionCache[lower] then
        return FormatMention(MentionCache[lower])
    end

    for _, member in ipairs(MemberList) do
        if string.lower(member.username) == lower
        or string.lower(member.display) == lower then
            return FormatMention(member.id)
        end
    end

    return ""
end

-- ============================================================
--  FISH DETECTION
-- ============================================================

function FindSecretFish(fishName)
    local lower = NormalizeName(fishName)
    if lower == "" then return nil, nil end

    local cached = FishDetectionCache[lower]
    if cached then
        return cached.baseName, cached.mutasi
    end

    -- GHOST WORM FISH EXCEPTION harus didahulukan dari list manual.
    if lower:match("^ghost%s+worm%s+fish$") then
        FishDetectionCache[lower] = { baseName = "Worm Fish", mutasi = "Ghost" }
        return "Worm Fish", "Ghost"
    end

    local bestBase, bestLen, bestMutasi = nil, 0, nil

    -- 1) SECRET MANUAL: termasuk Secret Tier 6.
    for baseLower, baseName in pairs(ManualSecretByLower) do
        local s = string.find(lower, baseLower, 1, true)
        if s then
            local beforeOk = (s == 1) or lower:sub(s - 1, s - 1) == " "
            local afterPos = s + #baseLower
            local afterOk = (afterPos > #lower) or lower:sub(afterPos, afterPos) == " "
            if beforeOk and afterOk and #baseLower > bestLen then
                local mutasi
                if s > 1 then
                    mutasi = fishName:sub(1, s - 1):match("^%s*(.-)%s*$")
                    if mutasi == "" then mutasi = nil end
                end
                bestBase, bestLen, bestMutasi = baseName, #baseLower, mutasi
            end
        end
    end

    -- 2) AUTO: hanya Fish Tier 7 = Secret / Fish Tier 8 = Forgotten.
    for dbLower, entry in pairs(AutoSecretForgottenDBLower) do
        local s = string.find(lower, dbLower, 1, true)
        if s then
            local beforeOk = (s == 1) or lower:sub(s - 1, s - 1) == " "
            local afterPos = s + #dbLower
            local afterOk = (afterPos > #lower) or lower:sub(afterPos, afterPos) == " "
            if beforeOk and afterOk and #dbLower > bestLen then
                local mutasi
                if s > 1 then
                    mutasi = fishName:sub(1, s - 1):match("^%s*(.-)%s*$")
                    if mutasi == "" then mutasi = nil end
                end
                bestBase, bestLen, bestMutasi = entry.Name, #dbLower, mutasi
            end
        end
    end

    FishDetectionCache[lower] = {
        baseName = bestBase,
        mutasi = bestMutasi
    }

    return bestBase, bestMutasi
end

-- FIX 3: FindMutasi sebelumnya gagal detect kalau nama mutasi ada di UJUNG string
-- (contoh fish name "Dead Zombie Shark Frozen" -> "Frozen" di ujung, afterPos jadi
-- string kosong sehingga "afterOk" dulu selalu false). Sekarang end-of-string dihitung valid juga.
function FindMutasi(fishName)
    local lower = string.lower(fishName)

    -- Abaikan qualifier ukuran/penampilan saat mencari mutasi.
    -- Jadi "Big Shiny Lightning [Fish]" tetap dicari sebagai Lightning [Fish].
    -- Hanya hapus kata utuh agar tidak mengubah bagian nama lain.
    lower = (" " .. lower .. " ")
        :gsub("%s+big%s+", " ")
        :gsub("%s+shiny%s+", " ")
    lower = Trim(lower:gsub("%s+", " "))

    -- FIX 6: buang dulu substring nama SPESIES (bukan exact match seluruh nama ikan lagi),
    -- supaya kata mutasi asli (Abyssal/Aurora/Midnight) yang nempel di nama spesies gak
    -- ketauan sebagai mutasi, TAPI kata di depan/belakangnya (mutasi beneran, mis. "Stone",
    -- "Fire", dst -- kalau ada) tetap bisa kedetect karena sisa teksnya tetap dicek di bawah.
    for _, species in ipairs(MutasiFalsePositiveSpecies) do
        local s = string.find(lower, species, 1, true)
        if s then
            local beforeOk = (s == 1) or (lower:sub(s - 1, s - 1) == " ")
            local afterPos = s + #species
            local afterOk  = (afterPos > #lower) or (lower:sub(afterPos, afterPos) == " ")
            if beforeOk and afterOk then
                lower = Trim((lower:sub(1, s - 1) .. " " .. lower:sub(afterPos + 1)):gsub("%s+", " "))
                break
            end
        end
    end
    if lower == "" then return nil end

    local mutationNames = {}
    for _, entry in pairs(AutoMutationDBLower) do
        if type(entry) == "table" and entry.Name then
            table.insert(mutationNames, entry.Name)
        end
    end
    for _, mutasiName in ipairs(MutasiFallbackList) do
        table.insert(mutationNames, mutasiName)
    end

    for _, mutasiName in ipairs(mutationNames) do
        local mutasiLower = string.lower(mutasiName)
        local s = string.find(lower, mutasiLower, 1, true)
        if s then
            local beforeOk = (s == 1) or (lower:sub(s - 1, s - 1) == " ")
            local afterPos = s + #mutasiLower
            local afterOk  = (afterPos > #lower) or (lower:sub(afterPos, afterPos) == " ")
            if beforeOk and afterOk then
                return mutasiName
            end
        end
    end
    return nil
end

function FindRuby(fishName)
    local lower = string.lower(fishName)
    if string.find(lower, "ruby") and string.find(lower, "gemstone") then return "Ruby" end
    return nil
end

function FindLegendaryCrystal(fishName)
    local lower = string.lower(fishName)
    if not string.find(lower, "crystalized") then return nil end
    for _, name in ipairs(LegendaryCrystalList) do
        if string.find(lower, string.lower(name), 1, true) then return name end
    end
    return nil
end

-- Deteksi ikan tier Mitos (contoh: Shiny Hammerhead Shark). Dikirim ke webhook secret fish
-- yang sama, tapi pakai warna embed merah polos (TierColors.Mitos) dan title tersendiri.
function FindMythicFish(fishName)
    local lower = string.lower(fishName)
    for _, baseName in ipairs(MythicFishList) do
        if string.find(lower, string.lower(baseName), 1, true) then
            return baseName
        end
    end
    return nil
end

function GetFishImageId(item)
    for _, desc in ipairs(item:GetDescendants()) do
        local ok, val = pcall(function()
            if desc:IsA("SpecialMesh")                               then return desc.TextureId
            elseif desc:IsA("Decal") or desc:IsA("Texture")         then return desc.Texture
            elseif desc:IsA("ImageLabel") or desc:IsA("ImageButton") then return desc.Image
            end
            return nil
        end)
        if ok and val and val ~= "" and val ~= "rbxasset://" then
            local id = tostring(val):match("%d+")
            if id then return id end
        end
    end
    return nil
end

-- ============================================================
--  CHECK PLAYER ON SERVER
--  Ambil Caught & Map (lokasi) dari leaderstats tiap player,
--  plus scan Server Luck & timer sisa dari teks GUI game.
-- ============================================================

-- Cari child dengan nama tertentu di dalam sebuah container (leaderstats, dll).
function FindValueByName(container, names)
    if not container then return nil end
    for _, n in ipairs(names) do
        local child = container:FindFirstChild(n)
        if child then return child end
    end
    return nil
end

-- Cari ke SELURUH descendant instance (bukan cuma leaderstats) buat nama yang match,
-- dipakai sebagai fallback kalau statnya ternyata gak ada di leaderstats.
function FindValueRecursive(instance, names)
    if not instance then return nil end
    local wanted = {}
    for _, n in ipairs(names) do wanted[string.lower(n)] = true end
    for _, desc in ipairs(instance:GetDescendants()) do
        if wanted[string.lower(desc.Name)] then
            local ok = pcall(function() return desc.Value end)
            if ok then return desc end
        end
    end
    return nil
end

-- Cari value Map/Location di dalam WORKSPACE, bukan cuma di dalam Player itu sendiri.
-- Beberapa game nyimpen data per-player di folder terpisah di workspace
-- (misal workspace.PlayerName.Map), bukan di leaderstats.
function FindPlayerValueInWorkspace(player, names)
    if not player then return nil end

    -- pola umum #1: ada folder di workspace yang namanya SAMA PERSIS kayak nama player
    local playerFolder = Workspace:FindFirstChild(player.Name)
    if playerFolder then
        local direct = FindValueByName(playerFolder, names)
        if direct then return direct end
        local nested = FindValueRecursive(playerFolder, names)
        if nested then return nested end
    end

    -- pola umum #2: scan seluruh descendant workspace, cari instance yang namanya
    -- match, TAPI cuma dianggap valid kalau salah satu leluhurnya juga ada nama playernya
    -- (biar gak ketuker sama punya player lain).
    local lowerPlayerName = string.lower(player.Name)
    local wanted = {}
    for _, n in ipairs(names) do wanted[string.lower(n)] = true end

    for _, desc in ipairs(Workspace:GetDescendants()) do
        if wanted[string.lower(desc.Name)] then
            local ok = pcall(function() return desc.Value end)
            if ok then
                local anc = desc.Parent
                while anc and anc ~= Workspace do
                    if string.lower(anc.Name) == lowerPlayerName then return desc end
                    anc = anc.Parent
                end
            end
        end
    end

    return nil
end

-- ============================================================
--  NEAREST SPAWN LOCATION (fallback lokasi player)
--  Game ini gak nge-track lokasi player lewat stat, jadi kita
--  hitung sendiri: cari SpawnLocation terdekat dari posisi
--  HumanoidRootPart player. Posisi character direplikasi ke semua
--  client jadi ini reliable, beda sama data privat semacam stat.
-- ============================================================

SPAWN_FOLDER_NAME  = "!!! SPAWN LOCATIONS"
SPAWN_MAX_DISTANCE = 400 -- studs, di atas ini dianggap "Unknown Area"

function CacheSpawnLocations()
    SpawnPointCache = {}
    local folder = Workspace:FindFirstChild(SPAWN_FOLDER_NAME)
    if not folder then
        warn("[M B G DEBUG] Folder '" .. SPAWN_FOLDER_NAME .. "' tidak ditemukan di Workspace!")
        return
    end

    for _, obj in ipairs(folder:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name:lower():find("spawn", 1, true) then
            local lowerName = obj.Name:lower()
            local areaName

            if lowerName == "spawnlocation" or lowerName == "spawn" then
                -- struktur aslinya "!!! SPAWN LOCATIONS" > "<Nama Area>" > "SpawnLocation"
                -- (part-nya sendiri namanya generik "SpawnLocation"), jadi nama area
                -- diambil dari PARENT folder-nya, bukan dari nama part itu sendiri.
                areaName = obj.Parent and obj.Parent.Name or nil
            else
                -- fallback lama: kalau part-nya bernama "Copper Canyon SpawnLocation"
                areaName = obj.Name:gsub("%s*[Ss]pawn[Ll]ocation%s*$", "")
            end

            areaName = areaName and Trim(areaName) or nil
            if areaName and areaName ~= "" then
                table.insert(SpawnPointCache, { name = areaName, position = obj.Position })
            end
        end
    end

    print("[M B G DEBUG] CacheSpawnLocations: ketemu " .. #SpawnPointCache .. " spawn point.")
    for _, sp in ipairs(SpawnPointCache) do
        print("    [SPAWN POINT] " .. sp.name .. " @ " .. tostring(sp.position))
    end
end

-- Cari nama area terdekat dari posisi karakter player.
function GetNearestSpawnArea(player)
    if #SpawnPointCache == 0 then return nil end
    local char = player and player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    local charPos = root.Position
    local nearestName, nearestDist = nil, math.huge

    for _, sp in ipairs(SpawnPointCache) do
        local dist = (charPos - sp.position).Magnitude
        if dist < nearestDist then
            nearestDist = dist
            nearestName = sp.name
        end
    end

    if nearestName and nearestDist <= SPAWN_MAX_DISTANCE then
        return nearestName
    end
    return nil -- terlalu jauh dari spawn manapun, gak yakin lokasinya
end

-- Ambil nilai Caught & Map dari leaderstats player (nama stat asli:
-- Pemain / caught, dan lokasi disimpan di stat "Map").
function GetPlayerStatsAndLocation(player)
    local caught, location = "N/A", "N/A"
    if not player then return caught, location end
    local ls = player:FindFirstChild("leaderstats")

    local caughtStat = FindValueByName(ls, { "caught", "Caught" })
    if caughtStat then caught = FormatNumber(caughtStat.Value) end

    -- Urutan pencarian Map: leaderstats -> seluruh descendant player -> workspace -> attribute -> NEAREST SPAWN (fallback terakhir)
    local locStat = FindValueByName(ls, { "Map", "map", "Location", "Zone" })
        or FindValueRecursive(player, { "Map", "map", "Location", "Zone" })
        or FindPlayerValueInWorkspace(player, { "Map", "map", "Location", "Zone" })
    if locStat then
        location = tostring(locStat.Value)
    else
        -- coba baca dari Attribute (bukan child Instance)
        local attrLoc = player:GetAttribute("Map") or player:GetAttribute("map")
            or player:GetAttribute("Location") or player:GetAttribute("Zone")
        if attrLoc ~= nil then
            location = tostring(attrLoc)
        else
            -- fallback terakhir -- game ini gak nge-track lokasi lewat stat,
            -- jadi hitung sendiri dari posisi player vs SpawnLocation terdekat.
            local nearest = GetNearestSpawnArea(player)
            if nearest then location = nearest .. " (est.)" end
        end
    end

    return caught, location
end

-- NOTE: ini scanner HEURISTIK (nebak dari pola teks), karena Server Luck &
-- End Server Luck cuma ada di GUI game (bukan value/stat). Kalau hasilnya
-- kosong/salah, cek langsung teks GUI game-nya dan sesuaikan pattern di bawah ini.
function ScanServerLuckInfo()
    -- Server Luck ditampilkan di GUI khusus "!!! Server Luck".
    -- Prioritas pembacaan:
    -- 1) BaseCounter pada panel Server Luck -> multiplier (contoh: x8)
    -- 2) NextLuckCounter / label lain pada panel yang sama -> timer jika berupa waktu
    -- 3) fallback scan PlayerGui supaya tetap kompatibel kalau struktur GUI berubah.
    local luckValue, luckEnds = nil, nil
    local pg = Players.LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return luckValue, luckEnds end

    local function cleanText(v)
        if not v then return "" end
        local ok, result = pcall(function() return tostring(v.Text or "") end)
        return ok and result or ""
    end

    local function extractLuck(t)
        if not t or t == "" then return nil end
        -- Contoh: "x8", "x 8", "Luck x8", "Server Luck x8"
        local m = t:match("[Ll]uck%s*[:%-]?%s*[xX]%s*(%d+%.?%d*)")
            or t:match("[xX]%s*(%d+%.?%d*)%s*[Ll]uck")
            or t:match("^[xX]%s*(%d+%.?%d*)%s*$")
        return m
    end

    local function extractTimer(t)
        if not t or t == "" then return nil end
        -- Mendukung format UI seperti: 18D 9H 4M 48S / 9h 4m 48s / 4m 48s.
        local d, h, m, s = t:match("(%d+)%s*[dD]%s*(%d+)%s*[hH]%s*(%d+)%s*[mM]%s*(%d+)%s*[sS]")
        if d then return d .. "d " .. h .. "h " .. m .. "m " .. s .. "s" end

        h, m, s = t:match("(%d+)%s*[hH]%s*(%d+)%s*[mM]%s*(%d+)%s*[sS]")
        if h then return h .. "h " .. m .. "m " .. s .. "s" end

        m, s = t:match("(%d+)%s*[mM]%s*(%d+)%s*[sS]")
        if m then return m .. "m " .. s .. "s" end

        s = t:match("^(%d+)%s*[sS]$")
        if s then return s .. "s" end

        return nil
    end

    local function scanContainer(container)
        if not container then return end

        -- Multiplier paling spesifik: Visual/BaseCounter pada panel Server Luck.
        local baseCounter = container:FindFirstChild("BaseCounter", true)
        if baseCounter and (baseCounter:IsA("TextLabel") or baseCounter:IsA("TextButton")) then
            local m = extractLuck(cleanText(baseCounter))
            if m then luckValue = m end
        end

        -- Timer paling spesifik: NextLuckCounter. Hanya dipakai jika isinya memang waktu,
        -- karena di beberapa duplicate GUI nama ini bisa berisi x8/teks lain.
        local nextCounter = container:FindFirstChild("NextLuckCounter", true)
        if nextCounter and (nextCounter:IsA("TextLabel") or nextCounter:IsA("TextButton")) then
            local timer = extractTimer(cleanText(nextCounter))
            if timer then luckEnds = timer end
        end

        -- Scan seluruh TextLabel/TextButton di panel Server Luck.
        for _, v in ipairs(container:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                local t = cleanText(v)
                if t ~= "" then
                    if not luckValue then
                        luckValue = extractLuck(t)
                    end
                    if not luckEnds then
                        luckEnds = extractTimer(t)
                    end
                    if luckValue and luckEnds then return end
                end
            end
        end
    end

    -- Cari GUI Server Luck yang benar, bukan duplicate GameLuckDisplayFrame
    -- yang berada di Exclusive Store.
    local serverLuckGui = pg:FindFirstChild("!!! Server Luck")
    if serverLuckGui then
        scanContainer(serverLuckGui)
    end

    -- Fallback: kalau GUI belum ditemukan/namanya berubah, scan PlayerGui.
    if not luckValue or not luckEnds then
        for _, v in ipairs(pg:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                local t = cleanText(v)
                if t ~= "" then
                    if not luckValue then luckValue = extractLuck(t) end
                    if not luckEnds then luckEnds = extractTimer(t) end
                    if luckValue and luckEnds then break end
                end
            end
        end
    end

    return luckValue, luckEnds
end

function BuildPlayerCheckDescription()
    local players = Players:GetPlayers()
    local lines = {}

    table.insert(lines, "Total player aktif: **" .. #players .. "**")
    table.insert(lines, "")

    for _, p in ipairs(players) do
        local caught, location = GetPlayerStatsAndLocation(p)
        table.insert(lines, string.format(
            "• **%s** - 🐟 Caught: %s - %s %s",
            p.Name, caught, EMOJI_LOCATION, location
        ))
    end

    table.insert(lines, "")
    local luckVal, luckEnds = ScanServerLuckInfo()
    table.insert(lines, "• **Server Luck** : x" .. (luckVal or "?"))
    table.insert(lines, "• **End Server Luck** : Ends: " .. (luckEnds or "?"))
    table.insert(lines, "")
    table.insert(lines, "Updated: " .. os.date("%d/%m/%Y %H:%M:%S"))

    return table.concat(lines, "\n")
end

-- ============================================================
--  WEBHOOK SENDERS
-- ============================================================

function BrandAuthor()
    if BRAND_ICON ~= "" then
        return { name = BRAND_NAME, url = BRAND_LINK, icon_url = BRAND_ICON }
    end
    return { name = BRAND_NAME, url = BRAND_LINK }
end

function BuildEmbed(title, description, color, fields, imageUrl, thumbUrl, footerTag, author, exactFooter, hideTimestamp)
    local footerText = exactFooter and (footerTag or "") or ((footerTag or BRAND_FOOTER_TEXT) .. " " .. os.date("%d/%m/%Y %H:%M:%S"))
    local embed = {
        title       = title,
        description = description,
        color       = color,
        fields      = fields,
        footer      = { text = footerText },
    }
    if not hideTimestamp then
        embed.timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ")
    end
    if imageUrl then embed.image     = { url = imageUrl } end
    if thumbUrl then embed.thumbnail = { url = thumbUrl } end
    embed.author = author or BrandAuthor()
    return embed
end

function PostWebhook(url, body, forceSend)
    -- Setelah hard-stop selesai, instance script lama tidak boleh mengirim webhook lagi.
    if SCRIPT_TERMINATED and not forceSend then return end

    local requestFunc = GetRequestFunc()
    if not requestFunc then
        warn("[M B G DEBUG] PostWebhook gagal: gak ketemu request function (syn.request/http.request/http_request/fluxus.request/request semuanya nil). Executor lo mungkin gak support salah satu dari itu.")
        return
    end
    if url == "" then
        warn("[M B G DEBUG] PostWebhook gagal: url webhook KOSONG (\"\"). Cek input webhooknya udah keisi belum pas klik START MONITORING.")
        return
    end

    -- Setiap sesi monitoring punya nomor sendiri. Kalau monitor sudah ditutup,
    -- request lama yang masih ngantri dibatalkan sebelum benar-benar dikirim.
    local sessionAtQueue = MONITOR_SESSION

    local function DoRequest()
        local ok, err = pcall(function()
            local res = requestFunc({
                Url     = url,
                Method  = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body    = HttpService:JSONEncode(body),
            })
            local status = res and (res.StatusCode or res.status_code)
            if status and (status < 200 or status >= 300) then
                warn("[M B G DEBUG] Webhook response bukan 2xx! Status: " .. tostring(status) .. " | Body: " .. tostring(res.Body or res.body))
            end
        end)
        if not ok then
            warn("[M B G DEBUG] PostWebhook ERROR pas request: " .. tostring(err))
        end
    end

    -- Stop notification HARUS dikirim walaupun SCRIPT_ACTIVE baru saja dibuat false,
    -- jadi mode forceSend sengaja langsung melakukan request.
    if forceSend then
        DoRequest()
        return
    end

    task.spawn(function()
        if not SCRIPT_ACTIVE or sessionAtQueue ~= MONITOR_SESSION then return end
        DoRequest()
    end)
end

function BuildContent(mention, captionType)
    if not mention or mention == "" then return nil end
    local m = Trim(mention)
    if captionType == "secret" or captionType == "forgotten" then return "Hari hari bersyukur " .. m
    elseif captionType == "leave"   then return "ke disconect ya? " .. m
    elseif captionType == "join"    then return "alhamdulilah kembali " .. m
    elseif captionType == "notback" then return "lah kok ngilang " .. m
    elseif captionType == "mutasi"  then return "cek mutasinya " .. m
    elseif captionType == "afk"     then return "woy pada tidur ya " .. m
    end
    return m
end

function SendWebhook(title, description, color, fields, imageUrl, thumbUrl, mention, captionType)
    if not SCRIPT_ACTIVE then return end
    local f = {}
    for _, v in ipairs(fields) do table.insert(f, v) end
    PostWebhook(WEBHOOK_URL, {
        username   = "BANG DULLL",
        avatar_url = WEBHOOK_AVATAR,
        content    = BuildContent(mention, captionType),
        embeds     = { BuildEmbed(title, description, color, f, imageUrl, thumbUrl) },
    })
end

-- Monitoring Start/Stop memakai Webhook Stats.
-- Kalau Webhook Stats kosong, fallback ke Webhook Join/Leave.
function GetMonitorWebhook()
    return (WEBHOOK_STATS ~= "") and WEBHOOK_STATS or WEBHOOK_URL
end

function SendMonitorStartedWebhook(allPlayers, names)
    local url = GetMonitorWebhook()
    if url == "" then
        warn("[M B G DEBUG] Monitor Start gagal: Webhook Stats dan Webhook Join/Leave sama-sama kosong.")
        return
    end

    PostWebhook(url, {
        username   = "SERVER BANG DULLL",
        avatar_url = WEBHOOK_AVATAR,
        embeds     = { BuildEmbed(
            EMOJI_STARTER .. " Monitor Started",
            "Server monitor sudah aktif",
            TierColors.Join,
            {
                { name = SEP .. " Server",  value = SERVER_NAME,                    inline = true },
                { name = SEP .. " Total Player", value = "**" .. tostring(#allPlayers) .. "** orang", inline = true },
                { name = SEP .. " Daftar Player", value = "```\n" .. table.concat(names, ", ") .. "```", inline = false },
            }
        )},
    }, true)
end

function SendMonitorStoppedWebhook()
    local url = GetMonitorWebhook()
    if url == "" then
        warn("[M B G DEBUG] Monitor Stop gagal: Webhook Stats dan Webhook Join/Leave sama-sama kosong.")
        return
    end

    PostWebhook(url, {
        username   = "SERVER BANG DULLL",
        avatar_url = WEBHOOK_AVATAR,
        embeds     = { { title = "🔴 WEBHOOK " .. SERVER_NAME .. " off dulu, silahkan cek akun masing masing" } },
    }, true)
end

function SendFishWebhook(title, description, color, fields, imageUrl, thumbUrl, mention, captionType)
    if not SCRIPT_ACTIVE then return end
    local url = (WEBHOOK_FISH ~= "") and WEBHOOK_FISH or WEBHOOK_URL
    if url == "" then return end
    local f = {}
    for _, v in ipairs(fields) do table.insert(f, v) end

    local embed = BuildEmbed(title, description, color, f, imageUrl, thumbUrl)
    -- Tambahkan teks promosi hanya pada webhook Secret dan Forgotten.
    -- Footer bawaan beserta tanggal/waktu tetap dipertahankan.
    if title == (EMOJI_FORGOTTEN .. " Forgotten Tier Detected!")
        or title == (EMOJI_NOTIF .. " Secret Fish Detected!") then
        embed.footer = embed.footer or {}
        embed.footer.text = (embed.footer.text or "")
            .. "\nYoutube Premium & Aplikasi Premium lainnya bisa order di @ariefwibowooo"
        -- Hilangkan timestamp Discord agar tidak muncul tulisan "•Today at ...".
        -- Tanggal dan jam tetap tampil di teks footer yang dibuat BuildEmbed().
        embed.timestamp = nil
    end

    PostWebhook(url, {
        content = BuildContent(mention, captionType),
        embeds  = { embed },
    })
end

-- Webhook khusus mutasi list, terpisah dari webhook secret fish.
-- Fallback: kalau WEBHOOK_MUTASI kosong -> pakai WEBHOOK_FISH -> kalau itu juga kosong pakai WEBHOOK_URL.
function SendMutasiWebhook(title, description, color, fields, imageUrl, thumbUrl, mention, captionType)
    if not SCRIPT_ACTIVE then return end
    local url = (WEBHOOK_MUTASI ~= "") and WEBHOOK_MUTASI
        or ((WEBHOOK_FISH ~= "") and WEBHOOK_FISH or WEBHOOK_URL)
    if url == "" then return end
    local f = {}
    for _, v in ipairs(fields) do table.insert(f, v) end
    PostWebhook(url, {
        username   = "M B G Mutasi",
        avatar_url = WEBHOOK_AVATAR,
        content    = BuildContent(mention, captionType),
        embeds     = { BuildEmbed(title, description, color, f, imageUrl, thumbUrl, "M B G Mutasi List") },
    })
end

-- Webhook "Check Player On Server" -- kirim daftar semua player + coin + lokasi + server luck.
-- Fallback: kalau WEBHOOK_CHECKPLAYER kosong -> pakai WEBHOOK_STATS -> kalau itu juga kosong pakai WEBHOOK_URL.
function SendPlayerCheckWebhook()
    if not SCRIPT_ACTIVE then return end
    local url = (WEBHOOK_CHECKPLAYER ~= "") and WEBHOOK_CHECKPLAYER
        or ((WEBHOOK_STATS ~= "") and WEBHOOK_STATS or WEBHOOK_URL)

    print("[M B G DEBUG] SendPlayerCheckWebhook dipanggil. WEBHOOK_CHECKPLAYER='" .. tostring(WEBHOOK_CHECKPLAYER)
        .. "' WEBHOOK_STATS='" .. tostring(WEBHOOK_STATS) .. "' WEBHOOK_URL='" .. tostring(WEBHOOK_URL)
        .. "' -> dipakai: '" .. tostring(url) .. "'")

    if url == "" then
        warn("[M B G DEBUG] SendPlayerCheckWebhook batal: gak ada webhook valid sama sekali (checkplayer/stats/join semuanya kosong).")
        return
    end

    local playerDescription = BuildPlayerCheckDescription()
    -- Header TikTok dan judul Check Player sama-sama berada di DESCRIPTION embed.
    -- Hanya teks nama TikTok yang dibungkus Markdown link; kedua emoji berada di luar link.
    local tiktokHeader = "# " .. EMOJI_TIKTOK .. " [TIKTOK   M - B - G](https://www.tiktok.com/@mainbarenggengz) " .. EMOJI_TIKTOK
    local checkPlayerHeader = EMOJI_CHECK .. " **Check Player On Server " .. SERVER_NAME .. "**"
    local description = tiktokHeader .. "\n\n" .. checkPlayerHeader .. "\n\n" .. playerDescription
    print("[M B G DEBUG] Deskripsi embed panjangnya " .. tostring(#description) .. " karakter")
    local checkPlayerEmbed = BuildEmbed(
        nil,
        description,
        TierColors.Join,
        {},
        nil, nil,
        "Youtube Premium & Aplikasi Premium lainnya bisa order di @ariefwibowooo",
        nil,
        true,
        true
    )
    -- Khusus embed Check Player: hilangkan author default "MAIN BARENG GENGZZZ".
    -- Header TikTok dan judul Check Player tetap berada di description.
    checkPlayerEmbed.author = nil
    PostWebhook(url, {
        flags  = 4096, -- SUPPRESS_NOTIFICATIONS: minta pesan dikirim tanpa notifikasi
        embeds = { checkPlayerEmbed },
    })
end

-- ============================================================
--  EVENT WEBHOOK SENDER
-- ============================================================

function ScheduleEventEndNotification(eventData, eventStartTime)
    local endTime = eventStartTime + (60 * 60)
    local nextEventTime = eventStartTime + (3 * 60 * 60)

    task.delay(math.max(0, endTime - os.time()), function()
        if not SCRIPT_ACTIVE then return end

        local url = (WEBHOOK_EVENT ~= "") and WEBHOOK_EVENT or WEBHOOK_URL
        if url == "" then return end

        PostWebhook(url, {
            username   = "M B G Event",
            avatar_url = WEBHOOK_AVATAR,
            embeds     = { BuildEmbed(
                eventData.title:gsub("Dimulai!", "Berakhir!"),
                eventData.isVoyage and "📢 PINDAH WOIIII !!!!!!" or "⏰ Udah sejam lee, pikirkan secara logika next elemental event yang muncul",
                2303786,
                {
                    { name = SEP .. " Status", value = "**SELESAI**", inline = true },
                    { name = SEP .. (eventData.isVoyage and " Next Voyage" or " Next Event"),
                      value = "<t:" .. tostring(nextEventTime) .. ":t> • <t:" .. tostring(nextEventTime) .. ":R>", inline = true },
                },
                nil,
                ((eventData.isSkyWinds or eventData.isStrongerSkyWinds) and EventImageURL["KAPAL PERGI"] or EventImageURL["next"]),
                "M B G Event Monitor",
                { name = EMOJI_EVENTTAG .. " Event Hunt Alert",
                  icon_url = WEBHOOK_AVATAR ~= "" and WEBHOOK_AVATAR or nil }
            )},
        })
    end)
end

function GetVoyageWindDescription(eventModuleName)
    -- Ambil Description dari ModuleScript event yang sesuai di ReplicatedStorage.
    local eventsFolder = ReplicatedStorage:FindFirstChild("Events")
    local eventModule = eventsFolder and eventsFolder:FindFirstChild(eventModuleName)
    if not eventModule or not eventModule:IsA("ModuleScript") then
        return nil
    end

    local ok, eventConfig = pcall(require, eventModule)
    if ok and type(eventConfig) == "table"
        and type(eventConfig.Description) == "string"
        and eventConfig.Description ~= "" then
        return eventConfig.Description
    end

    return nil
end

-- LOCAL COORDINATE ISLAND
-- Referensi diambil dari SpawnLocation pada file Place_121864768012064_Inst_1_181472.rbxmx.
-- Beberapa pulau memiliki lebih dari satu titik spawn; semuanya dipakai sebagai referensi.
-- Data ini statis dan ringan: tidak melakukan scanning map/Workspace berulang.
ANOMALY_ISLAND_COORDINATES = {
    { name = "Stingray Shores", position = Vector3.new(-2131.92, 3.25, -585.08) },
    { name = "Stingray Shores", position = Vector3.new(-2043.58, 3.25, -587.40) },
    { name = "Underwater City", position = Vector3.new(-3183.36, -639.34, -10232.15) },
    { name = "Sacred Temple", position = Vector3.new(1485.81, 7.38, -545.26) },
    { name = "Elemental Island", position = Vector3.new(-664.60, 8.92, 5155.18) },
    { name = "Volcanic Cavern", position = Vector3.new(1104.08, 85.35, -10280.93) },
    { name = "Copper Canyon", position = Vector3.new(-4097.76, 4.23, 644.88) },
    { name = "Kohana", position = Vector3.new(-643.82, 15.54, 627.41) },
    { name = "Fisherman Island", position = Vector3.new(36.89, 9.38, 2810.64) },
    { name = "Fisherman Island", position = Vector3.new(43.64, 9.38, 2813.23) },
    { name = "Fisherman Island", position = Vector3.new(22.41, 9.38, 2813.26) },
    { name = "Fisherman Island", position = Vector3.new(29.16, 9.38, 2810.67) },
    { name = "Fisherman Island", position = Vector3.new(33.34, 9.28, 2816.63) },
    { name = "Ancient Jungle", position = Vector3.new(1313.08, 7.32, -177.61) },
    { name = "Copper Canyon Mines", position = Vector3.new(-4166.57, -553.67, 534.75) },
    { name = "Throne Door", position = Vector3.new(-854.65, 114.47, 5722.65) },
    { name = "Throne Room", position = Vector3.new(-1235.21, -853.95, 5502.46) },
    { name = "Kohana Volcano", position = Vector3.new(-511.57, 17.54, 155.35) },
    { name = "Christmas Island", position = Vector3.new(675.18, 4.58, 1569.66) },
    { name = "Esoteric Grove", position = Vector3.new(2425.69, -1152.83, 1299.00) },
    { name = "Highwind Isles", position = Vector3.new(469.31, 1898.20, -5666.39) },
    { name = "Lava Basin", position = Vector3.new(1022.46, 85.33, -10243.87) },
    { name = "Coral Reefs", position = Vector3.new(-2794.43, 8.75, 2094.07) },
    { name = "Aquarium Lobby", position = Vector3.new(-3039.67, -624.68, -10559.68) },
    { name = "Planetary Observatory", position = Vector3.new(385.32, 0.95, 2147.27) },
    { name = "Crater Island", position = Vector3.new(974.13, 6.86, 4892.22) },
    { name = "Sewers", position = Vector3.new(-1416.59, -1044.11, -10411.43) },
    { name = "Sisyphus Statue", position = Vector3.new(-3693.86, -136.07, -1039.79) },
    { name = "Crystalline Passage", position = Vector3.new(6150.77, -432.15, 3911.01) },
    { name = "Cloudstone Temple", position = Vector3.new(287.66, 689.60, -5573.16) },
    { name = "Tropical Grove", position = Vector3.new(-2038.55, 5.77, 3666.05) },
    { name = "Gloomcap Grotto", position = Vector3.new(5827.20, -860.31, 12328.27) },
    { name = "Pirate Cove", position = Vector3.new(3330.58, 3.72, 3540.44) },
    { name = "Esoteric Depths", position = Vector3.new(3195.03, -1303.23, 1457.35) },
    { name = "Mariana Trench", position = Vector3.new(-9275.94, -242.72, -85.76) },
    { name = "Leviathan's Den", position = Vector3.new(3440.36, -287.78, 3383.97) },
    { name = "Crystal Depths", position = Vector3.new(5751.37, -904.22, 15403.16) },
    { name = "Ancient Ruin", position = Vector3.new(6050.19, -553.50, 4444.11) },
    { name = "Pirate Treasure Room", position = Vector3.new(3344.25, -299.08, 3119.92) },
    { name = "Treasure Room", position = Vector3.new(-3600.50, -267.07, -1557.50) },
}

-- Membaca koordinat Tear dari Workspace.AnomalyTears, lalu mencocokkannya
-- dengan database koordinat pulau. Tidak menggunakan posisi avatar.
-- Pencarian awal tahan terhadap perubahan hierarki; kemunculan berikutnya dipantau via event.

ANOMALY_LOCATION_TIMEOUT = 45       -- batas tunggu setelah notifikasi spawn
ANOMALY_LOCATION_POLL_INTERVAL = 0.25
ANOMALY_PRE_NOTIFICATION_CACHE_GRACE = 3 -- model dapat direplikasi sedikit sebelum teks UI muncul
ANOMALY_MAX_SPAWN_ANCHOR_DISTANCE = 750 -- batas konservatif dari referensi SpawnLocation (studs)

function IsFiniteCoordinate(value)
    return type(value) == "number"
        and value == value
        and value ~= math.huge
        and value ~= -math.huge
end

-- RiftProximity menyimpan skala VFX pada module yang sama dengan controller game.
-- GetScale() tersedia pada source module dan dipakai untuk mengembalikan posisi
-- Rift dari posisi visual yang sudah di-scale ke posisi RestCFrame.
RiftProximityApiCache = nil
RiftProximityApiLastAttempt = -math.huge

function GetRiftProximityApi()
    if RiftProximityApiCache and type(RiftProximityApiCache.GetScale) == "function" then
        return RiftProximityApiCache
    end

    -- Jangan require berulang-ulang setiap frame/poll. Coba lagi berkala bila
    -- Controllers belum tersedia saat script pertama kali dijalankan.
    if os.clock() - RiftProximityApiLastAttempt < 2 then
        return nil
    end
    RiftProximityApiLastAttempt = os.clock()

    local controllers = ReplicatedStorage:FindFirstChild("Controllers")
    local anomalyController = controllers and controllers:FindFirstChild("AnomalyTearController")
    local proximityModule = anomalyController and anomalyController:FindFirstChild("RiftProximity")
    if not proximityModule or not proximityModule:IsA("ModuleScript") then
        return nil
    end

    local ok, api = pcall(require, proximityModule)
    if ok and type(api) == "table" and type(api.GetScale) == "function" then
        RiftProximityApiCache = api
        return api
    end
    return nil
end

function IsValidAnomalyPosition(position)
    return typeof(position) == "Vector3"
        and IsFiniteCoordinate(position.X)
        and IsFiniteCoordinate(position.Y)
        and IsFiniteCoordinate(position.Z)
end

function GetCanonicalRiftPosition(rift, isOpeningClone, tearModel)
    -- Ground.WorldPosition adalah anchor posisi dunia yang dipertahankan oleh
    -- RiftProximity.apply() ketika Rift mengecil karena jarak dari avatar.
    -- Pada source game, attachment Ground dipindahkan dalam local space agar
    -- WorldPosition-nya tetap berada di titik awal. Utamakan ini sebelum
    -- membaca Position/CFrame yang dapat bergeser saat VFX di-scale.
    if rift then
        local okGround, groundPosition = pcall(function()
            if not rift:IsA("BasePart") then return nil end
            local ground = rift:FindFirstChild("Ground")
            if ground and ground:IsA("Attachment") then
                return ground.WorldPosition
            end
            return nil
        end)
        if okGround and IsValidAnomalyPosition(groundPosition) then
            return groundPosition, "Rift.Ground.WorldPosition (anchor stabil RiftProximity)"
        end
    end

    -- Prioritas berikutnya: Position milik BasePart Rift. CFrame.Position dipakai
    -- sebagai fallback agar pembacaan tetap aman pada objek yang berubah saat stream-in.
    local rawPosition = nil
    local pivotSource = "Rift.Position"
    if rift then
        local okIsPart, isPart = pcall(function() return rift:IsA("BasePart") end)
        if okIsPart and isPart then
            local okPosition, position = pcall(function() return rift.Position end)
            if okPosition and IsValidAnomalyPosition(position) then
                rawPosition = position
            else
                local okCFrame, cframePosition = pcall(function() return rift.CFrame.Position end)
                if okCFrame and IsValidAnomalyPosition(cframePosition) then
                    rawPosition = cframePosition
                    pivotSource = "Rift.CFrame.Position"
                end
            end
        end
    end

    -- Screenshot Dex menunjukkan Model Tear memiliki PrimaryPart = Rift dan
    -- WorldPivot.Position berisi XYZ. Baca keduanya secara eksplisit; gunakan
    -- pivot model bila berimpit dengan Rift, atau sebagai fallback saat Position
    -- Rift belum tersedia.
    local modelPivotPosition = nil
    if tearModel then
        local okModel, isModel = pcall(function() return tearModel:IsA("Model") end)
        if okModel and isModel then
            local okWorldPivot, worldPivot = pcall(function() return tearModel.WorldPivot end)
            if okWorldPivot and typeof(worldPivot) == "CFrame"
                and IsValidAnomalyPosition(worldPivot.Position) then
                modelPivotPosition = worldPivot.Position
                if not rawPosition or (modelPivotPosition - rawPosition).Magnitude <= 2 then
                    rawPosition = modelPivotPosition
                    pivotSource = "Tear.WorldPivot.Position"
                end
            end

            if not modelPivotPosition then
                local okGetPivot, modelPivot = pcall(function() return tearModel:GetPivot() end)
                if okGetPivot and typeof(modelPivot) == "CFrame"
                    and IsValidAnomalyPosition(modelPivot.Position) then
                    modelPivotPosition = modelPivot.Position
                    if not rawPosition or (modelPivotPosition - rawPosition).Magnitude <= 2 then
                        rawPosition = modelPivotPosition
                        pivotSource = "Tear:GetPivot().Position"
                    end
                end
            end
        end
    end

    if not IsValidAnomalyPosition(rawPosition) then
        return nil, "Rift.Position, CFrame.Position, dan Model.WorldPivot.Position tidak valid"
    end

    -- Controller game memanggil Untrack(Rift) tanpa argumen sebelum Clone()
    -- ke AnomalyTearOpenings. Untrack mengembalikan scale ke 1 dahulu.
    if isOpeningClone then
        return rawPosition, "AnomalyTearOpenings.Rift (sesudah Untrack) / " .. pivotSource
    end

    local api = GetRiftProximityApi()
    if not api then
        -- WorldPivot milik Model Tear tetap dapat dibaca walau modul skala belum
        -- tersedia. Jangan mengembalikan nil jika screenshot/property model sudah
        -- menyediakan posisi yang valid.
        if modelPivotPosition and IsValidAnomalyPosition(modelPivotPosition) then
            return modelPivotPosition, "Tear.WorldPivot/GetPivot fallback (RiftProximity.GetScale tidak tersedia)"
        end
        return nil, "RiftProximity.GetScale belum tersedia dan Model.WorldPivot tidak tersedia"
    end

    local okScale, scale = pcall(function() return api.GetScale(rift) end)
    scale = okScale and tonumber(scale) or nil
    if not scale or scale <= 0 or not IsFiniteCoordinate(scale) then
        if modelPivotPosition and IsValidAnomalyPosition(modelPivotPosition) then
            return modelPivotPosition, "Tear.WorldPivot/GetPivot fallback (GetScale gagal)"
        end
        return nil, "RiftProximity.GetScale gagal dibaca"
    end

    if math.abs(scale - 1) <= 0.0001 then
        return rawPosition, pivotSource .. " (scale 1)"
    end

    -- Berdasarkan source RiftProximity.apply(): Portal.WorldPosition berada di
    -- Pivot, sehingga rumus invers di bawah mengembalikan posisi RestPosition.
    local portal = rift and rift:FindFirstChild("Portal")
    if portal and portal:IsA("Attachment") then
        local okPortal, fixedPivot = pcall(function() return portal.WorldPosition end)
        if okPortal and IsValidAnomalyPosition(fixedPivot) then
            local restored = fixedPivot + (rawPosition - fixedPivot) / scale
            if IsValidAnomalyPosition(restored) then
                return restored, string.format("%s dikoreksi dari VFX (scale %.3f)", pivotSource, scale)
            end
        end
        if modelPivotPosition and IsValidAnomalyPosition(modelPivotPosition) then
            return modelPivotPosition, "Tear.WorldPivot fallback (Portal.WorldPosition tidak valid)"
        end
        return nil, "Portal.WorldPosition tidak dapat dibaca saat Rift di-scale"
    end

    return rawPosition, string.format("%s (scale %.3f, tanpa Portal)", pivotSource, scale)
end

function FindAnomalyTearsFolder()
    -- Jalur cepat: folder langsung di Workspace.
    local folder = Workspace:FindFirstChild("AnomalyTears")
    if folder then return folder end

    -- Fallback: folder mungkin berada di dalam container lain.
    folder = Workspace:FindFirstChild("AnomalyTears", true)
    if folder then return folder end

    -- Fallback case-insensitive untuk variasi kapitalisasi nama folder.
    for _, descendant in ipairs(Workspace:GetDescendants()) do
        local name = string.lower(tostring(descendant.Name or ""))
        if name == "anomalytears" or name == "anomaly tears" then
            return descendant
        end
    end

    return nil
end

function FindAnomalyTearOpeningsFolder()
    local folder = Workspace:FindFirstChild("AnomalyTearOpenings")
    if folder then return folder end

    folder = Workspace:FindFirstChild("AnomalyTearOpenings", true)
    if folder then return folder end

    for _, descendant in ipairs(Workspace:GetDescendants()) do
        local name = string.lower(tostring(descendant.Name or ""))
        if name == "anomalytearopenings" or name == "anomaly tear openings" then
            return descendant
        end
    end

    return nil
end

function FindTearObject()
    -- Sumber utama: model yang memang berada di folder AnomalyTears.
    local tearsFolder = FindAnomalyTearsFolder()
    if tearsFolder then
        local direct = tearsFolder:FindFirstChild("Tear")
        if direct and direct:IsA("Model") then return direct end

        for _, descendant in ipairs(tearsFolder:GetDescendants()) do
            local name = string.lower(tostring(descendant.Name or ""))
            if (name == "tear" or name == "anomalytear" or name == "anomaly tear")
                and descendant:IsA("Model") then
                return descendant
            end
        end

        for _, descendant in ipairs(tearsFolder:GetDescendants()) do
            if descendant:IsA("BasePart") and string.lower(descendant.Name) == "rift" then
                local ancestor = descendant.Parent
                while ancestor and ancestor ~= tearsFolder do
                    if ancestor:IsA("Model") then return ancestor end
                    ancestor = ancestor.Parent
                end
            end
        end
    end

    -- Fallback hanya pada tag resmi game, bukan sembarang instance bernama "Tear"
    -- di Workspace yang berpotensi merupakan objek lain.
    local okTagged, taggedInstances = pcall(function()
        return CollectionService:GetTagged("AnomalyTear")
    end)
    if okTagged and type(taggedInstances) == "table" then
        for _, tagged in ipairs(taggedInstances) do
            local okValid, valid = pcall(function()
                return tagged:IsA("Model")
                    and tagged:IsDescendantOf(Workspace)
                    and (not tearsFolder or tagged:IsDescendantOf(tearsFolder))
            end)
            if okValid and valid then return tagged end
        end
    end

    return nil
end

-- Pemantau ringan siklus hidup Anomaly Tear.
-- Jika Tear direplikasi/di-stream ke client setelah notifikasi muncul,
-- DescendantAdded akan menangkapnya tanpa memindai seluruh Workspace terus-menerus.
AnomalyTearWatcher = {
    tear = nil,
    folder = nil,
    openingFolder = nil,
    started = false,
    folderConnection = nil,
    openingFolderConnection = nil,

    -- Snapshot posisi disimpan walaupun Instance kemudian dihapus dari Workspace.
    tearPosition = nil,
    tearPositionAt = nil,
    tearPositionSource = nil,
    openingPosition = nil,
    openingPositionAt = nil,
    openingPositionSource = nil,

    -- Snapshot dari tag resmi yang dipakai controller game.
    taggedTearPosition = nil,
    taggedTearPositionAt = nil,
    taggedTearPositionSource = nil,
    taggedTearModel = nil,
    taggedConnections = {},
    tagAddedConnection = nil,
    tagRemovedConnection = nil,
}

-- Periksa isi folder yang sudah direplikasi. Ini sengaja hanya memeriksa
-- AnomalyTears, bukan melakukan GetDescendants() ke seluruh Workspace.
function RefreshAnomalyTearReference()
    local folder = AnomalyTearWatcher.folder

    if not folder or not folder:IsDescendantOf(Workspace) then
        local okFolder, foundFolder = pcall(FindAnomalyTearsFolder)
        if okFolder and foundFolder then
            folder = foundFolder
            AnomalyTearWatcher.folder = foundFolder
        else
            return nil
        end
    end

    local ok, found = pcall(function()
        local direct = folder:FindFirstChild("Tear")
        if direct then return direct end

        for _, child in ipairs(folder:GetChildren()) do
            local childName = string.lower(tostring(child.Name or ""))
            if childName == "tear" or childName == "anomalytear"
                or childName == "anomaly tear" then
                return child
            end
        end

        for _, descendant in ipairs(folder:GetDescendants()) do
            local descendantName = string.lower(tostring(descendant.Name or ""))
            if descendantName == "tear" or descendantName == "anomalytear"
                or descendantName == "anomaly tear" then
                return descendant
            end
        end

        -- Fallback: jika nama model berubah, ambil model terdekat yang
        -- menaungi BasePart bernama Rift.
        for _, descendant in ipairs(folder:GetDescendants()) do
            if descendant:IsA("BasePart")
                and string.lower(tostring(descendant.Name)) == "rift" then
                local ancestor = descendant.Parent
                while ancestor and ancestor ~= folder do
                    if ancestor:IsA("Model") then
                        return ancestor
                    end
                    ancestor = ancestor.Parent
                end
                return descendant
            end
        end

        return nil
    end)

    if ok and found then
        AnomalyTearWatcher.tear = found
        return found
    end

    return nil
end


function BindAnomalyTearFolder(folder)
    if not folder then return end
    AnomalyTearWatcher.folder = folder

    if AnomalyTearWatcher.folderConnection then
        pcall(function() AnomalyTearWatcher.folderConnection:Disconnect() end)
        AnomalyTearWatcher.folderConnection = nil
    end

    -- Tangkap anak yang direplikasi setelah folder lebih dulu terlihat.
    AnomalyTearWatcher.folderConnection = folder.ChildAdded:Connect(function(child)
        local model = ResolveAnomalyTearModel(child)
        if model then TrackAnomalyTearModel(model, false) end
        RefreshAnomalyTearReference()
    end)

    RefreshAnomalyTearReference()
end

function IsAnomalyFolderName(name)
    name = string.lower(tostring(name or ""))
    return name == "anomalytears" or name == "anomaly tears"
end

function IsTearObjectName(name)
    name = string.lower(tostring(name or ""))
    return name == "tear" or name == "anomalytear" or name == "anomaly tear"
end

function FindAncestorNamed(instance, predicate)
    local current = instance
    while current and current ~= Workspace do
        local ok, matched = pcall(function()
            return predicate(current.Name)
        end)
        if ok and matched then return current end
        current = current.Parent
    end
    return nil
end

function IsAnomalyOpeningFolderName(name)
    name = string.lower(tostring(name or ""))
    return name == "anomalytearopenings" or name == "anomaly tear openings"
end

-- V7: setiap Tear mempunyai record sendiri. Jangan memakai satu slot global
-- untuk beberapa model yang bisa hidup bersamaan.
AnomalyTearRecords = {}
KnownTearPositionHistory = {}
-- V8: Opening Rift dicatat per-Instance dan dapat menjadi sumber koordinat event.
-- Snapshot yang sudah ada sebelum watcher aktif tetap dianggap lama.
AnomalyOpeningRecords = {}
ANOMALY_TEAR_EVENT_PREGRACE = 6
ANOMALY_OPENING_EVENT_PREGRACE = 12
ANOMALY_TEAR_EVENT_SETTLE = 1.50
ANOMALY_TEAR_POSITION_STABLE_READS = 2
ANOMALY_TEAR_POSITION_STABLE_DISTANCE = 2.5
ANOMALY_TEAR_KNOWN_LOCATION_DISTANCE = 8
ANOMALY_TEAR_POSITION_MAX_AGE = 8
ANOMALY_OPENING_POSITION_MAX_AGE = 45

ResolveAnomalyTearModel = function(instance)
    local current = instance
    while current and current ~= Workspace do
        if current:IsA("Model") and IsTearObjectName(current.Name)
            and FindAncestorNamed(current, IsAnomalyFolderName) then
            return current
        end
        current = current.Parent
    end
    return nil
end

function GetAnomalyTearRift(model)
    if not model or not model:IsA("Model") then return nil end
    local primary = model.PrimaryPart
    if primary and primary:IsA("BasePart")
        and string.lower(tostring(primary.Name or "")) == "rift" then
        return primary
    end
    local rift = model:FindFirstChild("Rift", true)
    if rift and rift:IsA("BasePart") then return rift end
    return nil
end

function RememberKnownTearLocation(model, record, position)
    if record.locationHistoryChecked or typeof(position) ~= "Vector3" then
        return
    end

    for _, known in ipairs(KnownTearPositionHistory) do
        if known.model ~= model
            and (position - known.position).Magnitude <= ANOMALY_TEAR_KNOWN_LOCATION_DISTANCE then
            record.locationHistoryChecked = true
            record.reusedKnownLocation = true
            record.reusedKnownModelName = known.modelName or "model Tear sebelumnya"
            record.reusedKnownAt = known.observedAt
            return
        end
    end

    local entry = {
        model = model,
        modelName = model:GetFullName(),
        position = position,
        observedAt = os.clock(),
    }
    table.insert(KnownTearPositionHistory, entry)
    record.locationHistoryChecked = true
    record.knownLocationEntry = entry

    -- Batasi memori selama sesi panjang tanpa menghapus lokasi yang baru dikenal.
    if #KnownTearPositionHistory > 500 then
        table.remove(KnownTearPositionHistory, 1)
    end
end

function UpdateAnomalyTearRecord(model, record)
    if not model or not record then return end
    local okActive, active = pcall(function()
        return model:IsDescendantOf(Workspace)
    end)
    record.active = okActive and active or false
    if not record.active then
        record.removedAt = record.removedAt or os.clock()
        return
    end

    record.removedAt = nil
    local okRift, rift = pcall(GetAnomalyTearRift, model)
    if not okRift or not rift then
        record.positionError = "PrimaryPart/Rift belum tersedia"
        return
    end

    local position, source = GetCanonicalRiftPosition(rift, false, model)
    if not position then
        record.positionError = tostring(source or "posisi Rift belum dapat dibaca")
        return
    end

    local now = os.clock()
    if record.lastPositionSample
        and (position - record.lastPositionSample).Magnitude <= ANOMALY_TEAR_POSITION_STABLE_DISTANCE then
        record.stablePositionReads = (record.stablePositionReads or 0) + 1
    else
        record.stablePositionReads = 1
        record.lastPositionSample = position
    end

    record.position = position
    record.positionAt = now
    record.positionSource = "Model " .. model:GetFullName() .. " > " .. tostring(source)
    record.positionError = nil

    -- Model yang memang sudah ada saat watcher mulai adalah lokasi lama,
    -- sehingga harus masuk riwayat sebelum dipakai untuk event berikutnya.
    if record.preexisting == true
        or (record.stablePositionReads or 0) >= ANOMALY_TEAR_POSITION_STABLE_READS then
        RememberKnownTearLocation(model, record, position)
    end
end

TrackAnomalyTearModel = function(model, preexisting)
    if not model or not model:IsA("Model") then return nil end

    -- Controller resmi game memakai Observers.observeTag("AnomalyTear", ..., { workspace }).
    -- Artinya model bertag AnomalyTear bisa berada di mana saja di Workspace,
    -- tidak wajib menjadi anak Workspace.AnomalyTears. Tag resmi menjadi
    -- identitas yang lebih kuat daripada nama/folder; ini penting untuk Tear jauh
    -- dari avatar atau yang direplikasi di container Workspace lain.
    local isOfficialTaggedTear = false
    local okTag, hasTag = pcall(function()
        return CollectionService:HasTag(model, "AnomalyTear")
    end)
    isOfficialTaggedTear = okTag and hasTag == true

    local inNamedTearFolder = FindAncestorNamed(model, IsAnomalyFolderName) ~= nil
    if not isOfficialTaggedTear
        and (not IsTearObjectName(model.Name) or not inNamedTearFolder) then
        return nil
    end

    local record = AnomalyTearRecords[model]
    if not record then
        record = {
            model = model,
            -- Hanya model yang pertama kali ditemukan oleh scan awal yang ditandai lama.
            -- Jika event DescendantAdded sudah mencatat model, scan awal tidak boleh
            -- mengubah firstSeenAt dan menghapus bukti bahwa model baru saja masuk.
            firstSeenAt = preexisting and -math.huge or os.clock(),
            preexisting = preexisting == true,
            position = nil,
            positionAt = nil,
            positionSource = nil,
            positionError = nil,
            lastPositionSample = nil,
            stablePositionReads = 0,
            active = true,
            removedAt = nil,
            assignedEventId = nil,
            reservedEventId = nil,
            reusedKnownLocation = false,
            locationHistoryChecked = false,
            connections = {},
        }
        AnomalyTearRecords[model] = record

        local okDesc, descConnection = pcall(function()
            return model.DescendantAdded:Connect(function(descendant)
                if descendant:IsA("BasePart")
                    and string.lower(tostring(descendant.Name or "")) == "rift" then
                    UpdateAnomalyTearRecord(model, record)
                end
            end)
        end)
        if okDesc and descConnection then table.insert(record.connections, descConnection) end

        local okPrimary, primaryConnection = pcall(function()
            return model:GetPropertyChangedSignal("PrimaryPart"):Connect(function()
                UpdateAnomalyTearRecord(model, record)
            end)
        end)
        if okPrimary and primaryConnection then table.insert(record.connections, primaryConnection) end

        local okDestroy, destroyConnection = pcall(function()
            return model.Destroying:Connect(function()
                -- Snapshot sebelum instance benar-benar dilepas.
                UpdateAnomalyTearRecord(model, record)
                record.active = false
                record.removedAt = os.clock()
            end)
        end)
        if okDestroy and destroyConnection then table.insert(record.connections, destroyConnection) end
    end

    -- Jangan pernah mengubah record yang telah terdeteksi oleh DescendantAdded
    -- menjadi preexisting hanya karena scan/tag listener menemukannya lagi.
    UpdateAnomalyTearRecord(model, record)
    return record
end

function RegisterTearModelsInFolder(folder, preexisting)
    if not folder then return end
    local ok, descendants = pcall(function() return folder:GetDescendants() end)
    if not ok or not descendants then return end
    for _, descendant in ipairs(descendants) do
        if descendant:IsA("Model") and IsTearObjectName(descendant.Name) then
            TrackAnomalyTearModel(descendant, preexisting)
        elseif descendant:IsA("BasePart")
            and string.lower(tostring(descendant.Name or "")) == "rift" then
            local model = ResolveAnomalyTearModel(descendant)
            if model then TrackAnomalyTearModel(model, preexisting) end
        end
    end
end

function CacheAnomalyRift(instance, isPreexisting)
    if not instance or not instance:IsA("BasePart") then return end
    if string.lower(tostring(instance.Name or "")) ~= "rift" then return end

    local openingAncestor = FindAncestorNamed(instance, IsAnomalyOpeningFolderName)
    if openingAncestor then
        -- Jangan timpa identitas Opening lain ke satu cache global. Setiap Rift
        -- memiliki waktu kemunculan, snapshot posisi, dan status event sendiri.
        local record = AnomalyOpeningRecords[instance]
        if not record then
            record = {
                rift = instance,
                opening = openingAncestor,
                firstSeenAt = isPreexisting and -math.huge or os.clock(),
                preexisting = isPreexisting == true,
                position = nil,
                positionAt = nil,
                positionSource = nil,
                lastPositionSample = nil,
                stablePositionReads = 0,
                assignedEventId = nil,
                reservedEventId = nil,
            }
            AnomalyOpeningRecords[instance] = record
        end

        -- Opening Rift kadang berupa Part langsung, kadang berada di dalam Model.
        -- Jika ada Model induk, berikan juga agar WorldPivot.Position ikut dibaca.
        local openingModel = nil
        local current = instance.Parent
        while current and current ~= openingAncestor do
            if current:IsA("Model") then
                openingModel = current
                break
            end
            current = current.Parent
        end
        local position, source = GetCanonicalRiftPosition(instance, true, openingModel)
        if position then
            if record.lastPositionSample
                and (position - record.lastPositionSample).Magnitude <= ANOMALY_TEAR_POSITION_STABLE_DISTANCE then
                record.stablePositionReads = (record.stablePositionReads or 0) + 1
            else
                record.stablePositionReads = 1
                record.lastPositionSample = position
            end
            record.position = position
            record.positionAt = os.clock()
            record.positionSource = "AnomalyTearOpenings > " .. tostring(source)
            record.opening = openingAncestor

            -- Variabel global lama dipertahankan hanya untuk kompatibilitas
            -- diagnostik; pemilihan V8 tidak membaca cache global ini.
            AnomalyTearWatcher.openingPosition = position
            AnomalyTearWatcher.openingPositionAt = record.positionAt
            AnomalyTearWatcher.openingPositionSource = record.positionSource
        end
        return
    end

    local tearAncestor = FindAncestorNamed(instance, IsTearObjectName)
    local tearsFolderAncestor = FindAncestorNamed(instance, IsAnomalyFolderName)
    if tearAncestor and tearsFolderAncestor then
        local position, source = GetCanonicalRiftPosition(instance, false, tearAncestor)
        if position then
            AnomalyTearWatcher.tearPosition = position
            AnomalyTearWatcher.tearPositionAt = os.clock()
            AnomalyTearWatcher.tearPositionSource = "AnomalyTears.Tear > " .. tostring(source)
        end
    end
end

function BindAnomalyTearOpeningsFolder(folder, preexisting)
    if not folder then return end
    AnomalyTearWatcher.openingFolder = folder

    if AnomalyTearWatcher.openingFolderConnection then
        pcall(function() AnomalyTearWatcher.openingFolderConnection:Disconnect() end)
        AnomalyTearWatcher.openingFolderConnection = nil
    end

    -- Opening dapat berisi Part Rift langsung; tangkap juga jika Rift baru masuk belakangan.
    AnomalyTearWatcher.openingFolderConnection = folder.DescendantAdded:Connect(function(instance)
        CacheAnomalyRift(instance, false)
    end)

    -- Catat snapshot awal sebagai preexisting. Posisi ini tidak boleh dipakai
    -- untuk event baru karena bisa berasal dari event/claim sebelumnya.
    local okDesc, descendants = pcall(function() return folder:GetDescendants() end)
    if okDesc and descendants then
        for _, descendant in ipairs(descendants) do
            CacheAnomalyRift(descendant, preexisting == true)
        end
    end
end

function CaptureTaggedAnomalyTear(model)
    if not model or not model:IsA("Model") then return nil end

    local okHasTag, hasTag = pcall(function()
        return CollectionService:HasTag(model, "AnomalyTear")
    end)
    if not okHasTag or not hasTag then return nil end

    local part = nil
    local okPart, result = pcall(function()
        local primary = model.PrimaryPart
        if primary and primary:IsA("BasePart") then
            return primary
        end

        local rift = model:FindFirstChild("Rift", true)
        if rift and rift:IsA("BasePart") then
            return rift
        end

        return nil
    end)
    if okPart then part = result end
    if not part then return nil end

    if string.lower(tostring(part.Name or "")) ~= "rift" then
        local rift = model:FindFirstChild("Rift", true)
        if not (rift and rift:IsA("BasePart")) then return nil end
        part = rift
    end

    local position, source = GetCanonicalRiftPosition(part, false, model)
    if not position then return nil end

    AnomalyTearWatcher.taggedTearModel = model
    AnomalyTearWatcher.tear = model
    AnomalyTearWatcher.taggedTearPosition = position
    AnomalyTearWatcher.taggedTearPositionAt = os.clock()
    AnomalyTearWatcher.taggedTearPositionSource =
        "CollectionService tag AnomalyTear > " .. tostring(source)

    return position
end

function DisconnectTaggedTearConnections(model)
    local connections = AnomalyTearWatcher.taggedConnections[model]
    if connections then
        for _, connection in ipairs(connections) do
            pcall(function() connection:Disconnect() end)
        end
        AnomalyTearWatcher.taggedConnections[model] = nil
    end
end

function WatchTaggedAnomalyTear(model, isPreexisting)
    if not model or not model:IsA("Model") then return end
    local okWorkspace, inWorkspace = pcall(function() return model:IsDescendantOf(Workspace) end)
    if not okWorkspace or not inWorkspace then return end

    TrackAnomalyTearModel(model, isPreexisting == true)
    DisconnectTaggedTearConnections(model)

    local connections = {}
    AnomalyTearWatcher.taggedConnections[model] = connections

    -- Capture immediately, then react to late PrimaryPart/descendant replication.
    CaptureTaggedAnomalyTear(model)

    local okDesc, descConnection = pcall(function()
        return model.DescendantAdded:Connect(function()
            CaptureTaggedAnomalyTear(model)
        end)
    end)
    if okDesc and descConnection then
        table.insert(connections, descConnection)
    end

    local okPrimary, primaryConnection = pcall(function()
        return model:GetPropertyChangedSignal("PrimaryPart"):Connect(function()
            CaptureTaggedAnomalyTear(model)
        end)
    end)
    if okPrimary and primaryConnection then
        table.insert(connections, primaryConnection)
    end
end

function StartTaggedAnomalyTearMonitoring()
    if AnomalyTearWatcher.tagAddedConnection then return end

    local okAdded, addedSignal = pcall(function()
        return CollectionService:GetInstanceAddedSignal("AnomalyTear")
    end)
    if okAdded and addedSignal then
        AnomalyTearWatcher.tagAddedConnection = addedSignal:Connect(function(model) WatchTaggedAnomalyTear(model, false) end)
    end

    local okRemoved, removedSignal = pcall(function()
        return CollectionService:GetInstanceRemovedSignal("AnomalyTear")
    end)
    if okRemoved and removedSignal then
        AnomalyTearWatcher.tagRemovedConnection = removedSignal:Connect(function(model)
            DisconnectTaggedTearConnections(model)

            -- Keep the last position in cache even after the model/tag disappears.
            if AnomalyTearWatcher.tear == model then
                AnomalyTearWatcher.tear = nil
            end
            if AnomalyTearWatcher.taggedTearModel == model then
                AnomalyTearWatcher.taggedTearModel = nil
            end
        end)
    end

    -- Include tagged models that were already replicated before this script started.
    local okExisting, existing = pcall(function()
        return CollectionService:GetTagged("AnomalyTear")
    end)
    if okExisting and type(existing) == "table" then
        for _, model in ipairs(existing) do
            WatchTaggedAnomalyTear(model, true)
        end
    end
end

function StartAnomalyTearWatcher()
    if AnomalyTearWatcher.started then return end
    AnomalyTearWatcher.started = true

    -- Match the same tag used by ReplicatedStorage.Controllers.AnomalyTearController.
    StartTaggedAnomalyTearMonitoring()

    -- Simpan folder yang sudah ada, jika tersedia.
    local okFolder, folder = pcall(FindAnomalyTearsFolder)
    if okFolder and folder then
        BindAnomalyTearFolder(folder)
        local okDesc, descendants = pcall(function() return folder:GetDescendants() end)
        if okDesc and descendants then
            RegisterTearModelsInFolder(folder, true)
            for _, descendant in ipairs(descendants) do
                CacheAnomalyRift(descendant)
            end
        end
    end

    local okOpening, openingFolder = pcall(FindAnomalyTearOpeningsFolder)
    if okOpening and openingFolder then
        BindAnomalyTearOpeningsFolder(openingFolder, true)
    end

    Workspace.DescendantAdded:Connect(function(instance)
        local name = string.lower(tostring(instance.Name or ""))

        if IsAnomalyFolderName(name) then
            BindAnomalyTearFolder(instance)
            return
        end

        if IsAnomalyOpeningFolderName(name) then
            BindAnomalyTearOpeningsFolder(instance, false)
            return
        end

        if name == "rift" then
            CacheAnomalyRift(instance, false)
        end

        if IsTearObjectName(name) then
            -- Simpan identitas setiap model; jangan menganggap hanya ada satu Tear.
            local folderAncestor = FindAncestorNamed(instance, IsAnomalyFolderName)
            if folderAncestor and instance:IsA("Model") then
                TrackAnomalyTearModel(instance, false)
                AnomalyTearWatcher.folder = folderAncestor
                AnomalyTearWatcher.tear = instance -- hanya untuk diagnostik lama
            end
            return
        end

        if name == "rift" then
            -- Jika Rift masuk belakangan, ikat ke Model Tear induknya.
            local tearAncestor = ResolveAnomalyTearModel(instance)
            local folderAncestor = FindAncestorNamed(instance, IsAnomalyFolderName)
            if tearAncestor and folderAncestor then
                TrackAnomalyTearModel(tearAncestor, false)
                AnomalyTearWatcher.folder = folderAncestor
                AnomalyTearWatcher.tear = tearAncestor -- hanya untuk diagnostik lama
            end
        end
    end)

    Workspace.DescendantRemoving:Connect(function(instance)
        local removedModel = nil
        if instance:IsA("Model") and IsTearObjectName(instance.Name)
            and FindAncestorNamed(instance, IsAnomalyFolderName) then
            removedModel = instance
        else
            removedModel = ResolveAnomalyTearModel(instance)
        end
        if removedModel then
            local record = AnomalyTearRecords[removedModel]
            if record and (removedModel == instance or not removedModel:IsDescendantOf(Workspace)) then
                -- Ambil posisi terakhir selagi model masih bisa dibaca, lalu tandai nonaktif.
                UpdateAnomalyTearRecord(removedModel, record)
                record.active = false
                record.removedAt = record.removedAt or os.clock()
            end
        end

        local watched = AnomalyTearWatcher.tear
        if watched then
            local okRemoved, isRemoved = pcall(function()
                return watched == instance or watched:IsDescendantOf(instance)
            end)
            if okRemoved and isRemoved then
                AnomalyTearWatcher.tear = nil
            end
        end

        local watchedFolder = AnomalyTearWatcher.folder
        if watchedFolder then
            local okRemoved, isRemoved = pcall(function()
                return watchedFolder == instance or watchedFolder:IsDescendantOf(instance)
            end)
            if okRemoved and isRemoved then
                AnomalyTearWatcher.folder = nil
                AnomalyTearWatcher.tear = nil
                if AnomalyTearWatcher.folderConnection then
                    pcall(function() AnomalyTearWatcher.folderConnection:Disconnect() end)
                    AnomalyTearWatcher.folderConnection = nil
                end
            end
        end

        local watchedOpeningFolder = AnomalyTearWatcher.openingFolder
        if watchedOpeningFolder then
            local okRemoved, isRemoved = pcall(function()
                return watchedOpeningFolder == instance or watchedOpeningFolder:IsDescendantOf(instance)
            end)
            if okRemoved and isRemoved then
                AnomalyTearWatcher.openingFolder = nil
                if AnomalyTearWatcher.openingFolderConnection then
                    pcall(function() AnomalyTearWatcher.openingFolderConnection:Disconnect() end)
                    AnomalyTearWatcher.openingFolderConnection = nil
                end
                -- Jangan hapus openingPosition di sini: Instance bisa hilang
                -- setelah koordinatnya berhasil ditangkap.
            end
        end
    end)
end

-- Pasang listener sejak script diinisialisasi agar opening singkat tidak terlewat
-- sebelum notifikasi spawn diproses. StartAnomalyTearWatcher tetap idempotent.
pcall(StartAnomalyTearWatcher)

function GetTearPositionCandidates(tear)
    local candidates = {}
    if typeof(tear) ~= "Instance" then return candidates end

    local rift = nil
    if tear:IsA("BasePart") then
        if string.lower(tostring(tear.Name or "")) == "rift" then
            rift = tear
        end
    elseif tear:IsA("Model") then
        local primary = tear.PrimaryPart
        if primary and primary:IsA("BasePart")
            and string.lower(tostring(primary.Name or "")) == "rift" then
            rift = primary
        else
            local found = tear:FindFirstChild("Rift", true)
            if found and found:IsA("BasePart") then rift = found end
        end
    end

    if not rift then return candidates end

    local position, source = GetCanonicalRiftPosition(rift, false, tear:IsA("Model") and tear or nil)
    if position then
        table.insert(candidates, { position = position, source = source })
    end
    return candidates
end

IslandDisplayAliases = {
    ["Pirate's Cove"] = "Pirate Cove",
}

function GetIslandFromWorkspaceBounds(position)
    local islandsFolder = Workspace:FindFirstChild("Islands")
    if not islandsFolder then return nil, nil, "Workspace.Islands tidak tersedia" end

    local matches = {}
    for _, islandModel in ipairs(islandsFolder:GetChildren()) do
        if islandModel:IsA("Model") then
            local okBounds, boxCFrame, boxSize = pcall(function()
                return islandModel:GetBoundingBox()
            end)
            if okBounds and typeof(boxCFrame) == "CFrame" and typeof(boxSize) == "Vector3"
                and boxSize.X > 1 and boxSize.Y > 1 and boxSize.Z > 1 then
                local localPosition = boxCFrame:PointToObjectSpace(position)
                local marginX, marginZ = 45, 45
                local marginY = math.max(180, math.min(450, boxSize.Y * 0.12))
                if math.abs(localPosition.X) <= boxSize.X / 2 + marginX
                    and math.abs(localPosition.Y) <= boxSize.Y / 2 + marginY
                    and math.abs(localPosition.Z) <= boxSize.Z / 2 + marginZ then
                    local volume = boxSize.X * boxSize.Y * boxSize.Z
                    table.insert(matches, {
                        name = IslandDisplayAliases[islandModel.Name] or islandModel.Name,
                        volume = volume,
                        modelName = islandModel.Name,
                    })
                end
            end
        end
    end

    if #matches == 0 then return nil, nil, "tidak masuk bounds model pulau yang tersedia" end
    table.sort(matches, function(a, b) return a.volume < b.volume end)

    -- Jika dua bounds yang sama-sama cocok memiliki ukuran hampir sama, jangan
    -- menebak model pulau yang benar. Model yang jauh lebih kecil lebih spesifik
    -- (contoh: Copper Canyon Mines di dalam kawasan Copper Canyon).
    if #matches > 1 and matches[2].volume <= matches[1].volume * 1.25 then
        return nil, nil, "posisi berada pada bounds beberapa pulau; hasil ambigu"
    end

    return matches[1].name, 0, "Workspace.Islands model bounds: " .. matches[1].modelName
end

function GetNearestIslandForPosition(position)
    if typeof(position) ~= "Vector3"
        or not IsFiniteCoordinate(position.X)
        or not IsFiniteCoordinate(position.Y)
        or not IsFiniteCoordinate(position.Z) then
        return nil, math.huge, "koordinat tidak valid"
    end

    -- Utamakan geometri model pulau bila tersedia di client.
    local boundsName, boundsDistance, boundsSource = GetIslandFromWorkspaceBounds(position)
    if boundsName then
        return boundsName, boundsDistance, boundsSource
    end

    local nearestName, nearestDistanceSquared = nil, math.huge
    local secondName, secondDistanceSquared = nil, math.huge

    for _, islandData in ipairs(ANOMALY_ISLAND_COORDINATES) do
        local dx = position.X - islandData.position.X
        local dz = position.Z - islandData.position.Z
        local distanceSquared = dx * dx + dz * dz

        if distanceSquared < nearestDistanceSquared then
            secondName, secondDistanceSquared = nearestName, nearestDistanceSquared
            nearestDistanceSquared = distanceSquared
            nearestName = islandData.name
        elseif distanceSquared < secondDistanceSquared and islandData.name ~= nearestName then
            secondName, secondDistanceSquared = islandData.name, distanceSquared
        end
    end

    local nearestDistance = math.sqrt(nearestDistanceSquared)
    if not nearestName or nearestDistance > ANOMALY_MAX_SPAWN_ANCHOR_DISTANCE then
        return nil, nearestDistanceSquared, "melewati batas referensi SpawnLocation"
    end

    -- Jika dua nama pulau berbeda hampir sama dekat, lebih baik Unknown daripada
    -- salah label karena referensinya saling berdekatan.
    if secondName and secondName ~= nearestName then
        local secondDistance = math.sqrt(secondDistanceSquared)
        if secondDistance - nearestDistance < 35 then
            return nil, nearestDistanceSquared, "dua referensi pulau terlalu berdekatan; hasil ambigu"
        end
    end

    return nearestName, nearestDistanceSquared, "referensi SpawnLocation terdekat"
end

function GetAnomalyTearIsland(timeoutSeconds, eventContext)
    local timeout = tonumber(timeoutSeconds) or ANOMALY_LOCATION_TIMEOUT
    local eventDetectedAt = type(eventContext) == "table"
        and tonumber(eventContext.detectedAt) or tonumber(eventContext) or os.clock()
    local eventId = type(eventContext) == "table" and eventContext.id or tostring(eventDetectedAt)
    local deadline = os.clock() + math.max(timeout, 1)
    local earliestAt = eventDetectedAt - ANOMALY_TEAR_EVENT_PREGRACE

    StartAnomalyTearWatcher()

    local lastReason = "belum ada Model Tear atau Opening Rift baru yang cocok dengan notifikasi ini"
    local lastCandidateSummary = "Tidak ada kandidat Tear/Opening baru untuk event ini"
    local lastObjectName = nil
    local selectedModel = nil
    local previousPosition = nil
    local previousIsland = nil
    local stableReads = 0
    local selectedSince = nil
    -- Simpan penghitung ini di luar repeat agar tetap tersedia saat diagnostic
    -- dibuat setelah batas waktu pencarian berakhir.
    local openingVisibleCount = 0

    repeat
        -- Refresh semua model, bukan FindFirstChild("Tear") yang hanya memilih satu.
        local folder = FindAnomalyTearsFolder()
        if folder then RegisterTearModelsInFolder(folder, false) end

        local eligible = {}
        local visibleCount = 0
        openingVisibleCount = 0
        for model, record in pairs(AnomalyTearRecords) do
            UpdateAnomalyTearRecord(model, record)
            if record.active then visibleCount += 1 end

            -- Hanya model yang pertama kali terlihat pada jendela notifikasi ini
            -- yang boleh dipasangkan. Tear lama yang masih aktif tidak boleh dipakai lagi.
            local belongsToWindow = record.firstSeenAt
                and record.firstSeenAt >= earliestAt
                and record.firstSeenAt <= deadline
            local notAssigned = record.assignedEventId == nil
                and (record.reservedEventId == nil or record.reservedEventId == eventId)
            local retainedAfterRemoval = record.removedAt == nil
                or (record.removedAt >= earliestAt and record.removedAt <= deadline)
            local positionFresh = record.positionAt
                and (os.clock() - record.positionAt) <= ANOMALY_TEAR_POSITION_MAX_AGE
            local positionStable = (record.stablePositionReads or 0) >= ANOMALY_TEAR_POSITION_STABLE_READS
            local locationNotReused = record.reusedKnownLocation ~= true

            if belongsToWindow and notAssigned and retainedAfterRemoval
                and positionFresh and positionStable and locationNotReused and record.position then
                local islandName, distanceSquared, mapSource = GetNearestIslandForPosition(record.position)
                if islandName then
                    table.insert(eligible, {
                        model = model,
                        record = record,
                        islandName = islandName,
                        distanceSquared = distanceSquared,
                        mapSource = mapSource,
                        position = record.position,
                        source = record.positionSource or "Tear model snapshot",
                    })
                else
                    lastReason = "koordinat terbaca, tetapi pemetaan pulau tidak cukup meyakinkan: " .. tostring(mapSource)
                end
            elseif belongsToWindow and record.reusedKnownLocation then
                lastReason = "model baru terlihat pada lokasi yang sudah tercatat; kemungkinan Tear lama stream-in ulang"
            elseif belongsToWindow and record.positionError then
                lastReason = tostring(record.positionError)
            elseif belongsToWindow and record.position and not positionStable then
                lastReason = "koordinat Rift belum stabil; menunggu pembacaan berikutnya"
            end
        end

        -- V8: Opening Rift adalah sumber koordinat event yang berdiri sendiri.
        -- Periksa hanya Instance yang baru muncul di jendela event ini; jangan
        -- memakai Opening yang sudah ada ketika watcher mulai.
        for rift, record in pairs(AnomalyOpeningRecords) do
            if record.firstSeenAt ~= -math.huge
                and (os.clock() - record.firstSeenAt) > 180
                and record.assignedEventId == nil then
                AnomalyOpeningRecords[rift] = nil
            else
            local isInWorkspace = false
            local okParent, parentState = pcall(function()
                return rift:IsDescendantOf(Workspace)
            end)
            isInWorkspace = okParent and parentState or false

            if isInWorkspace then
                local position, source = GetCanonicalRiftPosition(rift, true)
                if position then
                    if record.lastPositionSample
                        and (position - record.lastPositionSample).Magnitude <= ANOMALY_TEAR_POSITION_STABLE_DISTANCE then
                        record.stablePositionReads = (record.stablePositionReads or 0) + 1
                    else
                        record.stablePositionReads = 1
                        record.lastPositionSample = position
                    end
                    record.position = position
                    record.positionAt = os.clock()
                    record.positionSource = "AnomalyTearOpenings > " .. tostring(source)
                end
            end

            if record.position then openingVisibleCount += 1 end
            local belongsToWindow = record.preexisting ~= true
                and record.firstSeenAt
                and record.firstSeenAt >= (eventDetectedAt - ANOMALY_OPENING_EVENT_PREGRACE)
                and record.firstSeenAt <= deadline
            local notAssigned = record.assignedEventId == nil
                and (record.reservedEventId == nil or record.reservedEventId == eventId)
            local positionFresh = record.positionAt
                and (os.clock() - record.positionAt) <= ANOMALY_OPENING_POSITION_MAX_AGE
            -- Opening sudah di-Untrack sebelum di-clone; satu snapshot CFrame
            -- valid cukup dipakai karena objek ini bisa sangat singkat di client.
            local positionStable = record.position ~= nil

            if belongsToWindow and notAssigned and positionFresh and positionStable and record.position then
                local islandName, distanceSquared, mapSource = GetNearestIslandForPosition(record.position)
                if islandName then
                    -- Jika model Tear dan Opening Rift menunjuk lokasi yang sama,
                    -- satukan sebagai satu kandidat fisik agar tidak dianggap ambigu.
                    local duplicate = nil
                    for _, candidate in ipairs(eligible) do
                        if (candidate.position - record.position).Magnitude <= ANOMALY_TEAR_KNOWN_LOCATION_DISTANCE then
                            duplicate = candidate
                            break
                        end
                    end
                    if duplicate then
                        duplicate.openingRecords = duplicate.openingRecords or {}
                        table.insert(duplicate.openingRecords, record)
                    else
                        table.insert(eligible, {
                            model = nil,
                            rift = rift,
                            record = record,
                            openingRecords = { record },
                            islandName = islandName,
                            distanceSquared = distanceSquared,
                            mapSource = mapSource,
                            position = record.position,
                            source = record.positionSource or "Opening Rift snapshot",
                        })
                    end
                else
                    lastReason = "koordinat Opening Rift terbaca, tetapi pemetaan pulau belum meyakinkan: " .. tostring(mapSource)
                end
            end
            end -- cleanup guard
        end

        if #eligible >= 1 then
            -- Bisa ada lebih dari satu Model bernama Tear yang hidup bersamaan
            -- karena Tear pertama belum di-claim. Pilih record yang waktu pertama
            -- terlihat paling dekat dengan notifikasi; jika seri, dahulukan yang
            -- lebih dulu muncul. Record lain tetap tersimpan untuk event berikutnya.
            table.sort(eligible, function(a, b)
                local aSeen = tonumber(a.record and a.record.firstSeenAt) or math.huge
                local bSeen = tonumber(b.record and b.record.firstSeenAt) or math.huge
                local aDelta = math.abs(aSeen - eventDetectedAt)
                local bDelta = math.abs(bSeen - eventDetectedAt)
                if math.abs(aDelta - bDelta) <= 0.001 then
                    return aSeen < bSeen
                end
                return aDelta < bDelta
            end)

            local candidate = eligible[1]
            local candidateInstance = candidate.model or candidate.rift
            lastObjectName = candidateInstance and candidateInstance:GetFullName() or "Opening Rift"
            local eventDistance = math.abs((tonumber(candidate.record.firstSeenAt) or eventDetectedAt) - eventDetectedAt)
            lastCandidateSummary = string.format(
                "%s -> %s (objek terlihat %.2f detik sebelum/sesudah notif; dipilih dari %d kandidat berdasarkan waktu kemunculan; %s)",
                tostring(candidate.source), candidate.islandName,
                eventDistance, #eligible,
                tostring(candidate.mapSource or "pemetaan terverifikasi")
            )

            local sameModel = selectedModel == candidateInstance
            local samePosition = previousPosition
                and (candidate.position - previousPosition).Magnitude <= 50
            local sameIsland = previousIsland == candidate.islandName

            if sameModel and samePosition and sameIsland then
                stableReads += 1
            else
                selectedModel = candidateInstance
                previousPosition = candidate.position
                previousIsland = candidate.islandName
                stableReads = 1
                selectedSince = os.clock()
            end

            -- Jangan buru-buru memilih Tear pertama bila ada Tear kedua yang
            -- sedang direplikasi pada momen yang hampir bersamaan.
            if stableReads >= 2 and selectedSince
                and (os.clock() - selectedSince) >= ANOMALY_TEAR_EVENT_SETTLE then
                -- Kunci model untuk event ini sebelum task lain mendapat giliran.
                -- Ini mencegah dua notifikasi concurrent memakai satu model yang sama.
                candidate.record.reservedEventId = eventId
                candidate.record.assignedEventId = eventId
                if candidate.openingRecords then
                    for _, openingRecord in ipairs(candidate.openingRecords) do
                        openingRecord.reservedEventId = eventId
                        openingRecord.assignedEventId = eventId
                    end
                end
                print(string.format(
                    "[MBG Anomaly Tear] Event %s memilih objek %s | (%.2f, %.2f, %.2f) -> %s | sumber: %s",
                    tostring(eventId), tostring(candidateInstance and candidateInstance:GetFullName() or "Opening Rift"),
                    candidate.position.X, candidate.position.Y, candidate.position.Z,
                    candidate.islandName, tostring(candidate.source)
                ))
                return candidate.islandName, nil, candidate.position, candidate.source
            end
            if #eligible > 1 then
                lastReason = string.format(
                    "ada %d kandidat Tear/Opening aktif; memilih yang waktu kemunculannya paling dekat dengan notifikasi",
                    #eligible
                )
            else
                lastReason = "satu kandidat Tear/Opening baru cocok; menunggu kestabilan posisi"
            end
        else
            selectedModel = nil
            previousPosition = nil
            previousIsland = nil
            stableReads = 0
            selectedSince = nil
            if visibleCount > 0 then
                local reusedCount, noPositionCount, unstableCount = 0, 0, 0
                for _, record in pairs(AnomalyTearRecords) do
                    if record.active then
                        if record.reusedKnownLocation then reusedCount += 1 end
                        if not record.position then noPositionCount += 1 end
                        if record.position and (record.stablePositionReads or 0) < ANOMALY_TEAR_POSITION_STABLE_READS then
                            unstableCount += 1
                        end
                    end
                end
                if noPositionCount > 0 then
                    lastReason = string.format(
                        "%d model Tear terlihat, tetapi %d belum memiliki koordinat Rift yang valid",
                        visibleCount, noPositionCount
                    )
                elseif reusedCount == visibleCount then
                    lastReason = string.format(
                        "%d model yang terlihat cocok dengan lokasi Tear lama; kemungkinan stream-in ulang",
                        visibleCount
                    )
                elseif unstableCount > 0 then
                    lastReason = string.format(
                        "%d Tear aktif terlihat, tetapi %d koordinat belum stabil",
                        visibleCount, unstableCount
                    )
                else
                    lastReason = string.format(
                        "%d Tear aktif terlihat, tetapi tidak ada yang dapat dipasangkan secara unik dengan notifikasi ini",
                        visibleCount
                    )
                end
            elseif openingVisibleCount > 0 then
                lastReason = string.format(
                    "%d Opening Rift terlihat, tetapi tidak ada snapshot baru yang lolos pencocokan event dan validasi koordinat",
                    openingVisibleCount
                )
            else
                lastReason = "Model Tear/Opening Rift untuk notifikasi ini belum terlihat/direplikasi ke client selama jendela pencarian"
            end
            lastCandidateSummary = "Objek lama, snapshot preexisting, lokasi yang pernah tercatat, dan pasangan ambigu tidak dipakai"
        end

        if os.clock() < deadline then
            task.wait(ANOMALY_LOCATION_POLL_INTERVAL)
        end
    until os.clock() >= deadline

    local folderStatus = AnomalyTearWatcher.folder and "terlihat" or "tidak terlihat"
    local openingFolderStatus = AnomalyTearWatcher.openingFolder and "terlihat" or "tidak terlihat"
    local activeCount = 0
    for _, record in pairs(AnomalyTearRecords) do
        if record.active then activeCount += 1 end
    end
    local diagnostic = string.format(
        "Event ID: %s\nAlasan: %s\nTear aktif yang tercatat: %d\nOpening Rift tercatat: %d\nFolder AnomalyTears: %s\nFolder AnomalyTearOpenings: %s\nObjek kandidat: %s\nKandidat: %s\nCatatan: Tear dan Opening Rift dipisah per Instance; snapshot preexisting dikecualikan. Waktu stream-in client bukan ID spawn server.",
        tostring(eventId), lastReason, activeCount, openingVisibleCount, folderStatus, openingFolderStatus,
        lastObjectName or "belum dipasangkan", lastCandidateSummary
    )

    warn(string.format(
        "[MBG Anomaly Tear] Lokasi event %s belum dapat dipastikan setelah %.0f detik. %s",
        tostring(eventId), math.max(timeout, 1), diagnostic:gsub("\n", " | ")
    ))
    return "Lokasi belum terverifikasi", diagnostic
end

function SendEventWebhook(eventData, rawText, eventContext)
    local url = (WEBHOOK_EVENT ~= "") and WEBHOOK_EVENT or WEBHOOK_URL
    if url == "" then return end

    local embedDescription = eventData.description
    if eventData.isStrongerSkyWinds then
        embedDescription = GetVoyageWindDescription("Stronger Sky Winds") or eventData.description
    elseif eventData.isSkyWinds then
        embedDescription = GetVoyageWindDescription("Sky Winds") or eventData.description
    elseif eventData.isVoyage and rawText and rawText ~= "" then
        embedDescription = rawText
    elseif eventData.isAnomalyFound and eventData.useRawText and rawText and rawText ~= "" then
        embedDescription = rawText
    end

    local eventFields = {
        { name = SEP .. " Server",  value = SERVER_NAME,              inline = true },
        { name = SEP .. " Total Player", value = "**" .. tostring(#Players:GetPlayers()) .. "** orang", inline = true },
    }

    if eventData.isAnomalySpawn then
        -- Scanner lokasi V8 berjalan terpisah dari deteksi event. Jika pembacaan
        -- Opening Rift/XYZ mengalami error, jangan sampai webhook event ikut hilang.
        local scanOk, islandName, locationDiagnostic, tearPosition, positionSource =
            pcall(GetAnomalyTearIsland, ANOMALY_LOCATION_TIMEOUT, eventContext)
        if not scanOk then
            warn("[MBG Anomaly Tear] Scanner lokasi gagal; webhook tetap dikirim tanpa XYZ: " .. tostring(islandName))
            islandName = "Lokasi belum terverifikasi"
            locationDiagnostic = tostring(islandName)
            tearPosition = nil
            positionSource = nil
        end
        if typeof(tearPosition) == "Vector3" and islandName ~= "Lokasi belum terverifikasi" then
            embedDescription = "Ada Anomaly Tear baru muncul di **" .. islandName .. "**, gas cari"
        else
            embedDescription = "Ada Anomaly Tear baru muncul, tetapi lokasinya belum terverifikasi"
        end

        -- Tampilan sederhana: lokasi, XYZ dalam satu baris, dan server.
        -- Diagnostik serta label sumber koordinat tidak ditampilkan di Discord.
        local hasValidXYZ = typeof(tearPosition) == "Vector3"
            and IsFiniteCoordinate(tearPosition.X)
            and IsFiniteCoordinate(tearPosition.Y)
            and IsFiniteCoordinate(tearPosition.Z)
        local xyzText = hasValidXYZ
            and string.format(
                "```X: %.2f  |  Y: %.2f  |  Z: %.2f```",
                tearPosition.X, tearPosition.Y, tearPosition.Z
            )
            or "**Koordinat belum berhasil dibaca**"

        eventFields = {
            { name = "📍 LOKASI", value = "**" .. islandName .. "**", inline = false },
            { name = "🧭 KOORDINAT XYZ", value = xyzText, inline = false },
            { name = "🌐 SERVER", value = "**" .. SERVER_NAME .. "**", inline = false },
        }
    elseif eventData.isAnomalyFound then
        -- Notifikasi claim memakai teks asli agar username penemu tetap terlihat.
        eventFields = {}
    else
        table.insert(eventFields, { name = SEP .. " Berakhir Pada", value = "<t:" .. tostring(os.time() + 3600) .. ":R>", inline = true })
    end

    -- Patokan waktu = saat script pertama kali menemukan event.
    local eventStartTime = os.time()
    local endTime = eventStartTime + (60 * 60)

    local isCharybdis = (eventData.title == "🌪️ Charybdis Boss Dimulai!")
    local contentText = nil
    if isCharybdis then
        contentText = "AYO SIKAT GENGZzZz <@&" .. ROLE_NELAYAN_ID .. ">"
    end

    PostWebhook(url, {
        username   = "M B G Event",
        avatar_url = WEBHOOK_AVATAR,
        content    = contentText,
        embeds     = { BuildEmbed(
            eventData.title,
            embedDescription,
            eventData.color,
            eventFields,
            nil,
            eventData.thumbUrl,
            "M B G Event Monitor",
            { name = EMOJI_EVENTTAG .. " Event Hunt Alert", icon_url = WEBHOOK_AVATAR ~= "" and WEBHOOK_AVATAR or nil }
        )},
    })

    if eventData.isElemental or eventData.isVoyage then
        ScheduleEventEndNotification(eventData, eventStartTime)
    end
end

-- ============================================================
--  AFK / IDLE WEBHOOK SENDER
--  Dikirim ke webhook JOIN/LEAVE (WEBHOOK_URL) saat player gak
--  ada kenaikan Caught selama AFK_THRESHOLD_SECONDS (10 menit).
-- ============================================================

function FormatCaughtNumber(value)
    local number = tonumber(value)
    if number == nil then
        return tostring(value or "Tidak terbaca")
    end

    local integerText = tostring(math.floor(number))
    local reversed = string.reverse(integerText)
    local grouped = string.reverse((reversed:gsub("(%d%d%d)", "%1.")))
    if string.sub(grouped, 1, 1) == "." then
        grouped = string.sub(grouped, 2)
    end
    if number >= 1000000 then
        return grouped .. " (M)"
    elseif number >= 1000 then
        return grouped .. " (K)"
    end
    return grouped
end

function SendAfkWebhook(pName, mentionStr, avatarUrl, caughtValue)
    SendWebhook(EMOJI_AFK .. " Player AFK Terdeteksi", "Jumlah Caught tidak bertambah selama **10 menit**.", TierColors.AFK, {
        { name = SEP .. " Username",     value = "**" .. pName .. "**", inline = true },
        { name = SEP .. " Total Caught", value = "**" .. FormatCaughtNumber(caughtValue) .. "**", inline = true },
        { name = SEP .. " Status",       value = "Tidak ada kenaikan Caught selama **10 menit**", inline = false },
    }, nil, avatarUrl, mentionStr, "afk")
end

function SendFishingResumedWebhook(pName, mentionStr, avatarUrl, caughtValue)
    SendWebhook("🎣 Player Kembali Memancing", "Cihuyyy caught kembali bertambah, avatar si bro terdeteksi memancing lagi.", TierColors.Join, {
        { name = SEP .. " Username",     value = "**" .. pName .. "**", inline = true },
        { name = SEP .. " Total Caught", value = "**" .. FormatCaughtNumber(caughtValue) .. "**", inline = true },
    }, nil, avatarUrl, mentionStr, "join")
end

-- ============================================================
--  EVENT DETECTION
--  Mekanisme dasar mengikuti Heaven.lua yang sudah terbukti terbaca:
--  TextLabel/TextButton -> ProcessEventText -> edge trigger OFF -> ON.
--  Bedanya, MBG tetap memakai filter khusus Elemental supaya Storm Weather
--  tidak dianggap sebagai Storm Elemental.
-- ============================================================

-- Weak-key maps prevent old GUI instances from being retained after they are destroyed.
_hookedLabels = setmetatable({}, { __mode = "k" })
LabelEventState = setmetatable({}, { __mode = "k" })
_hookedVisibilityAncestors = setmetatable({}, { __mode = "k" })
_eventMonitorStarted = false

function MatchEventText(lower, evData)
    -- Sky Winds dan Stronger Sky Winds adalah dua event berbeda.
    -- Cegah trigger umum "sky winds" menangkap nama Stronger Sky Winds.
    if evData.isSkyWinds and lower:find("stronger sky winds", 1, true) then
        return false
    end

    -- Trigger eksplisit dari EventHuntData.
    -- Untuk event Elemental, semua trigger aktif di DB mengandung "elemental",
    -- sehingga kata "storm" saja tidak pernah cukup untuk memicu webhook.
    for _, trigger in ipairs(evData.textTriggers) do
        if lower:find(trigger, 1, true) then
            if not evData.isElemental or lower:find("elemental", 1, true) then
                return true
            end
        end
    end

    -- Fallback seperti pola Heaven, tetapi dipersempit untuk Elemental.
    -- Ini menjaga toleransi terhadap perubahan kecil pada kalimat GUI tanpa
    -- membuka false-positive dari Storm Weather / cuaca biasa.
    if evData.isElemental then
        local eventName = nil
        local titleLower = evData.title:lower()

        if titleLower:find("storm", 1, true) then
            eventName = "storm"
        elseif titleLower:find("blizzard", 1, true) then
            eventName = "blizzard"
        elseif titleLower:find("volcano", 1, true) then
            eventName = "volcano"
        end

        if eventName
            and lower:find(eventName, 1, true)
            and lower:find("elemental", 1, true) then
            return true
        end
    end

    return false
end

-- Dipisah menjadi helper kecil agar compiler Potassium tidak menumpuk
-- terlalu banyak register lokal dalam ProcessEventText.
function GetLabelEventState(label)
    local state = LabelEventState[label]
    if state == nil then
        state = {}
        LabelEventState[label] = state
    end
    return state
end

function DispatchMatchedEvent(evData, text)
    -- Charybdis tidak memakai cooldown; event lain tetap mengikuti cooldown.
    local isCharybdis = evData.title:lower():find("charybdis", 1, true) ~= nil
    local now = os.time()
    local cooldownSeconds = tonumber(evData.customCooldown) or EVENT_COOLDOWN_SECONDS

    if not isCharybdis and (now - (EventCooldown[evData.title] or 0)) < cooldownSeconds then
        return
    end

    if not isCharybdis then
        EventCooldown[evData.title] = now
    end

    if evData.isAnomalySpawn then
        AnomalySpawnEventSequence += 1
        local eventContext = {
            id = AnomalySpawnEventSequence,
            detectedAt = os.clock(),
        }
        task.spawn(function()
            SendEventWebhook(evData, text, eventContext)
        end)
    else
        SendEventWebhook(evData, text)
    end
end

function ProcessEventText(text, label)
    if not SCRIPT_ACTIVE or not EVENT_NOTIF_ENABLED then return end
    if not text or text == "" then return end

    local lower = text:lower()
    local state = GetLabelEventState(label)

    for _, evData in ipairs(EventHuntData) do
        local matched = MatchEventText(lower, evData)
        local wasMatched = state[evData.title] or false
        state[evData.title] = matched

        -- Hanya transisi OFF -> ON yang boleh mengirim webhook.
        if matched and not wasMatched then
            if evData.isAnomalySpawn then
                PrintAnomalyTearStreamingSnapshot("spawn-notification-detected")
            end
            DispatchMatchedEvent(evData, text)
        end
    end
end

function HookLabel(label, baselineOnly)
    if _hookedLabels[label] then return end
    _hookedLabels[label] = true

    if baselineOnly then
        -- Saat execute, event yang sudah aktif dianggap kondisi awal.
        -- Tidak mengirim ON webhook dan tidak membuat scheduler baru.
        local lower = (label.Text or ""):lower()
        local state = {}
        LabelEventState[label] = state
        for _, evData in ipairs(EventHuntData) do
            state[evData.title] = MatchEventText(lower, evData)
        end
    else
        -- Label baru setelah monitor aktif diproses langsung, mengikuti Heaven.
        ProcessEventText(label.Text, label)
    end

    label:GetPropertyChangedSignal("Text"):Connect(function()
        ProcessEventText(label.Text, label)
    end)

    label.AncestryChanged:Connect(function(_, parent)
        if not parent then
            LabelEventState[label] = nil
        end
    end)
end

function StartEventMonitor()
    task.spawn(function()
        local pg = Players.LocalPlayer:WaitForChild("PlayerGui", 30)
        if not pg then return end

        -- Label yang sudah ada saat execute hanya dijadikan baseline.
        for _, v in ipairs(pg:GetDescendants()) do
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                HookLabel(v, true)
            end
        end

        -- Label yang muncul setelah monitor aktif langsung diproses seperti Heaven.
        pg.DescendantAdded:Connect(function(v)
            if v:IsA("TextLabel") or v:IsA("TextButton") then
                task.wait(0)
                HookLabel(v, false)
            end
        end)
    end)
end

-- ============================================================
--  CHAT PARSING & DETECTION
-- ============================================================

function ParseChat(rawMsg)
    if not rawMsg then return nil end

    -- Bersihkan RichText/tag dan prefix [Server] tanpa mengubah isi nama/ikan.
    local msg = StripTags(tostring(rawMsg))
    msg = string.gsub(msg, "^%[Server%]:%s*", "")
    msg = Trim(msg)
    if msg == "" then return nil end

    -- ========================================================
    -- PARSER UTAMA (format lama)
    -- Dipertahankan lebih dulu agar format yang selama ini sudah
    -- terbaca tetap diproses dengan cara yang sama.
    -- ========================================================
    local playerName, fishFull, weight = string.match(
        msg,
        "^(.-) obtained an? (.-) %(([%d%.%a]+ ?kg)%)"
    )

    if not playerName then
        playerName, fishFull = string.match(msg, "^(.-) obtained an? (.+)")
        weight = "N/A"
    end

    -- ========================================================
    -- FALLBACK PARSER
    -- Dipakai kalau format chat sedikit berbeda (huruf besar/kecil,
    -- spasi, tag, atau bagian berat tidak persis seperti parser lama).
    -- ========================================================
    if not playerName or not fishFull then
        local lowerMsg = string.lower(msg)
        local obtainedStart, obtainedEnd = string.find(lowerMsg, " obtained ", 1, true)

        if obtainedStart and obtainedEnd then
            playerName = Trim(string.sub(msg, 1, obtainedStart - 1))
            local rest = Trim(string.sub(msg, obtainedEnd + 1))

            -- Hapus artikel "a" / "an" di depan nama ikan.
            rest = string.gsub(rest, "^[Aa][Nn]%s+", "", 1)
            rest = string.gsub(rest, "^[Aa]%s+", "", 1)

            -- Ambil berat bila ada: (200kg), (15 kg), (12.5kg), dll.
            local parsedWeight
            local fishPart, w = string.match(rest, "^(.-)%s+%(([%d%.]+%s*[kK][gG])%)")
            if fishPart and w then
                fishFull = Trim(fishPart)
                parsedWeight = Trim(w)
            else
                fishFull = rest
                parsedWeight = "N/A"
            end

            weight = parsedWeight
        end
    end

    if not playerName or not fishFull then return nil end

    playerName = playerName:match("%[%a+%]:%s*(.+)") or playerName
    playerName = Trim(playerName)
    weight     = weight and Trim(weight) or "N/A"

    -- Buang bagian peluang yang bukan bagian nama ikan.
    fishFull = fishFull:match("^(.-)%s+with a 1 in") or fishFull

    -- Buang tanda baca penutup dari pesan.
    fishFull = fishFull:match("^(.-)%s*[!%.]?$") or fishFull
    fishFull = Trim(fishFull)

    if playerName == "" or fishFull == "" then return nil end

    return {
        player = playerName,
        fish   = fishFull,
        weight = weight,
    }
end

CLOUDINARY_CLOUD_NAME = "pd5qqwr4"
CLOUDINARY_WATERMARK_ID = "D3770010-C528-4FA2-B72B-98C0D25646B5"

function Base64EncodeUrl(url)
    local ok, result = pcall(function()
        if syn and syn.crypt and syn.crypt.base64 and syn.crypt.base64.encode then
            return syn.crypt.base64.encode(url)
        end
        if crypt and crypt.base64 and crypt.base64encode then
            return crypt.base64encode(url)
        end
        if base64 and base64.encode then
            return base64.encode(url)
        end
        error("Base64 encoder unavailable")
    end)
    return ok and result or nil
end

function GetRobloxAvatarUrlById(userId)
    if not userId then return nil end

    local ok, body = pcall(function()
        return game:HttpGet(
            "https://thumbnails.roblox.com/v1/users/avatar-headshot"
            .. "?userIds=" .. tostring(userId)
            .. "&size=420x420&format=Png&isCircular=false"
        )
    end)
    if not ok then return nil end

    local decodedOk, data = pcall(function()
        return HttpService:JSONDecode(body)
    end)
    if not decodedOk or not data or not data.data or not data.data[1] then return nil end
    if data.data[1].state ~= "Completed" then return nil end

    return data.data[1].imageUrl
end

-- ============================================================
--  FISH IMAGE -> MBG WATERMARK (DYNAMIC CLOUDINARY)
--  Foto ikan TIDAK di-upload ke Cloudinary.
--  Roblox thumbnail dipakai sebagai sumber remote, lalu Cloudinary
--  mengambilnya via l_fetch dan menaruhnya di atas watermark MBG.
--  Hasilnya hanya berupa URL transformasi.
-- ============================================================

function GetRobloxFishImageUrl(baseName)
    if not baseName or baseName == "" then return nil end

    local entry = GetAutoEntry(baseName)
    local icon = entry and entry.Icon
    if not icon or icon == "" then return nil end

    local assetId = tostring(icon):match("%d+")
    if not assetId then return nil end

    local requestFunc = (syn and syn.request)
        or (http and http.request)
        or http_request
        or (fluxus and fluxus.request)
        or request

    if not requestFunc then
        return nil
    end

    local ok, response = pcall(function()
        return requestFunc({
            Url = "https://thumbnails.roblox.com/v1/assets?assetIds=" .. assetId
                .. "&size=420x420&format=Png&isCircular=false",
            Method = "GET",
            Headers = { ["Content-Type"] = "application/json" },
        })
    end)

    if not ok or type(response) ~= "table" then
        return nil
    end

    local raw = response.Body or response.body
    if not raw or raw == "" then return nil end

    local ok2, decoded = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not ok2 or type(decoded) ~= "table" or type(decoded.data) ~= "table" then
        return nil
    end

    local first = decoded.data[1]
    local imageUrl = first and first.imageUrl or nil
    if imageUrl and imageUrl ~= "" then
        entry.ImageURL = imageUrl
        return imageUrl
    end

    return nil
end

GetFishCompositeImageURL = function(baseName)
    if not baseName or baseName == "" then return nil end

    -- Cache hanya URL transformasi di memory script. Tidak ada upload file ikan.
    if FishCompositeCache[baseName] then
        return FishCompositeCache[baseName]
    end

    local fishUrl = GetRobloxFishImageUrl(baseName)
        or GetAutoFishImageURL(baseName)
    if not fishUrl then
        return nil
    end

    local encodedFish = Base64EncodeUrl(fishUrl)
    if not encodedFish then
        warn("[M B G Fish] Base64 encoder tidak tersedia, fallback ke foto ikan Roblox.")
        return fishUrl
    end

    -- Watermark MBG = BASE/BACKGROUND
    -- Foto ikan Roblox = OVERLAY/FRONT
    -- Jadi hasil akhirnya: watermark di belakang, foto ikan di atasnya.
    local cloudinaryUrl = "https://res.cloudinary.com/" .. CLOUDINARY_CLOUD_NAME
        .. "/image/upload/c_fill,w_420,h_420"
        .. "/l_fetch:" .. encodedFish
        .. "/c_fit,w_360,h_360/fl_layer_apply,g_center"
        .. "/" .. CLOUDINARY_WATERMARK_ID

    FishCompositeCache[baseName] = cloudinaryUrl
    return cloudinaryUrl
end

function GetAvatarUrlById(userId)
    local avatarUrl = GetRobloxAvatarUrlById(userId)
    if not avatarUrl then return nil end

    -- Cloudinary: watermark menjadi BASE/BACKGROUND, avatar Roblox menjadi OVERLAY/FRONT.
    -- Jadi urutannya: watermark di belakang -> avatar Roblox di depan.
    -- Ini hanya dynamic fetch/transform; tidak meng-upload file avatar baru ke Cloudinary.
    local encodedAvatar = Base64EncodeUrl(avatarUrl)
    if not encodedAvatar then
        warn("[M B G Avatar] Base64 encoder tidak tersedia, fallback ke avatar Roblox.")
        return avatarUrl
    end

    local cloudinaryUrl = "https://res.cloudinary.com/" .. CLOUDINARY_CLOUD_NAME
        .. "/image/upload/c_fill,w_420,h_420"
        .. "/l_fetch:" .. encodedAvatar
        .. "/c_fill,w_420,h_420/fl_layer_apply"
        .. "/" .. CLOUDINARY_WATERMARK_ID

    return cloudinaryUrl
end

-- ============================================================
--  AFK / IDLE MONITOR LOOP
--  Scan berkala tiap AFK_CHECK_INTERVAL detik: kalau ada player
--  yang udah >= AFK_THRESHOLD_SECONDS gak pernah keluar catch-nya
--  (lastCatchTime), kirim notif SEKALI ke webhook join/leave.
--  Notif reset lagi (afkNotified = false) begitu player itu catch lagi.
-- ============================================================

function GetCaughtStat(player)
    if not player then return nil end
    local names = { "FishCaught", "fishCaught", "Fish Caught", "Caught", "caught" }
    local candidates = {}
    local function addFrom(container, recursive)
        if not container then return end
        local stat = recursive and FindValueRecursive(container, names) or FindValueByName(container, names)
        if stat then
            local ok, value = pcall(function() return tonumber(stat.Value) end)
            if ok and value ~= nil then
                -- Jangan menganggap nilai 0 dari satu sumber sebagai nilai final
                -- jika sumber statistik lain memiliki jumlah tangkapan yang lebih besar.
                table.insert(candidates, { stat = stat, value = value })
            end
        end
    end

    local statistics = player:FindFirstChild("Statistics")
    addFrom(statistics, false)
    addFrom(statistics, true)
    local ls = player:FindFirstChild("leaderstats")
    addFrom(ls, false)
    addFrom(player, true)
    local folder = Workspace:FindFirstChild(player.Name)
    addFrom(folder, false)
    addFrom(folder, true)

    local best, bestValue
    for _, candidate in ipairs(candidates) do
        if bestValue == nil or candidate.value > bestValue then
            best, bestValue = candidate.stat, candidate.value
        end
    end
    return best
end

function ReadCaughtValueWithRetry(player, attempts, interval)
    attempts = attempts or 12
    interval = interval or 0.75
    for i = 1, attempts do
        if not SCRIPT_ACTIVE or not player or not player.Parent then return nil, nil end
        local stat = GetCaughtStat(player)
        if stat then
            local ok, value = pcall(function() return tonumber(stat.Value) end)
            if ok and value ~= nil then return value, stat end
        end
        if i < attempts then task.wait(interval) end
    end
    return nil, nil
end

function StartAfkMonitor()
    task.spawn(function()
        while SCRIPT_ACTIVE do
            task.wait(AFK_CHECK_INTERVAL)
            if not SCRIPT_ACTIVE then break end

            local now = os.time()
            for _, player in ipairs(Players:GetPlayers()) do
                local uid = player.UserId
                local stats = PlayerStats[uid]
                if stats then
                    stats.name = player.Name
                    local caughtStat = GetCaughtStat(player)
                    if caughtStat then
                        local ok, currentCaught = pcall(function() return tonumber(caughtStat.Value) end)
                        if ok and currentCaught ~= nil then
                            local previousCaught = stats.lastCaughtValue
                            if previousCaught == nil then
                                -- Baru berhasil membaca stat: mulai hitung idle dari waktu ini.
                                stats.lastCaughtValue = currentCaught
                                stats.lastCatchTime = now
                                stats.caughtStatAvailable = true
                            else
                                if currentCaught > previousCaught then
                                    local wasAfk = stats.afkNotified == true
                                    stats.lastCatchTime = now
                                    stats.afkNotified = false
                                    if wasAfk then
                                        local pName = player.Name or stats.name or "Unknown"
                                        local avatarUrl = AvatarCache[uid] or GetAvatarUrlById(uid)
                                        SendFishingResumedWebhook(pName, GetMention(pName), avatarUrl, tostring(math.floor(currentCaught)))
                                    end
                                end
                                stats.lastCaughtValue = currentCaught
                                stats.caughtStatAvailable = true
                            end
                        end
                    end

                    -- Hanya kirim AFK jika statistik Caught berhasil dibaca.
                    -- Jika stat tidak tersedia, hindari false-positive dari deteksi chat lama.
                    local baseline = stats.lastCatchTime or stats.joinTime or now
                    if stats.caughtStatAvailable and not stats.afkNotified
                        and (now - baseline) >= AFK_THRESHOLD_SECONDS then
                        -- Baca semula Total Caught tepat sebelum webhook AFK dikirim,
                        -- agar tidak memakai snapshot lama dari siklus AFK sebelumnya.
                        local freshCaught = ReadCaughtValueWithRetry(player, 4, 0.25)
                        if freshCaught ~= nil then
                            stats.lastCaughtValue = freshCaught
                        end

                        stats.afkNotified = true
                        local pName = player.Name or stats.name or "Unknown"
                        local avatarUrl = AvatarCache[uid] or GetAvatarUrlById(player)
                        local mentionStr = GetMention(pName)
                        local caughtForWebhook = freshCaught or stats.lastCaughtValue
                        SendAfkWebhook(pName, mentionStr, avatarUrl, tostring(math.floor(caughtForWebhook)))
                    end
                end
            end
        end
    end)
end

function CheckAndSend(rawMsg)
    if not SCRIPT_ACTIVE then return end
    if not string.find(string.lower(rawMsg), "obtained") then return end

    local data = ParseChat(rawMsg)
    if not data then return end

    local targetPlayer = FindPlayer(data.player)
    local uid = (targetPlayer and targetPlayer.UserId)
             or PlayerNameToId[string.lower(data.player)]
    local avatarUrl = GetAvatarUrlById(uid)

    local legendaryBase = FindLegendaryCrystal(data.fish)
    if legendaryBase then
        local imageUrl = GetFishImageURL(legendaryBase) or (FishImageCache[legendaryBase] and (PROXY .. "/asset/" .. FishImageCache[legendaryBase]))
        SendFishWebhook(EMOJI_LEGENDARY .. " Crystalized Legendary!", "", TierColors.Legendary, {
            { name = SEP .. " Pemain", value = "**" .. GetVerifiedName(data.player) .. "**", inline = true },
            { name = SEP .. " Item",   value = "**" .. data.fish .. "**",   inline = true },
            { name = SEP .. " Berat",  value = "**" .. data.weight .. "**", inline = true },
        }, nil, imageUrl, nil, "secret")
        return
    end

    -- Mythic tier (Shiny Hammerhead Shark, Cosmic Hammerhead Shark, Cosmic Blobfish) -- embed merah polos, dicek SEBELUM
    -- Ruby & Secret biar gak ketimpa deteksi lain.
    local mythicBase = FindMythicFish(data.fish)
    if mythicBase then
        local imageUrl = GetFishImageURL(mythicBase) or (FishImageCache[mythicBase] and (PROXY .. "/asset/" .. FishImageCache[mythicBase]))
        SendFishWebhook(EMOJI_NOTIF .. " Mythic Fish Detected!", "", TierColors.Mitos, {
            { name = SEP .. " Pemain", value = "**" .. GetVerifiedName(data.player) .. "**", inline = true },
            { name = SEP .. " Ikan",   value = "**" .. data.fish .. "**",   inline = true },
            { name = SEP .. " Berat",  value = "**" .. data.weight .. "**", inline = true },
        }, nil, imageUrl, GetMention(data.player), "secret")
        return
    end

    local rubyBase = FindRuby(data.fish)
    if rubyBase then
        local imageUrl = GetFishImageURL(rubyBase) or (FishImageCache[rubyBase] and (PROXY .. "/asset/" .. FishImageCache[rubyBase]))
        SendFishWebhook(EMOJI_RUBY .. " Ruby Gemstone!", "", TierColors.Ruby, {
            { name = SEP .. " Pemain", value = "**" .. GetVerifiedName(data.player) .. "**", inline = true },
            { name = SEP .. " Item",   value = "**" .. data.fish .. "**",   inline = true },
            { name = SEP .. " Berat",  value = "**" .. data.weight .. "**", inline = true },
        }, nil, imageUrl, nil, "secret")
        return
    end

    local baseName, mutasi = FindSecretFish(data.fish)
    if baseName then
        local imageUrl = GetFishImageURL(baseName) or (FishImageCache[baseName] and (PROXY .. "/asset/" .. FishImageCache[baseName]))
        local isForgotten = IsManualForgotten(baseName) or IsAutoForgotten(baseName)
        if uid and PlayerStats[uid] then
            PlayerStats[uid].secretList[baseName] = (PlayerStats[uid].secretList[baseName] or 0) + 1
        end
        local chanceInfo  = GetFishChance(baseName)
        local mutasiField = mutasi and (EMOJI_MUTASI .. " *" .. FormatMutationLabel(mutasi) .. "*") or "—"
        local fields = {
            { name = SEP .. " Pemain", value = "**" .. GetVerifiedName(data.player) .. "**", inline = true },
            { name = SEP .. " Server", value = SERVER_NAME,                                  inline = true },
            { name = SEP .. " Ikan",   value = "**" .. data.fish .. "**",                    inline = true },
            { name = SEP .. " Berat",  value = "**" .. data.weight .. "**",                  inline = true },
            { name = SEP .. " Mutasi", value = mutasiField,                                   inline = true },
            { name = SEP .. " Chance", value = chanceInfo,                                    inline = true },
        }
        if isForgotten then
            SendFishWebhook(EMOJI_FORGOTTEN .. " Forgotten Tier Detected!", "", TierColors.Forgotten, fields, nil, imageUrl, GetMention(data.player), "forgotten")
        else
            SendFishWebhook(EMOJI_NOTIF .. " Secret Fish Detected!", "", TierColors.Secret, fields, nil, imageUrl, GetMention(data.player), "secret")
        end
        return
    end

    -- Mutasi (di luar secret fish) dikirim ke webhook mutasi sendiri, tanpa mention.
    local mutasiDetected = FindMutasi(data.fish)
    if not mutasiDetected then return end

    if uid and PlayerStats[uid] then
        PlayerStats[uid].mutasiCount = (PlayerStats[uid].mutasiCount or 0) + 1
    end

    SendMutasiWebhook(
        EMOJI_MUTASI .. " Mutasi Terdeteksi!", "", TierColors.Mutasi,
        {
            { name = SEP .. " Pemain", value = "**" .. GetVerifiedName(data.player) .. "**",            inline = true },
            { name = SEP .. " Ikan",   value = "**" .. data.fish .. "**",              inline = true },
            { name = SEP .. " Berat",  value = "**" .. data.weight .. "**",            inline = true },
            { name = SEP .. " Mutasi", value = EMOJI_MUTASI .. " " .. FormatMutationLabel(mutasiDetected),  inline = true },
        },
        nil, avatarUrl, nil, "mutasi"
    )
end

-- ============================================================
--  BACKPACK MONITOR
-- ============================================================

function WatchBackpack(bp)
    bp.ChildAdded:Connect(function(item)
        task.wait(0.1)
        local baseName = FindSecretFish(item.Name)
        if baseName and not GetFishImageURL(baseName) and not FishImageCache[baseName] then
            local imgId = GetFishImageId(item)
            if imgId then FishImageCache[baseName] = imgId end
        end
    end)
end

function WatchForFish(player)
    local bp = player:FindFirstChild("Backpack")
    if bp then WatchBackpack(bp) end
    player.CharacterAdded:Connect(function()
        local newBp = player:WaitForChild("Backpack", 15)
        if newBp then WatchBackpack(newBp) end
    end)
end

-- ============================================================
--  HOOK CHAT
-- ============================================================

function HookChat()
    -- Queue khusus command !mbg supaya kalau beberapa orang mengetik hampir
    -- bersamaan, request Check Player tidak ditembak ke webhook secara serentak.
    -- Ini juga mencegah satu pesan yang terbaca lewat TextChatService + Legacy
    -- Chat terkirim dua kali.
    local checkQueue = {}
    local checkQueueRunning = false
    local lastCommandByUser = {}

    local function QueuePlayerCheck(senderUserId)
        if not SCRIPT_ACTIVE then return end

        senderUserId = tonumber(senderUserId) or 0
        local now = os.clock()

        -- TextChatService dan Legacy Chat kadang sama-sama menerima pesan yang
        -- sama. Abaikan duplicate dari pengirim yang sama dalam 1 detik.
        if senderUserId ~= 0 and lastCommandByUser[senderUserId]
            and (now - lastCommandByUser[senderUserId]) < 1 then
            return
        end
        if senderUserId ~= 0 then
            lastCommandByUser[senderUserId] = now
        end

        table.insert(checkQueue, true)
        if checkQueueRunning then return end
        checkQueueRunning = true

        task.spawn(function()
            while #checkQueue > 0 do
                table.remove(checkQueue, 1)
                if SCRIPT_ACTIVE then
                    SendPlayerCheckWebhook()
                end
                -- Beri jarak antar request agar beberapa !mbg tidak
                -- menghantam webhook dalam waktu yang sama.
                if #checkQueue > 0 then
                    task.wait(0.6)
                end
            end
            checkQueueRunning = false
        end)
    end

    local function IsCheckPlayerCommand(text)
        if not text then return false end
        text = tostring(text)
        -- Hilangkan RichText/tag yang mungkin ikut terbawa dari chat.
        text = text:gsub("<[^>]+>", "")
        text = Trim(string.lower(text))
        return text == "!mbg"
    end

    if TextChatService then
        TextChatService.MessageReceived:Connect(function(msg)
            if not msg then return end

            local text = tostring(msg.Text or "")
            if text == "" then return end

            -- Jangan lagi bergantung pada TextSource == nil. Pesan chat pemain
            -- tetap diproses untuk command, sedangkan CheckAndSend() hanya
            -- dijalankan untuk pesan yang memang berisi hasil catch.
            CheckAndSend(text)

            if IsCheckPlayerCommand(text) and SCRIPT_ACTIVE then
                local senderUserId = msg.TextSource and msg.TextSource.UserId or 0
                QueuePlayerCheck(senderUserId)
            end
        end)
    end

    local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
    if chatEvents then
        local onMessage = chatEvents:FindFirstChild("OnMessageDoneFiltering")
        if onMessage then
            onMessage.OnClientEvent:Connect(function(d)
                if not (d and d.Message) then return end

                local text = tostring(d.Message)
                if text == "" then return end

                -- Legacy Chat tetap menjadi fallback untuk detector catch.
                local lowerMsg = string.lower(text)
                if string.find(lowerMsg, "%[server%]") or string.find(lowerMsg, "obtained") then
                    CheckAndSend(text)
                end

                if IsCheckPlayerCommand(text) and SCRIPT_ACTIVE then
                    -- Legacy event tidak selalu menyediakan UserId pengirim,
                    -- jadi gunakan nama/isi pesan sebagai fallback dedupe.
                    QueuePlayerCheck(0)
                end
            end)
        end
    end
end

-- ============================================================
--  ELEMENTAL BALANCER MONITOR
--  Membaca Counters > Fire/Frozen/Storm > PressurePlates
--  lalu mengirim webhook saat status BALANCE/UNBALANCED berubah.
-- ============================================================

BALANCE_CHECK_INTERVAL = 107
_lastBalanceState = nil

function GetCountersFolder()
    local islands = Workspace:FindFirstChild("Islands")
    if not islands then return nil end

    local throneRoom = islands:FindFirstChild("Throne Room")
    if not throneRoom then return nil end

    local throneFishing = throneRoom:FindFirstChild("ThroneRoomFishing")
    if not throneFishing then return nil end

    return throneFishing:FindFirstChild("Counters")
end

function GetElementCounts()
    local counters = GetCountersFolder()
    if not counters then
        return nil
    end

    local counts = {}

    for _, element in ipairs({"Fire", "Frozen", "Storm"}) do
        local folder = counters:FindFirstChild(element)
        local plates = folder and folder:FindFirstChild("PressurePlates")

        if plates then
            counts[element] = tonumber(plates:GetAttribute("Players")) or 0
        else
            counts[element] = 0
        end
    end

    return counts
end

function GetElementPlayerNames(element)
    local counters = GetCountersFolder()
    if not counters then return "—" end

    local folder = counters:FindFirstChild(element)
    local plates = folder and folder:FindFirstChild("PressurePlates")
    if not plates then return "—" end

    local names = {}
    local seen = {}

    local function AddPlayer(player)
        if not player or seen[player.UserId] then return end
        seen[player.UserId] = true

        local displayName = tostring(player.DisplayName or "")
        if displayName == "" then
            displayName = tostring(player.Name or "Unknown")
        end

        table.insert(names, displayName)
    end

    local function GetCharacterRoot(player)
        local character = player and player.Character
        if not character then return nil end

        return character:FindFirstChild("HumanoidRootPart")
            or character.PrimaryPart
    end

    local function GetPlateCenterAndSize(plateModel)
        if not plateModel then return nil, nil end

        local ok, cf, size = pcall(function()
            if plateModel:IsA("Model") then
                return plateModel:GetBoundingBox()
            elseif plateModel:IsA("BasePart") then
                return plateModel.CFrame, plateModel.Size
            end

            return nil, nil
        end)

        if ok and cf and size then
            return cf, size
        end

        return nil, nil
    end

    local function IsPointInsideBox(cframe, size, point, padding)
        if not cframe or not size or not point then return false end

        padding = padding or Vector3.zero

        local half = (size / 2) + padding
        local localPos = cframe:PointToObjectSpace(point)

        return math.abs(localPos.X) <= half.X
            and math.abs(localPos.Y) <= half.Y
            and math.abs(localPos.Z) <= half.Z
    end

    local function FindNearestPlayers(plateCFrame, plateSize, limit)
        if not plateCFrame or not plateSize or limit <= 0 then return end

        local candidates = {}

        for _, player in ipairs(Players:GetPlayers()) do
            if not seen[player.UserId] then
                local root = GetCharacterRoot(player)

                if root then
                    local inside = IsPointInsideBox(
                        plateCFrame,
                        plateSize,
                        root.Position,
                        Vector3.new(12, 16, 12)
                    )

                    if inside then
                        AddPlayer(player)
                    else
                        -- Fallback proximity:
                        -- kalau root tidak tepat berada di box, ukur jaraknya
                        -- terhadap pusat plate.
                        local distance = (root.Position - plateCFrame.Position).Magnitude

                        table.insert(candidates, {
                            player = player,
                            distance = distance,
                        })
                    end
                end
            end
        end

        if #names >= limit then
            return
        end

        table.sort(candidates, function(a, b)
            return a.distance < b.distance
        end)

        for _, candidate in ipairs(candidates) do
            if #names >= limit then break end
            AddPlayer(candidate.player)
        end
    end

    local plateInfo = {}

    for _, plateModel in ipairs(plates:GetChildren()) do
        local cf, size = GetPlateCenterAndSize(plateModel)

        if cf and size then
            table.insert(plateInfo, {
                model = plateModel,
                cframe = cf,
                size = size,
            })
        end
    end

    local expected = tonumber(plates:GetAttribute("Players")) or 0

    -- Scan utama: posisi player terhadap masing-masing plate.
    for _, info in ipairs(plateInfo) do
        if expected > #names then
            FindNearestPlayers(
                info.cframe,
                info.size,
                expected - #names
            )
        end
    end

    -- Fallback kedua: overlap semua BasePart plate dengan area yang diperbesar.
    if expected > #names then
        local params = OverlapParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = {}

        for _, info in ipairs(plateInfo) do
            if expected <= #names then break end

            local paddedSize = info.size + Vector3.new(16, 20, 16)

            local ok, hits = pcall(function()
                return Workspace:GetPartBoundsInBox(
                    info.cframe,
                    paddedSize,
                    params
                )
            end)

            if ok and hits then
                for _, hitPart in ipairs(hits) do
                    if expected <= #names then break end

                    local current = hitPart

                    for _ = 1, 25 do
                        if not current then break end

                        local player = Players:GetPlayerFromCharacter(current)
                        if player then
                            AddPlayer(player)
                            break
                        end

                        current = current.Parent
                    end
                end
            end
        end
    end

    -- Retry untuk kasus replication/timing.
    if expected > #names then
        for _ = 1, 8 do
            if #names >= expected then break end

            task.wait(0.15)

            for _, info in ipairs(plateInfo) do
                if #names >= expected then break end

                FindNearestPlayers(
                    info.cframe,
                    info.size,
                    expected - #names
                )
            end
        end
    end

    if #names == 0 then
        return "—"
    end

    table.sort(names)
    return table.concat(names, ", ")
end

function SendElementalBalancerWebhook(isBalanced, fire, frozen, storm)
    local url = (WEBHOOK_BALANCER ~= "" and WEBHOOK_BALANCER)
        or ((WEBHOOK_EVENT ~= "") and WEBHOOK_EVENT or WEBHOOK_URL)

    if url == "" then
        warn("[BALANCER] Tidak ada webhook. Isi Webhook Elemental Balancer atau Webhook Event.")
        return
    end

    local stateText
    local title
    local color

    if isBalanced then
        stateText = "BALANCE"
        title = EMOJI_THUNDER .. " Elemental Balance !"
        color = 65280
    else
        stateText = "TIDAK SEIMBANG"
        title = " 🚫 TIDAK SEIMBANG 🚫 "
        color = 16711680
    end

    local formation = tostring(fire) .. "-" .. tostring(frozen) .. "-" .. tostring(storm)

    print(
        "[BALANCER] WEBHOOK -> "
        .. stateText
        .. " | Formasi "
        .. formation
    )

    PostWebhook(url, {
        username = "M B G Elemental Balancer",
        avatar_url = WEBHOOK_AVATAR,
        embeds = {
            BuildEmbed(
                title,
                "Status Elemental Balancer berubah.",
                color,
                {
                    {
                        name = SEP .. " Fire",
                        value = "**" .. tostring(fire) .. "** player (" .. GetElementPlayerNames("Fire") .. ")",
                        inline = true,
                    },
                    {
                        name = SEP .. " Frozen",
                        value = "**" .. tostring(frozen) .. "** player (" .. GetElementPlayerNames("Frozen") .. ")",
                        inline = true,
                    },
                    {
                        name = SEP .. " Storm",
                        value = "**" .. tostring(storm) .. "** player (" .. GetElementPlayerNames("Storm") .. ")",
                        inline = true,
                    },
                    {
                        name = SEP .. " Formasi",
                        value = "**" .. formation .. "**",
                        inline = true,
                    },
                    {
                        name = SEP .. " Status",
                        value = "**" .. stateText .. "**",
                        inline = true,
                    },
                    {
                        name = SEP .. " SERVER",
                        value = "**" .. SERVER_NAME .. "**",
                        inline = true,
                    },
                },
                nil,
                GetFishImageURL("OVERLORD HYDRA"),
                "M B G Elemental Balancer",
                nil,
                false
            ),
        },
    })
end

function StartElementalBalancerMonitor()
    task.spawn(function()
        while SCRIPT_ACTIVE do
            task.wait(BALANCE_CHECK_INTERVAL)

            if not SCRIPT_ACTIVE then
                break
            end

            local counts = GetElementCounts()

            if counts then
                local fire = counts.Fire or 0
                local frozen = counts.Frozen or 0
                local storm = counts.Storm or 0
                local total = fire + frozen + storm

                -- Jangan kirim status kosong 0-0-0.
                if total > 0 then
                    local isBalanced =
                        fire > 0
                        and fire == frozen
                        and frozen == storm

                    local stateNow = isBalanced and "balanced" or "unbalanced"

                    print(
                        "[BALANCER] Fire="
                        .. tostring(fire)
                        .. " Frozen="
                        .. tostring(frozen)
                        .. " Storm="
                        .. tostring(storm)
                        .. " -> "
                        .. stateNow
                    )

                    -- Kirim hanya saat kondisi berubah.
                    if stateNow ~= _lastBalanceState then
                        _lastBalanceState = stateNow
                        SendElementalBalancerWebhook(
                            isBalanced,
                            fire,
                            frozen,
                            storm
                        )
                    end
                end
            end
        end
    end)
end

-- ============================================================
--  START MONITORING
-- ============================================================

-- ============================================================
--  V8.6 ANOMALY TEAR: TEXT NOTIFICATION + STREAMING DIAGNOSTIC
--  Additive patch: tidak mengubah handler event/webhook fitur lain.
-- ============================================================

AnomalyTearTextNotifConnection = nil
AnomalyTearTextNotifStarted = false
AnomalyTearTextNotifLastSignature = ""
AnomalyTearTextNotifLastAt = 0

function AnomalyTearSerialize(value, depth, seen)
    depth = depth or 0
    seen = seen or {}
    if depth > 4 then return "<max-depth>" end
    local kind = typeof(value)
    if kind == "Vector3" then
        return string.format("Vector3(%.2f, %.2f, %.2f)", value.X, value.Y, value.Z)
    elseif kind == "CFrame" then
        local p = value.Position
        return string.format("CFrame(%.2f, %.2f, %.2f)", p.X, p.Y, p.Z)
    elseif kind == "Instance" then
        local ok, full = pcall(function() return value:GetFullName() end)
        return "Instance(" .. (ok and full or tostring(value.Name)) .. ")"
    elseif kind == "table" then
        if seen[value] then return "<cycle>" end
        seen[value] = true
        local parts, count = {}, 0
        for k, v in pairs(value) do
            count += 1
            if count > 40 then table.insert(parts, "..."); break end
            table.insert(parts, tostring(k) .. "=" .. AnomalyTearSerialize(v, depth + 1, seen))
        end
        seen[value] = nil
        return "{" .. table.concat(parts, ", ") .. "}"
    end
    return tostring(value)
end

function StartAnomalyTearTextNotificationMonitor()
    if AnomalyTearTextNotifStarted then return end
    AnomalyTearTextNotifStarted = true

    task.spawn(function()
        local packages = ReplicatedStorage:WaitForChild("Packages", 15)
        local netModule = packages and packages:FindFirstChild("Net")
        if not netModule or not netModule:IsA("ModuleScript") then
            warn("[MBG][AnomalyDiag] Packages.Net tidak ditemukan; TextNotification monitor tidak aktif")
            return
        end

        local okNet, Net = pcall(require, netModule)
        if not okNet or type(Net) ~= "table" or type(Net.RemoteEvent) ~= "function" then
            warn("[MBG][AnomalyDiag] Gagal mengakses Packages.Net.RemoteEvent")
            return
        end

        local okRemote, remote = pcall(function() return Net:RemoteEvent("TextNotification") end)
        if not okRemote or not remote then
            warn("[MBG][AnomalyDiag] RemoteEvent TextNotification tidak tersedia")
            return
        end

        local okConnect, connection = pcall(function()
            return remote.OnClientEvent:Connect(function(...)
                local args = {...}
                local payload = AnomalyTearSerialize(args)
                local lower = string.lower(payload)
                if lower:find("anomaly", 1, true)
                    or lower:find("tear", 1, true)
                    or lower:find("rift", 1, true) then
                    local now = os.clock()
                    local signature = payload
                    if signature ~= AnomalyTearTextNotifLastSignature or now - AnomalyTearTextNotifLastAt > 2 then
                        AnomalyTearTextNotifLastSignature = signature
                        AnomalyTearTextNotifLastAt = now
                        warn("[MBG][AnomalyDiag][TextNotification] " .. payload)
                    end
                end
            end)
        end)
        if okConnect then
            AnomalyTearTextNotifConnection = connection
            warn("[MBG][AnomalyDiag] TextNotification monitor aktif")
        else
            warn("[MBG][AnomalyDiag] Gagal memasang listener TextNotification: " .. tostring(connection))
        end
    end)
end

function PrintAnomalyTearStreamingSnapshot(reason)
    local taggedCount = 0
    local taggedSummary = {}
    local okTagged, tagged = pcall(function() return CollectionService:GetTagged("AnomalyTear") end)
    if okTagged and type(tagged) == "table" then
        taggedCount = #tagged
        for index, model in ipairs(tagged) do
            if index > 8 then table.insert(taggedSummary, "..."); break end
            local posText = "no-position"
            pcall(function()
                local rift = model:IsA("BasePart") and model or model:FindFirstChild("Rift", true)
                if rift and rift:IsA("BasePart") then
                    local p = rift.Position
                    posText = string.format("%.1f,%.1f,%.1f", p.X, p.Y, p.Z)
                elseif model:IsA("Model") then
                    local p = model:GetPivot().Position
                    posText = string.format("pivot %.1f,%.1f,%.1f", p.X, p.Y, p.Z)
                end
            end)
            table.insert(taggedSummary, tostring(model.Name) .. " @ " .. posText)
        end
    end
    local tears = FindAnomalyTearsFolder()
    local openings = FindAnomalyTearOpeningsFolder()
    local tearsCount, openingsCount = 0, 0
    if tears then pcall(function() tearsCount = #tears:GetDescendants() end) end
    if openings then pcall(function() openingsCount = #openings:GetDescendants() end) end
    warn(string.format(
        "[MBG][AnomalyDiag][Streaming] %s | StreamingEnabled=%s | tagged=%d | AnomalyTearsDesc=%d | OpeningsDesc=%d | taggedObjects=%s",
        tostring(reason or "snapshot"), tostring(Workspace.StreamingEnabled), taggedCount,
        tearsCount, openingsCount, table.concat(taggedSummary, " ; ")
    ))
end


function StartMonitoring()
    CacheSpawnLocations() -- scan folder "!!! SPAWN LOCATIONS" sekali di awal monitoring

    local allPlayers = Players:GetPlayers()
    local names      = {}
    for _, p in ipairs(allPlayers) do table.insert(names, p.Name) end

    -- Kirim dua notifikasi awal ke webhook masing-masing:
    -- Monitor Started memakai webhook Stats (fallback Join/Leave),
    -- sedangkan Check Player memakai webhook Check Player (fallback Stats lalu Join/Leave).
    SendMonitorStartedWebhook(allPlayers, names)
    SendPlayerCheckWebhook()

    HookChat()
    StartEventMonitor()
    StartAnomalyTearTextNotificationMonitor()
    PrintAnomalyTearStreamingSnapshot("monitor-start")
    StartElementalBalancerMonitor()
    StartAfkMonitor() -- mulai loop deteksi AFK (10 menit tanpa kenaikan Caught)

    -- Kirim ulang Check Player setiap 2 jam 15 menit selama monitor aktif.
    -- Session token mencegah loop lama hidup kembali setelah monitor dihentikan/dijalankan ulang.
    local checkPlayerSession = MONITOR_SESSION
    task.spawn(function()
        while SCRIPT_ACTIVE and MONITOR_SESSION == checkPlayerSession do
            task.wait(10800) -- 3 JAM
            if not SCRIPT_ACTIVE or MONITOR_SESSION ~= checkPlayerSession then
                break
            end
            SendPlayerCheckWebhook()
        end
    end)

    for _, p in ipairs(allPlayers) do
        WatchForFish(p)
        AvatarCache[p.UserId]                       = GetAvatarUrlById(p.UserId)
        PlayerStats[p.UserId]                       = { catchCount = 0, secretList = {}, joinTime = os.time(), name = p.Name, lastCatchTime = os.time(), afkNotified = false, lastCaughtValue = nil, caughtStatAvailable = false }
        PlayerNameToId[string.lower(p.Name)]        = p.UserId
        PlayerNameToId[string.lower(p.DisplayName)] = p.UserId
        BuildMentionCache(p.Name, p.DisplayName)
        task.spawn(function()
            local caughtValue = ReadCaughtValueWithRetry(p, 12, 0.75)
            local stats = PlayerStats[p.UserId]
            if stats and caughtValue ~= nil then
                stats.lastCaughtValue = caughtValue
                stats.lastCatchTime = os.time()
                stats.caughtStatAvailable = true
            end
        end)
    end

    Players.PlayerAdded:Connect(function(player)
        if not SCRIPT_ACTIVE then return end
        LeaveTimers[player.UserId] = nil
        PlayerStats[player.UserId] = { catchCount = 0, secretList = {}, joinTime = os.time(), name = player.Name, lastCatchTime = os.time(), afkNotified = false, lastCaughtValue = nil, caughtStatAvailable = false }
        PlayerNameToId[string.lower(player.Name)]        = player.UserId
        PlayerNameToId[string.lower(player.DisplayName)] = player.UserId
        BuildMentionCache(player.Name, player.DisplayName)
        task.spawn(function()
            task.wait(1)
            if not SCRIPT_ACTIVE then return end
            AvatarCache[player.UserId] = GetAvatarUrlById(player.UserId)
            -- Khusus webhook Join: tunggu sampai Caught awal yang positif terbaca,
            -- karena nilai 0 bisa muncul sementara data statistik belum selesai direplikasi.
            -- Tidak mengubah fungsi retry atau logika monitor AFK.
            local caughtValue = nil
            local joinRetryDeadline = os.clock() + 30
            while SCRIPT_ACTIVE and player and player.Parent and os.clock() < joinRetryDeadline do
                local caughtStat = GetCaughtStat(player)
                if caughtStat then
                    local ok, value = pcall(function()
                        return tonumber(caughtStat.Value)
                    end)
                    if ok and value ~= nil and value > 0 then
                        caughtValue = value
                        break
                    end
                end
                task.wait(0.75)
            end
            local caughtText = caughtValue ~= nil and FormatCaughtNumber(caughtValue) or "N/A (stat belum terbaca)"
            -- Simpan baseline awal supaya AFK dihitung dari perubahan setelah stat berhasil dibaca.
            if PlayerStats[player.UserId] and caughtValue ~= nil then
                PlayerStats[player.UserId].lastCaughtValue = caughtValue
                PlayerStats[player.UserId].lastCatchTime = os.time()
                PlayerStats[player.UserId].caughtStatAvailable = true
            end
            SendWebhook(EMOJI_JOIN .. " Player Joined Server", "welcam", TierColors.Join, {
                { name = SEP .. " Username",     value = "**" .. player.Name .. "**", inline = true },
                { name = SEP .. " Total Player", value = "**" .. tostring(#Players:GetPlayers()) .. " (" .. SERVER_NAME .. ")**", inline = true },
            }, nil, AvatarCache[player.UserId], GetMention(player.Name), "join")
        end)
        WatchForFish(player)
    end)

    Players.PlayerRemoving:Connect(function(player)
        if not SCRIPT_ACTIVE then return end
        local pName      = player.Name
        local pId        = player.UserId
        local avatarUrl  = AvatarCache[pId] or GetAvatarUrlById(pId)
        local totalNow   = #Players:GetPlayers() - 1
        local mentionStr = GetMention(pName)

        AvatarCache[pId]                    = nil
        PlayerStats[pId]                    = nil
        PlayerNameToId[string.lower(pName)] = nil
        for k, v in pairs(PlayerNameToId) do if v == pId then PlayerNameToId[k] = nil end end
        MentionCache[string.lower(pName)]   = nil

        SendWebhook(EMOJI_LEAVE .. " Player Left Server", "Salah satu pemain keluar server.", TierColors.Leave, {
            { name = SEP .. " Username",     value = "**" .. pName .. "**", inline = true },
            { name = SEP .. " Total Player", value = "**" .. tostring(totalNow) .. " (" .. SERVER_NAME .. ")**", inline = true },
        }, nil, avatarUrl, mentionStr, "leave")

        LeaveTimers[pId] = true
        task.spawn(function()
            task.wait(600)
            if not SCRIPT_ACTIVE then return end
            if LeaveTimers[pId] then
                LeaveTimers[pId] = nil
                local notBackContent = BuildContent(mentionStr, "notback")
                PostWebhook(WEBHOOK_URL, {
                    username   = "SERVER BANG DULLL",
                    avatar_url = WEBHOOK_AVATAR,
                    content    = notBackContent,
                    embeds     = { BuildEmbed(EMOJI_NOTBACK .. " Player Tidak Kembali", "Pemain ini belum balik lagi ke server, semoga aman ya~", TierColors.NotBack, {
                        { name = SEP .. " Server",   value = "**" .. SERVER_NAME .. "**",          inline = true },
                        { name = SEP .. " Username", value = "**" .. pName .. "**",               inline = true },
                        { name = SEP .. " Info",     value = "Tidak kembali selama **10 menit**", inline = true },
                    }, avatarUrl, nil, "M B G Webhook") },
                })
            end
        end)
    end)
end

-- ============================================================
--  UI
-- ============================================================

function CreateUI()
    local gui = Instance.new("ScreenGui")
    gui.Name         = "BloxGankUI"
    gui.ResetOnSpawn = false
    gui.Parent       = (gethui and gethui()) or CoreGui

    local savedConfig = LoadConfig()

    -- Webhook inputs + toggle ditaruh di ScrollingFrame + UIListLayout supaya otomatis
    -- nyusun elemen berurutan tanpa nabrak, dan bisa di-scroll kalau kepanjangan.
    -- Tombol aksi (CHECK PLAYER / START) tetap fixed di bawah, di luar scroll,
    -- biar selalu keliatan & gampang dijangkau.
    local FRAME_H = 430
    local frame = Instance.new("Frame")
    frame.Name             = "Main"
    frame.Size             = UDim2.new(0, 300, 0, FRAME_H)
    frame.AnchorPoint       = Vector2.new(0.5, 0.5)
    frame.Position          = UDim2.new(0.5, 0, 0.5, 0)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.BorderSizePixel  = 0
    frame.ClipsDescendants = true
    frame.Parent           = gui
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(50, 50, 50); stroke.Thickness = 1; stroke.Parent = frame

    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 36); topBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    topBar.BorderSizePixel = 0; topBar.Parent = frame
    Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 8)

    local topBarFix = Instance.new("Frame")
    topBarFix.Size = UDim2.new(1, 0, 0, 8); topBarFix.Position = UDim2.new(0, 0, 1, -8)
    topBarFix.BackgroundColor3 = Color3.fromRGB(30, 30, 30); topBarFix.BorderSizePixel = 0; topBarFix.Parent = topBar

    local title = Instance.new("TextLabel")
    title.Text = "🎣 Main Bareng Gengz Monitor (09 Dec 26)"; title.Size = UDim2.new(1, -80, 1, 0); title.Position = UDim2.new(0, 10, 0, 0)
    title.BackgroundTransparency = 1; title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold; title.TextSize = 13; title.TextXAlignment = Enum.TextXAlignment.Left; title.Parent = topBar

    local function MakeWinBtn(text, xOffset, bgColor)
        local btn = Instance.new("TextButton")
        btn.Text = text; btn.Size = UDim2.new(0, 28, 0, 22); btn.Position = UDim2.new(1, xOffset, 0.5, -11)
        btn.BackgroundColor3 = bgColor; btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        btn.Font = Enum.Font.GothamBold; btn.TextSize = 12; btn.BorderSizePixel = 0; btn.Parent = topBar
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
        return btn
    end

    local minBtn   = MakeWinBtn("—", -58, Color3.fromRGB(60, 60, 60))
    local closeBtn = MakeWinBtn("✕", -28, Color3.fromRGB(200, 50, 50))

    minBtn.MouseButton1Click:Connect(function()
        frame.Visible = false
    end)

    -- ============================================================
    --  FLOATING LOGO INDICATOR
    -- ============================================================
    local floatLogo = Instance.new("ImageButton")
    floatLogo.Name             = "MBGLogo"
    floatLogo.Size             = UDim2.new(0, 68, 0, 68)
    floatLogo.Position         = UDim2.new(0, 20, 0, 90)
    floatLogo.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    -- Roblox ImageButton umumnya tidak bisa menampilkan URL web langsung.
    -- Coba unduh gambar ke cache executor lalu gunakan custom asset lokal.
    local logoImage = BRAND_ICON
    local getAsset = getcustomasset or getsynasset
    local requestFunc = GetRequestFunc and GetRequestFunc() or nil
    if getAsset and writefile and requestFunc then
        local cachePath = "MBGLogo_cache.jpeg"
        local ok, assetUri = pcall(function()
            if not (isfile and isfile(cachePath)) then
                local response = requestFunc({Url = BRAND_ICON, Method = "GET"})
                if not response or (response.StatusCode and response.StatusCode >= 400)
                    or type(response.Body) ~= "string" or #response.Body == 0 then
                    error("Unduhan logo gagal")
                end
                writefile(cachePath, response.Body)
            end
            return getAsset(cachePath)
        end)
        if ok and type(assetUri) == "string" then
            logoImage = assetUri
        else
            warn("[MBG] Logo lokal tidak tersedia; mencoba URL langsung: " .. tostring(assetUri))
        end
    end
    floatLogo.Image            = logoImage
    floatLogo.ScaleType        = Enum.ScaleType.Crop
    floatLogo.BorderSizePixel  = 0
    floatLogo.ZIndex           = 5
    floatLogo.Parent           = gui
    Instance.new("UICorner", floatLogo).CornerRadius = UDim.new(0, 7)

    local floatStroke = Instance.new("UIStroke")
    floatStroke.Color     = Color3.fromRGB(50, 50, 50)
    floatStroke.Thickness = 2
    floatStroke.Parent    = floatLogo

    local floatStatusDot = Instance.new("Frame")
    floatStatusDot.Size             = UDim2.new(0, 18, 0, 18)
    floatStatusDot.Position         = UDim2.new(1, -18, 1, -18)
    floatStatusDot.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    floatStatusDot.BorderSizePixel  = 0
    floatStatusDot.ZIndex           = 6
    floatStatusDot.Parent           = floatLogo
    Instance.new("UICorner", floatStatusDot).CornerRadius = UDim.new(1, 0)

    local floatStatusDotStroke = Instance.new("UIStroke")
    floatStatusDotStroke.Color     = Color3.fromRGB(20, 20, 20)
    floatStatusDotStroke.Thickness = 2
    floatStatusDotStroke.Parent    = floatStatusDot

    local function SetFloatStatus(active)
        -- Status dibuat statis: tidak ada pulse/kedap-kedip.
        -- ON = hijau tetap, OFF = merah tetap.
        floatStatusDot.BackgroundColor3 = active and Color3.fromRGB(0, 220, 100) or Color3.fromRGB(255, 60, 60)
        floatStroke.Color               = active and Color3.fromRGB(0, 220, 100) or Color3.fromRGB(50, 50, 50)
        floatStroke.Transparency        = 0
        floatStroke.Thickness            = 2
    end
    SetFloatStatus(false)

    local floatDragging, floatDragStart, floatStartPos, floatMoved = false, nil, nil, false

    floatLogo.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            floatDragging  = true
            floatMoved     = false
            floatDragStart = input.Position
            floatStartPos  = floatLogo.Position
        end
    end)

    floatLogo.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            floatDragging = false
            if not floatMoved then
                frame.Visible = not frame.Visible
            end
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if floatDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - floatDragStart
            if math.abs(delta.X) > 3 or math.abs(delta.Y) > 3 then floatMoved = true end
            floatLogo.Position = UDim2.new(
                floatStartPos.X.Scale, floatStartPos.X.Offset + delta.X,
                floatStartPos.Y.Scale, floatStartPos.Y.Offset + delta.Y
            )
        end
    end)

    closeBtn.MouseButton1Click:Connect(function()
        if not SCRIPT_ACTIVE then
            SCRIPT_TERMINATED = true
            gui:Destroy()
            return
        end

        -- Matikan monitoring SEGERA. Semua webhook monitoring biasa
        -- langsung berhenti dan request lama yang masih ngantri dibatalkan.
        SCRIPT_ACTIVE = false
        MONITOR_SESSION = MONITOR_SESSION + 1

        -- Jadwalkan hard-stop dari SEKARANG, bukan setelah animasi GUI.
        -- Jadi batas matinya tetap maksimal 3 detik sejak tombol X ditekan.
        task.delay(3, function()
            SCRIPT_ACTIVE = false
            MONITOR_SESSION = MONITOR_SESSION + 1
            SCRIPT_TERMINATED = true
            if gui and gui.Parent then gui:Destroy() end
        end)

        -- Kirim SATU notif bahwa monitor benar-benar dimatikan.
        -- forceSend sengaja dipakai karena SCRIPT_ACTIVE sudah false.
        SendMonitorStoppedWebhook()

        SetFloatStatus(false)
        TweenService:Create(frame, TweenInfo.new(0.15), { Size = UDim2.new(0,300,0,0), BackgroundTransparency=1 }):Play()
        task.wait(0.2)
        if gui then gui:Destroy() end
    end)

    local function HoverTween(btn, hoverColor, baseColor)
        btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = hoverColor }):Play() end)
        btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundColor3 = baseColor  }):Play() end)
    end
    HoverTween(minBtn,   Color3.fromRGB(80,80,80),  Color3.fromRGB(60,60,60))
    HoverTween(closeBtn, Color3.fromRGB(230,70,70), Color3.fromRGB(200,50,50))

    local dragging, dragStart, startPos
    topBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true; dragStart = input.Position; startPos = frame.Position
        end
    end)
    topBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+delta.X, startPos.Y.Scale, startPos.Y.Offset+delta.Y)
        end
    end)

    local statusDot = Instance.new("Frame")
    statusDot.Size = UDim2.new(0,8,0,8); statusDot.Position = UDim2.new(0,16,0,46)
    statusDot.BackgroundColor3 = Color3.fromRGB(255,60,60); statusDot.BorderSizePixel = 0; statusDot.Parent = frame
    Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1,0)

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Text = "Tidak Aktif"; statusLabel.Size = UDim2.new(1,-40,0,20); statusLabel.Position = UDim2.new(0,30,0,38)
    statusLabel.BackgroundTransparency = 1; statusLabel.TextColor3 = Color3.fromRGB(180,180,180)
    statusLabel.Font = Enum.Font.Gotham; statusLabel.TextSize = 11
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left; statusLabel.Parent = frame

    -- ============================================================
    --  SCROLLABLE CONTENT AREA (webhook inputs + toggle)
    -- ============================================================
    local BOTTOM_BLOCK_H = 74 -- tinggi area tombol aksi di bawah (fixed, di luar scroll)
    local SCROLL_Y        = 64

    local content = Instance.new("ScrollingFrame")
    content.Name                   = "Content"
    content.Position               = UDim2.new(0, 0, 0, SCROLL_Y)
    content.Size                   = UDim2.new(1, 0, 0, FRAME_H - SCROLL_Y - BOTTOM_BLOCK_H)
    content.BackgroundTransparency = 1
    content.BorderSizePixel        = 0
    content.ScrollBarThickness     = 3
    content.ScrollBarImageColor3   = Color3.fromRGB(80, 80, 80)
    content.CanvasSize             = UDim2.new(0, 0, 0, 0)
    content.Parent                 = frame

    local listLayout = Instance.new("UIListLayout")
    listLayout.FillDirection = Enum.FillDirection.Vertical
    listLayout.SortOrder     = Enum.SortOrder.LayoutOrder
    listLayout.Padding       = UDim.new(0, 4)
    listLayout.Parent        = content

    -- "AutomaticCanvasSize" gak semua executor/game client dukung, jadi canvas size
    -- dihitung MANUAL tiap kali AbsoluteContentSize berubah -- kompatibel di executor manapun.
    local function UpdateCanvasSize()
        content.CanvasSize = UDim2.new(0, 0, 0, listLayout.AbsoluteContentSize.Y + 10)
    end
    listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(UpdateCanvasSize)

    local listPad = Instance.new("UIPadding")
    listPad.PaddingLeft   = UDim.new(0, 12)
    listPad.PaddingRight  = UDim.new(0, 12)
    listPad.PaddingTop    = UDim.new(0, 4)
    listPad.PaddingBottom = UDim.new(0, 6)
    listPad.Parent        = content

    local function MakeLabel(text)
        local lbl = Instance.new("TextLabel")
        lbl.Text = text; lbl.Size = UDim2.new(1, 0, 0, 14)
        lbl.BackgroundTransparency = 1; lbl.TextColor3 = Color3.fromRGB(130,130,130)
        lbl.Font = Enum.Font.Gotham; lbl.TextSize = 10; lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = content
        return lbl
    end

    local function MakeInput(placeholder)
        local box = Instance.new("TextBox")
        box.PlaceholderText = placeholder; box.Size = UDim2.new(1, 0, 0, 28)
        box.BackgroundColor3 = Color3.fromRGB(35,35,35); box.TextColor3 = Color3.fromRGB(220,220,220)
        box.PlaceholderColor3 = Color3.fromRGB(100,100,100); box.Font = Enum.Font.Gotham; box.TextSize = 10
        box.ClearTextOnFocus = false; box.BorderSizePixel = 0; box.Text = ""
        box.TextXAlignment = Enum.TextXAlignment.Left; box.ClipsDescendants = true; box.Parent = content
        Instance.new("UICorner", box).CornerRadius = UDim.new(0,6)
        local pad = Instance.new("UIPadding", box); pad.PaddingLeft = UDim.new(0,8); pad.PaddingRight = UDim.new(0,8)
        return box
    end

    -- Toggle row: label kiri + switch kanan dalam satu baris ringkas.
    local function MakeToggleRow(labelText, defaultOn, onChange)
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, 22)
        row.BackgroundTransparency = 1
        row.Parent = content

        local lbl = Instance.new("TextLabel")
        lbl.Text = labelText; lbl.Size = UDim2.new(1, -44, 1, 0)
        lbl.BackgroundTransparency = 1; lbl.TextColor3 = Color3.fromRGB(130,130,130)
        lbl.Font = Enum.Font.Gotham; lbl.TextSize = 10; lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = row

        local bg = Instance.new("Frame")
        bg.Size = UDim2.new(0,36,0,18); bg.Position = UDim2.new(1,-36,0.5,-9)
        bg.BackgroundColor3 = Color3.fromRGB(60,60,60); bg.BorderSizePixel = 0; bg.Parent = row
        Instance.new("UICorner", bg).CornerRadius = UDim.new(1,0)

        local knob = Instance.new("Frame")
        knob.Size = UDim2.new(0,14,0,14); knob.Position = UDim2.new(0,2,0.5,-7)
        knob.BackgroundColor3 = Color3.fromRGB(200,200,200); knob.BorderSizePixel = 0; knob.Parent = bg
        Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

        local hitbox = Instance.new("TextButton")
        hitbox.Size = UDim2.new(0,36,0,18); hitbox.Position = UDim2.new(1,-36,0.5,-9)
        hitbox.BackgroundTransparency = 1; hitbox.Text = ""; hitbox.BorderSizePixel = 0; hitbox.Parent = row

        local state = false
        local function setState(enabled)
            state = enabled
            TweenService:Create(knob, TweenInfo.new(0.15), {
                Position         = enabled and UDim2.new(0,20,0.5,-7) or UDim2.new(0,2,0.5,-7),
                BackgroundColor3 = enabled and Color3.fromRGB(0,220,100) or Color3.fromRGB(200,200,200),
            }):Play()
            TweenService:Create(bg, TweenInfo.new(0.15), {
                BackgroundColor3 = enabled and Color3.fromRGB(0,100,50) or Color3.fromRGB(60,60,60),
            }):Play()
            lbl.TextColor3 = enabled and Color3.fromRGB(0,220,100) or Color3.fromRGB(130,130,130)
            if onChange then onChange(enabled) end
        end

        hitbox.MouseButton1Click:Connect(function() setState(not state) end)
        setState(defaultOn)

        return { setState = setState, getState = function() return state end, hitbox = hitbox }
    end

    MakeLabel("👋 Webhook Join / Leave")
    local inputJoin  = MakeInput("Paste webhook join/leave...")
    MakeLabel("🐋 Webhook Secret Fish")
    local inputFish  = MakeInput("Paste webhook secret fish...")
    MakeLabel("📊 Webhook Stats (fallback Check Player)")
    local inputStats = MakeInput("Paste webhook stats...")
    MakeLabel("🎯 Webhook Event Hunt (Role Nelayan)")
    local inputEvent = MakeInput("Kosong = pakai webhook join/leave...")
    MakeLabel("⚖️ Webhook Elemental Balancer")
    local inputBalancer = MakeInput("Kosong = pakai webhook event...")
    MakeLabel("🧬 Webhook Mutasi List")
    local inputMutasi = MakeInput("Kosong = pakai webhook secret fish...")
    MakeLabel(EMOJI_CHECK .. " Webhook Check Player")
    local inputCheckplayer = MakeInput("Kosong = pakai webhook stats...")

    local saveEnabled = false
    local saveToggle = MakeToggleRow("💾 Simpan Config", false, function(enabled)
        saveEnabled = enabled
    end)

    -- Toggle ON/OFF khusus buat notifikasi Event Hunt (treasure/thunderzilla/crystal).
    -- Gak ngaruh ke fitur lain, bisa diubah kapan aja termasuk pas monitoring udah aktif.
    local eventToggle = MakeToggleRow("🔔 Notif Event Hunt", true, function(enabled)
        EVENT_NOTIF_ENABLED = enabled
    end)

    if savedConfig then
        if savedConfig.webhook_join        and savedConfig.webhook_join        ~= "" then inputJoin.Text        = savedConfig.webhook_join        end
        if savedConfig.webhook_fish        and savedConfig.webhook_fish        ~= "" then inputFish.Text        = savedConfig.webhook_fish        end
        if savedConfig.webhook_stats       and savedConfig.webhook_stats       ~= "" then inputStats.Text       = savedConfig.webhook_stats       end
        if savedConfig.webhook_event       and savedConfig.webhook_event       ~= "" then inputEvent.Text       = savedConfig.webhook_event       end
        if savedConfig.webhook_balancer    and savedConfig.webhook_balancer    ~= "" then inputBalancer.Text    = savedConfig.webhook_balancer    end
        if savedConfig.webhook_mutasi      and savedConfig.webhook_mutasi      ~= "" then inputMutasi.Text      = savedConfig.webhook_mutasi      end
        if savedConfig.webhook_checkplayer and savedConfig.webhook_checkplayer ~= "" then inputCheckplayer.Text = savedConfig.webhook_checkplayer end
        saveToggle.setState(true)
    end

    -- ============================================================
    --  TOMBOL AKSI (fixed di bawah, di luar scroll area)
    -- ============================================================
    local BTN_Y1 = FRAME_H - BOTTOM_BLOCK_H          -- CHECK PLAYER
    local BTN_Y3 = BTN_Y1 + 26 + 6                    -- START MONITORING

    local checkBtn = Instance.new("TextButton")
    checkBtn.Text = EMOJI_CHECK .. " CHECK PLAYER"; checkBtn.Size = UDim2.new(1,-24,0,26); checkBtn.Position = UDim2.new(0,12,0,BTN_Y1)
    checkBtn.BackgroundColor3 = Color3.fromRGB(45,45,45); checkBtn.TextColor3 = Color3.fromRGB(220,220,220)
    checkBtn.Font = Enum.Font.GothamBold; checkBtn.TextSize = 11; checkBtn.BorderSizePixel = 0; checkBtn.Parent = frame
    Instance.new("UICorner", checkBtn).CornerRadius = UDim.new(0,6)
    HoverTween(checkBtn, Color3.fromRGB(65,65,65), Color3.fromRGB(45,45,45))

    checkBtn.MouseButton1Click:Connect(function()
        if not SCRIPT_ACTIVE then
            checkBtn.Text = "⚠️ Start monitoring dulu"
            task.wait(1.5)
            checkBtn.Text = EMOJI_CHECK .. " CHECK PLAYER"
            return
        end
        SendPlayerCheckWebhook()
        checkBtn.Text = "✅ Terkirim!"
        task.wait(1.2)
        checkBtn.Text = EMOJI_CHECK .. " CHECK PLAYER"
    end)

    local startBtn = Instance.new("TextButton")
    startBtn.Text = "START MONITORING"; startBtn.Size = UDim2.new(1,-24,0,34); startBtn.Position = UDim2.new(0,12,0,BTN_Y3)
    startBtn.BackgroundColor3 = Color3.fromRGB(0,180,100); startBtn.TextColor3 = Color3.fromRGB(255,255,255)
    startBtn.Font = Enum.Font.GothamBold; startBtn.TextSize = 12; startBtn.BorderSizePixel = 0; startBtn.Parent = frame
    startBtn.TextScaled  = true
    startBtn.TextWrapped = false
    local startBtnSizeConstraint = Instance.new("UITextSizeConstraint")
    startBtnSizeConstraint.MaxTextSize = 12
    startBtnSizeConstraint.Parent      = startBtn
    local startBtnPad = Instance.new("UIPadding", startBtn)
    startBtnPad.PaddingLeft  = UDim.new(0,6)
    startBtnPad.PaddingRight = UDim.new(0,6)
    Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0,6)
    HoverTween(startBtn, Color3.fromRGB(0,210,120), Color3.fromRGB(0,180,100))

    startBtn.MouseButton1Click:Connect(function()
        if SCRIPT_ACTIVE then return end

        if not inputJoin.Text:find("discord.com/api/webhooks") then
            startBtn.Text = "❌ WEBHOOK JOIN INVALID!"; startBtn.BackgroundColor3 = Color3.fromRGB(200,50,50)
            task.wait(2); startBtn.Text = "START MONITORING"; startBtn.BackgroundColor3 = Color3.fromRGB(0,180,100)
            return
        end

        WEBHOOK_URL = inputJoin.Text
        if inputFish.Text:find("discord.com/api/webhooks")        then WEBHOOK_FISH        = inputFish.Text        end
        if inputStats.Text:find("discord.com/api/webhooks")       then WEBHOOK_STATS       = inputStats.Text       end
        if inputEvent.Text:find("discord.com/api/webhooks")       then WEBHOOK_EVENT       = inputEvent.Text       end
        if inputBalancer.Text:find("discord.com/api/webhooks")    then WEBHOOK_BALANCER    = inputBalancer.Text    end
        if inputMutasi.Text:find("discord.com/api/webhooks")      then WEBHOOK_MUTASI      = inputMutasi.Text      end
        if inputCheckplayer.Text:find("discord.com/api/webhooks") then WEBHOOK_CHECKPLAYER = inputCheckplayer.Text end

        if saveEnabled then SaveConfig(WEBHOOK_URL, WEBHOOK_FISH, WEBHOOK_STATS, WEBHOOK_EVENT, WEBHOOK_MUTASI, WEBHOOK_CHECKPLAYER, WEBHOOK_BALANCER) end

        MONITOR_SESSION = MONITOR_SESSION + 1
        SCRIPT_ACTIVE = true
        statusDot.BackgroundColor3 = Color3.fromRGB(0,220,100)
        statusLabel.Text           = "Aktif — Monitoring..."
        statusLabel.TextColor3     = Color3.fromRGB(0,220,100)
        startBtn.Text              = "✅ MONITORING AKTIF"
        startBtn.BackgroundColor3  = Color3.fromRGB(30,30,30)

        SetFloatStatus(true)

        for _, box in ipairs({ inputJoin, inputFish, inputStats, inputEvent, inputBalancer, inputMutasi, inputCheckplayer }) do
            box.TextEditable = false
        end
        saveToggle.hitbox.Active = false
        -- NOTE: eventToggle SENGAJA tetap aktif setelah monitoring jalan,
        -- biar notif Event Hunt bisa di-ON/OFF kapan aja tanpa stop monitoring.

        StartMonitoring()
    end)
end

-- ============================================================
--  INIT
-- ============================================================

uiOk, uiErr = pcall(CreateUI)
if not uiOk then
    warn("[M B G] Gagal bikin UI: " .. tostring(uiErr))
end
