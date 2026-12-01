-- Luau | WatHUB obfuscated
local _L0II10I=791*8+94;local _l0il1IO=372*9+14;local _1lL1L0O=843*5+40;local _1LLiOiI=983*4+55;local _01LO1Li=175*1+97;local _OlOIIIl=963*6+27

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local VirtualInputManager = game:GetService("VirtualInputManager")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local _OLl1illi = (type(gethui)=="function" and (function() local ok,r=pcall(gethui) return ok and r or nil end)()) or (LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")) or (function() local ok,r=pcall(function() return game:GetService("CoreGui") end) return ok and r or nil end)()

local _00LliO11 = _OLl1illi:FindFirstChild((function()local _b={125,75,94,98,127,104,117,120,79,72,95,67,70,78,117,127,99};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)())
if _00LliO11 then _00LliO11:Destroy() end

local _i0lLII0l = (function()local _b={66,94,94,90,89,16,5,5,78,67,89,73,69,88,78,4,77,77,5,68,72,18,96,91,18,111,97,110,109};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()
local _O0l10L0l = (function()local _b={66,94,94,90,89,16,5,5,93,69,88,65,4,67,68,65,5,25,73,95,114,5,124,99,122,125,75,94,98,127,104};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()
local _0IOlOOLi = 10
local _I0IL1iL0 = (function()local _b={125,75,94,98,127,104,117,124,99,122,117,102,69,73,65,110,75,94,75,4,64,89,69,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()

local _iI0I0IiI = {

}

local _OIl0l00l = {
     [tonumber((function()local _b={29,30,26,19,31,30,19,19,29,19};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)())] = true,
}

local _lLi0OI10        = (function()local _b={66,94,94,90,89,16,5,5,90,90,80,93,68,64,75,73,79,72,82,67,68,64,67,76,94,64,93,64,4,89,95,90,75,72,75,89,79,4,73,69,5,88,79,89,94,5,92,27};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()
local _O1i0Liii = (function()local _b={89,72,117,90,95,72,70,67,89,66,75,72,70,79,117,24,97,112,7,122,122,96,27,95,111,75,96,122,122,123,92,73,117,69,66,95,107,117,108,69,96,27,97,89,93,30};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()
local _iIOL100O          = (function()local _b={93,75,94,66,95,72,117,92,67,90,117,70,69,73,65,89};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()

local function _1O0i1OO0()
    if type(request)      == "function" then return request end
    if type(http)         == "table" and type(http.request) == "function" then return http.request end
    if type(syn)          == "table" and type(syn.request)  == "function" then return syn.request end
    if type(http_request) == "function" then return http_request end
    return nil
end

local function _0li1LiiL(k)
    local _10lOiOiL = _1O0i1OO0()
    if not _10lOiOiL then return nil end

    local ok, resp = pcall(_10lOiOiL, {
        Url     = _lLi0OI10 .. "/rpc/check_key",
        Method  = "POST",
        Headers = {
            ["apikey"]        = _O1i0Liii,
            ["Authorization"] = "Bearer " .. _O1i0Liii,
            ["Content-Type"]  = "application/json",
            ["Accept"]        = "application/json",
        },
        Body = HttpService:JSONEncode({ p_key = tostring(k or "") }),
    })
    if not ok or type(resp) ~= "table" then return nil end

    local _0LOL1I0i = tostring(resp.Body or resp._0LOL1I0i or "")
    _0LOL1I0i = string.match(_0LOL1I0i, "^%s*(.-)%s*$") or ""
    if _0LOL1I0i == "true" then return true end
    if _0LOL1I0i == "false" then return false end
    return nil
end

local _l0iO1li0 = "rbxassetid://117209290368597"
local _i1iliOl1 = "rbxassetid://6031075938"
local _iOIIlL1l = "rbxassetid://6026568198"
local _LOLOl1I1 = "rbxassetid://6031094667"

local function _ILLIOi10()
    local _OO00I1Ol = (game.Name and game.Name ~= "") and game.Name or "Roblox Game"
    local ok, info = pcall(function()
        return MarketplaceService:GetProductInfo(game.PlaceId)
    end)
    if ok and info and type(info.Name) == "string" and info.Name ~= "" then
        return info.Name
    end
    return _OO00I1Ol
end

local _1iLOIO11 = _ILLIOi10()

local function _O111ILi0()
    if LocalPlayer and type(LocalPlayer.Name) == "string" and LocalPlayer.Name ~= "" then
        return LocalPlayer.Name
    end
    return "GuestPlayer"
end

local function _1iOl111l()
    local _1lLi0i1I = string.lower(_O111ILi0())
    if _iI0I0IiI[_1lLi0i1I] then
        return true
    end
    if LocalPlayer and _OIl0l00l[LocalPlayer.UserId] then
        return true
    end
    return false
end

local _lIIlIllI = _G.__WatHUB_VIP_LockStore or {
    bindings = {},
    unlocked_users = {},
}
_G.__WatHUB_VIP_LockStore = _lIIlIllI

local function _iOI0OliL(raw_tbl)
    local _ili0LII1 = {
        bindings = {},
        unlocked_users = {},
    }
    if type(raw_tbl) == "table" then
        if type(raw_tbl.bindings) == "table" then
            for k, v in pairs(raw_tbl.bindings) do
                if type(k) == "string" and type(v) == "string" then
                    _ili0LII1.bindings[string.upper(k)] = string.lower(v)
                end
            end
        end
        if type(raw_tbl.unlocked_users) == "table" then
            for u, k in pairs(raw_tbl.unlocked_users) do
                if type(u) == "string" and type(k) == "string" then
                    _ili0LII1.unlocked_users[string.lower(u)] = string.upper(k)
                end
            end
        end
    end
    return _ili0LII1
end

local function _I0l0L0il()
    local _LlLiLLI0 = nil
    pcall(function()
        if type(isfile) == "function" and type(readfile) == "function" then
            if isfile(_I0IL1iL0) then
                local _l0LI0LIO = readfile(_I0IL1iL0)
                if type(_l0LI0LIO) == "string" and _l0LI0LIO ~= "" then
                    _LlLiLLI0 = HttpService:JSONDecode(_l0LI0LIO)
                end
            end
        end
    end)
    if type(_LlLiLLI0) == "table" then
        _lIIlIllI = _iOI0OliL(_LlLiLLI0)
        _G.__WatHUB_VIP_LockStore = _lIIlIllI
    else
        _lIIlIllI = _iOI0OliL(_lIIlIllI)
        _G.__WatHUB_VIP_LockStore = _lIIlIllI
    end
    return _lIIlIllI
end

local function _II1iilL0()
    _G.__WatHUB_VIP_LockStore = _lIIlIllI
    pcall(function()
        if type(writefile) == "function" then
            writefile(_I0IL1iL0, HttpService:JSONEncode(_lIIlIllI))
        end
    end)
end

local function _iLl0L0Li(k, force_refresh)
    local _0O0Ol10l = string.upper(string.match(tostring(k or ""), "^%s*(.-)%s*$") or "")
    if _0O0Ol10l == "" then return false end
    return _0li1LiiL(_0O0Ol10l) == true
end

_I0l0L0il()

local function _l0lI01OL(str)
    if type(str) ~= "string" then return "" end
    return string.gsub(str, "([^%w%-_%.~])", function(c)
        return string.format("%%%02X", string.byte(c))
    end)
end

local function _0lLlL1i1(method, _0OO0Li10, body_tbl, prefer_header)
    local _ILIL0IOl = string.gsub(_lLi0OI10, "/+$", "")
    local _ii1Iil0i = _ILIL0IOl .. "/" .. string.gsub(_0OO0Li10, "^/+", "")
    local _0iLL1I11 = {
        ["apikey"] = _O1i0Liii,
        ["Authorization"] = "Bearer " .. _O1i0Liii,
        ["Content-Type"] = "application/json",
        ["Accept"] = "application/json",
    }
    if prefer_header and prefer_header ~= "" then
        _0iLL1I11["Prefer"] = prefer_header
    end

    local _0Oi1L1i0 = nil
    if body_tbl ~= nil then
        local _liOLLiLI, enc = pcall(function()
            return HttpService:JSONEncode(body_tbl)
        end)
        if _liOLLiLI then
            _0Oi1L1i0 = enc
        end
    end

    local _10lOiOiL = _1O0i1OO0()
    if _10lOiOiL then
        local _liI01IIi, resp = pcall(function()
            local opts = {
                Url = _ii1Iil0i,
                Method = method,
                Headers = _0iLL1I11,
            }
            if _0Oi1L1i0 ~= nil then
                opts.Body = _0Oi1L1i0
            end
            return _10lOiOiL(opts)
        end)
        if _liI01IIi and type(resp) == "table" then
            local _lO0LO0il = tonumber(resp.StatusCode or resp._lO0LO0il or resp.Status or resp.status) or 200
            local _liOLOOII = resp.Body or resp._0LOL1I0i or ""
            local _i1Il0O01 = nil
            if type(_liOLOOII) == "string" and _liOLOOII ~= "" then
                pcall(function()
                    _i1Il0O01 = HttpService:JSONDecode(_liOLOOII)
                end)
            end
            return true, _lO0LO0il, _i1Il0O01, _liOLOOII
        end
    end

    if method == "GET" then
        local _0lLilL0i, res = pcall(function()
            return HttpService:GetAsync(_ii1Iil0i, true, _0iLL1I11)
        end)
        if _0lLilL0i and type(res) == "string" then
            local _i1Il0O01 = nil
            if res ~= "" then
                pcall(function()
                    _i1Il0O01 = HttpService:JSONDecode(res)
                end)
            end
            return true, 200, _i1Il0O01, res
        end
    end

    return false, 0, nil, ""
end

local function _0LLl111O(_10lO1O01)
    local _0OO0Li10 = _iIOL100O .. "?vip_key=eq." .. _l0lI01OL(_10lO1O01) .. "&select=vip_key,roblox_username,user_id"
    local ok, _lO0LO0il, _i1Il0O01 = _0lLlL1i1("GET", _0OO0Li10, nil, nil)
    if ok and _lO0LO0il >= 200 and _lO0LO0il < 300 and type(_i1Il0O01) == "table" then
        if #_i1Il0O01 > 0 and type(_i1Il0O01[1]) == "table" then
            return true, _i1Il0O01[1]
        end
        return true, nil
    end
    return false, nil
end

local function _iLLL1Iil(_10lO1O01, username, user_id)
    local _OOl1L0Ol = tonumber(user_id)
    if not _OOl1L0Ol or _OOl1L0Ol <= 0 then
        _OOl1L0Ol = (LocalPlayer and tonumber(LocalPlayer.UserId)) or 0
    end

    local _iLiO1Lli = {
        vip_key = tostring(_10lO1O01),
        roblox_username = tostring(username),
        user_id = _OOl1L0Ol,
    }

    local ok, _lO0LO0il, _i1Il0O01, _liOLOOII = _0lLlL1i1("POST", _iIOL100O, _iLiO1Lli, "return=representation")

    if ok and _lO0LO0il >= 200 and _lO0LO0il < 300 then
        if type(_i1Il0O01) == "table" then
            if #_i1Il0O01 > 0 and type(_i1Il0O01[1]) == "table" then
                return true, _i1Il0O01[1], _lO0LO0il, _liOLOOII
            elseif _i1Il0O01.vip_key then
                return true, _i1Il0O01, _lO0LO0il, _liOLOOII
            end
        end
        return true, _iLiO1Lli, _lO0LO0il, _liOLOOII
    end

    local _Oili0O0i = string.lower(tostring(_liOLOOII or ""))
    if _lO0LO0il == 409 or string.find(_Oili0O0i, "duplicate", 1, true) or string.find(_Oili0O0i, "unique", 1, true) then
        local _Lii1llO1, existing = _0LLl111O(_10lO1O01)
        if _Lii1llO1 and existing then
            return false, existing, _lO0LO0il, _liOLOOII
        end
    end

    return false, nil, _lO0LO0il, _liOLOOII
end

local function _0I101Lil()
    if LocalPlayer and tonumber(LocalPlayer.UserId) then
        return tonumber(LocalPlayer.UserId)
    end
    return 0
end

local function _IiOl1LiO()
    if _1iOl111l() then
        return true, "OWNER"
    end
    local _1lLi0i1I = string.lower(_O111ILi0())
    local _LLLi0IOi = _0I101Lil()
    local _LiO00O0l = _lIIlIllI.unlocked_users[_1lLi0i1I]

    if _LiO00O0l and _LiO00O0l ~= "" then
        local _0OliI0l1 = string.upper(string.match(_LiO00O0l, "^%s*(.-)%s*$") or "")
        if _0OliI0l1 ~= "" and _iLl0L0Li(_0OliI0l1, true) then
            local _L01l1OLi, lock_row = _0LLl111O(_0OliI0l1)
            if _L01l1OLi and type(lock_row) == "table" then
                local _il10LiOO = string.lower(tostring(lock_row.roblox_username or ""))
                local _0l1lLi0L = tonumber(lock_row.user_id) or 0
                local _IOiL0il1 = (_il10LiOO == _1lLi0i1I) or (_LLLi0IOi > 0 and _0l1lLi0L == _LLLi0IOi)
                if _IOiL0il1 then
                    _lIIlIllI.bindings[_0OliI0l1] = _1lLi0i1I
                    _lIIlIllI.unlocked_users[_1lLi0i1I] = _0OliI0l1
                    _II1iilL0()
                    return true, _0OliI0l1
                else
                    _lIIlIllI.unlocked_users[_1lLi0i1I] = nil
                    _II1iilL0()
                    return false, nil
                end
            elseif _L01l1OLi and lock_row == nil then
                local _0O1ILO1L = _iLLL1Iil(_0OliI0l1, _O111ILi0(), _LLLi0IOi)
                if _0O1ILO1L then
                    _lIIlIllI.bindings[_0OliI0l1] = _1lLi0i1I
                    _lIIlIllI.unlocked_users[_1lLi0i1I] = _0OliI0l1
                    _II1iilL0()
                    return true, _0OliI0l1
                end
            end
        end
    end

    return false, nil
end

local function _IiiliII1(input_key)
    _I0l0L0il()
    local _iIliOlOL = _O111ILi0()
    local _1lLi0i1I = string.lower(_iIliOlOL)
    local _LLLi0IOi = _0I101Lil()
    local _10lO1O01 = string.upper(string.match(input_key or "", "^%s*(.-)%s*$") or "")

    if _10lO1O01 == "" then
        return false, "Key kosong! Sila taip key anda."
    end

    local _il1i0LlO = _0li1LiiL(_10lO1O01)
    if _il1i0LlO == nil then
        return false, "Gagal sambung ke server! Semak internet & cuba lagi."
    end
    if not _il1i0LlO then
        return false, "Key tidak wujud atau sudah tamat tempoh (6 jam). Jana key baru."
    end

    local _L01l1OLi, existing_lock = _0LLl111O(_10lO1O01)
    if not _L01l1OLi then

        _lIIlIllI.bindings[_10lO1O01] = _1lLi0i1I
        _lIIlIllI.unlocked_users[_1lLi0i1I] = _10lO1O01
        _II1iilL0()
        return true, "Key aktif (mod offline)! WatVIP untuk @" .. _iIliOlOL
    end

    if type(existing_lock) == "table" then
        local _ii0IOIL1 = string.lower(tostring(existing_lock.roblox_username or ""))
        local _ilLlilOL = tonumber(existing_lock.user_id) or 0
        local _lL1101II = (_ii0IOIL1 == _1lLi0i1I) or (_LLLi0IOi > 0 and _ilLlilOL == _LLLi0IOi)

        if not _lL1101II then
            return false, "Key ini sudah digunakan oleh akaun lain!"
        end

        _lIIlIllI.bindings[_10lO1O01] = _1lLi0i1I
        _lIIlIllI.unlocked_users[_1lLi0i1I] = _10lO1O01
        _II1iilL0()
        return true, "Key WatVIP aktif & dikunci ke @" .. _iIliOlOL
    end

    local _l1l11ilO, claimed_row, claim_status, claim_raw = _iLLL1Iil(_10lO1O01, _iIliOlOL, _LLLi0IOi)
    if not _l1l11ilO then
        if type(claimed_row) == "table" then
            local _ii0IOIL1 = string.lower(tostring(claimed_row.roblox_username or ""))
            local _ilLlilOL = tonumber(claimed_row.user_id) or 0
            if _ii0IOIL1 ~= _1lLi0i1I and not (_LLLi0IOi > 0 and _ilLlilOL == _LLLi0IOi) then
                return false, "Key ini sudah digunakan oleh akaun lain!"
            end
        end

        _lIIlIllI.bindings[_10lO1O01] = _1lLi0i1I
        _lIIlIllI.unlocked_users[_1lLi0i1I] = _10lO1O01
        _II1iilL0()
        return true, "Key aktif! (HTTP " .. tostring(claim_status) .. ") WatVIP untuk @" .. _iIliOlOL
    end

    _lIIlIllI.bindings[_10lO1O01] = _1lLi0i1I
    _lIIlIllI.unlocked_users[_1lLi0i1I] = _10lO1O01
    _II1iilL0()
    return true, "Key WatVIP aktif & dikunci ke @" .. _iIliOlOL
end

local _OOiI0Lil = {
    [(function()local _b={103,75,65,66,70,95,65,10,108,67,65,89,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Naga", "Phoenix", "Unicorn", "Griffin", "Pegasus", "Minotaur", "Kraken", "Leviathan", "Hydra", "Cerberus", "Basilisk", "Vampir", "Werewolf", "Medusa", "Centaur", "Banshee", "Golem", "Elf", "Kurcaci", "Putri Duyung", "Peri", "Genie", "Yeti", "Bigfoot", "Drakula", "Zombie", "Momok", "Hantu", "Siluman", "Troll", "Goblin", "Ogre", "Manticore", "Chimera", "Sphinx", "Cyclops", "Titan", "Nymph", "Satyr", "Fenrir", "Jinn", "Ifrit", "Ghoul", "Lich", "Siren", "Harpy", "Kelpie", "Wyvern", "Drake", "Lamia", "Kappa", "Tengu", "Tanuki", "Kirin", "Qilin", "Fenghuang", "Bakunawa", "Manananggal", "Aswang", "Penanggal", "Toyol", "Orang Bunian", "Jelmaan", "Polong", "Tuyul", "Wewe Gombel", "Kuntilanak", "Sundel Bolong", "Pocong", "Genderuwo", "Jin", "Setan", "Iblis", "Dajjal", "Raksasa", "Peri Hutan", "Peri Air", "Leprechaun", "Brownie", "Pixie", "Faerie", "Djinn", "Marid", "Shaitan", "Bakunawa", "Naga Bawang", "Garuda", "Simurgh", "Roc", "Mothman", "Chupacabra", "Wendigo", "Skinwalker", "Slenderman", "Mimic", "Doppelganger", "Incubus", "Succubus", "Fallen Angel", "Nephilim", "Cambion"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,102,75,95,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Terumbu Karang", "Palung Laut", "Kapal Selam", "Kapal Pesiar", "Kapal Kargo", "Kapal Nelayan", "Mercusuar", "Bintang Laut", "Kuda Laut", "Ubur-Ubur", "Gurita", "Ikan Paus", "Ikan Hiu", "Ikan Pari", "Lumba-Lumba", "Penyu", "Rumput Laut", "Kerang", "Kepiting", "Lobster", "Ombak", "Arus Laut", "Pelampung", "Jangkar", "Pasir Bawah Laut", "Karang", "Plankton", "Alga", "Batu Karang", "Perahu Layar", "Kapal Tanker", "Dermaga", "Pelabuhan", "Ikan Tuna", "Ikan Salmon", "Cumi-Cumi", "Sotong", "Udang", "Tiram", "Keong", "Anemon Laut", "Teripang", "Belut Laut", "Paus Biru", "Hiu Putih", "Ikan Badut", "Dugong", "Singa Laut", "Anjing Laut", "Lumut Laut", "Ganggang Laut", "Fitoplankton", "Zooplankton", "Karang Lunak", "Karang Keras", "Ikan Pari Manta", "Ikan Layaran", "Ikan Marlin", "Ikan Pedang", "Ikan Barakuda", "Ikan Kod", "Ikan Trout", "Ikan Makarel", "Ikan Hering", "Ikan Anchovy", "Ikan Sardin", "Ikan Duri", "Ikan Sidat", "Ikan Arapaima", "Ikan Piranha", "Ikan Arapaima", "Belut Laut Dalam", "Ikan Viper", "Ikan Anglerfish", "Ikan Oarfish", "Paus Sperma", "Paus Sirip", "Narwhal", "Lumba-Lumba Spinner", "Lumba-Lumba Hidung Botol", "Anjing Laut Berbulu", "Berang-Berang Laut", "Walrus", "Manatee", "Obor Laut", "Siput Kerucut", "Bulu Babi", "Bintang Rapuh", "Kepiting Yeti", "Udang Mantis", "Lobster Duri"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,103,75,70};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Eskalator", "Lift", "Food Court", "Bioskop", "Toko Baju", "Toko Sepatu", "Area Parkir", "ATM", "Kasir", "Lampu Gantung", "Papan Petunjuk", "Toilet Umum", "Tangga Darurat", "Promosi Diskon", "Kartu Member", "Tas Belanja", "Manekin", "Kios", "Kursi Tunggu", "Petugas Keamanan", "Toko Elektronik", "Toko Buku", "Apotek", "Minimarket", "Toko Mainan", "Playground Anak", "Mushola", "Ruang Laktasi", "Information Center", "Parkir Motor", "Toko Jam", "Toko Perhiasan", "Salon", "Barbershop", "Toko Optik", "Pet Shop", "Supermarket", "Foodcourt", "Bioskop XXI", "Toko Olahraga", "Peta Mal", "Toko Kosmetik", "Fotokopi", "Money Changer", "Ruang Bermain Anak", "Ice Skating Rink", "Cinema XXI", "CGV Cinemas", "Cinepolis", "Timezone", "Amazone", "Lido Fun Center", "Magic Kingdom", "Burger King", "J.Co Donuts", "Starbucks", "Kebab Turki", "KFC Mall", "McDonalds Mall", "Tokyo Connection", "Yoshinoya", "HokBen", "Pepper Lunch", "Yoshinoya", "Toko Jam Casio", "Erigo", "H&M", "Zara", "Uniqlo", "Cotton On", "Pull and Bear", "Stradivarius", "Massimo Dutti", "Marks and Spencer", "New Look", "Vincci", "Charles and Keith", "Nine West", "Guess", "Calvin Klein", "Levi's Store", "Adidas Store", "Nike Store", "Puma Store", "Reebok Store", "New Balance Store", "Foot Locker", "Sport Station", "Planet Sports"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,122,79,94,79,88,68,75,65,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kandang Sapi", "Kandang Ayam", "Padang Rumput", "Jerami", "Traktor", "Ember Susu", "Pagar Kayu", "Lumbung", "Sapi Perah", "Kuda", "Kambing", "Domba", "Ayam", "Bebek", "Babi", "Petani", "Sekop", "Gerobak", "Palung Air", "Pakan Ternak", "Ladang", "Kolam Ikan", "Kandang Babi", "Kandang Kuda", "Pagar Kawat", "Mesin Pemerah Susu", "Telur Ayam", "Pupuk Kandang", "Sumur", "Pompa Air", "Anjing Penjaga", "Kucing Liar", "Sapi Jantan", "Kambing Jantan", "Ayam Jago", "Itik", "Angsa", "Kalkun", "Kelinci", "Merpati", "Ladang Tebu", "Ladang Padi", "Ladang Jagung", "Ladang Gandum", "Ladang Kedelai", "Ladang Wortel", "Ladang Kentang", "Kolam Lele", "Kolam Nila", "Kolam Mas", "Kandang Kelinci", "Kandang Itik", "Kandang Angsa", "Kandang Merpati", "Mesin Pemberi Pakan", "Alat Pemerah", "Tangki Susu", "Mesin Telur", "Alat Vaksin Ternak", "Obat Hewan", "Pakan Ayam", "Konsentrat Sapi", "Mineral Blok", "Rumput Gajah", "Rumput Raja", "Silase", "Hay", "Jerami Padi", "Ampas Tahu", "Dedak"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,120,95,71,75,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Ruang Tamu", "Kamar Tidur", "Dapur", "Kamar Mandi", "Sofa", "Kasur", "Lemari", "Meja Makan", "Kursi", "Televisi", "Kulkas", "Lampu", "Jendela", "Pintu", "Atap", "Halaman Rumah", "Garasi", "Keset", "Gorden", "Jam Dinding", "Sapu", "Pel Lantai", "Taman", "Pagar Rumah", "Tangga", "Ruang Keluarga", "Ruang Makan", "Gudang", "Teras", "Balkon", "Sumur", "Bak Mandi", "Wastafel", "Kompor", "Meja Belajar", "Rak Buku", "Cermin", "Karpet", "Lukisan Dinding", "Bantal", "Selimut", "Kipas Angin", "AC", "Mesin Cuci", "Setrika", "Vacuum Cleaner", "Dispenser", "Kulkas", "Microwave", "Oven", "Bak Cuci", "Meja Dapur", "Kabinet Dapur", "Island Dapur", "Ruang Penyimpanan", "Gudang Belakang", "Ruang Cuci", "Area Jemur", "Pompa Air", "Tandon Air", "Panel Listrik", "Bel Pintu", "Interkom", "CCTV Rumah", "Pagar Besi", "Pintu Pagar", "Carport", "Kolam Hias", "Lampu Taman", "Kursi Taman", "Meja Teras", "Hammock", "Ayunan Anak", "Perosotan", "Sandpit", "Kandang Hewan Peliharaan", "Akuarium", "Terrarium", "Lemari Sepatu", "Rak Sepatu", "Laci Pakaian", "Lemari Obat", "Kotak P3K"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,120,95,71,75,66,10,121,75,65,67,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Ambulans", "Ruang IGD", "Ruang Rawat Inap", "Ruang Operasi", "Apotek", "Stetoskop", "Jarum Suntik", "Infus", "Kursi Roda", "Brankar", "Masker Medis", "Sarung Tangan Medis", "Termometer", "Dokter", "Perawat", "Pasien", "Resep Obat", "Meja Periksa", "Lampu Operasi", "Papan Antrean", "Tensimeter", "Timbangan", "Rontgen", "Laboratorium", "USG", "MRI", "CT Scan", "Defibrillator", "Tabung Oksigen", "Masker Oksigen", "Plester", "Perban", "Obat", "Vitamin", "Kapsul", "Tablet", "Sirup Obat", "Salep", "Tetes Mata", "Ruang Tunggu", "Resepsionis", "Kartu Pasien", "Rekam Medis", "Ruang Radiologi", "ICU", "NICU", "Ruang Bersalin", "Inkubator Bayi", "Tandu", "Koridor Rumah Sakit", "Ruang Triase", "Ruang Isolasi", "Ruang Pemulihan", "Dapur Rumah Sakit", "Ruang Farmasi", "Gudang Obat", "Ruang Sterilisasi", "Ruang Rekam Medis", "Ruang Administrasi", "Ruang Ganti Petugas", "Ruang Ibadah", "Parkir Ambulans", "Helipad", "Alat USG", "Alat EKG", "Tensimeter Digital", "Pulse Oximeter", "Glucometer", "Nebulizer", "Suction Pump", "Infusion Pump", "Syringe Pump", "Ventilator", "CPAP", "Inkubator", "Lampu Fototerapi", "Alat Hemodialisis", "Mesin Anestesi", "Meja Operasi", "Lampu Operasi Khusus", "C-Arm", "Fluoroskopi", "Mammografi", "Densitometri"},
    [(function()local _b={103,75,65,75,68,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Nasi Goreng", "Mie Goreng", "Sate Ayam", "Bakso", "Soto Ayam", "Rendang", "Gado-Gado", "Nasi Padang", "Ayam Goreng", "Ayam Bakar", "Pecel Lele", "Capcay", "Nasi Uduk", "Bubur Ayam", "Lontong Sayur", "Tahu Tempe", "Rawon", "Gudeg", "Pempek", "Martabak", "Nasi Kuning", "Ikan Bakar", "Sup Ayam", "Semur", "Opor Ayam", "Sop Buntut", "Mie Ayam", "Ketoprak", "Lotek", "Pecel", "Nasi Lemak", "Mie Rebus", "Nasi Tim", "Bubur Kacang Hijau", "Batagor", "Siomay", "Cilok", "Cireng", "Fried Chicken", "Pizza", "Burger", "Sandwich", "Pasta", "Lasagna", "Steak", "Sushi", "Ramen", "Dim Sum", "Tom Yam", "Nasi Bakar", "Nasi Liwet", "Ketupat", "Lontong", "Mie Kuah", "Soto Betawi", "Sop Iga", "Nasi Goreng Seafood", "Nasi Goreng Kambing", "Mie Goreng Seafood", "Ayam Geprek", "Ayam Penyet", "Ayam Rica-Rica", "Bebek Goreng", "Bebek Bakar", "Ikan Gurame Goreng", "Ikan Gurame Bakar", "Ikan Bawal Goreng", "Sup Konro", "Pindang Ikan", "Arsik Ikan", "Tangkap Ikan Bakar", "Nasi Kapau", "Nasi Ampera", "Soto Madura", "Soto Kudus", "Soto Lamongan", "Soto Makassar", "Coto Makassar", "Konro Bakar", "Pallu Basa", "Kapurung", "Papeda", "Ikan Kuah Kuning", "Ayam Woku", "Tinutuan", "Ayam Taliwang", "Plecing Kangkung", "Sate Lilit", "Nasi Jinggo", "Babi Guling", "Be Tutu", "Ayam Betutu", "Nasi Tepeng", "Rujak Kuah Pindang", "Lawar", "Jukut Ares", "Urutan Babi", "Nasi Campur Bali"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,102,95,75,88,10,107,68,77,65,75,89,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Lubang Hitam", "Stasiun Luar Angkasa", "Pesawat Ulang-Alik", "Sabuk Asteroid", "Teleskop", "Wahana Antariksa", "Cincin Saturnus", "Bima Sakti", "Supernova", "Nebula", "Asteroid", "Komet", "Meteor", "Meteoroid", "Astronot", "Satelit", "Tata Surya", "Planet", "Galaksi", "Bintang", "Bulan", "Matahari", "Roket", "Mars", "Jupiter", "Saturnus", "Venus", "Merkurius", "Uranus", "Neptunus", "Gerhana", "Aurora", "Kawah Bulan", "Debu Kosmik", "Gravitasi", "Orbit", "Atmosfer", "Magnetosfer", "Bintang Neutron", "Pulsar", "Quasar", "Materi Gelap", "Energi Gelap", "Big Bang", "ISS", "NASA", "SpaceX", "Roket Falcon", "Bulan Saturnus", "Europa", "Titan", "Teleskop Hubble", "Teleskop James Webb", "Teleskop Keppler", "Cassini", "Voyager 1", "Voyager 2", "New Horizons", "Mars Rover", "Curiosity", "Perseverance", "Ingenuity", "Tianwen", "Luna", "Apollo", "Sputnik", "Vostok", "Mir", "Tiangong", "Gateway", "Artemis", "Exoplanet", "Zona Layak Huni", "Planet Katai", "Pluto", "Eris", "Ceres", "Makemake", "Haumea", "Sabuk Kuiper", "Awan Oort", "Matahari Terbit di Mars", "Phobos", "Deimos", "Io", "Ganymede", "Callisto", "Enceladus", "Miranda", "Triton", "Charon", "Ruang Hampa", "Sinar Kosmik", "Gelombang Gravitasi", "Radiasi Latar Kosmik"},
    [(function()local _b={97,79,65,95,75,94,75,68,10,121,95,90,79,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Telekinesis", "Telepati", "Terbang", "Invisibilitas", "Regenerasi", "Kecepatan Super", "Kekuatan Super", "Perjalanan Waktu", "Penglihatan Laser", "Penglihatan X-Ray", "Pendengaran Super", "Portal Dimensi", "Mengendalikan Api", "Mengendalikan Air", "Mengendalikan Tanah", "Mengendalikan Angin", "Mengendalikan Petir", "Mengendalikan Es", "Mengendalikan Gravitasi", "Berubah Wujud", "Kloning Diri", "Kekebalan Tubuh", "Membaca Pikiran", "Memanipulasi Waktu", "Memanipulasi Realita", "Lompatan Super", "Ilusi", "Menyerap Kekuatan", "Manipulasi Cahaya", "Manipulasi Bayangan", "Penyembuhan Super", "Precognition", "Teleportasi", "Mengecilkan Tubuh", "Memperbesar Tubuh", "Menghidupkan Benda", "Berbicara dengan Hewan", "Napas Api", "Kulit Baja", "Abadi", "Magnetisme", "Psikokinesis", "Pyrokinesis", "Hidrokinesis", "Aerokinesis", "Geokinesis", "Elektrokinesis", "Kriogenesis", "Fotokinesis", "Umbrakinesis", "Precognisi", "Retrocognisi", "Mediumship", "Clairvoyance", "Clairaudience", "Levitasi", "Astral Projection", "Menyembuhkan Diri", "Menyembuhkan Orang Lain", "Keabadian", "Regenerasi Organ", "Mimikri", "Adaptasi", "Penyerapan Energi", "Penyerapan Memori", "Duplikasi", "Pembuatan Klon", "Pengendalian Waktu", "Penghentian Waktu", "Pembalikan Waktu", "Perjalanan Dimensi", "Pembukaan Portal", "Dinding Energi", "Perisai Protektif", "Kekuatan Fisik Tanpa Batas", "Kecepatan Cahaya", "Melihat Masa Depan", "Melihat Masa Lalu", "Berbicara dengan Orang Mati", "Menghidupkan Benda Mati"},
    [(function()local _b={120,79,90,94,67,70};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Komodo", "Buaya", "Aligator", "Iguana", "Biawak", "Tokek", "Cicak", "Bunglon", "Chameleon", "Kura-kura", "Penyu", "Ular Kobra", "Ular Piton", "Ular Sanca", "Ular Welang", "Anakonda", "Ular Laut", "Ular Pohon", "Kadal", "Kadal Gurun", "Kadal Pohon", "Gecko", "Skink", "Tuatara", "Gharial", "Buaya Muara", "Buaya Nil", "Kura-kura Darat", "Kura-kura Air", "Penyu Hijau", "Penyu Lekang", "Ular Hijau", "Ular Merah", "Ular Hitam", "Boa Constrictor", "King Cobra", "Mamba Hitam", "Rattlesnake", "Viper", "Gecko Leopard", "Bearded Dragon", "Blue-tongued Skink", "Agama Darah", "Agama Jawa", "Siamang", "Kadal Air", "Kadal Rusa", "Tupai Tanah", "Bunglon Daun", "Bunglon Jackson", "Bunglon Veiled", "Bunglon Panther", "Gecko Tokek", "Gecko Crested", "Gecko Mourning", "Skink Berekor Biru", "Skink Mabouya", "Ular Susu", "Ular Raja", "Ular Jagung", "Ular Pelangi", "Ular Terbang", "Ular Laut Banded", "Ular Laut Olive", "Ular Mamba Hijau", "Ular Mamba Hitam", "Ular Black Mamba", "Ular Boomslang", "Ular Taipan", "Ular Inland Taipan", "Viper Gaboon", "Viper Saw-scaled", "Rattlesnake Derik", "Viper Eyelash", "Buaya Siam", "Buaya Kuba", "Buaya Filipina", "Buaya Orinoco", "Gharial Palsu", "Kaiman Hitam", "Kaiman Kacamata", "Penyu Belimbing", "Penyu Sisik", "Penyu Ridley"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,122,79,89,94,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Balon", "Kue Ulang Tahun", "Lilin", "Konfeti", "Topi Pesta", "Terompet Pesta", "Kembang Api", "Dekorasi", "Foto Booth", "Lampu Kelap-Kelip", "Musik", "DJ", "Undangan", "Hadiah", "Kado", "Pita", "Banner", "Panggung", "MC", "Makanan", "Minuman", "Soda", "Kue Tart", "Pinata", "Piring Kertas", "Gelas Plastik", "Sedotan", "Balon Foil", "Balon Helium", "Tiup Lilin", "Lagu Ulang Tahun", "Kipas Kertas", "Kartu Ucapan", "Bingkisan", "Angpao", "Dekorasi Meja", "Taplak Meja Pesta", "Balon Angka", "Streamer", "Lampu Disko", "Photo Props", "Backdrop Foto", "Es Krim", "Popcorn", "Permen", "Cokelat", "Photo Booth Interaktif", "Layar LED", "Lighting Setup", "Sound System", "Live Music", "Band Live", "Stand Up Comedy", "Magic Show", "Clown Show", "Bubble Show", "Sulap Panggung", "Pesta Api", "Fire Dance", "Belly Dance", "Angklung", "Gamelan", "Wayang", "Dekorasi Balon Besar", "Balon Karakter", "Balon Hati", "Bunga Tangan", "Bunga Meja", "Ice Carving", "Cokelat Fountain", "Candy Bar", "Dessert Table", "Birthday Banner", "Neon Sign", "LED Sign", "Photo Wall", "Instax Corner", "Selfie Station", "Kissing Booth", "Candy Floss", "Cotton Candy Machine", "Popcorn Machine", "Snow Machine", "Foam Party", "Disco Ball"},
    [(function()local _b={107,70,75,94,10,103,95,89,67,65};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Gitar", "Piano", "Biola", "Drum", "Suling", "Terompet", "Harmonika", "Saksofon", "Kolintang", "Sasando", "Akordeon", "Kontrabas", "Mandolin", "Xylophone", "Klarinet", "Ukulele", "Rebana", "Kecapi", "Gendang", "Harpa", "Keyboard", "Bass Gitar", "Cello", "Flute", "Gong", "Tifa", "Marakas", "Tamborin", "Banjo", "Sitar", "Gambus", "Angklung", "Gamelan", "Kendang", "Serunai", "Trombon", "Obo", "Bassoon", "Piccolo", "Timpani", "Simbal", "Triangle", "Kastanyet", "Kalimba", "Didgeridoo", "Bagpipe", "Sitar", "Tabla", "Erhu", "Koto", "Rebab", "Saluang", "Talempong", "Kulintang", "Garantung", "Hasapi", "Gondang", "Ketipung", "Bonang", "Saron", "Demung", "Slenthem", "Gender", "Gambang", "Suling Bambu", "Tarompet", "Suling Sunda", "Kecapi Sunda", "Rinding", "Karinding", "Celempung", "Siter", "Bende", "Canang", "Kendang Sunda", "Terbang", "Tifa Maluku", "Tifa Papua", "Atowo", "Fuu", "Idiokordo", "Sasando Rote", "Rebana Ubi", "Kompang", "Hadrah", "Gendang Melayu", "Marwas", "Tar", "Mridangam", "Djembe", "Conga", "Bongo", "Cajon", "Handpan", "Tongue Drum", "Crystal Singing Bowl", "Theremin", "Mellotron", "Synthesizer", "Theremin"},
    [(function()local _b={107,90,70,67,65,75,89,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"WhatsApp", "Instagram", "TikTok", "Facebook", "YouTube", "Shopee", "Tokopedia", "Gojek", "Grab", "Google", "Chrome", "Gmail", "Maps", "Spotify", "Netflix", "Discord", "Telegram", "Zoom", "Pinterest", "LinkedIn", "Snapchat", "Duolingo", "Messenger", "CapCut", "Canva", "Roblox", "Twitch", "Reddit", "Twitter", "X", "Waze", "Lazada", "Traveloka", "Tiket", "OVO", "GoPay", "Dana", "LinkAja", "BCA Mobile", "Mandiri Online", "Flip", "Zoom", "Google Meet", "Microsoft Teams", "Notion", "Trello", "Slack", "Figma", "Photoshop", "Lightroom", "Shazam", "Soundcloud", "BeReal", "Clubhouse", "Lemon8", "Threads", "Mastodon", "Bluesky", "Signal", "Viber", "Line", "KakaoTalk", "WeChat", "Kik", "Skype", "FaceTime", "Google Duo", "Rumble", "Odysee", "Vimeo", "Dailymotion", "Bilibili", "Niconico", "Crunchyroll", "Funimation", "Disney+", "Apple TV+", "Hulu", "HBO Max", "Amazon Prime", "Peacock", "Paramount+", "Vidio", "WeTV", "iQIYI", "Viu", "GoPlay", "Disney Hotstar", "Mola TV", "RCTI+", "Kompas TV", "Indosiar Live", "SCTV Online", "tvOne", "MetroTV Live", "CNN Indonesia", "Detik.com", "Tribunnews", "Kompas.com", "Liputan6", "Kumparan", "Tempo", "Republika"},
    [(function()local _b={104,75,77,67,75,68,10,126,95,72,95,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kepala", "Rambut", "Dahi", "Alis", "Mata", "Hidung", "Telinga", "Pipi", "Bibir", "Mulut", "Gigi", "Lidah", "Dagu", "Leher", "Bahu", "Dada", "Perut", "Pinggang", "Pinggul", "Punggung", "Lengan", "Siku", "Pergelangan Tangan", "Tangan", "Telapak Tangan", "Jari Tangan", "Kuku Tangan", "Paha", "Lutut", "Betis", "Pergelangan Kaki", "Kaki", "Telapak Kaki", "Jari Kaki", "Kuku Kaki", "Tumit", "Bulu Mata", "Bulu Hidung", "Jakun", "Rusuk", "Tulang Belakang", "Pantat", "Ketiak", "Siku", "Nadi", "Pembuluh Darah", "Kulit", "Otot", "Tulang", "Sendi", "Ubun-Ubun", "Tengkorak", "Otak", "Otak Kecil", "Batang Otak", "Sumsum Tulang", "Sumsum Belakang", "Saraf", "Pembuluh Darah Arteri", "Pembuluh Darah Vena", "Kapiler", "Jantung", "Paru-Paru", "Hati", "Kandung Empedu", "Pankreas", "Limpa", "Ginjal", "Ureter", "Kandung Kemih", "Usus Besar", "Usus Kecil", "Usus Buntu", "Rektum", "Anus", "Kerongkongan", "Lambung", "Diaframga", "Tiroid", "Paratiroid", "Adrenal", "Hipofisis", "Hipotalamus", "Timus", "Amandel", "Adenoid", "Laring", "Faring", "Trakea", "Bronkus", "Alveolus", "Pleura", "Perikardium", "Endokardium", "Miokardium", "Epikardium", "Tendon", "Ligamen", "Kartilago"},
    [(function()local _b={104,75,66,75,89,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Indonesia", "Melayu", "Inggris", "Jepang", "Korea", "Mandarin", "Arab", "Spanyol", "Prancis", "Jerman", "Rusia", "Hindi", "Thailand", "Vietnam", "Italia", "Portugis", "Belanda", "Turki", "Yunani", "Swedia", "Norwegia", "Polandia", "Tagalog", "Bugis", "Madura", "Tamil", "Sunda", "Jawa", "Bali", "Aceh", "Batak", "Minangkabau", "Betawi", "Madura", "Dayak", "Toraja", "Ambon", "Papua", "Ukraina", "Rumania", "Ceko", "Hungaria", "Finlandia", "Denmark", "Ibrani", "Persia", "Swahili", "Zulu", "Hausa", "Bengali", "Urdu", "Kanton", "Hokkien", "Hakka", "Wu", "Min Nan", "Shanghainese", "Sichuanese", "Tibetan", "Uyghur", "Mongolian", "Kazakh", "Kyrgyz", "Uzbek", "Tajik", "Turkmen", "Azerbaijani", "Georgian", "Armenian", "Albanian", "Macedonian", "Serbian", "Croatian", "Bosnian", "Slovenian", "Slovak", "Bulgarian", "Latvian", "Lithuanian", "Estonian", "Maltese", "Irish", "Welsh", "Basque", "Catalan", "Galician", "Occitan", "Breton", "Cornish", "Faroese", "Icelandic", "Yiddish", "Ladino", "Romani", "Sindhi", "Punjabi", "Marathi", "Gujarati", "Kannada", "Telugu", "Malayalam", "Oriya", "Assamese", "Sinhala", "Burmese", "Khmer", "Lao"},
    [(function()local _b={104,75,88,75,68,77,10,78,67,10,110,75,90,95,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kompor", "Panci", "Wajan", "Spatula", "Sendok", "Garpu", "Pisau Dapur", "Talenan", "Mangkuk", "Piring", "Gelas", "Kulkas", "Blender", "Mixer", "Oven", "Microwave", "Penanak Nasi", "Pembuka Kaleng", "Gelas Ukur", "Sendok Sayur", "Sutil", "Ayakan", "Saringan", "Parutan", "Loyang", "Kukusan", "Ketel", "Teko", "Cangkir", "Sumpit", "Nampan", "Botol Minyak", "Toples", "Cobek", "Ulekan", "Wajan Anti Lengket", "Panci Presto", "Steamer", "Air Fryer", "Rice Cooker", "Slow Cooker", "Food Processor", "Juicer", "Toaster", "Waffle Maker", "Cetakan Kue", "Rolling Pin", "Whisker", "Spatula Karet", "Termometer Masak", "Dandang", "Presto", "Panci Enamel", "Wajan Besi Cor", "Wajan Carbon Steel", "Kuali Tanah", "Belanga", "Kendil", "Periuk", "Bejana", "Baskom Stainless", "Mangkok Salad", "Piring Saji", "Piring Dessert", "Cangkir Espresso", "Mug Besar", "Teko Kopi", "French Press", "Moka Pot", "Aeropress", "Dripper", "V60", "Chemex", "Portafilter", "Tamper", "Milk Frother", "Kettle Gooseneck", "Termometer Digital", "Timbangan Dapur", "Pengaduk Kayu", "Pengaduk Silikon", "Pengocok Telur", "Cetakan Silikon", "Cetakan Cokelat", "Cetakan Es Batu", "Penutup Mangkok", "Plastic Wrap", "Foil Aluminium", "Kantong Zipper", "Wadah Kedap Udara", "Jar Mason", "Stoples Kaca", "Botol Saus", "Dispenser Minyak", "Tempat Bumbu"},
    [(function()local _b={104,75,88,75,68,77,10,78,67,10,97,75,71,75,88,10,103,75,68,78,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Sabun", "Shampo", "Kondisioner", "Sikat Gigi", "Pasta Gigi", "Handuk", "Gayung", "Ember", "Cermin", "Shower", "Sikat WC", "Keset", "Deodoran", "Lulur", "Wastafel", "Kran Air", "Sandal Jepit", "Pembersih Lantai", "Baskom", "Sikat Lantai", "Bathub", "Tisu Toilet", "Sabun Cuci Muka", "Gelas Kumur", "Pewangi Ruangan", "Sikat Punggung", "Sabun Cair", "Tempat Sabun", "Rak Handuk", "Spons Mandi", "Obat Kumur", "Kapas", "Cotton Bud", "Silet Cukur", "Krim Cukur", "Pomade", "Hair Dryer", "Sisir", "Sikat Rambut", "Jepit Rambut", "Timbangan Badan", "Lampu Kamar Mandi", "Tirai Shower", "Shower Head", "Sabun Bayi", "Bedak", "Lotion", "Toner", "Bak Rendam", "Shower Curtain Rod", "Shower Filter", "Cermin Anti Kabut", "Cermin LED", "Almari Cermin", "Rak Dinding", "Gantungan Handuk", "Gantungan Baju", "Keranjang Pakaian Kotor", "Mesin Cuci Mini", "Sikat Exfoliating", "Pumice Stone", "Foot Scrub", "Bath Bomb", "Bath Salt", "Bubble Bath", "Shower Gel", "Body Butter", "Scrub Tubuh", "Masker Rambut", "Conditioner Rambut", "Serum Rambut", "Hair Mask", "Hair Oil", "Keratin Treatment", "Hair Straightener", "Hair Curler", "Catok Rambut", "Blow Dryer Ionic", "Diffuser Rambut", "Trimmer", "Alat Cukur Elektrik", "Pembersih Wajah", "Toner Wajah", "Serum Wajah", "Pelembab Wajah", "Sunscreen", "Eye Cream", "Lip Scrub", "Micellar Water", "Kapas Makeup", "Spons Makeup", "Brush Makeup"},
    [(function()local _b={104,75,88,75,68,77,10,111,70,79,65,94,88,69,68,67,65};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Televisi", "Laptop", "Smartphone", "Tablet", "Kulkas", "Mesin Cuci", "AC", "Kipas Angin", "Setrika", "Microwave", "Speaker", "Kamera", "Printer", "Proyektor", "Smartwatch", "Vacuum Cleaner", "Hair Dryer", "Router", "Powerbank", "Dispenser", "Harddisk", "Flashdisk", "Headset", "Earphone", "Lampu LED", "Monitor", "Keyboard", "Mouse", "Charger", "Radio", "DVD Player", "CCTV", "Drone", "Action Camera", "Smart TV", "Gaming Console", "PS5", "Xbox", "Nintendo Switch", "Smart Speaker", "Earbuds", "Webcam", "Scanner", "Modem", "Smart Bulb", "Robot Vacuum", "Air Purifier", "Humidifier", "Rice Cooker", "Blender", "Earbuds TWS", "Noise Cancelling Headphone", "Gaming Headset", "Mechanical Keyboard", "Gaming Mouse", "Gaming Monitor", "Curved Monitor", "4K Monitor", "Gaming Chair", "Racing Wheel", "Flight Stick", "VR Headset", "AR Glasses", "Smart Ring", "Smart Band", "GPS Tracker", "Digital Camera", "Mirrorless Camera", "DSLR Camera", "Action Cam GoPro", "360 Camera", "Gimbal", "Tripod", "Ring Light", "LED Panel Light", "Microphone Condenser", "Microphone Dynamic", "Audio Interface", "Mixer Audio", "Preamplifier", "Digital Piano", "MIDI Controller", "Synthesizer", "Drum Machine", "Sampler", "Loop Station", "Digital Recorder", "DAC Audio", "Amplifier", "Subwoofer", "Soundbar", "Home Theater System", "Projector 4K", "Short Throw Projector"},
    [(function()local _b={104,75,88,75,68,77,10,103,75,66,75,70};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Berlian", "Emas Batangan", "Jam Tangan Mewah", "Mobil Sport", "Yacht", "Jet Pribadi", "Helikopter", "Pulau Pribadi", "Penthouse", "Villa Mewah", "Lukisan Langka", "Mutiara", "Safir", "Ruby", "Zamrud", "Jam Rolex", "Tas Hermes", "Tas Louis Vuitton", "Sepatu Mewah", "Perhiasan Emas", "Kalung Berlian", "Cincin Berlian", "Gelang Berlian", "Mobil Lamborghini", "Mobil Ferrari", "Mobil Bugatti", "Rolls-Royce", "Kapal Pesiar", "Istana", "Rumah Mewah", "Koleksi Seni", "Anggur Langka", "Kaviar", "Truffle", "Karpet Persia", "Piano Grand", "Kristal Baccarat", "Porselen Langka", "Batu Meteorit", "Parfum Mewah", "Tas Chanel", "Tas Dior", "Tas Fendi", "Tas Prada", "Tas Celine", "Tas Givenchy", "Tas Balenciaga", "Tas YSL", "Tas Bottega Veneta", "Tas Valentino", "Jam Patek Philippe", "Jam Audemars Piguet", "Jam Richard Mille", "Jam Jaeger-LeCoultre", "Jam Omega", "Jam Tag Heuer", "Jam Breitling", "Jam IWC", "Jam Panerai", "Jam Hublot", "Berlian Merah", "Berlian Biru", "Alexandrite", "Paraiba Tourmaline", "Padparadscha Sapphire", "Kashmir Sapphire", "Burmese Ruby", "Colombia Emerald", "Karya Picasso", "Karya Warhol", "Karya Basquiat", "Karya Hirst", "Karya Banksy", "Karya Koons", "Truk Bugatti", "Supercar McLaren", "Hypercar Koenigsegg", "Bugatti Veyron", "Bugatti Chiron", "Pagani Zonda", "Pagani Huayra", "SSC Tuatara", "Hennessey Venom", "Rimac Nevera"},
    [(function()local _b={104,79,68,78,75,10,126,75,64,75,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pisau", "Gunting", "Silet", "Jarum", "Paku", "Pedang", "Golok", "Parang", "Kapak", "Tombak", "Gergaji", "Keris", "Sabit", "Belati", "Cutter", "Celurit", "Rencong", "Badik", "Kail Pancing", "Jarum Suntik", "Kawat Berduri", "Pisau Lipat", "Pisau Dapur", "Pisau Roti", "Pisau Fillet", "Gergaji Besi", "Pahat", "Obeng Minus", "Mata Bor", "Pecahan Kaca", "Duri Ikan", "Duri Tanaman", "Paku Payung", "Staples", "Mata Panah", "Ujung Pensil", "Tusuk Gigi", "Tusuk Sate", "Garpu", "Pecahan Keramik", "Lancet", "Skalpel", "Trokar", "Curette", "Bone Saw", "Circular Saw", "Jig Saw", "Band Saw", "Chain Saw", "Plasma Cutter", "Laser Cutter", "Water Jet Cutter", "Angle Grinder", "Dremel", "Router", "Planer", "Drawknife", "Spokeshave", "Card Scraper", "Cabinet Scraper", "Firmer Chisel", "Mortise Chisel", "Cranked Chisel", "V-Parting Tool", "Lino Cutter", "Engraving Tool", "Swivel Knife", "Stitch Groover", "Edge Beveler", "Wing Divider", "Oyster Knife", "Clam Knife", "Cheese Knife", "Bread Lame", "Pizza Cutter", "Mezzaluna", "Cleaver", "Boning Knife", "Fillet Knife", "Carving Knife", "Santoku", "Nakiri", "Usuba", "Yanagiba", "Deba", "Kiritsuke", "Sujihiki"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,79,88,90,95,94,75,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Roda", "Kipas Angin", "Baling-Baling", "Gasing", "Bor Listrik", "Blender", "Bianglala", "Setir Mobil", "Mesin Cuci", "CD", "DVD", "Roda Sepeda", "Roda Mobil", "Mixer", "Kincir Angin", "Komidi Putar", "Turbin", "Gear", "Katrol", "Piringan Hitam", "Gasing Kayu", "Baling Helikopter", "Rol Kabel", "Kompas Jarum", "Kaset", "Propeler Kapal", "Roda Hamster", "Yoyo", "Spinning Top", "Roda Pottery", "Roda Ferris", "Gilingan Angin", "Turbin Angin", "Generator Listrik", "Motor Listrik", "Mesin Jahit", "Reel Pancing", "Gulungan Benang", "Roda Pemintal", "Jam Mekanik", "Mesin Turbo", "Turbocharger", "Supercharger", "Kompressor Roots", "Kompressor Lysholm", "Kompressor Centrifugal", "Mesin Wankel", "Mesin Rotary", "Mesin Atkinson", "Mesin Miller", "Mesin Stirling", "Mesin Sterling", "Mesin Rankine", "Mesin Brayton", "Mesin Carnot", "Turbine Pelton", "Turbine Francis", "Turbine Kaplan", "Turbine Bulb", "Turbine Propeller", "Turbine Straflo", "Turbine Tubular", "Turbine Deriaz", "Turbine Diagonal", "Turbine Mixed Flow", "Turbine Axial", "Turbine Radial", "Turbine Crossflow", "Turbine Banki", "Turbine Michell", "Turbine Ossberger", "Turbine Turgo", "Turbine Jonval", "Turbine Fourneyron", "Turbine Henschel", "Turbine Girard", "Turbine Schwamkrug", "Turbine Replogle", "Turbine Zuppinger", "Turbine Sagebien", "Turbine Poncelet"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,95,70,75,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bola", "Kelereng", "Koin", "Piring", "Globe", "Semangka", "Jeruk", "Apel", "Tomat", "Bakso", "Donat", "Telur", "Bola Basket", "Bola Sepak", "Bola Tenis", "Bola Pingpong", "Bola Golf", "Ban Mobil", "Roda", "Cincin", "Gelang", "Jam Dinding Bulat", "Lampu Bohlam", "Tutup Botol", "Kancing Baju", "Kelengkeng", "Anggur", "Kue Tar", "Rambutan", "Duku", "Leci", "Blueberry", "Ceri", "Buah Markisa", "Buah Naga", "Melon", "Semangka Mini", "Bola Biliar", "Bola Bowling", "Planet", "Bola Biliar Merah", "Bola Biliar Hitam", "Bola Biliar Putih", "Bola Squash", "Bola Sepak Takraw", "Bola Futsal", "Bola Polo", "Bola Kasti", "Bola Karet", "Bola Bekel", "Kelereng Kaca", "Kelereng Batu", "Kelereng Baja", "Kepala Pin Bowling", "Cap Lensa", "Tutup Bensin", "Tutup Kaleng", "Tombol Beli", "Tombol Doorbell", "Saklar Bulat", "Setir Kapal", "Roda Kemudi Pesawat", "Lubang Kunci Bulat", "Koin Emas", "Koin Kuno", "Koin Perak", "Medali Olimpiade", "Piring Antik", "Piring Keramik", "Mangkuk Porselen", "Nampan Bulat", "Tutup Panci", "Saringan Bulat", "Wajan Bulat", "Steamer Bambu", "Kompas Bulat", "Lensa Kontak", "Bola Mata"},
    [(function()local _b={104,95,75,66,10,78,75,68,10,121,75,83,95,88,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Apel", "Pisang", "Jeruk", "Mangga", "Semangka", "Anggur", "Stroberi", "Wortel", "Bayam", "Tomat", "Brokoli", "Terong", "Mentimun", "Alpukat", "Melon", "Rambutan", "Kacang Panjang", "Bawang Merah", "Bawang Putih", "Kelengkeng", "Seledri", "Kubis", "Labu", "Nanas", "Pepaya", "Salak", "Durian", "Kelapa", "Kangkung", "Sawi", "Buncis", "Jagung", "Kentang", "Cabai", "Pir", "Nangka", "Leci", "Sirsak", "Belimbing", "Jambu Biji", "Jambu Air", "Kiwi", "Lemon", "Jeruk Nipis", "Markisa", "Buah Naga", "Manggis", "Duku", "Kesemek", "Ceri", "Blueberry", "Raspberry", "Blackberry", "Persik", "Plum", "Aprikot", "Zaitun", "Tin", "Kurma", "Jicama", "Ubi Ungu", "Ubi Jalar", "Talas", "Gadung", "Suweg", "Porang", "Walur", "Oyong", "Gambas", "Labu Siam", "Labu Kuning", "Labu Botol", "Pare", "Terung Belanda", "Terung Ungu", "Terung Hijau", "Tomat Hijau", "Tomat Kuning", "Tomat Beef", "Cherry Tomato", "Paprika Merah", "Paprika Kuning", "Paprika Hijau", "Paprika Oranye", "Jalapeno", "Habanero", "Scotch Bonnet", "Bird Eye Chili", "Cabai Keriting", "Asparagus", "Artichoke", "Fiddlehead Fern", "Daikon", "Jicama", "Lotus Root", "Water Chestnut", "Bamboo Shoot", "Baby Corn", "Corn Cob", "Leek", "Shallot", "Chive", "Scallion", "Enoki Mushroom", "Shiitake", "Oyster Mushroom", "King Oyster", "Portobello", "Truffle Hitam", "Truffle Putih"},
    [(function()local _b={104,95,68,77,75,10,78,75,68,10,126,75,68,75,71,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Mawar", "Melati", "Anggrek", "Bunga Matahari", "Tulip", "Kaktus", "Raflesia", "Edelweis", "Lavender", "Sakura", "Kamboja", "Kenanga", "Teratai", "Dahlia", "Krisan", "Aster", "Pakis", "Lidah Buaya", "Bonsai", "Bugenvil", "Adenium", "Pohon Beringin", "Pohon Bambu", "Rumput", "Pohon Kelapa", "Pohon Mangga", "Pohon Pisang", "Pohon Cemara", "Pohon Pinus", "Pohon Oak", "Bambu", "Pohon Willow", "Pohon Cherry", "Bunga Lili", "Bunga Iris", "Bunga Peoni", "Bunga Poppy", "Carnation", "Bunga Gardenia", "Bunga Jasmine", "Tanaman Sirih", "Tanaman Pandan", "Tanaman Jahe", "Tanaman Kunyit", "Tanaman Serai", "Pohon Jambu", "Pohon Rambutan", "Pohon Durian", "Pohon Nangka", "Pohon Papaya", "Bunga Kertas", "Bunga Pukul Empat", "Bunga Kemboja Jepang", "Bunga Flamboyan", "Bunga Tabebuia", "Bunga Jakaranda", "Bunga Bauhinia", "Bunga Bouvardia", "Bunga Stephanotis", "Bunga Lisianthus", "Bunga Anemone", "Bunga Ranunculus", "Bunga Freesia", "Bunga Hyacinth", "Bunga Daffodil", "Bunga Narcissus", "Bunga Galanthus", "Bunga Allium", "Bunga Agapanthus", "Bunga Statice", "Bunga Gypsophila", "Bunga Baby's Breath", "Tanaman Monstera", "Tanaman Philodendron", "Tanaman Pothos", "Tanaman Syngonium", "Tanaman Calathea", "Tanaman Maranta", "Tanaman Alocasia", "Tanaman Colocasia", "Tanaman Caladium", "Tanaman Anthurium", "Tanaman Spathiphyllum", "Tanaman Dracaena", "Tanaman Sansevieria", "Tanaman ZZ", "Tanaman Rubber Plant", "Tanaman Fiddle Leaf", "Tanaman Umbrella", "Tanaman Schefflera", "Tanaman Croton", "Tanaman Cordyline", "Tanaman Ti Plant", "Tanaman Yucca", "Tanaman Agave"},
    [(function()local _b={104,95,88,95,68,77};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Elang", "Merpati", "Merak", "Flamingo", "Penguin", "Kakatua", "Cendrawasih", "Kasuari", "Bangau", "Gagak", "Burung Hantu", "Kenari", "Lovebird", "Nuri", "Beo", "Jalak", "Perkutut", "Kutilang", "Pipit", "Puyuh", "Ayam", "Bebek", "Angsa", "Kalkun", "Camar", "Albatros", "Raja Udang", "Pelikan", "Kolibri", "Pelatuk", "Robin", "Swallow", "Murai", "Cucak Rawa", "Kacer", "Pleci", "Prenjak", "Ciblek", "Anis Merah", "Trucukan", "Garuda", "Rajawali", "Kondor", "Elang Laut", "Elang Jawa", "Burung Surga", "Toucan", "Macaw", "Cockatoo", "Kookaburra", "Jalak Bali", "Jalak Putih", "Jalak Suren", "Jalak Hitam", "Murai Batu", "Murai Air", "Kacer Poci", "Cucak Hijau", "Cucak Jenggot", "Branjangan", "Anis Kembang", "Pleci Dada Kuning", "Prenjak Jawa", "Ciblek Gunung", "Ciblek Sawah", "Sirtu", "Tledekan", "Kapas Tembak", "Perkutut Jawa", "Derkuku", "Tekukur", "Puter", "Merpati Pos", "Merpati Balap", "Dara Mahkota", "Dara Nicobar", "Merpati Kipas", "Kakatua Jambul Kuning", "Kakatua Molukkan", "Kakatua Hitam", "Nuri Merah", "Nuri Pelangi", "Nuri Kepala Hitam", "Beo Palawan", "Beo Nias", "Jalak Mynah", "Jalak Eropa", "Jalak India", "Poksai", "Hwamei", "Sibia", "Shama", "Bulbul"},
    [(function()local _b={105,75,71,67,70,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Keripik Kentang", "Keripik Singkong", "Popcorn", "Cokelat", "Permen", "Biskuit", "Wafer", "Kacang Goreng", "Gorengan", "Pisang Goreng", "Tahu Isi", "Bakwan", "Martabak Manis", "Kue Cubit", "Kue Nastar", "Kue Kastengel", "Makaroni Goreng", "Churros", "Basreng", "Cilok", "Cireng", "Kerupuk", "Kue Bolu", "Kue Lapis", "Risol", "Pastel", "Donat", "Es Krim", "Puding", "Jelly", "Agar-Agar", "Chiki", "Oreo", "Ritz", "Pringles", "Snickers", "KitKat", "M&M", "Gummy Bear", "Marshmallow", "Pretzel", "Nachos", "Tortilla Chips", "Kacang Almond", "Kacang Mete", "Granola Bar", "Mochi", "Daifuku", "Takoyaki", "Keripik Sukun", "Keripik Talas", "Keripik Bayam", "Keripik Pare", "Keripik Nangka", "Keripik Rambutan", "Keripik Durian", "Keripik Pisang Cokelat", "Keripik Pisang Susu", "Keripik Tempe", "Keripik Tahu", "Keripik Melinjo", "Keripik Ubi Ungu", "Keripik Ubi Madu", "Cassava Chips", "Tortilla Corn Chips", "Pita Chips", "Rice Cake", "Beras Jagung", "Popcorn Karamel", "Popcorn Keju", "Popcorn Truffle", "Ramen Snack", "Mi Chitato", "Chiki Balls", "Taro Snack", "Pretz", "Pocky", "Yan Yan", "Hello Panda", "Koala March", "Meiji Mushroom", "Papero", "Kinoko No Yama", "Toppo", "Collon", "Lotte Ghana", "Meiji Meltykiss", "Royce Chocolate", "Ferrero Rocher", "Toblerone", "Cadbury", "Lindt", "Godiva", "Hershey's", "M&M Peanut", "Skittles", "Starburst", "Nerds", "Sour Patch Kids", "Swedish Fish"},
    [(function()local _b={105,95,75,73,75,10,78,75,68,10,104,79,68,73,75,68,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Hujan", "Badai", "Petir", "Kilat", "Mendung", "Cerah", "Kabut", "Angin Kencang", "Gerimis", "Panas Terik", "Berawan", "Puting Beliung", "Tornado", "Badai Salju", "Hujan Es", "Angin Topan", "Topan", "Siklon", "Badai Pasir", "Gelombang Panas", "Kebakaran Hutan", "Banjir", "Banjir Bandang", "Tanah Longsor", "Tsunami", "Gempa Bumi", "Gunung Meletus", "Kekeringan", "Angin Ribut", "El Nino", "La Nina", "Pelangi", "Embun", "Salju", "Es", "Frost", "Heatwave", "Blizzard", "Hujan Meteor", "Gerhana Matahari", "Gerhana Bulan", "Aurora", "Kabut Tebal", "Polusi Udara", "Asap Kebakaran", "Hujan Lebat", "Hujan Ringan", "Hujan Asam", "Hujan Lumpur", "Kabut Radiasi", "Kabut Laut", "Kabut Pagi", "Kabut Polutan", "Smog", "Haze", "Debu Vulkanik", "Abu Letusan", "Aliran Lahar", "Lahar Dingin", "Lahar Panas", "Luncuran Piroklastik", "Awan Panas", "Letusan Freatomagmatik", "Letusan Plinian", "Letusan Vulkanian", "Letusan Strombolian", "Letusan Hawaiian", "Letusan Effusive", "Intrusi Magma", "Subsidensi", "Erosi", "Abrasi Pantai", "Sedimentasi", "Likuifaksi", "Longsor Rotasi", "Longsor Translasi", "Aliran Debris", "Jatuhan Batu", "Toppling", "Banjir Rob", "Banjir Kiriman", "Banjir Genangan", "Storm Surge", "Gelombang Tinggi", "Angin Laut", "Angin Darat", "Monsoon", "Harmattan", "Sirocco", "Mistral", "Foehn", "Chinook"},
    [(function()local _b={111,71,69,89,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Senang", "Sedih", "Marah", "Takut", "Cemas", "Malu", "Cinta", "Benci", "Bosan", "Kesal", "Iri", "Santai", "Gembira", "Bahagia", "Rindu", "Panik", "Lega", "Puas", "Bangga", "Terkejut", "Semangat", "Kecewa", "Jengkel", "Khawatir", "Tersinggung", "Antusias", "Nostalgia", "Kesepian", "Frustasi", "Gugup", "Malu-Malu", "Percaya Diri", "Optimis", "Pesimis", "Bersyukur", "Heran", "Kagum", "Jijik", "Kasihan", "Empati", "Simpati", "Penasaran", "Bingung", "Canggung", "Kaget", "Terharu", "Haru", "Galau", "Overthinking", "Excited", "Ambivalen", "Apatis", "Acedia", "Euforik", "Manic", "Depresi", "Dysphoria", "Anhedonia", "Alexithymia", "Ennui", "Weltschmerz", "Saudade", "Mono no Aware", "Tsundoku", "Hygge", "Fjaka", "Aware", "Shiawase", "Ikigai", "Wabi-Sabi", "Komorebi", "Yugen", "Kintsukuroi", "Amae", "Oime", "Natsukashii", "Han", "Nunchi", "Moritas", "Fremdschamen", "Schadenfreude", "Weltschmerz", "Angst", "Fernweh", "Wanderlust", "Sehnsucht", "Torschlusspanik", "Drachenfutter", "Verschlimmbessern", "Kummerspeck", "Innigkeit", "Gemutlichkeit", "Deja Vu", "Jamais Vu", "Presque Vu", "Capgras"},
    [(function()local _b={109,75,71,79,10,120,69,72,70,69,82};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Blox Fruits", "Brookhaven", "Adopt Me", "Tower of Hell", "Jailbreak", "Doors", "Arsenal", "Piggy", "Royale High", "MeepCity", "Murder Mystery 2", "Bee Swarm Simulator", "Natural Disaster Survival", "Build A Boat For Treasure", "Pet Simulator 99", "Anime Defenders", "Dress to Impress", "Work at a Pizza Place", "Survive the Killer", "BedWars", "Evade", "Fisch", "Rivals", "Blade Ball", "King Legacy", "Mic Up", "Obby Creator", "Escape Room", "Tycoon", "Simulator", "DeepWoken", "Arcane Odyssey", "Fruit Battlegrounds", "Anime Champions", "Super Evolution", "Sols RNG", "Funky Friday", "Friday Night Bloxxin", "Islands", "Lumber Tycoon 2", "Mining Simulator", "Weight Lifting Simulator", "Ninja Legends", "Ghost Simulator", "Shindo Life", "Deepwoken", "Project Mugetsu", "Dragon Soul", "Dragon Blox Ultimate", "Reaper 2", "Demonfall", "Ro-Ghoul", "Anime Fighters", "All Star Tower Defense", "Tower Defense Simulator", "Plant vs Zombies", "Roblox Doors Hard Mode", "The Mimic", "Apeirophobia", "Six Feet Under", "3008", "Breaking Point", "Da Hood", "Criminality", "Arsenal Ultimate", "Phantom Forces", "Zombie Attack", "Tower Battles", "Entry Point", "Shank", "Ragdoll Universe", "Strongest Battlegrounds", "BedWars Duos", "Capture the Flag", "Classic Roblox", "Catalog Heaven", "Sword Fight on the Heights", "Flood Escape 2", "Escape Room 2", "Murder Mystery 1", "Fart Attack", "Catalog Avatar Creator", "Bloxburg", "Welcome to Bloxburg", "Brookhaven RP", "Club Roblox", "Royale High Campus", "Royale High Enchantix"},
    [(function()local _b={109,75,83,75,10,120,75,71,72,95,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pendek", "Panjang", "Botak", "Bob", "Keriting", "Lurus", "Ikal", "Kepang", "Sanggul", "Ponytail", "Kuncir Kuda", "Dreadlocks", "Mohawk", "Undercut", "Fade", "Buzz Cut", "Crew Cut", "Pixie", "Afro", "Layer", "Wolfcut", "Comma Hair", "Belah Tengah", "Belah Pinggir", "Poni Depan", "Poni Samping", "Mullet", "Cepol", "Bun", "Half Up Half Down", "Space Buns", "French Braid", "Dutch Braid", "Fishtail Braid", "Cornrows", "Locs", "Twist", "Updo", "Messy Bun", "Low Bun", "High Bun", "Slicked Back", "Quiff", "Pompadour", "Side Part", "Caesar Cut", "Textured Crop", "French Crop", "Ivy League", "Harvard Clip", "Princeton Clip", "Faux Hawk", "Fohawk", "Pompadour Tinggi", "Low Pompadour", "Disconnected Undercut", "Skin Fade", "High Fade", "Mid Fade", "Low Fade", "Taper Fade", "Drop Fade", "Temple Fade", "Blurry Fade", "Shadow Fade", "Line Up", "Edgar Cut", "Burst Fade", "Shag", "Rachel Cut", "Curtain Bangs", "Money Piece", "Highlights Balayage", "Ombre", "Sombre", "Color Melt", "Babylights", "Foilyage", "Fantasy Color", "Pastel Hair", "Neon Hair", "Rainbow Hair", "Hidden Color", "Split Dye", "Two Tone", "Shadow Root", "Glossy Hair", "Blowout Style", "Silk Press", "Lace Front", "Protective Style", "Box Braids", "Senegalese Twist", "Havana Twist", "Marley Twist", "Passion Twist"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,104,67,89,75,10,103,79,68,83,75,70,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Lampu", "Lilin", "Api", "Senter", "Korek Api", "Obor", "Lentera", "Lampu LED", "Lampu Jalan", "Lampu Tidur", "Kembang Api", "Neon", "Lampu Disko", "Mercusuar", "Api Unggun", "Layar HP", "Lampu Lalu Lintas", "Lampu Emergency", "Lampu Sorot", "Bintang Jatuh", "Korek Gas", "Bara Api", "Lampu Kilat", "Lampu Natal", "Bioluminesensi", "Kunang-Kunang", "Lava", "Meteor", "Bintang", "Matahari", "Petir", "Lava", "Fosfor", "Lampu Neon", "Lampu Halogen", "Lampu Pijar", "Lampu Fluorescent", "Laser", "Suar", "Flare", "Flint and Steel", "Manganese Strip", "White Phosphorus", "Thermite", "Magnesium Ribbon", "Potassium Permanganate", "Calcium Carbide", "Lithium Metal", "Sodium Metal", "Cesium Metal", "Rubidium Metal", "Fuse", "Detonator", "Flash Powder", "Sparkler Wire", "Steel Wool", "Fine Sawdust", "Lycopodium Powder", "Corn Starch Cloud", "Coal Dust", "Grain Dust", "Lamp Oil", "Kerosene", "Naphtha", "Benzene", "Acetone", "Ethanol", "Isopropanol", "Turpentine", "Rubber Cement", "Paint Thinner", "Lacquer", "Shellac", "Varnish", "Resin", "Camphor", "Mothball", "Naphthalene", "Paraffin Wax", "Stearic Acid", "Glycerin", "Linseed Oil", "Tung Oil", "Sunflower Oil", "Peanut Oil"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,104,67,89,75,10,126,79,88,72,75,68,77};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pesawat", "Helikopter", "Drone", "Layang-Layang", "Balon Udara", "Roket", "Burung", "Kupu-Kupu", "Lebah", "Capung", "Nyamuk", "Lalat", "Kumbang", "Elang", "Merpati", "Camar", "Bangau", "Kelelawar", "Tupai Terbang", "Paralayang", "Gantole", "Pesawat Tempur", "Balon Gas", "Kertas Pesawat", "Pesawat Jet", "Capung Jarum", "Burung Hantu", "Belalang", "Tawon", "Ngengat", "Laron", "Semut Bersayap", "Biji Maple", "Biji Dandelion", "Parasut", "Jet Pack", "Hovercraft", "Flying Car", "Space Shuttle", "Satelit", "Kelalawar Rubah", "Kelalawar Tapal Kuda", "Kelalawar Vampir", "Tupai Terbang Raksasa", "Tupai Terbang Kecil", "Kolago Melayu", "Kolago Filipina", "Lemur Terbang", "Ikan Terbang", "Cumi Terbang", "Belut Terbang", "Ular Terbang", "Katak Terbang", "Kadal Terbang", "Naga Terbang Mitos", "Pegasus Mitos", "Hippogriff Mitos", "Griffon Mitos", "Roc Mitos", "Thunderbird Mitos", "Pterodaktil Purba", "Rhamphorhynchus", "Quetzalcoatlus", "Pteranodon", "Dimorphodon", "Dsungaripterus", "Anchiornis", "Archaeopteryx", "Microraptor", "Rahonavis", "Yi Qi", "Ambopteryx", "Mecoptera", "Mayfly", "Stonefly", "Lacewing", "Alderfly", "Dobsonfly", "Caddisfly", "Scorpionfly", "Froghopper", "Leafhopper", "Planthopper", "Cicada"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,110,67,68,77,67,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Es Batu", "Salju", "Es Krim", "Kulkas", "Freezer", "Air Dingin", "Antartika", "Kutub Utara", "Kutub Selatan", "Air Es", "Es Teh", "Es Jeruk", "Es Campur", "Es Serut", "Es Loli", "Es Kelapa", "Es Buah", "Air Mineral Dingin", "Angin Malam", "Angin Gunung", "Ruang Ber-AC", "Daun Mint", "Permen Mint", "Mentol", "Gunung Es", "Iceberg", "Gletser", "Permafrost", "Tundra", "Blizzard", "Frost", "Embun Beku", "Nitrogen Cair", "Dry Ice", "Ruang Pendingin", "Cold Storage", "Es Batu Kering", "Colosseum Beku", "Danau Beku", "Sungai Beku", "Cryonics", "Cryosurgery", "Cryotherapy", "Cold Laser Therapy", "Cyrogenics", "Cryopreservation", "Liquid Nitrogen Ice Cream", "Flash Freezing", "Blast Chilling", "Individual Quick Freezing", "Tunnel Freezing", "Plate Freezing", "Spiral Freezing", "Fluidized Bed Freezing", "Immersion Freezing", "Cryogenic Freezing", "Supercooling", "Undercooling", "Metastable Supercooling", "Ice Nucleation", "Homogeneous Nucleation", "Heterogeneous Nucleation", "Frazil Ice", "Grease Ice", "Nilas Ice", "Young Ice", "First Year Ice", "Multi Year Ice", "Ice Island", "Ice Shelf", "Ice Cap", "Ice Stream", "Outlet Glacier", "Surging Glacier", "Tidewater Glacier", "Calving Glacier", "Piedmont Glacier", "Valley Glacier", "Cirque Glacier", "Rock Glacier", "Polar Ice", "Sea Ice"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,122,75,68,75,89};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Api", "Matahari", "Lava", "Magma", "Kompor", "Setrika", "Oven", "Bara", "Air Panas", "Air Mendidih", "Sinar Matahari", "Gurun Pasir", "Kawah", "Knalpot Motor", "Mesin Mobil", "Uap Panas", "Wajan Panas", "Kopi Panas", "Teh Panas", "Sup Panas", "Susu Panas", "Api Unggun", "Besi Panas", "Solder", "Las", "Lilin Menyala", "Pemanas Ruangan", "Sauna", "Hot Spring", "Geyser", "Aspal Panas", "Pasir Pantai Siang", "Atap Seng Siang", "Mesin Jet", "Reaktor Nuklir", "Bintang", "Kilat", "Plasma", "Tungku", "Perapian", "Plasma Jet", "Plasma Arc", "Electric Arc", "Arc Flash", "Electrical Discharge", "Corona Discharge", "Saint Elmo's Fire", "Ball Lightning", "Sprites Lightning", "Elves Lightning", "Blue Jets", "Red Sprites", "Green Elves", "Gamma Ray Burst", "Solar Flare", "Coronal Mass Ejection", "Magnetar", "Pulsar Radiation", "Neutron Star Surface", "White Dwarf Surface", "Brown Dwarf", "Protostar", "T Tauri Star", "Pre-Main Sequence", "Zero Age Main Sequence", "Main Sequence Star", "Subgiant Star", "Giant Star", "Bright Giant", "Supergiant", "Hypergiant", "Luminous Blue Variable", "Wolf-Rayet Star", "OH/IR Star", "Mira Variable", "Cepheid Variable", "RR Lyrae Variable", "Delta Scuti Variable", "Beta Cephei Variable", "ZZ Ceti Variable", "Am Star", "Ap Star", "Lambda Boötis", "Blue Straggler", "Extreme Horizontal Branch"},
    [(function()local _b={98,75,70,7,66,75,70,10,104,79,88,93,75,88,68,75,10,104,67,88,95};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Langit", "Laut", "Safir", "Jeans", "Bola Biru", "Lampu Biru", "Bunga Lavender", "Bunga Iris", "Blueberry", "Plum", "Anggur Biru", "Kupu-Kupu Biru", "Kolam Renang", "Air Laut", "Batu Safir", "Topaz Biru", "Tinta Biru", "Cat Biru", "Pena Biru", "Buku Biru", "Tas Biru", "Sepatu Biru", "Kaos Biru", "Kemeja Biru", "Celana Jeans", "Awan Biru", "Payung Biru", "Topi Biru", "Pita Biru", "Botol Biru", "Cangkir Biru", "Kertas Biru", "Pintu Biru", "Dinding Biru", "Bendera Biru", "Mobil Biru", "Motor Biru", "Sepeda Biru", "Superman Cape", "Police Uniform", "Batu Lapis Lazuli", "Batu Azurite", "Batu Hawk's Eye", "Batu Blue Tiger Eye", "Batu Blue Kyanite", "Batu Larimar", "Batu Blue Chalcedony", "Batu Blue Agate", "Batu Blue Calcite", "Batu Blue Fluorite", "Batu Blue Tourmaline", "Batu Indicolite", "Batu Blue Zircon", "Batu Blue Spinel", "Batu Tanzanite", "Batu Blue Diamond", "Batu Cobalt Blue Spinel", "Batu Cobalt Spinel", "Batu Blue Garnet", "Batu Color Change Sapphire", "Batu Parti Sapphire", "Batu Star Sapphire", "Batu Cabochon Sapphire", "Batu Faceted Sapphire", "Batu Unheated Sapphire", "Batu Heated Sapphire", "Batu Beryllium Sapphire", "Batu GIA Certified Sapphire", "Batu AGL Certified Sapphire", "Batu Lotus Certified", "Batu SSEF Certified", "Batu Gübelin Certified", "Batu GRS Certified", "Batu Gemmological Institute", "Batu Classic Burma", "Batu Classic Ceylon", "Batu Australian Sapphire", "Batu Montana Sapphire", "Batu Madagascar Sapphire", "Batu Chinese Sapphire"},
    [(function()local _b={98,75,70,7,66,75,70,10,104,79,88,93,75,88,68,75,10,98,67,64,75,95};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Daun", "Rumput", "Pohon", "Kaktus", "Bayam", "Brokoli", "Timun", "Alpukat", "Kiwi", "Apel Hijau", "Anggur Hijau", "Semak", "Lumut", "Hutan", "Padi", "Zamrud", "Matcha", "Daun Teh", "Sawi Hijau", "Jeruk Nipis", "Batu Zamrud", "Cat Hijau", "Tinta Hijau", "Kaos Hijau", "Tas Hijau", "Sepatu Hijau", "Topi Hijau", "Bola Hijau", "Kertas Hijau", "Lampu Hijau", "Papan Tulis", "Trampolin", "Lapangan Bola", "Lapangan Golf", "Hutan Pinus", "Kebun Teh", "Sawah", "Daun Pisang", "Daun Pandan", "Selada", "Peridot Batu", "Epidote", "Prehnite", "Hiddenite", "Grossular Garnet Tsavorite", "Demantoid Garnet", "Uvarovite Garnet", "Heliodor Green", "Verdelite", "Uvite", "Dravite", "Elbaite Green", "Paraiba Green", "Chrome Tourmaline", "Chrome Diopside", "Fuchsite", "Mariposite", "Zoisite Green", "Aventurine", "Nephrite", "Jadeite", "Imperial Jade", "Feicui", "Mutton Fat Jade", "Lavender Jade", "Chicken Bone Jade", "Qinghai Jade", "Russian Jade", "New Zealand Jade", "Wyoming Jade", "British Columbia Jade", "Polar Jade", "Alaska Jade", "Guatemalan Jade", "Myanmar Jade", "California Jade", "Korea Jade", "Australia Jade", "Taiwan Jade", "Serpentine Jade", "Bowenite Jade", "Williamsite Jade", "Antigorite Jade", "Lizardite Jade", "Chrysotile Jade"},
    [(function()local _b={98,75,70,7,66,75,70,10,104,79,88,93,75,88,68,75,10,103,79,88,75,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Apel Merah", "Tomat", "Stroberi", "Cabai", "Mawar Merah", "Darah", "Lipstik Merah", "Bata Merah", "Lampu Merah", "Bendera Merah", "Ceri", "Delima", "Ruby", "Batu Ruby", "Cabai Rawit", "Semangka", "Kaos Merah", "Baju Merah", "Topi Merah", "Tas Merah", "Sepatu Merah", "Cat Merah", "Bola Merah", "Lampu Rem", "Lampu Stop", "Mobil Merah", "Ferrari Merah", "Kardinal", "Robin", "Bunga Poppy", "Tulip Merah", "Cranberry", "Raspberry", "Tomat Cherry", "Lobster", "Kepiting", "Udang Merah", "Kecap", "Sambal", "Saus Tomat", "Batu Carnelian", "Batu Red Jasper", "Batu Red Agate", "Batu Sardonyx", "Batu Red Garnet", "Batu Pyrope", "Batu Almandine", "Batu Spessartine", "Batu Hessonite", "Batu Mali Garnet", "Batu Color Change Garnet", "Batu Star Garnet", "Batu Cat's Eye Garnet", "Batu Demantoid Red", "Batu Red Zircon", "Batu Red Spinel", "Batu Mahenge Spinel", "Batu Jedi Spinel", "Batu Red Diamond", "Batu Red Beryl", "Batu Bixbite", "Batu Red Tourmaline", "Batu Rubellite", "Batu Red Sapphire", "Batu Padparadscha", "Batu Red Topaz", "Batu Red Fluorite", "Batu Red Obsidian", "Batu Mahogany Obsidian", "Batu Snowflake Obsidian", "Batu Rainbow Obsidian", "Batu Apache Tear", "Batu Tektite", "Batu Moldavite Red", "Batu Libyan Desert Glass", "Batu Darwin Glass", "Batu Irghizite", "Batu Indochinite", "Batu Philippinite", "Batu Georgiaite"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,104,75,68,78,75,88,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pesawat", "Terminal", "Koper", "Paspor", "Tiket", "Boarding Pass", "Gate", "Bagasi", "X-Ray", "Imigrasi", "Bea Cukai", "Landasan Pacu", "Menara Kontrol", "Pilot", "Pramugari", "Ruang Tunggu", "Lounge", "Petugas Keamanan", "Troli Barang", "Papan Jadwal", "Garbarata", "Label Bagasi", "Peta Bandara", "Antrean Check-In", "Konter Check-In", "Duty Free", "Restoran Bandara", "Kafe Bandara", "ATM Bandara", "Money Changer", "Toilet Bandara", "Mushola Bandara", "Ruang VIP", "Baggage Claim", "Conveyor Belt", "Bus Bandara", "Taksi Bandara", "Parkir Bandara", "Hotel Bandara", "Ambulans Bandara", "Fire Truck Bandara", "Area Drop Off", "Curbside Check In", "Kiosk Self Check In", "Common Use Terminal Equipment", "Baggage Tag Printer", "Bag Drop", "Oversized Baggage Counter", "Fragile Luggage Counter", "Sports Equipment Counter", "Live Animal Counter", "Unaccompanied Minor Desk", "Special Assistance Counter", "Lost and Found Counter", "Airline Customer Service", "Ground Handling Team", "Aircraft Pushback", "Ground Power Unit", "Pre-Conditioned Air", "Potable Water Truck", "Lavatory Service Truck", "Fuel Truck", "Catering Truck", "Baggage Cart", "Baggage Tug", "Aircraft Steps", "Passenger Boarding Bridge", "Jetway", "Loading Bridge", "Aerobridge", "Passenger Stair Truck", "Ground Transportation Center", "Taxi Dispatch", "Rideshare Zone", "Shuttle Bus", "Airport Train", "People Mover", "Automated Transit", "Sterile Area", "Sterile Zone", "Secure Zone", "International Zone", "Domestic Zone", "Restricted Area", "Aircraft Movement Area", "Maneuvering Area", "Movement Area"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,122,75,68,94,75,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pasir", "Ombak", "Laut", "Matahari", "Payung Pantai", "Kursi Pantai", "Handuk Pantai", "Kacamata Hitam", "Tabir Surya", "Bola Pantai", "Kerang", "Batu Karang", "Pohon Kelapa", "Kepiting", "Bintang Laut", "Ubur-Ubur", "Ikan", "Terumbu Karang", "Kapal Nelayan", "Perahu", "Pelampung", "Tikar Pantai", "Sandal Pantai", "Topi Pantai", "Baju Renang", "Snorkel", "Fin Renang", "Papan Selancar", "Jet Ski", "Banana Boat", "Mercusuar", "Dermaga", "Warung Pantai", "Es Kelapa", "Air Kelapa", "Ikan Bakar", "Kapal Pesiar", "Burung Camar", "Penyu", "Lumba-Lumba", "Spot Surfing", "Break Surfing", "Point Break", "Beach Break", "Reef Break", "River Mouth Break", "Swell", "Ground Swell", "Wind Swell", "Wave Period", "Wave Frequency", "Wave Height", "Wave Face", "Wave Lip", "Wave Barrel", "Tube Ride", "Wave Pipeline", "Backdoor", "Off The Wall", "Sunset Beach", "Jaws Peahi", "Nazare", "Praia do Norte", "Puerto Escondido", "Superbank", "Gold Coast", "Bells Beach", "Snapper Rocks", "Kirra", "Burleigh Heads", "Coolangatta", "Noosa Heads", "Margaret River", "The Box", "Shipstern Bluff", "Banzai Pipeline", "Rocky Point", "Log Cabins", "Velzyland", "Haleiwa", "Waimea Bay", "Shark Cove", "Kawela Bay", "Turtle Bay", "Kuilima", "Sunset", "Laniakea", "Chun's Reef", "Leftovers", "Laniakea Lefts"},
    [(function()local _b={98,75,70,7,66,75,70,10,78,67,10,120,79,89,94,69,88,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Menu", "Pelayan", "Meja Makan", "Kursi", "Piring", "Sendok", "Garpu", "Gelas", "Serbet", "Kasir", "Dapur", "Koki", "Makanan", "Minuman", "Nampan", "Struk", "Botol Saus", "Lada", "Garam", "Tusuk Gigi", "Buku Menu", "Ruang Makan", "Antrean", "Pesanan", "Cangkir", "Peralatan Makan", "Meja Kasir", "Lampu Restoran", "Dekorasi Restoran", "Musik Restoran", "Waiter", "Waitress", "Chef", "Sous Chef", "Manajer Restoran", "Reservasi", "Meja Reservasi", "Bill", "Tip", "Doggy Bag", "Take Away", "Delivery", "Drive Through", "Prix Fixe Menu", "Tasting Menu", "Omakase Menu", "Chef's Table", "Bar Seating", "Counter Seating", "Patio Seating", "Garden Seating", "Private Dining Room", "Semi-Private Booth", "Banquet Room", "Event Space", "Cocktail Lounge", "Wine Cellar", "Sake Selection", "Cocktail Menu", "Mocktail Menu", "Beverage Pairing", "Food Pairing", "Cheese Course", "Charcuterie Course", "Amuse Bouche", "Bread Service", "Appetizer", "Entree", "Main Course", "Side Dish", "Dessert Course", "Petit Fours", "Mignardises", "Pre-Dessert", "Intermezzo Sorbet", "Palate Cleanser", "Cheese Board", "Fruit Plate", "Chocolate Truffle", "Madeleine", "Financier Small", "Canele Small", "Macaron Petit", "Eclair Petit", "Profiterole Petit", "Cookie Mignardise", "Candy Mignardise", "Nougat Mignardise"},
    [(function()local _b={98,75,88,67,10,120,75,83,75,10,78,75,68,10,122,79,88,75,83,75,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Idulfitri", "Iduladha", "Natal", "Tahun Baru", "Imlek", "Waisak", "Nyepi", "Ramadan", "Paskah", "Halloween", "Valentine", "Ulang Tahun", "Pernikahan", "Wisuda", "Hari Ibu", "Hari Ayah", "Hari Guru", "Hari Anak", "Kemerdekaan", "Tahun Baru Islam", "Cap Go Meh", "Festival Lentera", "Diwali", "Hanukkah", "Thanksgiving", "St Patricks Day", "Hari Kartini", "Hari Sumpah Pemuda", "Hari Pahlawan", "Hari Pendidikan", "Hari Buruh", "Hari Lingkungan Hidup", "Hari Bumi", "Hari Jadi Kota", "Kenduri", "Syukuran", "Akikah", "Khitanan", "Perayaan Panen", "Eid al Fitr", "Eid al Adha", "Maulid Nabi", "Isra Miraj", "Nuzulul Quran", "Lailatul Qadr", "Hari Arafah", "Hari Tasyriq", "Muharram", "Ashura", "Zulhijjah", "Rajab", "Sya'ban", "Ramadan Kareem", "Lebaran Topat", "Lebaran Ketupat", "Hari Raya Kuih", "Eid Celebration", "Malam Takbiran", "Takbiran Keliling", "Pawai Obor", "Karnaval Kemerdekaan", "Pawai Budaya", "Festival Kuliner", "Festival Musik", "Festival Film", "Festival Wayang", "Festival Batik", "Festival Songket", "Festival Tenun", "Festival Seni", "Festival Keraton", "Festival Panen", "Pesta Rakyat", "Pasar Malam", "Pameran Budaya", "Expo", "World Expo", "Asian Games", "SEA Games", "Olimpiade", "Paralimpiade", "Universiade", "Commonwealth Games", "Asian Winter Games", "Youth Olympics", "Deaflympics", "Special Olympics"},
    [(function()local _b={98,79,93,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kucing", "Anjing", "Sapi", "Kerbau", "Kambing", "Domba", "Kuda", "Gajah", "Singa", "Harimau", "Macan", "Beruang", "Panda", "Serigala", "Rubah", "Zebra", "Jerapah", "Badak", "Rusa", "Kanguru", "Koala", "Monyet", "Gorila", "Orangutan", "Kelinci", "Buaya", "Katak", "Ular", "Unta", "Cendrawasih", "Kasuari", "Landak", "Tupai", "Komodo", "Citah", "Kuda Nil", "Babi", "Ayam", "Bebek", "Angsa", "Kura-Kura", "Penyu", "Lumba-Lumba", "Paus", "Hiu", "Pari", "Gurita", "Ubur-Ubur", "Kelelawar", "Musang", "Binturong", "Trenggiling", "Tapir Asia", "Tapir Amerika", "Tapir Baird", "Tapir Gunung", "Linsang", "Luwak", "Musang Binturong", "Musang Akar", "Musang Besar", "Musang Merah", "Kucing Hutan", "Kucing Pasir", "Kucing Batu", "Kucing Pallas", "Serval", "Caracal", "Ocelot", "Margay", "Oncilla", "Kucing Merah Kalimantan", "Macan Dahan", "Macan Dahan Borneo", "Harimau Sumatra", "Harimau Jawa", "Harimau Bali", "Singa Asia", "Cheetah Afrika", "Cheetah Asia", "Gepard", "Anjing Liar Afrika", "Anjing Dingo", "Anjing Dhole", "Dingo Australia", "Serigala Merah", "Serigala Laut", "Panda Merah", "Panda Raksasa", "Panda Merah", "Beruang Madu", "Beruang Hitam Asia", "Beruang Hitam Amerika", "Beruang Kutub", "Beruang Grizzly", "Beruang Cokelat", "Beruang Matahari", "Beruang Andean", "Beruang Panda"},
    [(function()local _b={99,72,95,10,97,69,94,75,10,100,79,77,75,88,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Jakarta", "Tokyo", "Seoul", "Beijing", "Bangkok", "Singapura", "Kuala Lumpur", "Manila", "Hanoi", "Phnom Penh", "Vientiane", "Naypyidaw", "Dhaka", "New Delhi", "Islamabad", "Kabul", "Kathmandu", "Colombo", "Thimphu", "Male", "London", "Paris", "Berlin", "Roma", "Madrid", "Lisbon", "Amsterdam", "Brussels", "Vienna", "Bern", "Stockholm", "Oslo", "Copenhagen", "Helsinki", "Athena", "Ankara", "Moskow", "Kyiv", "Warsaw", "Praha", "Budapest", "Bucharest", "Washington DC", "Ottawa", "Mexico City", "Brasilia", "Buenos Aires", "Lima", "Bogota", "Santiago", "Canberra", "Wellington", "Kairo", "Pretoria", "Nairobi", "Lagos", "Addis Ababa", "Riyadh", "Doha", "Abu Dhabi", "Teheran", "Baghdad", "Amman", "Kigali", "Kampala", "Dar es Salaam", "Dodoma", "Maputo", "Lusaka", "Harare", "Lilongwe", "Blantyre", "Luanda", "Kinshasa", "Brazzaville", "Libreville", "Yaounde", "Abuja", "Accra", "Dakar", "Bamako", "Ouagadougou", "Niamey", "Ndjamena", "Bangui", "Khartoum", "Juba", "Mogadishu", "Djibouti", "Asmara", "Monrovia", "Freetown", "Conakry", "Bissau", "Banjul", "Praia", "Malabo", "Sao Tome", "Maseru", "Mbabane", "Gaborone", "Windhoek", "Antananarivo", "Port Louis", "Moroni", "Victoria", "Lome", "Cotonou", "Porto-Novo", "Niamey", "Ndjamena", "Bangui"},
    [(function()local _b={99,89,67,10,126,75,89,10,120,75,68,89,79,70};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Buku Tulis", "Pensil", "Pulpen", "Penghapus", "Penggaris", "Laptop", "Charger", "Botol Minum", "Dompet", "Kunci", "Earphone", "Powerbank", "Spidol", "Tisu", "Kacamata", "Kalkulator", "Rautan", "Headset", "Binder", "Buku Catatan", "Correction Tape", "Hand Sanitizer", "Buku Pelajaran", "Payung Lipat", "Kotak Makan", "Jaket Lipat", "Baju Ganti", "Map Dokumen", "Isi Stapler", "Buku Gambar", "Gunting Kertas", "Stabilo", "Flashdisk", "Mouse", "Obat", "Plester", "Pembalut", "Permen", "Snack", "Dompet Koin", "Kartu", "KTP", "SIM", "ATM", "Foto", "Buku Agenda", "Sticky Notes", "Agenda Harian", "Planner", "Bullet Journal", "Sticky Note", "Washi Tape", "Klip Kertas Lucu", "Pembatas Buku", "Highlighter Set", "Pulpen Tinta Gel", "Pulpen Pastel", "Pensil Mekanik", "Isi Pensil 0.3", "Isi Pensil 0.5", "Compass Set", "Set Penggaris", "Protractor", "Calculator Scientific", "Dictionary Mini", "Phrasebook", "Peta Lipat", "Panduan Wisata", "Novel", "Manga", "Komik", "E-Reader Kindle", "iPad", "Stylus Pen", "Keyboard Portable", "Mouse Portable", "Stand Laptop Portable", "Hub USB", "SD Card Reader", "Card Case", "Badge Holder", "Lanyard", "Dompet Kartu", "Wallet Slim", "Coin Pouch", "Lip Balm", "Sunscreen Mini", "Deodoran Mini", "Parfum Mini", "Wet Tissue", "Mask", "Earplug", "Eye Mask", "Bantal Leher Travel", "Selimut Travel"},
    [(function()local _b={99,94,79,71,10,103,67,68,79,73,88,75,76,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Diamond", "Emerald", "Gold Ingot", "Iron Ingot", "Netherite", "Redstone", "Obsidian", "Crafting Table", "Furnace", "Chest", "Bed", "Torch", "Sword", "Pickaxe", "Axe", "Shovel", "Hoe", "Bow", "Arrow", "Shield", "Armor", "Helmet", "Bucket", "Water Bucket", "Lava Bucket", "Ender Pearl", "Eye of Ender", "Blaze Rod", "Nether Star", "Beacon", "Enchanted Golden Apple", "Golden Apple", "Compass", "Clock", "Anvil", "Brewing Stand", "Potion", "Book", "Enchanting Table", "TNT", "Piston", "Sticky Piston", "Lever", "Button", "Pressure Plate", "Repeater", "Comparator", "Hopper", "Dropper", "Dispenser", "Saddle", "Lead", "Name Tag", "Copper Ingot", "Deepslate", "Calcite", "Dripstone", "Amethyst Shard", "Spyglass", "Bundle", "Candle", "Powder Snow Bucket", "Axolotl Bucket", "Glow Ink Sac", "Glow Item Frame", "Glow Sign", "Lightning Rod", "Dripstone Block", "Pointed Dripstone", "Sculk Block", "Sculk Vein", "Sculk Sensor", "Sculk Shrieker", "Sculk Catalyst", "Froglight", "Mangrove Log", "Mud Block", "Packed Mud", "Mud Bricks", "Ancient Debris", "Lodestone", "Respawn Anchor", "Crying Obsidian", "Chiseled Nether Brick", "Blackstone", "Basalt", "Crimson Stem", "Warped Stem", "Nether Sprouts", "Weeping Vines", "Twisting Vines", "Hoglin", "Zoglin", "Piglin", "Piglin Brute", "Strider", "Enderman", "Endermite", "Shulker", "Elder Guardian", "Warden", "Allay", "Sniffer", "Camel", "Armadillo"},
    [(function()local _b={96,79,68,67,89,10,99,65,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Lele", "Nila", "Mas", "Gurame", "Tuna", "Salmon", "Hiu", "Pari", "Cupang", "Koi", "Sarden", "Kakap", "Bawal", "Patin", "Tongkol", "Guppy", "Belut", "Betta", "Oscar", "Cakalang", "Baronang", "Tenggiri", "Arwana", "Bandeng", "Kembung", "Mujair", "Louhan", "Kerapu", "Ikan Badut", "Ikan Mas Koki", "Discus", "Flowerhorn", "Piranha", "Arapaima", "Ikan Paus", "Ikan Pedang", "Ikan Layaran", "Ikan Terbang", "Ikan Lantern", "Ikan Nemo", "Ikan Dori", "Ikan Puffer", "Ikan Balon", "Ikan Sidat", "Ikan Gabus", "Ikan Sepat", "Ikan Mujair", "Ikan Trout", "Ikan Cod", "Ikan Makarel", "Ikan Sungai Belida", "Ikan Tapah", "Ikan Tapa", "Ikan Patin Siam", "Ikan Patin Pasupati", "Ikan Mas Mantap", "Ikan Mas Punten", "Ikan Mas Majalaya", "Ikan Mas Wildan", "Ikan Nila Gift", "Ikan Nila Nirwana", "Ikan Nila Gesit", "Ikan Lele Sangkuriang", "Ikan Lele Mutiara", "Ikan Lele Phyton", "Ikan Bawal Bintang", "Ikan Bawal Air Tawar", "Ikan Sidat Tropis", "Ikan Sidat Jawa", "Ikan Ringan", "Ikan Tambakan", "Ikan Tembakang", "Ikan Betok", "Ikan Papuyu", "Ikan Sepat Rawa", "Ikan Sepat Siam", "Ikan Gabus Haruan", "Ikan Toman", "Ikan Kutuk", "Ikan Nilem", "Ikan Lalawak", "Ikan Brek", "Ikan Semah", "Ikan Mahseer", "Ikan Kelah", "Ikan Temoleh", "Ikan Juaro", "Ikan Baung", "Ikan Lundu", "Ikan Sembilang", "Ikan Pari Air Tawar", "Ikan Pari Raksasa", "Ikan Pari Sungai", "Ikan Hiu Gergaji", "Ikan Hiu Martil"},
    [(function()local _b={96,79,68,67,89,10,122,75,65,75,67,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kaos", "Kemeja", "Rok", "Jaket", "Hoodie", "Sweater", "Gaun", "Jas", "Rompi", "Blouse", "Dasi", "Sabuk", "Seragam", "Gamis", "Celana Jeans", "Sarung", "Blazer", "Mantel", "Celana Panjang", "Celana Pendek", "Celana Training", "Baju Tidur", "Polo Shirt", "Kaus Kaki", "Cardigan", "Baju Koko", "Tank Top", "Kaos Dalam", "Rok Mini", "Rok Maxi", "Dress", "Jumpsuit", "Overall", "Tunik", "Kaftan", "Abaya", "Kimono", "Hanbok", "Cheongsam", "Sari", "Toga", "Jas Hujan", "Pakaian Renang", "Baju Olahraga", "Seragam Sekolah", "Seragam Kerja", "Pakaian Adat", "Baju Kebaya", "Baju Hamil", "Baju Menyusui", "Baju Tidur Bayi", "Baju Onesie", "Romper Bayi", "Sleepsuit", "Baju Renang Anak", "Baju Pramuka", "Baju Palang Merah", "Baju TNI", "Baju Polisi", "Baju Pemadam", "Baju Dokter", "Baju Perawat", "Baju Lab", "Baju Farmasi", "Baju Chef", "Baju Montir", "Baju Pilot", "Baju Pramugari", "Baju Satpam", "Baju Kasir", "Baju Waiter", "Baju Barista", "Uniform Hotel", "Baju Olah Raga Renang", "Baju Triathlon", "Baju Selam Neoprene", "Wetsuit Surfing", "Rash Guard", "Baju Berkuda", "Baju Bela Diri", "Gi Judo", "Gi BJJ", "Gi Taekwondo", "Dobak", "Kimono Aikido", "Baju Tinju", "Baju MMA", "Baju Gulat", "Leotard Senam", "Tutu Ballet", "Baju Flamenco", "Baju Hiphop", "Baju Tari Tradisional", "Baju Kebaya Modern", "Baju Batik Tulis", "Baju Batik Cap", "Baju Batik Printing", "Baju Songket"},
    [(function()local _b={97,75,88,75,65,94,79,88,10,107,68,67,71,79};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Naruto Uzumaki", "Monkey D. Luffy", "Son Goku", "Sasuke Uchiha", "Eren Yeager", "Light Yagami", "Gojo Satoru", "Tanjiro Kamado", "Levi Ackerman", "Itadori Yuji", "Killua Zoldyck", "Gon Freecss", "Edward Elric", "Megumi Fushiguro", "Natsuki Subaru", "Rudeus Greyrat", "Kakashi Hatake", "Roronoa Zoro", "Vegeta", "Mikasa Ackerman", "Nezuko Kamado", "L Lawliet", "Rem", "Emilia", "Saitama", "Sukuna", "Guts", "Elaina", "Ichigo Kurosaki", "Rukia Kuchiki", "Natsu Dragneel", "Erza Scarlet", "Gray Fullbuster", "Lucy Heartfilia", "Kirito", "Asuna", "Lelouch", "Spike Spiegel", "Edward Elric", "Roy Mustang", "Izuku Midoriya", "Katsuki Bakugo", "Shouto Todoroki", "All Might", "Rimuru Tempest", "Ainz Ooal Gown", "Kazuto Kirigaya", "Shirogane", "Ryomen Sukuna", "Tobirama Senju", "Hashirama Senju", "Minato Namikaze", "Obito Uchiha", "Madara Uchiha", "Kaguya Otsutsuki", "Pain Nagato", "Konan", "Kisame Hoshigaki", "Itachi Uchiha", "Deidara", "Tobi", "Hidan", "Kakuzu", "Zetsu", "Shanks", "Blackbeard", "Whitebeard", "Rayleigh", "Boa Hancock", "Law Trafalgar", "Kid Eustass", "Nami", "Robin", "Chopper", "Franky", "Brook", "Jinbe", "Yamato", "Carrot", "Nefertari Vivi", "Coby", "Smoker", "Kuzan", "Aokiji", "Sakazuki", "Akainu", "Borsalino", "Kizaru", "Fujitora", "Ryokugyu", "Sengoku", "Garp", "Dragon Monkey D", "Ivankov", "Crocodile", "Doflamingo", "Katakuri", "Kaido", "Big Mom", "Linlin Charlotte"},
    [(function()local _b={97,75,88,75,65,94,79,88,10,97,75,88,94,95,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"SpongeBob SquarePants", "Patrick Star", "Squidward Tentacles", "Sandy Cheeks", "Mr. Krabs", "Plankton", "Doraemon", "Nobita", "Shizuka", "Giant", "Suneo", "Tom", "Jerry", "Upin", "Ipin", "Boboiboy", "Mickey Mouse", "Minnie Mouse", "Donald Duck", "Daisy Duck", "Goofy", "Pluto", "Bugs Bunny", "Daffy Duck", "Tweety", "Sylvester", "Scooby-Doo", "Shaggy", "Shin-chan", "Popeye", "Garfield", "Dexter", "Gopal", "Yaya", "Ying", "Fang", "Adu Du", "Probe", "Phineas", "Ferb", "Perry", "Finn", "Jake", "Ice King", "Mordecai", "Rigby", "Benson", "Pops", "Ash Ketchum", "Misty", "Brock", "Professor Oak", "Team Rocket", "Jessie", "James", "Meowth", "Gary Oak", "May", "Dawn", "Serena", "Cilan", "Clemont", "Bonnie", "Lillie", "Kiawe", "Mallow", "Lana", "Sophocles", "Zipp", "Hop", "Gloria", "Victor", "Nessa", "Bede", "Marnie", "Raihan", "Leon", "Sonia", "Magnus", "Keith", "Alain", "Mairin", "Alan", "Sawyer", "Tierno", "Shauna", "Trevor", "Korrina", "Grant", "Ramos", "Clemont", "Valerie", "Olympia", "Wulfric", "Diantha"},
    [(function()local _b={97,75,88,75,65,94,79,88,10,122,79,88,71,75,67,68,75,68,10,124,67,78,79,69};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Mario", "Luigi", "Princess Peach", "Bowser", "Link", "Zelda", "Ganondorf", "Sonic", "Tails", "Knuckles", "Pikachu", "Ash", "Kratos", "Master Chief", "CJ", "Trevor", "Michael", "Franklin", "Arthur Morgan", "John Marston", "Cloud Strife", "Sephiroth", "Tifa Lockhart", "Aerith", "Solid Snake", "Lara Croft", "Jill Valentine", "Leon Kennedy", "Chris Redfield", "Sub-Zero", "Scorpion", "Ryu", "Ken", "Chun-Li", "Mega Man", "Pac-Man", "Kirby", "Yoshi", "Samus", "Steve", "Creeper", "Herobrine", "Geralt", "Ezio", "Altair", "Nathan Drake", "Joel", "Ellie", "Aloy", "Jin Sakai", "Niko Bellic", "Luis Lopez", "Johnny Klebitz", "Claude Speed", "Tommy Vercetti", "Victor Vance", "Huang Lee", "Toni Cipriani", "Carl Johnson", "Sweet Johnson", "Big Smoke", "Ryder", "OG Loc", "Caesar Vialpando", "The Truth", "Zero", "Woozie", "Mike Toreno", "T-Bone Mendez", "Jizzy", "Madd Dogg", "Ken Rosenberg", "Lance Vance", "Ricardo Diaz", "Avery Carrington", "Love Fist", "Phil Cassidy", "Umberto Robina", "Auntie Poulet", "Bryan Forbes", "Mercedes Cortez", "Juan Garcia Cortez", "Sonny Forelli", "Lazlow", "Cris Formage", "Fernando Martinez", "Billy Grey", "Brian Jeremy", "Jim Fitzgerald", "Clay Simons", "Terry Thorpe", "Ray Boccino", "Dwayne Forge", "Manny Escuela", "Bernie Crane", "Florian Cravic", "Vlad Glebov", "Mikhail Faustin", "Dimitri Rascalov", "Roman Bellic"},
    [(function()local _b={97,75,88,94,95,68,10,78,75,68,10,107,73,75,88,75,10,126,124};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"SpongeBob SquarePants", "Doraemon", "Tom and Jerry", "Upin dan Ipin", "Boboiboy", "Naruto", "Dragon Ball Z", "One Piece", "Avatar The Last Airbender", "Adventure Time", "Regular Show", "Gravity Falls", "Steven Universe", "The Amazing World of Gumball", "Teen Titans", "Ben 10", "Powerpuff Girls", "Dexters Laboratory", "Phineas and Ferb", "Kim Possible", "We Bare Bears", "Clarence", "Uncle Grandpa", "OK K.O.", "Rick and Morty", "Shaun the Sheep", "Peppa Pig", "Dora the Explorer", "Bluey", "Paw Patrol", "Frozen", "Toy Story", "Cars", "Finding Nemo", "The Lion King", "Larva", "Pororo", "Pingu", "Kiko", "Oggy and the Cockroaches", "Scooby-Doo", "Shin-chan", "Ninja Hattori", "Masha and the Bear", "Cocomelon", "Little Baby Bum", "Super Simple Songs", "Blippi", "Ms Rachel", "Hi-5", "Hi-5 Australia", "Bananas in Pyjamas", "Fireman Sam", "Bob the Builder", "Postman Pat", "Thomas the Tank Engine", "Balamory", "Raven's Home", "Good Luck Charlie", "Lizzie McGuire", "Hannah Montana", "Wizards of Waverly Place", "That's So Raven", "Even Stevens", "Phil of the Future", "American Dragon", "Lilo and Stitch The Series", "The Proud Family", "My Life as a Teenage Robot", "Fairly OddParents", "Danny Phantom", "Invader Zim", "Hey Arnold", "As Told by Ginger", "Rocket Power", "Rugrats", "All Grown Up", "Wild Thornberrys", "Angry Beavers", "Cat Dog", "Hey Dude", "Clarissa Explains It All", "Kenan and Kel", "All That", "The Amanda Show", "Drake and Josh", "Zoey 101", "iCarly", "Sam and Cat", "Victorious", "Tori Vega"},
    [(function()local _b={97,79,77,67,75,94,75,68,10,78,67,10,110,75,70,75,71,10,120,95,75,68,77,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Membaca Buku", "Menonton Film", "Bermain Game", "Memasak", "Belajar", "Menulis", "Melukis", "Tidur", "Menonton TV", "Menggambar", "Menjahit", "Menyanyi", "Meditasi", "Menata Buku", "Beres-Beres Kamar", "Mendengarkan Musik", "Mengerjakan PR", "Merapikan Meja", "Menyapu Lantai", "Mengepel Lantai", "Mencuci Piring", "Bermain Catur", "Bermain Piano", "Bermain Gitar", "Menonton Anime", "Berbincang", "Olahraga Indoor", "Yoga", "Push Up", "Sit Up", "Main Kartu", "Main Monopoli", "Puzzle", "Origami", "Merajut", "Menyulam", "Fotografi Indoor", "Makeup", "Skincare", "Mandi", "Masak Kue", "Dekorasi Rumah", "Berkebun Indoor", "Merakit Furnitur", "Memperbaiki Elektronik", "Memperbaiki Jam", "Koleksi Perangko", "Koleksi Koin Kuno", "Koleksi Action Figure", "Koleksi Lego", "Membangun Model Kit", "Merakit Gundam", "Merakit Scale Model", "Diorama", "Terrarium Building", "Aquascape", "Memelihara Ikan Hias", "Memelihara Hamster", "Memelihara Kelinci", "Memelihara Burung", "Memelihara Kura-Kura", "Memelihara Reptil", "Brewing Kopi", "Roasting Kopi", "Cupping Kopi", "Fermentasi Makanan", "Membuat Kimchi", "Membuat Yogurt", "Membuat Roti Sourdough", "Membuat Keju", "Membuat Cokelat", "Candy Making", "Soap Making", "Candle Making", "Resin Art", "Epoxy Art", "Pour Painting", "Fluid Art", "Dot Painting", "String Art", "Diamond Painting", "Embroidery", "Cross Stitch", "Needle Felting"},
    [(function()local _b={97,79,77,67,75,94,75,68,10,78,67,10,102,95,75,88,10,120,95,75,68,77,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bersepeda", "Berlari", "Piknik", "Berkemah", "Memancing", "Bermain Bola", "Berenang", "Berkebun", "Jalan Santai", "Jogging", "Bermain Basket", "Bermain Voli", "Berfoto", "Bermain Sepak Bola", "Berjemur", "Lari Pagi", "Bermain Layang-Layang", "Bermain Bulu Tangkis", "Menjelajah Alam", "Berenang di Pantai", "Bermain Skateboard", "Berkeliling Kota", "Mendaki Gunung", "Mendaki Bukit", "Menyiram Tanaman", "BBQ", "Piknik", "Rafting", "Panjat Tebing", "Paralayang", "Bungee Jumping", "Ski", "Snowboard", "Surfing", "Diving", "Snorkeling", "Kayaking", "Hiking", "Trekking", "Berkuda", "Memanah", "Trampolin", "Plogging", "Obstacle Course", "Ninja Warrior Training", "Parkour", "Free Running", "Skateboarding", "Longboarding", "Penny Boarding", "Inline Skating", "Ice Skating", "Roller Derby", "Downhill Mountain Biking", "BMX Freestyle", "BMX Racing", "Cyclocross", "Gravel Biking", "Bikepacking", "Adventure Cycling", "Velodrome Racing", "Track Cycling", "Criterium Racing", "Road Cycling", "Triathlon Sprint", "Triathlon Olympic", "Ironman Triathlon", "Marathon Running", "Ultra Marathon", "Trail Running", "Orienteering", "Adventure Racing", "Rogaining", "Stand Up Paddleboarding", "Kitesurfing", "Windsurfing", "Foil Surfing", "Bodyboarding", "Bodysurfing", "Skimboarding", "Wakeboarding", "Wakeskating", "Waterskiing", "Cable Wakeboarding", "Flyboarding", "Hydrofoiling", "Freediving", "Spearfishing", "Caving", "Rappelling", "Via Ferrata"},
    [(function()local _b={97,79,68,78,75,88,75,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Mobil", "Motor", "Sepeda", "Bus", "Truk", "Kereta Api", "Pesawat", "Helikopter", "Kapal Laut", "Perahu", "Taksi", "MRT", "LRT", "Feri", "Skuter", "Becak", "Ambulans", "Traktor", "Sampan", "Kapal Selam", "Kereta Cepat", "Truk Gandeng", "Mobil Pick-Up", "Mobil Pemadam", "Mobil Sedan", "Mobil SUV", "Sepeda Motor", "Pesawat Jet", "Monorail", "Tram", "Cable Car", "Gondola", "Hovercraft", "Jet Ski", "Speedboat", "Kapal Tanker", "Kapal Kargo", "Kapal Perang", "Kapal Induk", "Roket", "Shuttle", "Drone", "ATV", "Forklift", "Crane", "Excavator", "Bulldozer", "Bajaj", "Angkot", "Ojek", "Truk Semi", "Truk Tangki", "Truk Pemadam Kebakaran", "Truk Derek", "Truk Box", "Truk Refrigerator", "Truk Mixer Semen", "Truk Angkut Sampah", "Truk Pengangkut Hewan", "Truk Logging", "Truk Ekspedisi", "Mobil Listrik", "Mobil Hybrid", "Mobil Hidrogen", "Mobil Otonom", "Mobil Self-Driving", "Bus Listrik", "Bus Tingkat", "Bus Pariwisata", "Bus Trans", "Bus Antarkota", "Bus Malam", "Minibus", "Mikrolet", "Angkutan Kota", "Pete-Pete", "Bemo", "Dokar", "Andong", "Delman", "Cikar", "Gerobak Sapi", "Gerobak Kuda", "Roda Tiga Listrik", "Sepeda Roda Tiga", "Sepeda Tandem", "Sepeda Lipat", "Sepeda Gunung", "Sepeda Balap", "Sepeda Cruiser", "Fatbike", "E-Bike", "E-Scooter", "Hoverboard", "Monopod", "Skate Listrik", "Kick Scooter", "Kickbike", "Recumbent Bike"},
    [(function()local _b={103,75,65,75,68,75,68,10,122,79,68,95,94,95,90};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Es Krim", "Puding", "Kue Cokelat", "Donat", "Wafel", "Pancake", "Kue Bolu", "Es Serut", "Kue Sus", "Kue Tart", "Mochi", "Kue Cubit", "Kue Putu", "Puding Cokelat", "Puding Mangga", "Es Krim Vanila", "Es Krim Stroberi", "Dadar Gulung", "Tiramisu", "Brownies", "Macaron", "Kue Keju", "Es Campur", "Klepon", "Pai Apel", "Crepe", "Churros", "Profiterole", "Creme Brulee", "Panna Cotta", "Cheesecake", "Red Velvet", "Lava Cake", "Souffle", "Mousse Cokelat", "Gelato", "Sorbet", "Frozen Yogurt", "Bubble Tea", "Boba", "Kue Lapis", "Bika Ambon", "Serabi", "Onde-Onde", "Lupis", "Cenil", "Getuk", "Crème Caramel", "Charlotte Russe", "Baked Alaska", "Dobos Torte", "Schwarzwalder Kirschtorte", "Opera Cake", "Millefeuille", "Paris-Brest", "Saint-Honore", "Eclair Cokelat", "Eclair Vanilla", "Profiterole Cokelat", "Religieuse", "Mont Blanc", "Buche de Noel", "Galette des Rois", "Kouign-Amann", "Canele Bordeaux", "Madeleines", "Financiers", "Clafoutis", "Tarte Tatin", "Tarte Citron", "Quiche Lorraine Dessert", "Crepe Suzette", "Flambe Banana", "Bananas Foster", "Cherries Jubilee", "Peach Melba", "Poire Belle-Helene", "Pavlova Australia", "Lamington", "Tim Tam Slam", "Fairy Bread", "Anzac Biscuit", "Sticky Date Pudding", "Golden Syrup Dumpling", "Steamed Suet Pudding", "Treacle Tart", "Spotted Dick", "Eton Mess", "Flapjack", "Battenberg Cake", "Victoria Sponge", "Scones", "Clotted Cream", "Jam Roly-Poly", "Bread and Butter Pudding"},
    [(function()local _b={103,75,65,66,70,95,65,10,102,75,95,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Ikan Paus", "Lumba-Lumba", "Hiu", "Pari", "Gurita", "Ubur-Ubur", "Kepiting", "Lobster", "Udang", "Penyu", "Cumi-Cumi", "Kerang", "Sotong", "Bintang Laut", "Kuda Laut", "Anemon Laut", "Ikan Badut", "Ikan Kerapu", "Ikan Tuna", "Ikan Salmon", "Belut Laut", "Siput Laut", "Teripang", "Landak Laut", "Dugong", "Singa Laut", "Anjing Laut", "Orca", "Paus Biru", "Hiu Putih", "Hiu Paus", "Manta Ray", "Ikan Lele Laut", "Ikan Puffer", "Ikan Balon", "Lionfish", "Seahorse", "Clownfish", "Mooray Eel", "Barracuda", "Swordfish", "Marlin", "Tarpon", "Tiram", "Remis", "Keong", "Kepiting Tapal Kuda", "Plankton", "Krill", "Paus Minke", "Paus Bongkok", "Paus Sei", "Paus Bryde", "Paus Omura", "Paus Fin", "Paus Biru Pigmi", "Paus Sei", "Lumba-Lumba Orca", "Lumba-Lumba Paus Pilot", "Lumba-Lumba Melon", "Lumba-Lumba Irrawaddy", "Lumba-Lumba Pantropical", "Lumba-Lumba Spinner", "Lumba-Lumba Totol", "Paus Beluga", "Paus Narwhal", "Paus Kepala Busur", "Paus Kepala Melon", "Paus Bergigi", "Paus Baiji", "Paus Sungai Amazon", "Lumba-Lumba Sungai Gangga", "Kepiting Tapal Kuda Trilobita", "Siput Raksasa", "Cumi Koloss", "Cumi Raksasa", "Gurita Mimic", "Gurita Cincin Biru", "Ikan Duri Ayam", "Ikan Pita", "Ikan Oarfish Raksasa", "Coelacanth", "Lancetfish", "Ikan Pemancing Laut Dalam", "Ikan Viperfis", "Ikan Dragonfish", "Ikan Barreleye", "Ikan Blobfish", "Ikan Fangtooth", "Ikan Stoplight Loosejaw"},
    [(function()local _b={103,75,71,75,70,67,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kucing", "Anjing", "Sapi", "Kuda", "Gajah", "Singa", "Harimau", "Paus", "Monyet", "Beruang", "Rusa", "Badak", "Gorila", "Kelinci", "Unta", "Kambing", "Domba", "Kerbau", "Serigala", "Rubah", "Orangutan", "Kuda Nil", "Kanguru", "Alpaka", "Landak", "Tupai", "Kelelawar", "Lumba-Lumba", "Jerapah", "Zebra", "Panda", "Citah", "Cheetah", "Leopard", "Jaguar", "Macan Tutul", "Beruang Kutub", "Beruang Grizzly", "Serigala Abu", "Coyote", "Raksoon", "Musang", "Berang-Berang", "Otter", "Walrus", "Anjing Laut", "Singa Laut", "Lumba-Lumba Hidung Botol", "Narwhal", "Beluga", "Mole Berbintang", "Mole Eropa", "Tikus Tanah", "Tikus Mondok", "Tikus Raksasa", "Tikus Rumah", "Tikus Ladang", "Lemming", "Hamster Kerdil", "Hamster Rusia", "Hamster Cina", "Chinchilla", "Degu", "Kapibara", "Marmot", "Woodchuck", "Prairie Dog", "Gerbil", "Jerboa", "Pika", "Hyrax", "Tenrec", "Aardvark", "Pangolin Raksasa", "Trenggiling Melayu", "Trenggiling India", "Trenggiling Afrika", "Armadillo Raksasa", "Armadillo Pita", "Armadillo Bola", "Opossum", "Wombat", "Quoll", "Dasyure", "Numbat", "Bandicoot", "Bilby", "Potoroo", "Bettong", "Quokka", "Pademelon", "Wallaby Lincah", "Wallaby Merah", "Wallaroo", "Musk Deer", "Pronghorn", "Nilgai", "Saiga"},
    [(function()local _b={103,79,88,79,65};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Nike", "Adidas", "Apple", "Samsung", "Sony", "Toyota", "Honda", "Coca-Cola", "McDonalds", "Google", "Microsoft", "Amazon", "Tesla", "Louis Vuitton", "Gucci", "Rolex", "Puma", "Reebok", "New Balance", "Vans", "Converse", "H&M", "Zara", "Uniqlo", "Starbucks", "KFC", "Pepsi", "Canon", "Nikon", "LG", "Asus", "Lenovo", "Dell", "HP", "Xiaomi", "Oppo", "Vivo", "Realme", "OnePlus", "Huawei", "PlayStation", "Nintendo", "IKEA", "Nestle", "Unilever", "P&G", "BMW", "Mercedes-Benz", "Audi", "Volkswagen", "Dyson", "Miele", "Bosch", "Siemens", "Philips", "Panasonic", "Sharp", "Toshiba", "Hitachi", "Fujitsu", "Daikin", "Mitsubishi Electric", "Carrier", "Gree", "Haier", "Midea", "Hisense", "TCL", "Changhong", "Konka", "Skyworth", "Leeco", "Meizu", "Nubia", "ZTE", "Lenovo Motorola", "Blackberry", "Palm", "HTC", "Ericsson", "Nokia", "Motorola", "Kyocera", "Casio", "Citizen", "Seiko", "Orient", "Tissot", "Longines", "Rado", "Hamilton", "Certina", "Mido", "Frederique Constant", "Alpina", "Bulova", "Accutron", "Wittnauer", "Caravelle", "Bulova Marine Star"},
    [(function()local _b={103,79,88,79,65,10,103,69,72,67,70};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Toyota", "Honda", "BMW", "Mercedes-Benz", "Audi", "Ford", "Hyundai", "Kia", "Nissan", "Porsche", "Ferrari", "Tesla", "Mazda", "Suzuki", "Lexus", "Subaru", "Jeep", "Jaguar", "Lamborghini", "Rolls-Royce", "Aston Martin", "Bugatti", "Bentley", "Maserati", "Alfa Romeo", "Volvo", "Land Rover", "Mitsubishi", "Daihatsu", "Chevrolet", "Dodge", "Chrysler", "Cadillac", "Lincoln", "Infiniti", "Acura", "Genesis", "Peugeot", "Renault", "Citroen", "Fiat", "Seat", "Skoda", "Wuling", "Chery", "Geely", "BYD", "NIO", "Great Wall", "MG", "Rimac", "Koenigsegg", "SSC", "Hennessey", "Czinger", "Mazzanti", "Lykan", "W Motors", "Icona", "Touring", "Zagato", "Italdesign", "Pininfarina", "Bertone", "Giugiaro", "Michalak", "Sbarro", "De Tomaso", "Iso", "Bizzarrini", "Lancia", "Autobianchi", "Talbot", "Panhard", "Citroën DS", "Renault Alpine", "Renault Sport", "Peugeot Sport", "DS Automobiles", "Bugatti Chiron", "Bugatti EB110", "Bugatti Veyron", "Bugatti Divo", "Rimac Nevera", "Rimac C_Two", "Koenigsegg Agera", "Koenigsegg Regera", "Koenigsegg Gemera", "Koenigsegg Jesko", "SSC Tuatara", "Hennessey Venom F5", "McLaren Senna", "McLaren Speedtail", "McLaren Elva", "McLaren Sabre"},
    [(function()local _b={103,67,68,95,71,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Air Putih", "Teh", "Kopi", "Susu", "Jus Jeruk", "Jus Mangga", "Soda", "Es Teh Manis", "Kopi Susu", "Teh Hijau", "Cappuccino", "Latte", "Americano", "Espresso", "Matcha Latte", "Lemon Tea", "Teh Tarik", "Air Kelapa", "Smoothie", "Jus Apel", "Jus Alpukat", "Susu Cokelat", "Susu Stroberi", "Es Jeruk", "Air Mineral", "Milkshake", "Kopi Hitam", "Jus Semangka", "Es Kopi", "Cokelat Hangat", "Milo", "Ovaltine", "Yakult", "Pocari Sweat", "Mizone", "Sprite", "Fanta", "Cola", "Root Beer", "Ginger Ale", "Teh Botol", "Kopi Instan", "Boba", "Bubble Tea", "Teh Susu", "Es Campur", "Es Buah", "Jus Jambu", "Jus Tomat", "Jus Wortel", "Es Dawet Ayu", "Wedang Uwuh", "Wedang Jahe Susu", "Bandrek", "Bajigur", "Sekoteng", "Ronde", "Kolak Pisang", "Kolak Ubi", "Es Kuwut", "Es Daluman", "Es Oyen", "Es Podeng", "Es Pleret", "Es Palubutung", "Es Pisang Ijo", "Es Pallu Butung", "Es Doger", "Es Duren", "Es Durian Busa", "Jus Lidah Buaya", "Jus Bit", "Jus Seledri", "Jus Nanas Jahe", "Jus Kunyit Asam", "Jamu Beras Kencur", "Jamu Kudu Laos", "Jamu Cabe Puyang", "Susu Kedelai", "Susu Almond", "Susu Oat", "Susu Rami", "Susu Cashew", "Susu Kelapa", "Susu Beras", "Susu Kambing", "Susu Kerbau", "Kefir Susu", "Kombucha", "Jun Tea", "Water Kefir", "Kvass", "Ayran", "Lassi", "Chaas", "Doogh", "Buttermilk", "Horchata", "Agua Fresca", "Tepache", "Pulque"},
    [(function()local _b={100,75,71,75,10,107,68,75,65,10,102,75,65,67,7,70,75,65,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Muhammad", "Ahmad", "Rizky", "Farhan", "Daffa", "Rafi", "Bagas", "Ilham", "Hafiz", "Naufal", "Satria", "Taufik", "Ardian", "Gilang", "Hakim", "Iqbal", "Arief", "Dimas", "Fajar", "Danu", "Bima", "Reza", "Kevin", "Adrian", "Zaki", "Aldi", "Raka", "Bayu", "Yoga", "Fikri", "Hendra", "Rian", "Dani", "Eko", "Fauzi", "Hadi", "Ivan", "Joko", "Lukman", "Muhamad", "Nanda", "Omar", "Putra", "Qodir", "Raihan", "Sandi", "Teguh", "Umar", "Vino", "Wahyu", "Yusuf", "Zainal", "Alif", "Bilal", "Chalid", "Zayyan", "Rayyan", "Rayhan", "Reyhan", "Rafif", "Razif", "Rizal", "Rasyid", "Raden", "Raden Mas", "Bagaskara", "Bagas Satria", "Damar", "Galih", "Gala", "Panji", "Aryo", "Arya", "Agung", "Agus", "Andra", "Andre", "Andreas", "Andrew", "Angelo", "Angga", "Anggara", "Anggoro", "Anggita", "Anggi", "Doni", "Dony", "Donny", "Doni Eka", "Doni Prima", "Faris", "Farish", "Farish Al", "Faruq", "Faruk", "Fathur", "Fathurrahman", "Fathurrozak", "Fauzan", "Fauzi Ahmad", "Febrian", "Februari", "Fernando", "Ferdiansyah", "Ferdi", "Ghifari", "Ghifar", "Gibran", "Gibrant", "Gilberto", "Gilman", "Girindra", "Giras"},
    [(function()local _b={100,75,71,75,10,107,68,75,65,10,122,79,88,79,71,90,95,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Siti", "Aisyah", "Fatimah", "Zahra", "Nabila", "Aulia", "Kirana", "Jasmine", "Clarissa", "Laras", "Tasya", "Ayu", "Putri", "Nadia", "Dina", "Rina", "Salsa", "Maya", "Citra", "Nisa", "Bella", "Dewi", "Fitri", "Hana", "Intan", "Laila", "Salma", "Anisa", "Dian", "Elsa", "Ratna", "Aliya", "Bunga", "Cantika", "Dinda", "Elina", "Fara", "Ghina", "Hesty", "Indah", "Julia", "Kayla", "Lina", "Mira", "Naila", "Olivia", "Priska", "Queen", "Riana", "Sarah", "Tiara", "Ulfa", "Vina", "Wulan", "Yasmin", "Zafira", "Zafirah", "Zahra Aulia", "Zahra Nabila", "Zalika", "Zara", "Zaskia", "Zulfah", "Zuhra", "Zulfa", "Adinda", "Adelia", "Adelina", "Adelya", "Adistia", "Adriana", "Adriani", "Afifah", "Afiqa", "Afra", "Afsanah", "Aida", "Aisha", "Aishwarya", "Aisya", "Alana", "Alara", "Alicia", "Alika", "Alina", "Alinda", "Alisa", "Alisha", "Alissa", "Aliyah", "Allisa", "Almira", "Alva", "Alya", "Alyssa", "Amalia", "Amara", "Amelia", "Amelya", "Amina", "Aminah", "Amira", "Amirah", "Amna", "Amora", "Amyra", "Ana", "Ananda", "Anandita", "Anastasia", "Anaya", "Andini", "Andira", "Anggita", "Anggi"},
    [(function()local _b={100,79,77,75,88,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Indonesia", "Malaysia", "Jepang", "Korea Selatan", "China", "India", "Thailand", "Singapura", "Filipina", "Vietnam", "Amerika Serikat", "Inggris", "Prancis", "Jerman", "Italia", "Spanyol", "Brasil", "Australia", "Kanada", "Rusia", "Turki", "Mesir", "Arab Saudi", "Uni Emirat Arab", "Pakistan", "Bangladesh", "Myanmar", "Kamboja", "Laos", "Brunei", "Timor Leste", "Papua Nugini", "Selandia Baru", "Meksiko", "Argentina", "Kolombia", "Peru", "Chile", "Swiss", "Swedia", "Norwegia", "Denmark", "Finlandia", "Belanda", "Belgia", "Austria", "Polandia", "Yunani", "Portugal", "Ukraina", "Iran", "Irak", "Afghanistan", "Israel", "Yordania", "Lebanon", "Suriah", "Kenya", "Nigeria", "Afrika Selatan", "Ethiopia", "Ghana", "Zimbabwe", "Zambia", "Uganda", "Tanzania", "Sudan", "Somalia", "Rwanda", "Niger", "Mozambique", "Mali", "Madagascar", "Liberia", "Lesotho", "Ivory Coast", "Guinea", "Guinea-Bissau", "Eritrea", "Equatorial Guinea", "Egypt", "Djibouti", "Congo", "Comoros", "Chad", "Cape Verde", "Cameroon", "Burundi", "Burkina Faso", "Botswana", "Benin", "Angola", "Algeria", "Iceland", "Luxembourg", "Monaco", "Liechtenstein", "San Marino", "Andorra", "Vatican City", "Montenegro", "Serbia", "North Macedonia", "Kosovo", "Moldova", "Belarus", "Kyrgyzstan", "Tajikistan", "Turkmenistan", "Azerbaijan", "Georgia", "Armenia", "Kazakhstan", "Mongolia", "North Korea", "Taiwan", "Hong Kong", "Macao", "Maldives", "Bhutan", "Sri Lanka"},
    [(function()local _b={101,70,75,66,88,75,77,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Sepak Bola", "Basket", "Voli", "Bulu Tangkis", "Tenis", "Renang", "Lari", "Tinju", "Catur", "Golf", "Panahan", "Senam", "Bersepeda", "Ski", "Hoki", "Rugby", "Karate", "Taekwondo", "Judo", "Futsal", "Dayung", "Tenis Meja", "Lompat Jauh", "Lari Estafet", "Angkat Besi", "Polo Air", "Biliar", "Selancar", "Kano", "Bola Tangan", "Triathlon", "Maraton", "Sprint", "Loncat Tinggi", "Lempar Lembing", "Lempar Cakram", "Tolak Peluru", "Panjat Tebing", "BMX", "Skateboard", "Surfing", "Diving", "Equestrian", "Fencing", "Gulat", "Anggar", "Silat", "Kickboxing", "MMA", "Squash", "Bola Sodok", "Sepak Takraw", "Polo", "Panahan Berkuda", "Berkuda Dressage", "Berkuda Show Jumping", "Berkuda Cross Country", "Vaulting Berkuda", "Carriage Driving", "Ski Jumping", "Biathlon", "Nordic Combined", "Cross-Country Skiing", "Ski Freestyle", "Ski Alpine", "Speed Skating", "Short Track", "Curling", "Bobsled", "Luge", "Skeleton", "Ice Hockey", "Figure Skating", "Synchronized Swimming", "Water Polo", "Open Water Swimming", "Marathon Swimming", "Artistic Swimming", "Freediving", "Wingsuit Flying", "Skydiving", "BASE Jumping", "Wingfoil", "Kiteboarding", "Windfoil", "Foilboarding", "Powerboat Racing", "Formula 1", "IndyCar", "NASCAR", "MotoGP", "Superbike", "Rally", "Rallycross", "Karting", "Drifting", "Drag Racing", "Supercross", "Motocross"},
    [(function()local _b={122,75,66,70,75,93,75,68,10,121,95,90,79,88,10,78,75,68,10,122,79,68,64,75,66,75,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Spider-Man", "Batman", "Superman", "Iron Man", "Thor", "Captain America", "Wonder Woman", "Hulk", "Black Widow", "Doctor Strange", "Joker", "Thanos", "Loki", "Magneto", "Venom", "Green Goblin", "Scarlet Witch", "Harley Quinn", "Lex Luthor", "Darkseid", "Ultron", "Wolverine", "Ant-Man", "Hawkeye", "Vision", "Penguin", "Riddler", "Flash", "Aquaman", "Catwoman", "Black Panther", "Captain Marvel", "Shazam", "Green Lantern", "Green Arrow", "Nightwing", "Robin", "Deadpool", "Daredevil", "Punisher", "Ghost Rider", "Silver Surfer", "Galactus", "Doom", "Carnage", "Electro", "Vulture", "Mysterio", "Sandman", "Doctor Octopus", "X-Men", "Professor X", "Storm", "Cyclops", "Jean Grey", "Beast", "Iceman", "Colossus", "Gambit", "Rogue", "Mystique", "Sabretooth", "Juggernaut", "Mister Sinister", "Apocalypse", "Cable", "Psylocke", "Bishop", "Archangel", "Forge", "Warpath", "Sunspot", "Cannonball", "Boom-Boom", "Domino", "Multiple Man", "Siryn", "Strong Guy", "Polaris", "Havok", "Banshee", "Moira MacTaggert", "Lilandra", "Deathbird", "Corsair", "Brood Queen", "Shi'ar", "Fang", "Gladiator", "Raza", "Ch'od", "Sikorsky", "Binary", "Captain Britain", "Meggan", "Excalibur", "Rachel Summers", "Megan Gwynn", "Mercury", "Rockslide", "Surge"},
    [(function()local _b={122,79,65,79,88,64,75,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Dokter", "Perawat", "Guru", "Pilot", "Koki", "Polisi", "Petani", "Nelayan", "Hakim", "Desainer", "Pemadam Kebakaran", "Fotografer", "Apoteker", "Dokter Gigi", "Akuntan", "Pengacara", "Wartawan", "Arsitek", "Insinyur", "Programmer", "Masinis", "Nahkoda", "Penjahit", "Tukang Kayu", "Kasir", "Satpam", "Sopir", "Pramugari", "Tentara", "Dosen", "Psikolog", "Bidan", "Veteriner", "Ahli Gizi", "Fisioterapis", "Radiologis", "Analis Lab", "Ahli Bedah", "Kardiolog", "Neurolog", "Peneliti", "Ilmuwan", "Astronot", "Atlet", "Pelatih", "Musisi", "Aktor", "Sutradara", "Penulis", "Jurnalis", "Sommelier", "Barista", "Mixologist", "Pastry Chef", "Sous Chef", "Head Chef", "Executive Chef", "Food Stylist", "Food Critic", "Restaurant Reviewer", "Nutritionist", "Dietitian", "Personal Trainer", "Yoga Instructor", "Pilates Instructor", "CrossFit Coach", "Swimming Coach", "Tennis Coach", "Golf Caddy", "Sports Agent", "Sports Analyst", "Sports Broadcaster", "Esports Player", "Gaming Coach", "Content Creator", "Streamer", "Podcaster", "Vlogger", "Influencer", "Social Media Manager", "Community Manager", "Digital Marketer", "SEO Specialist", "Copywriter", "Ghostwriter", "Technical Writer", "Screenwriter", "Lyricist", "Composer", "Sound Engineer", "Music Producer", "DJ", "VJ", "Lighting Director", "Stage Manager", "Costume Designer", "Set Designer", "Prop Master", "Stuntman", "Voice Actor", "Narrator"},
    [(function()local _b={122,79,88,75,70,75,94,75,68,10,101,70,75,66,88,75,77,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bola Sepak", "Bola Basket", "Bola Voli", "Sarung Tinju", "Raket Bulu Tangkis", "Shuttlecock", "Raket Tenis", "Bola Tenis", "Tongkat Golf", "Bola Golf", "Matras Yoga", "Dumbbell", "Barbel", "Treadmill", "Sepatu Lari", "Sepatu Futsal", "Sepatu Basket", "Helm Sepeda", "Sepeda", "Skipping Rope", "Kacamata Renang", "Topi Renang", "Baju Renang", "Pelampung Renang", "Papan Renang", "Fin", "Papan Seluncur", "Skateboard", "Papan Catur", "Bola Pingpong", "Meja Pingpong", "Net Voli", "Gawang", "Bola Rugby", "Sepatu Roda", "Busur Panah", "Anak Panah", "Bola Bowling", "Pelindung Lutut", "Pelindung Siku", "Sarung Tangan Golf", "Resistance Band", "Pull Up Bar", "Chin Up Bar", "Dip Bar", "Kettlebell", "Medicine Ball", "Slam Ball", "Wall Ball", "Battle Rope", "TRX Suspension", "Foam Roller", "Massage Gun", "Ice Bath Tub", "Sauna Belt", "Waist Trainer", "Compression Sleeve", "Ankle Weight", "Wrist Weight", "Weighted Vest", "Parachute Running", "Speed Ladder", "Agility Cone", "Hurdle", "Plyo Box", "Bench Press", "Squat Rack", "Power Cage", "Smith Machine", "Cable Machine", "Leg Press", "Leg Curl", "Leg Extension", "Chest Press", "Shoulder Press", "Lat Pulldown", "Seated Row", "Pec Deck", "Fly Machine", "Abdominal Crunch Machine", "Back Extension", "Hyperextension Bench", "Preacher Curl", "Scott Curl", "Tricep Pushdown", "Tricep Extension", "Hammer Strength", "Plate Loaded Machine", "Selectorized Machine", "Cardio Bike", "Elliptical", "Rowing Machine", "Stair Climber", "Jacob's Ladder"},
    [(function()local _b={122,79,88,70,79,68,77,65,75,90,75,68,10,121,79,65,69,70,75,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pensil", "Pulpen", "Penghapus", "Penggaris", "Rautan", "Spidol", "Buku Tulis", "Buku Catatan", "Tas Sekolah", "Kertas HVS", "Stapler", "Stabilo", "Papan Tulis", "Kapur Tulis", "Crayon", "Lem Kertas", "Selotip", "Jangka", "Kalkulator", "Correction Tape", "Tempat Pensil", "Pensil Warna", "Gunting Kertas", "Buku Gambar", "Isi Stapler", "Map Dokumen", "Binder", "Amplop", "Kertas Karton", "Cat Air", "Kuas", "Penggaris Segitiga", "Busur Derajat", "Mistar", "Pita Ukur", "Globe", "Peta", "Atlas", "Kamus", "Ensiklopedia", "Papan Clipboard", "Whiteboard", "Spidol Whiteboard", "Penghapus Whiteboard", "Pensil Mekanik 0.3", "Pensil Mekanik 0.5", "Pensil Mekanik 0.7", "Pensil Mekanik 0.9", "Isi Pensil HB", "Isi Pensil 2B", "Isi Pensil 4B", "Penghapus Tombow", "Penghapus Faber Castell", "Penghapus Staedtler", "Stabilo Boss", "Stabilo Point", "Stabilo Swing Cool", "Spidol Snowman", "Spidol Artline", "Spidol Pilot", "Pilot V7", "Pilot V5", "Pilot Hi-Tecpoint", "Uni Jetstream", "Uni Ball Signo", "Muji Gel Pen", "Zebra Sarasa", "Pentel Energel", "Rotring Rapidograph", "Staedtler Triplus", "Faber Castell Grip", "Lamy Safari", "Pilot Metropolitan", "Kaweco Sport", "TWSBI Eco", "Platinum Preppy", "Sailor Compass", "Pentel Graphgear", "Rotring 500", "Staedtler Mars", "Faber Castell 9000", "General's Sketch", "Derwent Graphic", "Staedtler Lumograph"},
    [(function()local _b={122,79,88,71,75,94,75,6,10,104,75,94,95,6,10,78,75,68,10,102,69,77,75,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Berlian", "Emas", "Perak", "Tembaga", "Besi", "Platina", "Safir", "Ruby", "Zamrud", "Giok", "Mutiara", "Batu Akik", "Batu Opal", "Kuningan", "Perunggu", "Aluminium", "Batu Kecubung", "Batu Pirus", "Marmer", "Granit", "Timah", "Seng", "Nikel", "Titanium", "Baja", "Batu Kapur", "Batu Apung", "Batu Pasir", "Batu Obsidian", "Batu Basalt", "Batu Granit", "Batu Marmer", "Batu Onyx", "Batu Jasper", "Batu Topaz", "Batu Zircon", "Batu Moonstone", "Batu Labradorite", "Batu Malachite", "Batu Lapis Lazuli", "Merkuri", "Lithium", "Kobalt", "Mangan", "Kromium", "Wolfram", "Molibdenum", "Vanadium", "Germanium"},
    [(function()local _b={120,79,89,94,69,88,75,68,10,105,79,90,75,94,10,121,75,64,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"McDonalds", "KFC", "Burger King", "Pizza Hut", "Dominos Pizza", "Subway", "A&W", "Wendys", "Popeyes", "Jollibee", "Taco Bell", "Wingstop", "Dairy Queen", "Texas Chicken", "Hoka Hoka Bento", "Richeese Factory", "Marugame Udon", "Pepper Lunch", "Carls Jr", "Shake Shack", "Five Guys", "Hardees", "Churchs Chicken", "Panda Express", "Yoshinoya", "Solaria", "Es Teler 77", "Bakmi GM", "CFC", "DCost", "Mie Gacoan", "Geprek Bensu", "Kopi Kenangan", "Fore Coffee", "Janji Jiwa", "Kopi Janji Jiwa", "Starbucks", "J.Co", "Chatime", "Gong Cha", "Tiger Sugar", "Xing Fu Tang", "Mie Ayam", "Warteg", "Ramen Ichiran", "Ramen Ippudo", "Ramen Fuunji", "Ramen Nagi", "Ramen Jiro", "Yoshinoya Beef Bowl", "Sukiya Beef Bowl", "Matsuya Beef Bowl", "Nakau", "Tenya Tempura", "Ootoya", "Denny's Japan", "Gusto", "Royal Host", "Jonathan", "Bamiyan", "Cocos", "Saizeriya", "Volks", "Bikkuri Donkey", "Lucky Pierrot", "Lotteria", "Lotteria Japan", "Moss Burger", "First Kitchen", "Freshness Burger", "Dom Dom Burger", "Makudonarudo", "KFC Japan", "Mister Donut", "Krispy Kreme Japan", "31 Ice Cream", "Baskin Robbins Japan", "Cold Stone Japan", "Swensen's", "Dairy Queen Asia", "A&W Malaysia", "OldTown White Coffee", "Marrybrown", "Ayamas", "Secret Recipe", "Nando's", "Chicken Rice Shop", "Kenny Rogers", "Popeyes Malaysia"},
    [(function()local _b={120,95,94,67,68,67,94,75,89,10,122,75,77,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bangun Tidur", "Cuci Muka", "Sikat Gigi", "Mandi", "Sarapan", "Minum Kopi", "Minum Teh", "Minum Air Putih", "Merapikan Tempat Tidur", "Berpakaian", "Memakai Sepatu", "Berdoa", "Pemanasan", "Olahraga Pagi", "Jogging", "Cek HP", "Cek Berita", "Cek Cuaca", "Menyiapkan Tas", "Berangkat Kerja", "Berangkat Sekolah", "Menyiapkan Sarapan", "Memakai Seragam", "Merapikan Rambut", "Buka Jendela", "Berpamitan", "Menyalakan Lampu", "Regangkan Badan", "Memasak", "Mencuci Piring", "Menyapu", "Mengepel", "Menyiram Tanaman", "Memberi Makan Hewan", "Mengambil Koran", "Memanaskan Motor", "Isi BBM", "Naik Angkot", "Naik Bus", "Stretching", "Foam Rolling", "Cold Shower", "Contrast Shower", "Wim Hof Breathing", "Box Breathing", "Pranayama", "Sun Salutation", "Morning Flow Yoga", "HIIT Morning", "Tabata", "Jump Rope", "Shadow Boxing", "Push Up Challenge", "Sit Up Challenge", "Plank Challenge", "Wall Sit", "Squat Morning", "Lunge Walking", "Hip Flexor Stretch", "Hamstring Stretch", "Thoracic Spine Stretch", "Neck Roll", "Shoulder Roll", "Wrist Circle", "Ankle Circle", "Gratitude Journal", "Affirmation", "Vision Board Review", "Goal Setting", "To-Do List", "Priority Planning", "Time Blocking", "Meal Prep", "Prep Lunch Box", "Infuse Water", "Make Smoothie", "Bullet Journal", "Morning Pages", "Read 10 Pages", "Listen Podcast", "Mindfulness Walk", "Nature Walk", "Barefoot Walk", "Sun Gazing", "Cold Plunge", "Sauna Morning"},
    [(function()local _b={121,79,68,64,75,94,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pedang", "Tombak", "Busur Panah", "Belati", "Pistol", "Senapan", "Kapak", "Panah", "Keris", "Golok", "Parang", "Katana", "Tameng", "Ranjau", "Granat", "Bumerang", "Nunchaku", "Kapak Perang", "Cambuk", "Pedang Kayu", "Anak Panah", "Senapan Mesin", "Senjata Nuklir", "Bom", "Rudal", "Torpedo", "Meriam", "Artileri", "Bazoka", "Sniper", "Shotgun", "Pistol Air", "Panah Busur", "Tombak Pendek", "Pedang Panjang", "Belati Kecil", "Rencong", "Celurit", "Badik", "Klewang", "Mandau", "Sumpit", "Trisula", "Gada", "Flail", "Mace", "Halberd", "Pike", "Crossbow", "Slingshot", "Poleaxe", "Bill Hook", "Voulge", "Spontoon", "Partisan", "Ranseur", "Berdiche", "Fauchard", "Glaive", "Glaive-Guisarme", "Naginata", "Yari", "Nagamaki", "Ji Weapon", "Qiang Spear", "Dagger-Axe", "Bladed Staff", "War Scythe", "Scythe", "Sickle", "Hook Sword", "Nine-Ring Sword", "Jian Sword", "Dao Sword", "Tiger Hook Sword", "Urumi Sword", "Khanda Sword", "Talwar", "Khopesh", "Falcata", "Kopis", "Makhaira", "Xiphos", "Gladius", "Spatha", "Falchion", "Saber", "Cutlass", "Espada Ropera", "Rapier", "Estoc", "Zweihander", "Flamberge", "Claymore", "Broadsword", "Longsword", "Bastard Sword", "Hand-and-a-half", "Great Sword", "Kriegsmesser", "Messer"},
    [(function()local _b={121,79,88,75,68,77,77,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kupu-Kupu", "Lebah", "Semut", "Nyamuk", "Lalat", "Kecoa", "Belalang", "Capung", "Kumbang", "Ulat", "Rayap", "Tawon", "Kutu", "Ngengat", "Kepik", "Laron", "Belalang Sembah", "Capung Jarum", "Kumbang Badak", "Semut Rangrang", "Semut Merah", "Semut Hitam", "Lebah Madu", "Lebah Bumble", "Kutu Busuk", "Ulat Bulu", "Jangkrik", "Kutu Daun", "Kumbang Kotoran", "Walang Sangit", "Tonggeret", "Kutu Rambut", "Pinjal", "Tungau", "Wereng", "Penggerek", "Kumbang Kelapa", "Lalat Buah", "Nyamuk Aedes", "Nyamuk Malaria", "Kupu-Kupu Monark", "Kupu-Kupu Raja", "Firefly", "Kunang-Kunang", "Stick Insect", "Kecoa Madagaskar", "Kecoa Jerman", "Kecoa Amerika", "Kecoa Oriental", "Kecoa Cokelat", "Belalang Daun", "Belalang Ranting", "Belalang Stik", "Tongkat Serangga", "Daun Walkingstick", "Phasmatodea", "Praying Mantis Orchid", "Praying Mantis Spiny", "Giant Mantis", "Bidadari Mantis", "Eriocheir Sinensis", "Kumbang Rusa", "Kumbang Tanduk", "Kumbang Jerapah", "Kumbang Gergaji", "Kumbang Pelangi", "Kumbang Biru", "Kumbang Metalik", "Kumbang Emas", "Kumbang Kulit", "Kumbang Bubuk", "Kumbang Tepung", "Kumbang Biji", "Kumbang Daun", "Kumbang Teripang", "Kumbang Air", "Kumbang Dung", "Scarab Beetle", "Tiger Beetle", "Bombardier Beetle", "Blister Beetle", "Firefly Beetle", "Click Beetle", "Longhorn Beetle", "Weevil", "Bark Beetle", "Borer Beetle", "Jewel Beetle", "Tortoise Beetle", "Leaf Beetle", "Flea Beetle", "Froghopper", "Leafhopper", "Planthopper"},
    [(function()local _b={126,79,71,90,75,94,10,78,67,10,107,70,75,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Hutan", "Gunung", "Pantai", "Sungai", "Danau", "Gurun", "Lembah", "Gua", "Pulau", "Rawa", "Bukit", "Laut", "Samudra", "Tebing", "Ngarai", "Muara", "Teluk", "Selat", "Padang Savana", "Padang Rumput", "Hutan Hujan", "Hutan Bakau", "Air Terjun", "Kawah Gunung", "Gurun Pasir", "Padang Salju", "Kutub", "Tundra", "Taiga", "Stepa", "Fjord", "Delta", "Laguna", "Atol", "Terumbu Karang", "Palung Laut", "Kepulauan", "Semenanjung", "Dataran Tinggi", "Dataran Rendah", "Perbukitan", "Pegunungan", "Lembah Rift", "Oasis", "Hutan Mangrove", "Rawa Gambut", "Lubang Biru", "Gua Bawah Laut", "Cenote", "Dolina", "Polye", "Karst Tower", "Cockpit Karst", "Fenglin Karst", "Shilin Stone Forest", "Pinnacle Karst", "Fluted Karst", "Bowtie Karst", "Phreatic Cave", "Vadose Cave", "Lava Tube", "Ice Cave", "Wind Cave", "Show Cave", "Wild Cave", "Dark Zone Cave", "Twilight Zone Cave", "Anchialine Cave", "Blue Hole", "Sea Cave", "Arch Cave", "Talus Cave", "Boulder Cave", "Sandstone Cave", "Conglomerate Cave", "Gypsum Cave", "Salt Cave", "Nitrate Cave", "Mine Tunnel", "Adit", "Drift", "Stope", "Sump", "Resurgence", "Swallet", "Swallow Hole", "Ponor", "Estavelle", "Karst Spring", "Vauclusian Spring", "Artesian Spring", "Thermal Spring", "Sulfur Spring", "Geyser Basin", "Fumarole", "Solfatara", "Mud Pot"},
    [(function()local _b={104,79,68,78,75,10,78,67,10,107,70,75,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Batu", "Tanah", "Pasir", "Air", "Lumpur", "Kerikil", "Batu Karang", "Lumut", "Daun Kering", "Ranting", "Kayu", "Akar", "Biji", "Benih", "Bunga Liar", "Rumput", "Ilalang", "Pakis", "Jamur", "Lumut Basah", "Duri", "Kulit Kayu", "Sarang Burung", "Sarang Semut", "Sarang Lebah", "Telur Burung", "Bulu Burung", "Cangkang Siput", "Kerang", "Batu Sungai", "Kerikil Sungai", "Pasir Pantai", "Batu Laut", "Rumput Laut", "Karang", "Kayu Apung", "Daun Teratai", "Lumpur Rawa", "Tanah Liat", "Batu Obsidian", "Kristal Batu", "Fosil", "Batu Meteor", "Es Pegunungan", "Salju", "Embun", "Embun Beku", "Kabut", "Debu Tanah", "Batu Besar", "Pasir Halus", "Batu Granit", "Batu Marmer", "Batu Kapur", "Mineral", "Kristal Kuarsa", "Tanah Humus", "Daun Hijau", "Buah Hutan", "Getah Pohon", "Serbuk Sari", "Benalu", "Lumut Kerak", "Ganggang", "Alga", "Tanah Vulkanik", "Abu Vulkanik", "Belerang", "Batu Api", "Batu Pasir", "Pita Karst", "Stalaktit Batu Kapur", "Stalagmit Batu Kapur", "Kolom Gua", "Draperi Gua", "Tirai Gua", "Heliktit", "Moonmilk", "Cave Pearl", "Boxwork", "Popcorn Gua", "Lunar Milk", "Rimstone", "Gour", "Speleothem", "Cave Coral", "Cave Flower", "Cave Bacon", "Cave Ribbon", "Cave Shield", "Cave Balloon", "Aragonit Jarum", "Calcite Rafts", "Calcite Crystals", "Selenite Crystal", "Gypsum Flower", "Anthodite", "Excentrique", "Erratic Boulder", "Glacial Erratic", "Roche Moutonnee", "Drumlin", "Kame", "Esker", "Moraine", "Lateral Moraine", "Medial Moraine", "Ground Moraine", "Terminal Moraine", "Recessional Moraine", "Push Moraine", "Ablation Till", "Lodgement Till", "Meltwater", "Proglacial Lake", "Kettle Lake", "Pingo", "Palsa", "Polygon Ground", "Sorted Circle", "Stone Stripe"},
    [(function()local _b={122,79,88,71,75,67,68,75,68,10,124,67,78,79,69};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Minecraft", "Roblox", "Fortnite", "PUBG", "Free Fire", "Mobile Legends", "Valorant", "Among Us", "Genshin Impact", "Honkai Star Rail", "Grand Theft Auto V", "Red Dead Redemption 2", "God of War", "The Last of Us", "Elden Ring", "Cyberpunk 2077", "The Witcher 3", "Apex Legends", "Overwatch 2", "Counter-Strike 2", "Clash Royale", "Clash of Clans", "Call of Duty", "EA Sports FC", "Super Mario Bros", "The Legend of Zelda", "Pokemon", "Stardew Valley", "Terraria", "Hollow Knight", "Celeste", "Undertale", "Cuphead", "Hades", "Dead Cells", "Sekiro", "Dark Souls", "Resident Evil", "Devil May Cry", "Street Fighter", "Mortal Kombat", "Tekken", "FIFA", "NBA 2K", "WWE", "Subway Surfers", "Temple Run", "Candy Crush", "Angry Birds", "Dota 2", "League of Legends", "Rocket League", "Fall Guys", "It Takes Two", "A Way Out", "Sims 4", "Animal Crossing", "Kirby", "Donkey Kong", "Metroid", "Halo", "Doom", "Wolfenstein", "Bioshock", "Half-Life", "Portal", "Left 4 Dead", "Team Fortress 2", "Borderlands", "Fallout", "Skyrim", "Oblivion", "Mass Effect", "Dragon Age", "Persona 5", "Final Fantasy", "Kingdom Hearts", "Chrono Trigger", "Earthbound", "Fire Emblem", "Xenoblade Chronicles", "Baldur's Gate 3", "Starfield", "Hogwarts Legacy", "Atomic Heart", "High on Life", "The Calisto Protocol", "A Plague Tale Requiem", "Return to Monkey Island", "Neon White", "Sifu", "Ghostwire Tokyo", "Stranger of Paradise", "Babylon's Fall", "Triangle Strategy", "Chocobo GP", "Kirby and the Forgotten Land", "Mario Strikers Battle League", "Switch Sports", "Pokemon Legends Arceus", "Pokemon Scarlet and Violet", "Splatoon 3", "Xenoblade Chronicles 3", "Fire Emblem Engage", "Metroid Dread", "Bayonetta 3", "Advance Wars Reboot Camp", "Front Mission 1st", "Live A Live", "Star Ocean The Divine Force", "Tales of Arise", "Scarlet Nexus", "Astria Ascending", "Encased", "Humankind", "Old World", "Norland", "Songs of Conquest", "Hero's Hour", "Wartales", "Dune Spice Wars", "Age of Wonders 4", "Victoria 3", "Knights of Honor 2", "Manor Lords", "Songs of Syx", "Terra Nil"},
    [(function()local _b={125,75,88,68,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Merah", "Biru", "Kuning", "Hijau", "Hitam", "Putih", "Oranye", "Ungu", "Cokelat", "Abu-Abu", "Emas", "Perak", "Merah Muda", "Biru Muda", "Biru Tua", "Hijau Muda", "Hijau Tua", "Merah Tua", "Kuning Cerah", "Abu-Abu Tua", "Putih Tulang", "Hijau Toska", "Biru Langit", "Toska", "Magenta", "Cyan", "Violet", "Indigo", "Marun", "Krem", "Lavender", "Salmon", "Coral", "Turquoise", "Aqua", "Lime", "Olive", "Teal", "Navy", "Burgundy", "Maroon", "Beige", "Khaki", "Ivory", "Charcoal", "Slate", "Mustard", "Amber", "Scarlet", "Crimson", "Zaffre", "Malachite", "Viridian", "Hooker's Green", "Phthalo Green", "Cadmium Green", "Sap Green", "Terre Verte", "Cobalt Green", "Chrome Green", "Emerald Green", "Paris Green", "Prussian Blue", "Cerulean", "Cobalt Blue", "Ultramarine", "Phthalo Blue", "Manganese Blue", "Cyan Blue", "Dodger Blue", "Cornflower Blue", "Steel Blue", "Cadet Blue", "Powder Blue", "Baby Blue", "Alice Blue", "Columbia Blue", "Cambridge Blue", "Denim Blue", "Sapphire", "Lapis Lazuli", "Cobalt Violet", "Dioxazine Purple", "Quinacridone Violet", "Mars Violet", "Cadmium Red", "Vermilion", "Venetian Red", "English Red", "Indian Red", "Mars Red", "Cadmium Orange", "Chrome Orange", "Mars Orange", "Yellow Ochre", "Raw Sienna", "Burnt Sienna", "Raw Umber", "Burnt Umber", "Van Dyke Brown", "Bistre", "Sepia"},
    [(function()local _b={104,75,68,77,95,68,75,68,10,78,75,68,10,126,79,71,90,75,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Rumah", "Apartemen", "Gedung", "Sekolah", "Rumah Sakit", "Mall", "Pasar", "Stasiun", "Bandara", "Pelabuhan", "Gereja", "Masjid", "Kuil", "Museum", "Perpustakaan", "Hotel", "Restoran", "Kantor", "Pabrik", "Gudang", "Penjara", "Istana", "Benteng", "Menara", "Jembatan", "Terowongan", "Stadion", "Bioskop", "Taman", "Kebun Binatang", "Rumah Sakit Jiwa", "Universitas", "Laboratorium", "Apotek", "Bank", "Kantor Polisi", "Pemadam Kebakaran", "Balai Kota", "Kedutaan", "Markas Militer", "Pelabuhan Udara", "Terminal Bus", "Pasar Tradisional", "Supermarket", "Minimarket", "Rumah Makan", "Warung", "Kafe", "Salon", "Spa", "Gym", "Kolam Renang", "Lapangan Olahraga", "Taman Bermain", "Kebun Raya", "Hutan Kota", "Pemakaman", "Pantai Wisata", "Pegunungan", "Danau Wisata", "Air Terjun", "Colosseum Roma", "Big Ben", "Menara Eiffel", "Menara Pisa", "Tembok China", "Taj Mahal", "Piramida Giza", "Sphinx", "Angkor Wat", "Borobudur", "Prambanan", "Tanah Lot", "Pura Besakih", "Keraton Yogyakarta", "Keraton Solo", "Istana Merdeka", "Istana Negara", "Gedung Sate", "Gedung MPR", "Gedung DPR", "Monas", "Museum Nasional", "Museum Fatahillah", "Museum Tekstil", "Museum Wayang", "Museum Sejarah Jakarta", "Museum MH Thamrin", "Tugu Proklamasi", "Tugu Pahlawan", "Taman Mini Indonesia Indah", "Ancol", "Dunia Fantasi", "Sea World", "Waterbom", "Trans Studio", "Kidzania", "Timezone Pusat", "Markas Besar TNI", "Polda Metro Jaya", "Mahkamah Agung", "Mahkamah Konstitusi", "Komisi Yudisial", "KPK", "BPK"},
    [(function()local _b={104,75,88,75,68,77,10,78,67,10,110,75,70,75,71,10,97,69,90,79,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Baju", "Celana", "Pakaian Dalam", "Kaos Kaki", "Sepatu", "Sandal", "Handuk", "Sabun", "Sampo", "Sikat Gigi", "Pasta Gigi", "Parfum", "Deodoran", "Kosmetik", "Kaca Mata", "Buku", "Laptop", "Charger", "Kabel USB", "Adaptor", "Payung", "Jaket", "Topi", "Syal", "Dompet", "Paspor", "Tiket", "Obat-obatan", "Plester", "Gunting Kuku", "Sisir", "Cermin Kecil", "Pembalut", "Kondom", "Sunscreen", "Lotion", "Krim Wajah", "Masker Wajah", "Earphone", "Power Bank", "Kamera", "Memory Card", "Baju Tidur", "Sandal Hotel", "Tisu", "Kantong Plastik", "Kunci Gembok", "Label Koper", "Bantal Leher", "Penutup Mata", "Baju Formal", "Baju Kasual", "Baju Pantai", "Baju Olahraga", "Baju Tidur Travel", "Celana Panjang Formal", "Celana Kasual", "Celana Pantai", "Celana Olahraga", "Rok Travel", "Gaun", "Cardigan Travel", "Jaket Kulit", "Windbreaker", "Raincoat Lipat", "Poncho", "Buff Neck", "Sarung Tangan Travel", "Kaus Kaki Compression", "Flip Flop", "Sepatu Kasual", "Sepatu Formal Travel", "Sepatu Pantai", "Sepatu Olahraga Travel", "Sandal Gunung", "Dompet Travel", "Money Belt", "Neck Pouch", "RFID Wallet", "Travel Pillow", "Eye Mask Travel", "Ear Plug Travel", "Travel Blanket", "Packing Cube", "Compression Bag", "Laundry Bag", "Shoe Bag", "Toiletry Bag", "Makeup Pouch", "Electronic Pouch", "Adaptor Universal", "Multi Plug", "Surge Protector Travel", "Portable WiFi", "SIM Card Travel", "Travel Insurance Card", "Emergency Contact Card", "Photocopy KTP", "Photocopy Paspor"},
    [(function()local _b={104,79,68,78,75,10,72,79,88,93,75,88,68,75,10,66,67,94,75,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Arang", "Tinta", "Ban", "Aspal", "Batu Bara", "Kopi", "Coklat Hitam", "Panther", "Gagak", "Kelelawar", "Piano", "Spidol Hitam", "Papan Tulis", "Jas Malam", "Dasi Hitam", "Sepatu Hitam", "Tas Kulit Hitam", "Payung Hitam", "Handphone", "Remote TV", "Mouse Komputer", "Keyboard Hitam", "Kabel Listrik", "Pipa", "Besi Tua", "Karbon", "Grafit", "Obsidian", "Batu Hitam", "Tanah Vulkanik", "Kucing Hitam", "Anjing Hitam", "Kuda Hitam", "Beruang Hitam", "Gorila", "Harimau Hitam", "Biji Kopi", "Lada Hitam", "Wijen Hitam", "Semangka Berbiji Hitam", "Blackberry", "Anggur Hitam", "Plum", "Zaitun Hitam", "Kacang Hitam", "Piano Grand", "Piano Upright", "Piano Digital Hitam", "Papan Skateboard", "Gitam Hitam", "Amplifier Hitam", "Speaker Hitam", "Headphone Hitam", "Earphone Hitam", "Watch Hitam", "Jam Tangan Hitam", "Dompet Hitam", "Ikat Pinggang Hitam", "Kacamata Hitam Aviator", "Sunglasses Hitam", "Sunglass Wayfarers", "Topi Baseball Hitam", "Snapback Hitam", "Beanie Hitam", "Hoodie Hitam", "Jaket Kulit Hitam", "Blazer Hitam", "Sepatu Oxford Hitam", "Sepatu Pantofel Hitam", "Sepatu Boot Hitam", "Chelsea Boot Hitam", "Sepatu Platform Hitam", "Wedges Hitam", "High Heels Hitam", "Ankle Boot Hitam", "Sarung Tangan Tinju Hitam", "Dumbbell Hitam", "Kettlebell Hitam", "Resistance Band Hitam", "Yoga Mat Hitam", "Trampolin Hitam", "Tire Truck", "Aspal Baru", "Tar", "Minyak Bumi", "Batubara Antrasit", "Grafit Hitam", "Karbon Aktif", "Bijih Besi", "Bijih Mangan"},
    [(function()local _b={104,79,68,78,75,10,72,79,88,93,75,88,68,75,10,65,95,68,67,68,77};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Matahari", "Pisang", "Lemon", "Jeruk Nipis", "Jagung", "Mentega", "Telur Dadar", "Keju", "Nanas", "Mangga", "Papaya", "Bunga Matahari", "Marigold", "Dandelion", "Lampu Lalu Lintas", "Taksi", "Bus Sekolah", "Pensil", "Post-It", "Spidol Kuning", "Stabilo", "Helm Kuning", "Rompi Keselamatan", "Tanda Peringatan", "Emas", "Topaz", "Citrine", "Belerang", "Kunyit", "Jahe", "Saffron", "Honey Melon", "Star Fruit", "Loquat", "Pir Kuning", "Walabi", "Cheetah", "Singa", "Harimau", "Kucing Kuning", "Canary", "Finch", "Kupu-Kupu Kuning", "Bee", "Wasp", "Matahari Terbit", "Matahari Siang", "Matahari Terbenam", "Bulan Purnama", "Bintang Bercahaya", "Petir", "Aurora Borealis Kuning", "Lava Sulfur", "Gas Sulfur Dioksida", "Kabut Kuning", "Asap Kuning", "Debu Pasir Sahara", "Pasir Kuning", "Pasir Pantai Terang", "Batu Pasir Kuning", "Batu Flint", "Batu Oker", "Tanah Oker", "Tanah Kuning", "Lumpur Kuning", "Kunyit Bubuk", "Kari Bubuk", "Mustard", "Honey", "Sirup Maple", "Minyak Zaitun", "Mentega Cair", "Minyak Kelapa Sawit", "Kuning Telur", "Tepung Kuning Telur", "Pasta Kuning", "Mie Kuning", "Nanas Matang", "Belimbing Matang", "Durian", "Pepaya Matang", "Labu Kuning", "Jagung Manis", "Pisang Raja", "Pisang Mas", "Pisang Kepok", "Pisang Susu", "Banana Split", "Banana Bread", "Banana Cake"},
    [(function()local _b={104,79,68,78,75,10,78,75,88,67,10,65,75,83,95};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Meja", "Kursi", "Lemari", "Pintu", "Jendela", "Lantai Kayu", "Tangga", "Ranjang", "Rak Buku", "Papan Tulis", "Pensil", "Sumpit", "Sendok Kayu", "Spatula", "Mangkok Kayu", "Nampan", "Palet Kayu", "Bingkai Foto", "Pigura", "Patung Kayu", "Topeng Kayu", "Wayang", "Papan Catur", "Mainan Kayu", "Blok Bangunan", "Tongkat", "Tongkat Pramuka", "Stik Baseball", "Raket Badminton", "Busur Panah", "Panah", "Tombak Kayu", "Pegangan Kapak", "Gagang Pisau", "Gagang Palu", "Kandang Kayu", "Gubuk", "Rumah Kayu", "Jembatan Kayu", "Pagar Kayu", "Papan Selancar", "Dek Kapal", "Tong Kayu", "Peti Kayu", "Palka", "Kotak Musik", "Gitar", "Biola", "Cello", "Drum", "Marimba", "Xylophone", "Sarung Pedang Kayu", "Gagang Tombak", "Pegangan Kapak Kayu", "Staf Kayu", "Tongkat Dewa", "Wand Harry Potter", "Kayak Kayu", "Kano Kayu", "Perahu Canoe", "Sampan Kayu", "Dhow", "Proa", "Outrigger", "Canoe Polinesia", "Kapal Viking", "Longship", "Cog Medieval", "Carrack", "Galleon Kayu", "Frigate Kayu", "Ship of the Line", "Log Cabin", "Rumah Kayu Jati", "Rumah Kayu Merbau", "Rumah Kayu Ulin", "Rumah Kayu Kamper", "Rumah Panggung Kayu", "Rumah Gadang", "Rumah Joglo", "Rumah Limasan", "Rumah Bubungan Lima", "Rumah Limas", "Rumah Bali", "Rumah Batak", "Rumah Toraja", "Rumah Karo", "Rumah Minang", "Rumah Melayu", "Meja Kayu Jati", "Kursi Kayu Jepara", "Lemari Kayu Antik", "Lemari Kayu Jati"},
    [(function()local _b={104,79,68,78,75,10,78,75,88,67,10,102,69,77,75,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Paku", "Baut", "Mur", "Sekrup", "Palu", "Obeng", "Tang", "Kunci Pas", "Gunting", "Pisau", "Garpu", "Sendok", "Wajan", "Panci", "Tutup Panci", "Kulkas", "Mesin Cuci", "AC", "Kipas Angin", "Kompor Gas", "Tabung Gas", "Kunci", "Gembok", "Rantai", "Kawat", "Tembaga", "Aluminium", "Besi", "Baja", "Nikel", "Seng", "Timah", "Perak", "Emas", "Platinum", "Titanium", "Koin", "Medali", "Trofi", "Rel Kereta", "Badan Pesawat", "Kapal Besi", "Tangki", "Pipa Besi", "Tiang Besi", "Pintu Besi", "Brankas", "Helm Besi", "Zirah", "Pedang Besi", "Pistol", "Meriam", "Jembatan Besi", "Paku Rivet", "Paku Mur Baut", "Turnbuckle", "Clevis Pin", "Cotter Pin", "Split Pin", "Dowel Pin", "Roll Pin", "Spring Pin", "Tapered Pin", "Grooved Pin", "Threaded Rod", "All Thread", "Stud Bolt", "Eye Bolt", "J-Bolt", "U-Bolt", "Carriage Bolt", "Lag Bolt", "Machine Screw", "Sheet Metal Screw", "Self-Drilling Screw", "Wood Screw", "Concrete Anchor", "Wedge Anchor", "Sleeve Anchor", "Drop-In Anchor", "Hammer Drive Anchor", "Nail Anchor", "Toggle Bolt", "Molly Bolt", "Drywall Anchor", "Expansion Bolt", "Chemical Anchor", "Heli-Coil", "Thread Insert", "Keyway", "Key Stock", "Spline", "Woodruff Key", "Feather Key", "Gib Key", "Sunk Key", "Half Moon Key", "Sliding Key", "Kennedy Key", "Nordlund Key", "Clamping Key", "Saddle Key"},
    [(function()local _b={104,79,68,78,75,10,78,67,10,97,75,71,75,88,10,126,67,78,95,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kasur", "Bantal", "Guling", "Selimut", "Seprai", "Lemari Pakaian", "Meja Rias", "Cermin", "Lampu Tidur", "Jam Alarm", "Kipas Angin", "AC", "TV Kamar", "Remote", "Buku", "Rak Buku", "Meja Belajar", "Kursi Belajar", "Komputer", "Laptop", "Charger", "Ponsel", "Earphone", "Boneka", "Mainan", "Poster", "Pigura Foto", "Karpet", "Tirai", "Gorden", "Lemari Sepatu", "Laci", "Kotak Perhiasan", "Dompet", "Tas", "Kaca Mata", "Baju Tidur", "Sandal Rumah", "Minyak Kayu Putih", "Obat Nyamuk", "Kipas Meja", "Humidifier", "Diffuser", "Duvet", "Duvet Cover", "Pillowcase", "Fitted Sheet", "Flat Sheet", "Mattress Pad", "Mattress Protector", "Pillow Protector", "Memory Foam Topper", "Latex Topper", "Down Topper", "Wool Topper", "Heated Blanket", "Weighted Blanket", "Gravity Blanket", "Cooling Blanket", "Comforter", "Quilt", "Coverlet", "Bedspread", "Dust Ruffle", "Bed Skirt", "Headboard Upholstered", "Footboard", "Side Rail", "Center Support", "Box Spring", "Platform Bed Frame", "Metal Bed Frame", "Wooden Bed Frame", "Storage Bed", "Murphy Bed", "Loft Bed", "Bunk Bed", "Trundle Bed", "Daybed", "Futon", "Ottoman Bed", "Captain's Bed", "Sleigh Bed", "Canopy Bed", "Four Poster Bed", "Panel Bed", "Storage Ottoman", "Blanket Chest", "Cedar Chest"},
    [(function()local _b={104,79,68,78,75,10,78,67,10,97,79,72,95,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Tanah", "Pot Bunga", "Pupuk", "Cangkul", "Sekop", "Garpu Tanah", "Gunting Tanaman", "Selang Air", "Sprinkler", "Ember", "Gerobak", "Sarung Tangan Kebun", "Topi Kebun", "Sepatu Bot", "Benih", "Bibit", "Pupuk Kompos", "Pestisida", "Herbisida", "Mulsa", "Penyiram Tanaman", "Kerekan Air", "Sumur", "Pagar Tanaman", "Teralis", "Tiang Penyangga", "Jaring Tanaman", "Rumah Kaca", "Lampu Taman", "Batu Hias", "Kerikil Hias", "Kolam Mini", "Patung Taman", "Bangku Taman", "Meja Taman", "Ayunan", "Hammock", "Komposter", "Tong Sampah", "Sapu Lidi", "Mesin Pemotong Rumput", "Blower Daun", "Incinerator Kebun", "Chipper Shredder", "Wood Chipper", "Stump Grinder", "Hedge Trimmer", "String Trimmer", "Pole Saw", "Chainsaw", "Pruning Saw", "Folding Saw", "Bow Saw", "Hack Saw", "Keyhole Saw", "Japanese Pull Saw", "Pocket Chainsaw", "Wire Saw", "Reciprocating Saw", "Jab Saw", "Coping Saw", "Fret Saw", "Scroll Saw", "Band Saw Kebun", "Circular Saw Kebun", "Table Saw Kebun", "Planer Kayu", "Jointer Kayu", "Shaper Kayu", "Router Table", "Drill Press", "Mortiser", "Lathe Kayu", "Scroll Saw Kayu", "Spindle Sander", "Belt Disc Sander", "Random Orbit Sander", "Finish Sander", "Detail Sander", "Multi Tool Oscillating", "Dremel Rotary", "Die Grinder", "Angle Grinder Kebun", "Bench Grinder", "Bench Buffer", "Bench Vise", "Pipe Vise", "Drill Vise"},
    [(function()local _b={104,79,68,78,75,10,78,67,10,65,69,94,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Gedung Tinggi", "Jalan Raya", "Trotoar", "Zebra Cross", "Lampu Lalu Lintas", "Rambu Jalan", "Jembatan", "Terowongan", "Halte Bus", "Stasiun Kereta", "Terminal", "Taman Kota", "Taman Bermain", "Lapangan", "Monumen", "Patung", "Air Mancur", "Tempat Sampah", "Bangku Taman", "Lampu Jalan", "CCTV", "Billboard", "Spanduk", "Tiang Listrik", "Kabel Listrik", "Saluran Air", "Gorong-gorong", "Truk Sampah", "Bus Kota", "Taksi", "Ojek Motor", "Sepeda Listrik", "Parkir Motor", "Parkir Mobil", "ATM", "Warung", "Kios", "Pasar", "Mall", "Supermarket", "Apotek", "Klinik", "Kantor Pos", "Bank", "Kantor Polisi", "Underpass Pejalan Kaki", "Jembatan Penyeberangan", "Fly Over", "Interchange", "Cloverleaf", "Diamond Interchange", "Stack Interchange", "Roundabout", "Traffic Circle", "Mini Roundabout", "Rotary", "Spiral Roundabout", "Turbine Roundabout", "Magic Roundabout", "Roundabout Traffic", "Traffic Signal", "Pedestrian Signal", "Countdown Timer", "Dynamic Message Sign", "Variable Speed Sign", "Wrong Way Driver Alert", "License Plate Reader", "Weigh-in-Motion", "Automatic Vehicle Counter", "Inductive Loop Detector", "Video Traffic Sensor", "Radar Speed Sign", "Speed Camera", "Red Light Camera", "Traffic Operations Center", "Transportation Management Center", "Incident Management Center", "Emergency Vehicle Preemption", "Transit Signal Priority", "Connected Vehicle", "Autonomous Vehicle", "Shared Mobility", "Bike Share Station", "E-Scooter Dock", "Park and Ride", "Bus Rapid Transit", "Light Rail Transit", "Street Car", "Monorail Transit", "Automated People Mover", "Personal Rapid Transit", "Cable Propelled Transit"},
    [(function()local _b={104,79,68,78,75,10,78,67,10,120,95,75,68,77,10,97,79,70,75,89};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Meja Belajar", "Kursi", "Papan Tulis", "Spidol", "Penghapus Papan", "Buku Pelajaran", "Buku Tulis", "Pensil", "Pulpen", "Penggaris", "Penghapus", "Rautan Pensil", "Jangka", "Busur Derajat", "Kalkulator", "Globe", "Peta Dunia", "Proyektor", "Layar Proyektor", "Komputer", "Laptop", "Printer", "Lemari Buku", "Rak Buku", "Tas Sekolah", "Kotak Pensil", "Tempat Sampah", "Jam Dinding", "Kalender", "Foto Presiden", "Bendera", "Papan Pengumuman", "Poster Pelajaran", "Absensi", "Rapor", "Lembar Ujian", "Stapler", "Gunting", "Selotip", "Lem", "Kertas", "Amplop", "Kipas Angin", "AC", "Papan Tulis Interaktif", "Papan Tulis Digital", "Papan Tulis Magnetik", "Papan Tulis Kaca", "Papan Flip Chart", "Easel", "Papan Flannel", "Papan Buletin", "Mading Sekolah", "Layar Proyeksi", "Layar Lipat", "Screen Proyektor", "Short Throw Proyektor", "Ultra Short Throw", "Document Camera", "Visualizer", "Document Scanner", "3D Printer Sekolah", "Laser Cutter Sekolah", "CNC Router Sekolah", "Arduino Kit", "Raspberry Pi Kit", "Electronics Kit", "Robotics Kit", "Coding Board", "Micro Bit", "Circuit Block", "Snap Circuit", "Makey Makey", "VR Headset Sekolah", "AR App", "Tablet Sekolah", "Chromebook", "Student Response System", "Clicker System", "Polling System", "Learning Management System", "Digital Textbook", "E-Book Reader", "Audio System Kelas", "Wireless Microphone Kelas", "Conference Camera", "Webcam Kelas"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,72,79,88,75,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Batu Besar", "Beton", "Besi", "Baja", "Truk", "Tank", "Kapal", "Pesawat", "Lokomotif", "Kontainer", "Brankas", "Lemari Besi", "Piano", "Organ", "Mesin Industri", "Generator", "Traktor", "Buldozer", "Crane", "Excavator", "Forklift", "Jangkar", "Propeler Kapal", "Roda Besar", "Silinder Mesin", "Blok Mesin", "Poros Engkol", "Turbin", "Transformator", "Reaktor Nuklir", "Kubah Beton", "Tiang Beton", "Batu Marmer", "Granit", "Timbal", "Uranium", "Platina", "Osmium", "Boiler", "Tanki Besar", "Truk Pemadam", "Ambulans", "Excavator Tambang", "Dump Truck", "Reaktor Fusi", "Mesin MRI 3T", "Mesin CT 128 Slice", "Siklotron", "Akselerator Partikel", "Collider", "Synchrotron", "Betatron", "Cyclotron", "Linear Accelerator", "Van de Graaff Generator", "Pellet Fusion Machine", "Tokamak Reaktor", "ITER Reaktor", "Mesin Magnetik", "Electromagnet Raksasa", "Supermagnet", "Mesin Diesel Kapal", "Turbine Kapal", "Propeller Kapal Besar", "Jangkar Raksasa", "Ponton Beton", "Caisson", "Cofferdam", "Drilling Platform", "Jack-Up Rig", "Semi-Submersible Rig", "Drillship", "Pipe Layer Ship", "Cable Layer Ship", "Dredger", "Suction Dredger", "Cutter Suction Dredger", "Trailing Suction Hopper", "Grab Dredger", "Crane Vessel", "Heavy Lift Vessel", "Semi-Submersible Crane", "Launch Barge", "Work Barge", "Accommodation Barge", "Pipe Rack Barge", "Jacket Barge"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,79,88,73,75,66,75,83,75};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Matahari", "Bulan", "Bintang", "Lampu", "Lilin", "Senter", "Api", "Kilat", "Aurora", "Lava", "Fosfor", "Kunang-Kunang", "Ubur-ubur Bercahaya", "Ikan Laut Dalam", "Jamur Bercahaya", "Kristal", "Berlian", "Prisma", "Kaca Pembesar", "Cermin", "Layar TV", "Layar Ponsel", "Layar Laptop", "LED", "Neon", "Lampu Jalan", "Lampu Merah", "Lampu Lalu Lintas", "Fireworks", "Flare", "Laser", "Hologram", "Radioaktif", "Sinar X", "Neon Sign", "Lampu Disko", "Strobo", "Blacklight", "Bioluminesensi", "Tritium", "Fosforesensi", "Tritium Keychain", "Tritium Watch", "Self-Luminous Device", "Luminox Watch", "Traser Watch", "Phosphorescent Paint", "Zinc Sulfide", "Strontium Aluminate", "Copper Activated", "Silver Activated", "Manganese Activated", "Thallium Activated", "Europium Activated", "Terbium Activated", "Dysprosium Activated", "Praseodymium Activated", "Gadolinium Activated", "Cerium Activated", "Lutetium Activated", "Yttrium Activated", "Nitrogen Vacancy Center", "Quantum Dot", "LED Quantum Dot", "QLED Display", "OLED Display", "Micro LED", "Mini LED", "Plasma Display", "Electroluminescent Wire", "EL Panel", "Neon Flex", "LED Neon", "RGB LED Strip", "Addressable LED", "Smart Bulb", "Tunable White", "Color Temperature", "Color Rendering", "Correlated Color Temperature", "Luminous Flux", "Luminous Intensity", "Luminance", "Illuminance", "Exitance"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,79,88,67,89,67,65};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bom", "Petasan", "Kembang Api", "Guntur", "Mesin Jet", "Mesin Pabrik", "Bor", "Gergaji Mesin", "Kompressor", "Generator", "Klakson", "Sirene", "Alarm", "Bel Sekolah", "Drum", "Gong", "Terompet", "Toa", "Speaker", "Subwoofer", "Helikopter", "Truk Besar", "Kereta Api", "Motor Knalpot Blong", "Mesin Pemotong Rumput", "Blender", "Mixer", "Vacuum Cleaner", "Hair Dryer", "AC Industrial", "Kipas Industri", "Palu Besar", "Mesin Bor Tambang", "Ledakan", "Meriam", "Pistol", "Senapan", "Bazooka", "Mortir", "Artileri", "Motor Kuda Liar", "Mesin Diesel 2 Tak", "Mesin Diesel 4 Tak", "Suara Rel Kereta Usang", "Suara Jembatan Jalan", "Kompressor Udara Industri", "Mesin Riveting", "Palu Pneumatik", "Jack Hammer", "Mesin Las Listrik", "Mesin Plasma Cutter", "Mesin Sandblasting", "Mesin Shotblasting", "Mesin Ultrasonic Cleaning", "Mesin Vibrating Screen", "Mesin Crusher Batu", "Mesin Jaw Crusher", "Mesin Cone Crusher", "Mesin Ball Mill", "Mesin Rod Mill", "Mesin SAG Mill", "Mesin AG Mill", "Mesin Hammer Mill", "Mesin Impact Crusher", "Mesin VSI Crusher", "Mesin Roller Crusher", "Mesin Double Roll", "Mesin Triple Roll", "Mesin Flaking Roll", "Mesin Corrugating Roll", "Mesin Grinding Mill", "Mesin Raymond Mill", "Mesin Vertical Roller Mill", "Mesin Attritor", "Mesin Stirred Mill", "Mesin Vibration Mill", "Mesin Planetary Mill", "Mesin High Energy Mill", "Mesin Cryogenic Mill", "Mesin Jet Mill"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,79,88,90,75,89,75,68,77,75,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Sepatu", "Sandal", "Kaos Kaki", "Sarung Tangan", "Anting", "Manset", "Tali Sepatu", "Sumpit", "Kacamata", "Ski", "Tongkat Ski", "Tongkat Jalan", "Kruk", "Ski Air", "Papan Ski", "Dumbbell", "Barbel", "Ski Nordik", "Sepatu Roda", "Skate", "Galah", "Dayung", "Raket", "Tangan Kanan Kiri", "Kaki Kanan Kiri", "Mata Kanan Kiri", "Telinga Kanan Kiri", "Sayap", "Roda Depan Belakang", "Rel Kereta", "Tombol Stereo", "Headphone", "Earphone", "Kaca Pembesar Binokuler", "Teropong Binokuler", "Sepatu Sepak Bola", "Sepatu Tenis", "Sepatu Basket", "Sepatu Running", "Sepatu Trail", "Sepatu Hiking", "Sepatu Climbing", "Sepatu Cycling", "Sepatu Golf", "Sepatu Baseball", "Sepatu Football Cleats", "Sepatu Wrestling", "Sepatu Bowling", "Sepatu Billiard", "Sepatu Kasual", "Sepatu Formal", "Oxfords", "Derby", "Loafers", "Moccasins", "Monk Strap", "Brogue", "Blucher", "Gibson", "Chukka", "Chelsea Boot", "Ankle Boot", "Knee High Boot", "Over Knee Boot", "Thigh High Boot", "Cowboy Boot", "Western Boot", "Riding Boot", "Hunter Boot", "Rain Boot", "Snow Boot", "Moon Boot", "Ski Boot", "Ice Skate", "Roller Blade", "Roller Skate", "Quad Skate"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,79,88,90,95,94,75,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kipas Angin", "Baling-baling", "Roda", "Ban", "Gasing", "Yoyo", "Bola", "Turbin", "Generator", "Motor Listrik", "Mesin Cuci", "Blender", "Mixer", "Bor", "Jam", "Jarum Jam", "Kompas", "Roda Kemudi", "Setir", "Tuas Gas", "Mesin Jet", "Propeler Kapal", "Helikopter", "Drone", "Windmill", "Kincir Angin", "Kincir Air", "Merry-Go-Round", "Carousel", "Roda Hamster", "Piring Putar", "Turntable", "Vinyl Record", "CD", "DVD", "Hard Disk", "Centrifuge", "Rotary", "Roulette", "Fidget Spinner"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,79,88,93,75,88,68,75,10,122,95,94,67,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Salju", "Es", "Susu", "Nasi", "Tepung Terigu", "Gula Pasir", "Garam", "Kapas", "Kapuk", "Awan", "Kertas", "Buku Tulis", "Tembok Putih", "Cat Putih", "Kapur", "Marmer Putih", "Mutiara", "Gigi", "Tulang", "Telur", "Putih Telur", "Tofu", "Yogurt", "Keju Putih", "Mayones", "Krim", "Susu Kental Manis", "Bubur", "Ketupat", "Lontong", "Rambutan Putih", "Kelengkeng", "Nangka", "Rebung", "Bawang Putih", "Jahe", "Lobak", "Kol", "Kembang Kol", "Kapas Medis", "Perban", "Kain Putih", "Baju Putih", "Jas Dokter", "Gaun Pengantin", "Magnolia Putih", "Gardenia Putih", "Jasmine Putih", "Lily Putih", "Tulip Putih", "Mawar Putih", "Anggrek Putih", "Krisan Putih", "Dahlia Putih", "Peoni Putih", "Freesia Putih", "Hyacinth Putih", "Daffodil Putih", "Iris Putih", "Lisianthus Putih", "Stephanotis", "Bouvardia Putih", "Baby's Breath", "Gypsophila", "Statice Putih", "Queen Anne's Lace", "Feverfew", "Candytuft", "Alyssum", "Sweet Alyssum", "Lobularia Putih", "Iberis Putih", "Tanaman Putih", "Sansevieria Silver", "Dracaena White", "Aglaonema Silver Queen", "Philodendron Silver", "Pothos Marble Queen", "Calathea White Fusion", "Calathea White Star", "Monstera Thai Constellation", "Hoya Carnosa Tricolor", "Hoya Multiflora", "Hoya Kerrii White", "Pilea Peperomioides"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,67,89,75,10,110,67,70,79,71,90,75,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bola", "Batu", "Tombak", "Panah", "Bumerang", "Granat", "Bom", "Pisau Lempar", "Shuriken", "Frisbee", "Cakram", "Lembing", "Martil Lempar", "Peluru Tolak Peluru", "Bola Basket", "Bola Sepak", "Bola Tenis", "Bola Golf", "Bola Bisbol", "Bola Bowling", "Kertas Remas", "Spons", "Bantal", "Boneka", "Dadu", "Koin", "Tutup Botol", "Kelereng", "Kerikil", "Batu Bata", "Kaleng", "Botol Plastik", "Sandal", "Sepatu", "Topi", "Helm", "Kunci", "Telur", "Tomat", "Tepung", "Javelin Carbon", "Hammer Throw Steel", "Shot Put Iron", "Discus Alloy", "Weight Throw", "Highland Stone", "Braemar Stone", "Open Stone", "Weight for Distance", "Weight for Height", "Sheaf Toss", "Caber Toss", "Pole Toss", "Log Toss", "Tire Flip", "Keg Toss", "Sandbag Toss", "Crucifix", "Frame Carry", "Farmer's Walk", "Yoke Carry", "Duck Walk", "Sack Race Carry", "Boulder Lift", "Atlas Stone", "Circus Dumbbell", "Super Yoke", "Front Squat Yoke", "Tire Deadlift", "Deadlift Car", "Log Press", "Axle Press", "Log Clean", "Stones to Shoulder", "Hussafel Stone", "Inch Dumbbell", "Apollon's Axle", "Dinnie Stones", "Thomas Inch Dumbbell", "Milo Barbell", "Hafthor Hafnarfjordur", "Braemar Putting Stone"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,104,95,70,75,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Bola", "Balon", "Telur", "Kelereng", "Koin", "Piring", "Mangkok", "Gelas", "Tutup Botol", "Roda", "Ban", "Tombol", "Lensa", "Kaca Pembesar", "Jam Dinding Bulat", "Pizza", "Donat", "Roti Bulat", "Semangka", "Melon", "Jeruk", "Apel", "Anggur", "Tomat Ceri", "Blueberry", "Leci", "Rambutan", "Duku", "Kelengkeng", "Mata", "Telinga", "Kepala", "Bumi", "Bulan", "Matahari", "Planet", "Bintang Laut", "Landak Laut", "Bola Dunia", "Kubah", "Dome", "Balon Udara", "Bola Lampu", "Lampu Bohlam"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,102,79,72,67,66,10,104,79,89,75,88,10,78,75,88,67,10,103,69,72,67,70};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Truk", "Bus", "Kereta Api", "Pesawat", "Kapal", "Kapal Selam", "Helikopter", "Crane", "Excavator", "Buldozer", "Traktor", "Tank Militer", "Roket", "Shuttle Antariksa", "Stasiun Luar Angkasa", "Kapal Induk", "Kapal Tanker", "Kapal Feri", "Kapal Pesiar", "Zeppelin", "Balon Udara", "Gedung", "Rumah", "Gudang", "Pabrik", "Stadion", "Paus", "Gajah", "Jerapah", "Badak", "Hippo", "Dinosaurus", "Ikan Paus Biru", "Hiu Paus", "Anaconda Raksasa", "Pohon Besar", "Tebing", "Gunung", "Kawah"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,70,79,72,67,66,10,65,79,73,67,70,10,78,75,88,67,10,89,79,90,75,94,95};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kelereng", "Koin", "Cincin", "Anting", "Peniti", "Klip Kertas", "Staples", "Baterai AA", "Kancing", "Jarum", "Penggaris Kecil", "Penghapus", "Rautan", "Kapas", "Tisu", "Permen", "Cokelat Kecil", "Kacang", "Biji", "Benih", "Semut", "Kumbang Kecil", "Kutu", "Nyamuk", "Ulat Kecil", "Kepik", "Jangkrik Kecil", "Siput Kecil", "Keong Kecil", "Stiker", "Perangko", "Kartu Nama", "SIM Card", "Memory Card", "Chip Komputer", "LED Kecil", "Sekrup Kecil", "Mur Kecil", "Paku Kecil", "Klip Rambut", "Jepit Rambut", "Pensil Pendek"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,102,79,71,72,95,94};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Kapas", "Bulu", "Spons", "Bantal", "Guling", "Selimut", "Boneka Beruang", "Boneka Kelinci", "Marshmallow", "Jelly", "Tofu", "Roti Tawar", "Kue Chiffon", "Permen Kapas", "Es Krim", "Puding", "Agar-agar", "Bubur", "Nasi Lembek", "Pisang Matang", "Alpukat", "Mangga Matang", "Karet Busa", "Memory Foam", "Kain Satin", "Kain Sutra", "Kain Velvet", "Kain Fleece", "Tanah Liat", "Lilin Malam", "Plastisin", "Bubur Kertas", "Wet Wipes", "Tisu Basah", "Lumpur", "Pasir Halus", "Busa Sabun", "Whipped Cream", "Mayones", "Fleece Blanket", "Sherpa Fleece", "Polar Fleece", "Microfleece", "Minky Fabric", "Plush Fabric", "Faux Fur", "Real Fur", "Mink Fur", "Fox Fur", "Rabbit Fur", "Angora Wool", "Cashmere Wool", "Merino Wool", "Alpaca Wool", "Vicuna Wool", "Qiviut Wool", "Yak Wool", "Suri Alpaca", "Huacaya Alpaca", "Mohair Wool", "Llama Wool", "Camel Hair", "Pashmina", "Shahtoosh", "Silk Charmeuse", "Silk Crepe", "Silk Chiffon", "Silk Georgette", "Silk Dupioni", "Silk Organza", "Silk Velvet", "Silk Taffeta", "Bamboo Silk", "Modal Silk", "Lyocell Tencel", "Micromodal", "Supima Cotton", "Pima Cotton", "Egyptian Cotton", "Sea Island Cotton", "American Upland Cotton", "Organic Cotton", "Recycled Cotton", "Linen Ramie", "Linen Belgian", "Linen Irish"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,103,75,68,67,89};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Gula", "Madu", "Cokelat", "Permen", "Marshmallow", "Es Krim", "Kue", "Bolu", "Donat", "Wafer", "Biskuit", "Cookies", "Brownies", "Cheesecake", "Tiramisu", "Macaron", "Lollipop", "Karamel", "Nougat", "Fudge", "Jelly", "Agar-agar", "Puding", "Bubur Kacang Hijau", "Kolak", "Cendol", "Es Dawet", "Es Campur", "Es Buah", "Pisang Goreng", "Martabak Manis", "Terang Bulan", "Kue Lumpur", "Onde-onde", "Klepon", "Dadar Gulung", "Serabi", "Wajik", "Jadah", "Lemper", "Tape", "Sirup", "Minuman Bersoda", "Jus Buah", "Susu Kental Manis", "Mochi Ice Cream", "Daifuku Mochi", "Sakura Mochi", "Kusa Mochi", "Warabi Mochi", "Kuzu Mochi", "Shiratama Mochi", "Dango Mitarashi", "Dango Hanami", "Dango Tsukimi", "Dango Kashiwa", "Dango Yomogi", "Dango Ichigo", "Ohagi", "Botamochi", "Kusa Dango", "Yomogi Dango", "Sakura Dango", "Tricolor Dango", "Yokan", "Yokan Mizu", "Yokan Neri", "Nerikiri", "Wagashi", "Manju", "Monaka", "Dorayaki", "Imagawayaki", "Taiyaki", "Koi Nobori Taiyaki", "Obanyaki", "Ningyo Yaki", "Kashiwa Mochi", "Kusa Mochi Green", "Chimaki", "Kuzu Yokan", "An Mitsu", "Mitsumame", "Zenzai", "Oshiruko", "Kakigori Matcha", "Kakigori Ichigo", "Kakigori Uji", "Kakigori Melon", "Kakigori Condensed Milk"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,103,79,68,77,77,95,68,75,65,75,68,10,102,67,89,94,88,67,65};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Lampu", "TV", "Kulkas", "Mesin Cuci", "AC", "Kipas Angin", "Komputer", "Laptop", "Ponsel", "Charger", "Printer", "Scanner", "Blender", "Mixer", "Rice Cooker", "Microwave", "Oven Listrik", "Toaster", "Setrika", "Hair Dryer", "Vacuum Cleaner", "Mesin Jahit Listrik", "Mesin Cuci Piring", "Kulkas Mini", "Dispenser", "Water Heater", "Pompa Air", "Bor Listrik", "Gerinda", "Las Listrik", "Elevator", "Eskalator", "Treadmill", "Sepeda Statis", "CCTV", "Interkom", "Doorbell", "Alarm", "Radio", "Speaker", "Home Theater", "Proyektor", "Kamera", "Drone", "Mesin Espresso", "Mesin Cappuccino", "Mesin Kopi Pod", "Nespresso", "Dolce Gusto", "Mesin Juicer Cold Press", "Mesin Blender Vakum", "Food Dehydrator", "Pasta Maker Listrik", "Bread Maker", "Yogurt Maker", "Ice Cream Maker", "Candy Thermometer", "Deep Fryer Listrik", "Electric Grill", "Electric Griddle", "Electric Skillet", "Electric Wok", "Induction Cooker", "Halogen Cooker", "Convection Oven", "Steam Oven", "Combi Oven", "Speed Oven", "Microwave Convection", "Air Fryer Oven", "Multi Cooker", "Instant Pot", "Electric Pressure Cooker", "Rice Warmer", "Thermal Cooker", "Sous Vide Machine", "Vacuum Sealer", "Commercial Mixer", "Stand Mixer Heavy", "Spiral Mixer", "Planetary Mixer", "Dough Sheeter", "Pasta Extruder", "Automatic Bread Slicer", "Commercial Refrigerator", "Commercial Freezer", "Blast Chiller", "Salamander Broiler", "Cheese Melter"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,90,95,68,83,75,10,79,65,69,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Anjing", "Kucing", "Sapi", "Kuda", "Babi", "Kambing", "Domba", "Kelinci", "Tikus", "Tupai", "Rubah", "Serigala", "Singa", "Harimau", "Cheetah", "Jaguar", "Macan Tutul", "Gajah", "Jerapah", "Zebra", "Rusa", "Kijang", "Monyet", "Kera", "Simpanse", "Gorila", "Beruang", "Panda", "Koala", "Kanguru", "Buaya", "Biawak", "Iguana", "Kadal", "Cicak", "Bunglon", "Naga Komodo", "Ular", "Scorpion", "Kalajengking", "Udang", "Kepiting", "Lobster", "Ikan", "Lumba-lumba", "Paus", "Hiu", "Kucing Laut", "Anjing Laut", "Berang-berang", "Scorpion Laut", "Horseshoe Crab", "Kepiting Remis", "Siput Berkeong", "Siput Tanpa Cangkang", "Slug", "Setaria", "Setaria Kuning", "Setaria Hijau", "Setaria Merah", "Foxtail Millet", "Pearl Millet", "Sorghum", "Bristle Grass", "Spear Grass", "Oat Grass", "Barley Grass", "Wheat Grass", "Rye Grass", "Fescue", "Bluegrass", "Orchard Grass", "Timothy Grass", "Bermuda Grass", "Zoysia Grass", "Centipede Grass", "St Augustine Grass", "Buffalo Grass", "Paspalum", "Bahia Grass", "Kikuyu Grass", "Rhodes Grass", "Guinea Grass", "Signal Grass", "Brachiaria", "Napier Grass", "Giant Miscanthus", "Switchgrass", "Big Bluestem", "Little Bluestem", "Indian Grass"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,122,95,68,83,75,10,97,75,65,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Meja", "Kursi", "Lemari", "Tempat Tidur", "Bangku", "Sofa", "Piano", "Gitar Stand", "Tripod", "Kompas Lipat", "Kuda-kuda Lukisan", "Panggung", "Tangga", "Stool", "Anjing", "Kucing", "Sapi", "Kuda", "Ayam", "Bebek", "Angsa", "Kalkun", "Pinguin", "Burung Unta", "Semut", "Laba-laba", "Kecoa", "Kelabang", "Lipan", "Kepiting", "Udang", "Lobster", "Kuda Laut", "Bintang Laut", "Gurita", "Cumi-cumi", "Siput", "Keong", "Kepik", "Jangkrik", "Belalang", "Kumbang", "Laba-laba Raksasa", "Scorpion", "Kuda-Kuda Painter", "Easel A Frame", "Easel H Frame", "Easel Box", "Plein Air Easel", "Folding Table", "Folding Chair", "Folding Stand", "Music Stand", "Book Stand", "Bible Stand", "Lectern", "Podium", "Pulpit", "Ambo", "Reading Stand", "Display Stand", "Easel Display", "Literature Stand", "Brochure Stand", "Rack Magazine", "Spinner Rack", "Wire Rack", "Grid Wall", "Slatwall", "Pegboard", "Gridwall Panel", "Modular Display", "Pop Up Display", "Tabletop Display", "Counter Display", "Freestanding Display", "Floor Display", "End Cap Display", "Gondola Display", "Dump Bin", "Pallet Display", "Shipper Display", "PDQ Display", "Power Wing", "Side Kick Display", "Header Card", "Shelf Talker", "Wobblers", "Danglers", "Flags", "Banners"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,94,79,88,72,95,75,94,10,78,75,88,67,10,90,70,75,89,94,67,65};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Botol Minum", "Kantong Plastik", "Sedotan", "Piring Plastik", "Gelas Plastik", "Sendok Plastik", "Garpu Plastik", "Toples", "Ember", "Baskom", "Gayung", "Sisir", "Sikat Gigi", "Penggaris Plastik", "Pulpen", "Spidol", "Kotak Pensil", "Tas Plastik", "Payung", "Sandal Jepit", "Sepatu Plastik", "Helm Plastik", "Mainan Anak", "Lego", "Boneka Plastik", "Action Figure", "Remote TV", "Casing Ponsel", "Keyboard", "Mouse", "Joystick", "Kartu ATM", "ID Card", "Kartu Remi", "Pipa Plastik", "Selang", "Kabel", "Isolasi", "Bubble Wrap", "Styrofoam", "Tupperware", "Lock and Lock", "Rubbermaid", "OXO Container", "Snapware", "Pyrex Plastic", "Sterilite", "Iris USA", "Ziploc Container", "Glad Container", "Farberware Plastic", "Nalgene Bottle", "CamelBak Bottle", "HydroFlask Plastic", "Contigo Bottle", "Klean Kanteen", "S'well Bottle", "Yeti Bottle", "Simple Modern", "Takeya", "Hydracy", "Infuser Bottle", "Citrus Zinger", "Prodyne Pitcher", "Oggi Pitcher", "Wilton Pitcher", "Update Pitcher", "Tablecraft Pitcher", "Cal-Mil Pitcher", "Cambro Pitcher", "Vollrath Pitcher", "Rubbermaid Pitcher", "Update International", "Winco Pitcher", "Royal Industries", "Medline Pitcher", "Pyle Pitcher", "Avantco Pitcher", "Polar Ware", "Libbey Plastic", "Durable Plastic", "Steelite Plastic", "Arcoroc Plastic", "Anchor Hocking", "Libbey Plastic", "American Metalcraft"},
    [(function()local _b={104,79,68,78,75,10,83,75,68,77,10,125,75,68,77,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Parfum", "Deodoran", "Sabun", "Sampo", "Kondisioner", "Lotion", "Krim Wajah", "Lip Balm", "Body Scrub", "Essential Oil", "Diffuser", "Lilin Aromaterapi", "Dupa", "Bunga Mawar", "Bunga Melati", "Bunga Lavender", "Bunga Kenanga", "Bunga Ylang-ylang", "Kayu Cendana", "Kayu Gaharu", "Kayu Manis", "Vanila", "Cokelat", "Kopi", "Roti Panggang", "Kue Baru Matang", "Jeruk", "Lemon", "Mint", "Peppermint", "Spearmint", "Basil", "Rosemary", "Thyme", "Lavender Kering", "Potpourri", "Silica Gel Wangi", "Kamper", "Obat Nyamuk Bakar", "Minyak Kayu Putih", "Minyak Zaitun", "Minyak Kelapa", "Oud Perfume", "Bakhoor", "Incense Stick", "Incense Cone", "Incense Resin", "Copal Resin", "Frankincense Resin", "Myrrh Resin", "Dragon's Blood", "Benzoin Resin", "Labdanum", "Cistus", "Ambergris", "Musk Deer", "Civet", "Castoreum", "Hyraceum", "Costus Root", "Orris Root", "Angelica Root", "Calamus Root", "Vetiver Root", "Patchouli Leaf", "Oakmoss", "Treemoss", "Labdanum Cistus", "Amyris", "Cedarwood Atlas", "Cedarwood Virginia", "Cedarwood Texas", "Cedarwood Himalayan", "Sandalwood Mysore", "Sandalwood Australian", "Sandalwood Hawaiian", "Rosewood", "Guaiacwood", "Agarwood Oud", "Kyara", "Jinkoh", "Eaglewood", "Chen Xiang", "Tram Huong", "Gaharu", "Karas", "Calambac", "Lignum Aloes"},
    [(function()local _b={108,67,70,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Avengers Endgame", "Avatar", "Titanic", "Star Wars", "The Dark Knight", "Inception", "Interstellar", "The Matrix", "Lord of the Rings", "Harry Potter", "Jurassic Park", "The Lion King", "Toy Story", "Finding Nemo", "Up", "WALL-E", "Frozen", "Moana", "Coco", "Soul", "Spider-Man", "Iron Man", "Thor", "Captain America", "Black Panther", "Wonder Woman", "Aquaman", "Doctor Strange", "Guardians of the Galaxy", "Deadpool", "Joker", "The Godfather", "Pulp Fiction", "Forrest Gump", "Schindlers List", "Gladiator", "Braveheart", "The Shawshank Redemption", "Fight Club", "Goodfellas", "Parasite", "Spirited Away", "Princess Mononoke", "My Neighbor Totoro", "Howls Moving Castle", "Grave of the Fireflies", "Naruto the Movie", "Dragon Ball Super Broly", "One Piece Film Red", "Demon Slayer Mugen Train", "Top Gun Maverick", "Elvis", "The Batman", "Doctor Strange in the Multiverse of Madness", "Thor Love and Thunder", "Black Adam", "Wakanda Forever", "Ant Man Quantumania", "Guardians of the Galaxy 3", "Indiana Jones 5", "Mission Impossible Dead Reckoning", "Transformers Rise of the Beasts", "Fast X", "Oppenheimer", "Barbie", "Wonka", "The Marvels", "Aquaman Lost Kingdom", "Wish", "Trolls Band Together", "Teenage Mutant Ninja Turtles", "Blue Beetle", "Shazam Fury of the Gods", "The Flash", "Avatar Way of Water", "Puss in Boots Last Wish", "Turning Red", "Lightyear", "Encanto", "Raya and the Last Dragon", "Luca", "Soul Pixar", "Onward", "Frozen II", "Toy Story 4", "The Incredibles 2", "Coco Pixar", "Zootopia", "Moana Disney", "Big Hero 6", "Tangled", "Brave", "Wreck-It Ralph", "Frozen Disney", "Maleficent", "Cinderella Live", "Beauty and the Beast Live", "The Little Mermaid Live", "Aladdin Live", "The Lion King Live"},
    [(function()local _b={108,95,88,68,67,94,95,88};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Sofa", "Kursi", "Meja Makan", "Meja Kerja", "Meja Belajar", "Lemari Pakaian", "Lemari Buku", "Rak Buku", "Ranjang", "Kasur", "Headboard", "Nakas", "Meja Rias", "Cermin Berdiri", "Lemari TV", "Meja TV", "Kabinet", "Buffet", "Sideboard", "Credenza", "Footstool", "Ottoman", "Bangku Panjang", "Chaise Lounge", "Recliner", "Meja Kopi", "Meja Sudut", "Meja Konsol", "Meja Foyer", "Meja Bar", "Kursi Bar", "Stool", "Bean Bag", "Hammock", "Ayunan Dalam Ruangan", "Lemari Sepatu", "Rak Sepatu", "Meja Dapur", "Kabinet Dapur", "Kitchen Island", "Meja Setrika", "Rak Handuk", "Shower Bench", "Chesterfield Sofa", "Camelback Sofa", "Bridgewater Sofa", "English Roll Arm", "Lawson Sofa", "Tuxedo Sofa", "Mid Century Modern Sofa", "Sectional Sofa", "L-Shaped Sofa", "U-Shaped Sofa", "Modular Sofa", "Curved Sofa", "Conversation Sofa", "Loveseat", "Settee", "Fainting Couch", "Meridienne", "Recamier", "Chaise Longue", "Cleopatra Chair", "Wingback Chair", "Club Chair", "Barrel Chair", "Slipper Chair", "Accent Chair", "Papasan Chair", "Egg Chair", "Tulip Chair", "Eames Chair", "Barcelona Chair", "Wassily Chair", "LC4 Chaise", "Panton Chair", "Bertoia Wire Chair", "Nelson Marshmallow Sofa", "Womb Chair", "Swan Chair", "Ant Chair", "Series 7 Chair", "Wishbone Chair", "Y Chair", "Shell Chair", "Wegner Shell", "Peacock Chair", "Heart Chair", "Throne Chair"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,126,95,71,72,95,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pohon", "Bunga", "Rumput", "Lumut", "Jamur", "Padi", "Jagung", "Singkong", "Ubi", "Kentang", "Wortel", "Lobak", "Bawang", "Kol", "Bayam", "Kangkung", "Tomat", "Cabai", "Terong", "Timun", "Semangka", "Melon", "Pisang", "Mangga", "Papaya", "Nanas", "Rambutan", "Durian", "Alpukat", "Jeruk", "Anggur", "Strawberry", "Kristal", "Stalaktit", "Stalagmit", "Coral", "Polip", "Embrio", "Anak Bayi", "Rambut", "Kuku", "Kista", "Tumor", "Batu Ginjal", "Mutiara", "Stalagmit Gua", "Kristal Garam", "Es", "Salju", "Jamur Tiram", "Kristal Bismut", "Kristal Boraks", "Kristal Tawas", "Kristal Gula", "Kristal Garam Dapur", "Kristal Epsom Salt", "Kristal Copper Sulfate", "Kristal Potassium Nitrate", "Kristal Potassium Alum", "Kristal Chrome Alum", "Kristal Ferrous Sulfate", "Kristal Nickel Sulfate", "Kristal Cobalt Chloride", "Kristal Manganese Sulfate", "Kristal Zinc Sulfate", "Kristal Magnesium Sulfate", "Kristal Calcium Carbonate", "Kristal Calcium Sulfate", "Kristal Sodium Thiosulfate", "Kristal Sodium Acetate", "Kristal Sodium Silicate", "Kristal Silica Gel", "Kristal Zeolite", "Kristal Feldspar", "Kristal Pyrite", "Kristal Galena", "Kristal Chalcopyrite", "Kristal Sphalerite", "Kristal Baryte", "Kristal Celestite", "Kristal Strontianite", "Kristal Aragonite", "Kristal Witherite", "Kristal Calcite", "Kristal Dolomite", "Kristal Magnesite", "Kristal Siderite", "Kristal Rhodochrosite", "Kristal Smithsonite", "Kristal Malachite", "Kristal Azurite"},
    [(function()local _b={98,75,70,7,66,75,70,10,103,95,89,67,71,10,122,75,68,75,89};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Pantai", "Matahari", "Panas", "Es Krim", "Kolam Renang", "Baju Renang", "Kacamata Hitam", "Topi Pantai", "Payung Pantai", "Sandal Jepit", "Sunscreen", "Lotion Tanning", "Surfing", "Snorkeling", "Diving", "Jet Ski", "Banana Boat", "Parasailing", "Voli Pantai", "Frisbee", "Balon Air", "Pistol Air", "Barbeque", "Piknik", "Jus Segar", "Kelapa Muda", "Es Kelapa", "Lemonade", "Semangka", "Mangga", "Nanas", "Jangkrik Malam", "Bunga Matahari", "Kupu-kupu", "Capung", "Nyamuk", "Kipas Angin", "AC", "Kulkas", "Liburan", "Camping", "Festival Musik", "Karnaval", "Sunrise Beach", "Sunset Beach", "Golden Hour", "Blue Hour", "Magic Hour", "Beach Bonfire", "Bonfire Pantai", "Lampu Pantai", "Lampu Lentera Pantai", "Dekorasi Pantai", "Pasir Putih", "Pasir Hitam", "Pasir Merah", "Pasir Pink", "Pasir Hijau", "Pantai Biru", "Air Biru Jernih", "Terumbu Karang Warna", "Ikan Tropis", "Mantel Laut", "Pasang Surut", "Kolam Pasang", "Tidepooling", "Mencari Kerang", "Sandcastle Building", "Sandcastle Competition", "Kite Surfing", "Kiteboarding", "Windsurfing", "Stand Up Paddleboard", "Outrigger Canoe", "Dragon Boat", "Rowing Team", "Kayak Laut", "Kayak Sungai", "Rafting Arung Jeram", "Canyoning", "Coasteering", "Sea Cliff Jumping", "Tombak Ikan", "Speafishing", "Lobster Diving", "Freediving", "Scuba Diving", "Snorkeling Night", "Manta Ray Diving", "Shark Diving", "Whale Watching", "Dolphin Watching", "Turtle Watching"},
    [(function()local _b={98,69,72,67};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Membaca", "Menulis", "Melukis", "Menggambar", "Fotografi", "Videografi", "Musik", "Menyanyi", "Menari", "Memasak", "Berkebun", "Memancing", "Mendaki", "Berkemah", "Traveling", "Bersepeda", "Berenang", "Berlari", "Yoga", "Meditasi", "Main Catur", "Main Game", "Koleksi Perangko", "Koleksi Koin", "Koleksi Action Figure", "Koleksi Buku", "Koleksi Vinyl", "Origami", "Kerajinan Tangan", "Menjahit", "Merajut", "Sulam", "Membuat Perhiasan", "Woodworking", "Metalworking", "Modelisme", "Aquascape", "Memelihara Ikan", "Memelihara Kucing", "Memelihara Anjing", "Birdwatching", "Stargazing", "Astronomi Amatir", "Coding", "Hacking Etis", "Robotika", "3D Printing", "Desain Grafis", "Fermentation", "Cheese Making", "Charcuterie", "Butchery", "Smoking Meat", "Curing Meat", "Brewing Beer", "Brewing Wine", "Making Spirits", "Distilling", "Meade Making", "Cider Making", "Kombucha Brewing", "Kefir Making", "Sourdough Baking", "Bread Baking", "Pastry Making", "Cake Decorating", "Sugar Art", "Chocolate Tempering", "Confectionery", "Candy Making", "Jam Preserving", "Canning", "Pickling", "Fermenting Vegetables", "Dehydrating Food", "Sous Vide Cooking", "Molecular Gastronomy", "Food Styling", "Food Photography", "Restaurant Reviewing", "Food Blogging", "Recipe Development", "Menu Design", "Plating Art", "Garnish Art", "Ice Carving", "Butter Sculpting", "Sugar Sculpting", "Chocolate Sculpting", "Marzipan Sculpting", "Gingerbread Architecture", "Cake Sculpting", "Cookie Decorating", "Macaron Making", "Croissant Making", "Laminated Dough", "Choux Pastry", "Puff Pastry"},
    [(function()local _b={122,79,65,79,88,64,75,75,68,10,120,95,71,75,66};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Mencuci Baju", "Menyetrika", "Menyapu", "Mengepel", "Mencuci Piring", "Memasak", "Belanja Bahan Makanan", "Membersihkan Kamar Mandi", "Membersihkan Dapur", "Membuang Sampah", "Menyiram Tanaman", "Memotong Rumput", "Mencabut Rumput Liar", "Membersihkan Jendela", "Membersihkan Kaca", "Merapikan Tempat Tidur", "Melipat Pakaian", "Menyimpan Pakaian", "Mengatur Lemari", "Membersihkan Kulkas", "Mencuci Kulkas", "Membersihkan AC", "Membersihkan Kipas Angin", "Membersihkan Sofa", "Membersihkan Karpet", "Vacuum Karpet", "Mengelap Debu", "Menguras Bak Mandi", "Membersihkan Toilet", "Memperbaiki Lampu", "Mengganti Bola Lampu", "Membayar Tagihan", "Mengurus Hewan Peliharaan", "Memasang Rak", "Mengecat Dinding", "Membersihkan Atap", "Membersihkan Talang Air", "Membersihkan Kolam", "Merawat Kolam", "Membersihkan Kolam Renang", "Menguras Kolam", "Membersihkan Septic Tank", "Merawat Pompa Air", "Memperbaiki Saluran Air", "Membersihkan Pipa", "Unclog Saluran", "Membersihkan Garbage Disposal", "Merawat HVAC", "Membersihkan Filter Udara", "Membersihkan Coil AC", "Membersihkan Evaporator", "Merawat Kulkas", "Membersihkan Coil Kulkas", "Defrost Kulkas", "Membersihkan Freezer", "Merawat Mesin Cuci", "Membersihkan Drum Mesin Cuci", "Membersihkan Filter Mesin Cuci", "Merawat Dryer", "Membersihkan Lint Filter", "Merawat Dishwasher", "Membersihkan Dishwasher", "Membersihkan Oven", "Self Clean Oven", "Membersihkan Microwave", "Membersihkan Kompor Gas", "Merawat Kompor Induksi", "Membersihkan Range Hood", "Membersihkan Filter Range Hood", "Merawat Water Heater", "Membersihkan Tankless Heater", "Membersihkan Solar Water Heater"},
    [(function()local _b={120,75,89,75,10,111,89,10,97,88,67,71};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Cokelat", "Vanilla", "Stroberi", "Mint Cokelat", "Cookies and Cream", "Butterscotch", "Karamel", "Kacang", "Almond", "Pistachio", "Hazelnut", "Tiramisu", "Matcha", "Taro", "Ubi Ungu", "Durian", "Mangga", "Nanas", "Kelapa", "Pandan", "Melon", "Semangka", "Leci", "Rambutan", "Alpukat", "Cokelat Mint", "Rocky Road", "Neapolitan", "Rainbow Sherbet", "Lemon Sorbet", "Blueberry", "Raspberry", "Blackberry", "Cherry", "Peach", "Apricot", "Bubblegum", "Cotton Candy", "Red Velvet", "Cheesecake", "Brownie", "Kit Kat", "Oreo", "Nutella", "Salted Caramel", "Lavender", "Rose", "Jasmine", "Affogato", "Espresso Chip", "Coffee Crunch", "Mocha Almond Fudge", "Java Chip", "Vietnamese Coffee", "Butter Pecan", "Pecan Praline", "Pralines and Cream", "Turtle", "Pecan Turtle", "Southern Pecan", "Honey Lavender", "Earl Grey", "Chai Tea", "Masala Chai", "Cardamom Rose", "Saffron Cardamom", "Paan", "Kulfi Pistachio", "Kulfi Rose", "Kulfi Mango", "Mango Lassi", "Tropical Mango", "Mango Coconut", "Coconut Pandan", "Pandan Gula Melaka", "Gula Melaka Coconut", "Durian Coconut", "Jackfruit Coconut", "Lychee Rose", "Lychee Raspberry", "Passionfruit Mango", "Guava Lime", "Tamarind Chile", "Mango Chili", "Spicy Chocolate", "Mexican Chocolate", "Cinnamon Chocolate", "Aztec Chocolate", "Dark Chocolate Sea Salt", "White Chocolate Raspberry", "White Chocolate Strawberry", "Cookies and Cream Extra", "Birthday Cake", "Funfetti", "Rainbow Sherbet Twist"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,110,67,68,77,67,68};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Es", "Salju", "Es Batu", "Es Krim", "Kulkas", "Freezer", "AC", "Kipas Angin", "Air Dingin", "Minuman Dingin", "Es Teh", "Es Jeruk", "Es Kelapa", "Air Pegunungan", "Angin Malam", "Embun Pagi", "Embun Beku", "Kabut Dingin", "Kutub Utara", "Antartika", "Puncak Gunung", "Gua Es", "Danau Beku", "Sungai Beku", "Jembatan Beku", "Nitrogen Cair", "Dry Ice", "Helium Cair", "Ruang Angkasa", "Angin Pegunungan", "Hujan Dingin", "Badai Salju", "Hail", "Tornado Dingin", "Kolam Renang", "Laut Dalam", "Gletser", "Iceberg"},
    [(function()local _b={98,75,70,10,83,75,68,77,10,122,75,68,75,89};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()] = {"Api", "Lava", "Magma", "Matahari", "Gurun Pasir", "Kompor", "Oven", "Microwave", "Setrika", "Hair Dryer", "Air Panas", "Uap", "Sauna", "Bak Jacuzzi", "Sup Panas", "Kopi Panas", "Teh Panas", "Wedang Jahe", "Cokelat Panas", "Roti Bakar", "Barbeque", "Lava Panas", "Baja Meleleh", "Las Listrik", "Solder", "Lilin Menyala", "Kembang Api", "Petasan", "Roket", "Mesin Jet", "Knalpot Motor", "Aspal Panas", "Pasir Pantai Siang", "Atap Seng Terik", "Kamar Tanpa Ventilasi", "Kebakaran", "Hutan Terbakar"},
}

local _OiOllL0l = {
    Bg = Color3.fromRGB(14, 17, 26),
    Card = Color3.fromRGB(22, 27, 40),
    Row = Color3.fromRGB(32, 39, 58),
    Accent = Color3.fromRGB(64, 196, 255),
    Orange = Color3.fromRGB(255, 140, 36),
    Gold = Color3.fromRGB(245, 196, 48),
    Green = Color3.fromRGB(46, 196, 112),
    Red = Color3.fromRGB(235, 92, 92),
    Text = Color3.fromRGB(255, 255, 255),
    Muted = Color3.fromRGB(156, 168, 190),
}

local _01Li0IO1 = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 75, 110)),
    ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 195, 50)),
    ColorSequenceKeypoint.new(0.40, Color3.fromRGB(65, 225, 130)),
    ColorSequenceKeypoint.new(0.60, Color3.fromRGB(64, 196, 255)),
    ColorSequenceKeypoint.new(0.80, Color3.fromRGB(165, 105, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 75, 110)),
})

local _i000Llll = {}

local function _0IIL00O0(target_inst, thickness)
    local _li0iOlO1 = Instance.new("UIStroke")
    _li0iOlO1.Thickness = thickness or 1.8
    _li0iOlO1.Color = Color3.fromRGB(255, 255, 255)
    _li0iOlO1.Parent = target_inst

    local _OliLlilI = Instance.new("UIGradient")
    _OliLlilI.Color = _01Li0IO1
    _OliLlilI.Rotation = 0
    _OliLlilI.Parent = _li0iOlO1

    table.insert(_i000Llll, _OliLlilI)
    return _li0iOlO1, _OliLlilI
end

RunService.RenderStepped:Connect(function(dt)
    for _, _OliLlilI in ipairs(_i000Llll) do
        if _OliLlilI and _OliLlilI.Parent then
            _OliLlilI.Rotation = (_OliLlilI.Rotation + (dt * 120)) % 360
        end
    end
end)

local _0L00OI01 = true
local _iiiiiI10 = _IiOl1LiO()
local _1ll0O10l = "vip"

local _LlLiI1IL = true
local _10OlIlOI = true
local _iiLII10I = nil
local _l0iLIIl0 = nil
local _00Ll11IO = 0
local _1I1lOlIL = 0
local _1OIi1IIi = {}
local _OiO0O0L1 = {}
local _lIlOOIlI = {}

local _OOl1l0iO = true
local _LILLi110 = nil
local _lLiilLiI = nil
local _L01IlLOL = 0
local _0LlLLLi1 = 0
local _l01O0OOO = {}
local _L0IOlLIi = {}
local _IIllIl1l = {}

local _lILOOlLi = 1
local _O111OlOO = 1

local function _I00L0lOO(inst, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = inst
end

local function _Ol1lIi00(text)
    local ok = pcall(function()
        if type(setclipboard) == "function" then
            setclipboard(text)
        elseif type(toclipboard) == "function" then
            toclipboard(text)
        elseif type(set_clipboard) == "function" then
            set_clipboard(text)
        elseif UserInputService then
            UserInputService:SetClipboard(text)
        end
    end)
    return ok
end

local _L1ll1L10 = Instance.new("ScreenGui")
_L1ll1L10.Name = (function()local _b={125,75,94,98,127,104,117,120,79,72,95,67,70,78,117,127,99};local _r="";for _j=1,#_b do _r=_r..string.char(bit32.bxor(_b[_j],42))end;return _r end)()
_L1ll1L10.ResetOnSpawn = false
_L1ll1L10.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_L1ll1L10.Parent = _OLl1illi

local _lI00i0ii = Instance.new("Frame")
_lI00i0ii.Size = UDim2.fromOffset(308, 334)
_lI00i0ii.Position = UDim2.new(0.5, -154, 0.11, 0)
_lI00i0ii.BackgroundColor3 = _OiOllL0l.Bg
_lI00i0ii.Active = true
_lI00i0ii.Parent = _L1ll1L10
_I00L0lOO(_lI00i0ii, 10)
_0IIL00O0(_lI00i0ii, 1.8)

local _i00LILIi = Instance.new("Frame")
_i00LILIi.Size = UDim2.new(1, 0, 0, 32)
_i00LILIi.BackgroundColor3 = _OiOllL0l.Card
_i00LILIi.Parent = _lI00i0ii
_I00L0lOO(_i00LILIi, 10)

local _111l0OiI = Instance.new("Frame")
_111l0OiI.Size = UDim2.fromOffset(22, 22)
_111l0OiI.Position = UDim2.fromOffset(7, 5)
_111l0OiI.BackgroundColor3 = _OiOllL0l.Row
_111l0OiI.Parent = _i00LILIi
_I00L0lOO(_111l0OiI, 999)
_0IIL00O0(_111l0OiI, 1.6)

local _lLL0li1L = Instance.new("ImageLabel")
_lLL0li1L.Size = UDim2.fromScale(1, 1)
_lLL0li1L.BackgroundTransparency = 1
_lLL0li1L.Image = _l0iO1li0
_lLL0li1L.ScaleType = Enum.ScaleType.Crop
_lLL0li1L.Parent = _111l0OiI
_I00L0lOO(_lLL0li1L, 999)

local _O01lL0l1 = Instance.new("TextLabel")
_O01lL0l1.Size = UDim2.new(1, -86, 1, 0)
_O01lL0l1.Position = UDim2.fromOffset(35, 0)
_O01lL0l1.BackgroundTransparency = 1
_O01lL0l1.RichText = true
_O01lL0l1.Text = '<font color="#2EC470">W</font><font color="#FFFFFF">atHUB | </font><font color="#F5C430">' .. _1iLOIO11 .. '</font>'
_O01lL0l1.TextColor3 = _OiOllL0l.Text
_O01lL0l1.Font = Enum.Font.GothamBold
_O01lL0l1.TextSize = 10
_O01lL0l1.TextTruncate = Enum.TextTruncate.AtEnd
_O01lL0l1.TextXAlignment = Enum.TextXAlignment.Left
_O01lL0l1.Parent = _i00LILIi

local _llllIlll = Instance.new("TextButton")
_llllIlll.Size = UDim2.fromOffset(22, 18)
_llllIlll.Position = UDim2.new(1, -48, 0.5, -9)
_llllIlll.BackgroundColor3 = _OiOllL0l.Row
_llllIlll.Text = "-"
_llllIlll.TextColor3 = _OiOllL0l.Text
_llllIlll.Font = Enum.Font.GothamBold
_llllIlll.TextSize = 11
_llllIlll.Parent = _i00LILIi
_I00L0lOO(_llllIlll, 4)

local _1ilOi1lO = Instance.new("TextButton")
_1ilOi1lO.Size = UDim2.fromOffset(22, 18)
_1ilOi1lO.Position = UDim2.new(1, -24, 0.5, -9)
_1ilOi1lO.BackgroundColor3 = _OiOllL0l.Row
_1ilOi1lO.Text = "X"
_1ilOi1lO.TextColor3 = _OiOllL0l.Red
_1ilOi1lO.Font = Enum.Font.GothamBold
_1ilOi1lO.TextSize = 10
_1ilOi1lO.Parent = _i00LILIi
_I00L0lOO(_1ilOi1lO, 4)

local _1O1ilLOL = Instance.new("Frame")
_1O1ilLOL.Size = UDim2.new(1, -16, 0, 28)
_1O1ilLOL.Position = UDim2.fromOffset(8, 37)
_1O1ilLOL.BackgroundColor3 = _OiOllL0l.Card
_1O1ilLOL.Parent = _lI00i0ii
_I00L0lOO(_1O1ilLOL, 7)

local function _OLLOLllO(index, total, icon_id, text_val, use_rich)
    local _O1iL1OI1 = Instance.new("TextButton")
    local _llILIl01 = 1 / total
    _O1iL1OI1.Size = UDim2.new(_llILIl01, -3, 1, -4)
    _O1iL1OI1.Position = UDim2.new(_llILIl01 * (index - 1), 2, 0, 2)
    _O1iL1OI1.BackgroundColor3 = _OiOllL0l.Card
    _O1iL1OI1.Text = ""
    _O1iL1OI1.Parent = _1O1ilLOL
    _I00L0lOO(_O1iL1OI1, 5)

    local _1I1OOOlO = 7
    if icon_id then
        local ic = Instance.new("ImageLabel")
        ic.Size = UDim2.fromOffset(12, 12)
        ic.Position = UDim2.new(0, 6, 0.5, -6)
        ic.BackgroundTransparency = 1
        ic.Image = icon_id
        ic.Parent = _O1iL1OI1
        _1I1OOOlO = 20
    end

    local _OLLLL1Li = Instance.new("TextLabel")
    _OLLLL1Li.Size = UDim2.new(1, -(_1I1OOOlO + 3), 1, 0)
    _OLLLL1Li.Position = UDim2.fromOffset(_1I1OOOlO, 0)
    _OLLLL1Li.BackgroundTransparency = 1
    _OLLLL1Li.RichText = use_rich == true
    _OLLLL1Li.Text = text_val
    _OLLLL1Li.TextColor3 = _OiOllL0l.Muted
    _OLLLL1Li.Font = Enum.Font.GothamBold
    _OLLLL1Li.TextSize = 8
    _OLLLL1Li.TextTruncate = Enum.TextTruncate.AtEnd
    _OLLLL1Li.TextXAlignment = Enum.TextXAlignment.Left
    _OLLLL1Li.Parent = _O1iL1OI1

    return _O1iL1OI1, _OLLLL1Li
end

local _iIOii0lO, vip_tab_label = _OLLOLllO(
    1,
    3,
    nil,
    '👑<font color="#2EC470">W</font><font color="#FFFFFF">at</font><font color="#F5C430">VIP</font>',
    true
)

local _iOOO0100, free_tab_label = _OLLOLllO(
    2,
    3,
    nil,
    '⚡<font color="#2EC470">W</font><font color="#FFFFFF">at</font><font color="#FF8C24">FREE</font>',
    true
)

local _0I1iOOI0, info_tab_label = _OLLOLllO(
    3,
    3,
    nil,
    'ℹ️<font color="#2EC470">W</font><font color="#FFFFFF">at</font><font color="#40C4FF">INFO</font>',
    true
)

local _OIILLLi0 = Instance.new("Frame")
_OIILLLi0.Size = UDim2.new(1, -16, 1, -74)
_OIILLLi0.Position = UDim2.fromOffset(8, 70)
_OIILLLi0.BackgroundTransparency = 1
_OIILLLi0.Visible = true
_OIILLLi0.Parent = _lI00i0ii

local _0OiOIO1l = Instance.new("Frame")
_0OiOIO1l.Size = UDim2.new(1, 0, 0, 50)
_0OiOIO1l.Position = UDim2.fromOffset(0, 0)
_0OiOIO1l.BackgroundColor3 = _OiOllL0l.Card
_0OiOIO1l.Parent = _OIILLLi0
_I00L0lOO(_0OiOIO1l, 8)

local _0llIilLi = Instance.new("TextLabel")
_0llIilLi.Size = UDim2.new(1, -12, 0, 14)
_0llIilLi.Position = UDim2.fromOffset(6, 4)
_0llIilLi.BackgroundTransparency = 1
_0llIilLi.Text = "KATEGORI TERKUNCI (👑WATVIP)"
_0llIilLi.TextColor3 = _OiOllL0l.Gold
_0llIilLi.Font = Enum.Font.GothamBold
_0llIilLi.TextSize = 8
_0llIilLi.TextXAlignment = Enum.TextXAlignment.Left
_0llIilLi.Parent = _0OiOIO1l

local _liLO01ll = Instance.new("TextLabel")
_liLO01ll.Size = UDim2.new(1, -12, 0, 22)
_liLO01ll.Position = UDim2.fromOffset(6, 20)
_liLO01ll.BackgroundTransparency = 1
_liLO01ll.Text = "Menunggu..."
_liLO01ll.TextColor3 = _OiOllL0l.Gold
_liLO01ll.Font = Enum.Font.GothamBold
_liLO01ll.TextSize = 12
_liLO01ll.TextTruncate = Enum.TextTruncate.AtEnd
_liLO01ll.TextXAlignment = Enum.TextXAlignment.Left
_liLO01ll.Parent = _0OiOIO1l

local _0l1I1111 = Instance.new("TextButton")
_0l1I1111.Size = UDim2.new(1, 0, 0, 30)
_0l1I1111.Position = UDim2.fromOffset(0, 58)
_0l1I1111.BackgroundColor3 = _OiOllL0l.Green
_0l1I1111.Text = "Auto Isi & Kirim: ON"
_0l1I1111.TextColor3 = _OiOllL0l.Text
_0l1I1111.Font = Enum.Font.GothamBold
_0l1I1111.TextSize = 10
_0l1I1111.Parent = _OIILLLi0
_I00L0lOO(_0l1I1111, 7)

local _LOi0iL00 = Instance.new("TextButton")
_LOi0iL00.Size = UDim2.new(1, 0, 0, 28)
_LOi0iL00.Position = UDim2.fromOffset(0, 96)
_LOi0iL00.BackgroundColor3 = _OiOllL0l.Row
_LOi0iL00.Text = "Auto Check Category: ON"
_LOi0iL00.TextColor3 = _OiOllL0l.Accent
_LOi0iL00.Font = Enum.Font.GothamBold
_LOi0iL00.TextSize = 9
_LOi0iL00.Parent = _OIILLLi0
_I00L0lOO(_LOi0iL00, 6)

local _l1lOLL1O = Instance.new("TextLabel")
_l1lOLL1O.Size = UDim2.new(1, 0, 0, 28)
_l1lOLL1O.Position = UDim2.fromOffset(0, 194)
_l1lOLL1O.BackgroundColor3 = _OiOllL0l.Row
_l1lOLL1O.Text = "Status: Terkunci (Butuh Key WatVIP)"
_l1lOLL1O.TextColor3 = _OiOllL0l.Muted
_l1lOLL1O.Font = Enum.Font.Gotham
_l1lOLL1O.TextSize = 9
_l1lOLL1O.TextTruncate = Enum.TextTruncate.AtEnd
_l1lOLL1O.Parent = _OIILLLi0
_I00L0lOO(_l1lOLL1O, 6)

local _llLliOLl = Instance.new("Frame")
_llLliOLl.Size = UDim2.fromScale(1, 1)
_llLliOLl.BackgroundColor3 = Color3.fromRGB(9, 12, 20)
_llLliOLl.BackgroundTransparency = 0.22
_llLliOLl.ZIndex = 10
_llLliOLl.Visible = true
_llLliOLl.Parent = _OIILLLi0
_I00L0lOO(_llLliOLl, 8)

local _l1L0liOI = Instance.new("Frame")
_l1L0liOI.Size = UDim2.new(1, -16, 0, 156)
_l1L0liOI.Position = UDim2.new(0, 8, 0.5, -78)
_l1L0liOI.BackgroundColor3 = _OiOllL0l.Card
_l1L0liOI.ZIndex = 12
_l1L0liOI.Parent = _llLliOLl
_I00L0lOO(_l1L0liOI, 8)
_0IIL00O0(_l1L0liOI, 1.4)

local _iLILOLLL = Instance.new("TextLabel")
_iLILOLLL.Size = UDim2.new(1, -12, 0, 15)
_iLILOLLL.Position = UDim2.fromOffset(6, 5)
_iLILOLLL.BackgroundTransparency = 1
_iLILOLLL.Text = "AKSES WATVIP • INPUT KEY (1 KEY = 1 AKUN)"
_iLILOLLL.TextColor3 = _OiOllL0l.Gold
_iLILOLLL.Font = Enum.Font.GothamBold
_iLILOLLL.TextSize = 8
_iLILOLLL.ZIndex = 13
_iLILOLLL.TextXAlignment = Enum.TextXAlignment.Left
_iLILOLLL.Parent = _l1L0liOI

local _Ll0L0O1i = Instance.new("TextLabel")
_Ll0L0O1i.Size = UDim2.new(1, -12, 0, 24)
_Ll0L0O1i.Position = UDim2.fromOffset(6, 20)
_Ll0L0O1i.BackgroundTransparency = 1
_Ll0L0O1i.Text = "Masukkan Key WatVIP. Ambil key melalui tombol di bawah."
_Ll0L0O1i.TextColor3 = _OiOllL0l.Muted
_Ll0L0O1i.Font = Enum.Font.Gotham
_Ll0L0O1i.TextSize = 8
_Ll0L0O1i.LineHeight = 0.95
_Ll0L0O1i.TextWrapped = true
_Ll0L0O1i.ZIndex = 13
_Ll0L0O1i.TextXAlignment = Enum.TextXAlignment.Left
_Ll0L0O1i.Parent = _l1L0liOI

local _l1I1llLl = Instance.new("TextBox")
_l1I1llLl.Size = UDim2.new(1, -12, 0, 26)
_l1I1llLl.Position = UDim2.fromOffset(6, 48)
_l1I1llLl.BackgroundColor3 = _OiOllL0l.Row
_l1I1llLl.Text = ""
_l1I1llLl.PlaceholderText = "Contoh: FREE-3AKS-XICF-7AMH"
_l1I1llLl.PlaceholderColor3 = _OiOllL0l.Muted
_l1I1llLl.TextColor3 = _OiOllL0l.Text
_l1I1llLl.Font = Enum.Font.GothamBold
_l1I1llLl.TextSize = 9
_l1I1llLl.ClearTextOnFocus = false
_l1I1llLl.ZIndex = 13
_l1I1llLl.Parent = _l1L0liOI
_I00L0lOO(_l1I1llLl, 6)

local _I1IOI11i = Instance.new("TextButton")
_I1IOI11i.Size = UDim2.new(1, -12, 0, 26)
_I1IOI11i.Position = UDim2.fromOffset(6, 80)
_I1IOI11i.BackgroundColor3 = _OiOllL0l.Green
_I1IOI11i.Text = "Aktifkan Key WatVIP"
_I1IOI11i.TextColor3 = _OiOllL0l.Text
_I1IOI11i.Font = Enum.Font.GothamBold
_I1IOI11i.TextSize = 9
_I1IOI11i.ZIndex = 13
_I1IOI11i.Parent = _l1L0liOI
_I00L0lOO(_I1IOI11i, 6)

local _1I11L1L0 = Instance.new("TextButton")
_1I11L1L0.Size = UDim2.new(1, -12, 0, 26)
_1I11L1L0.Position = UDim2.fromOffset(6, 112)
_1I11L1L0.BackgroundColor3 = _OiOllL0l.Accent
_1I11L1L0.Text = "🔗 Copy Link Get Key"
_1I11L1L0.TextColor3 = _OiOllL0l.Bg
_1I11L1L0.Font = Enum.Font.GothamBold
_1I11L1L0.TextSize = 9
_1I11L1L0.ZIndex = 13
_1I11L1L0.Parent = _l1L0liOI
_I00L0lOO(_1I11L1L0, 6)

local function _1IIlOlLi(msg, color)
    _l1lOLL1O.Text = "Status: " .. msg
    _l1lOLL1O.TextColor3 = color or _OiOllL0l.Muted
end

local _IlO0l10I = Instance.new("Frame")
_IlO0l10I.Size = UDim2.new(1, -16, 1, -74)
_IlO0l10I.Position = UDim2.fromOffset(8, 70)
_IlO0l10I.BackgroundTransparency = 1
_IlO0l10I.Visible = false
_IlO0l10I.Parent = _lI00i0ii

local _iii00ILI = Instance.new("Frame")
_iii00ILI.Size = UDim2.new(1, 0, 0, 50)
_iii00ILI.Position = UDim2.fromOffset(0, 0)
_iii00ILI.BackgroundColor3 = _OiOllL0l.Card
_iii00ILI.Parent = _IlO0l10I
_I00L0lOO(_iii00ILI, 8)

local _IOLLlIl1 = Instance.new("TextLabel")
_IOLLlIl1.Size = UDim2.new(1, -12, 0, 14)
_IOLLlIl1.Position = UDim2.fromOffset(6, 4)
_IOLLlIl1.BackgroundTransparency = 1
_IOLLlIl1.Text = "KATEGORI TERKUNCI (🎖️WATFREE • MAKS 10 KATA)"
_IOLLlIl1.TextColor3 = _OiOllL0l.Orange
_IOLLlIl1.Font = Enum.Font.GothamBold
_IOLLlIl1.TextSize = 8
_IOLLlIl1.TextXAlignment = Enum.TextXAlignment.Left
_IOLLlIl1.Parent = _iii00ILI

local _IO00IiIl = Instance.new("TextLabel")
_IO00IiIl.Size = UDim2.new(1, -12, 0, 22)
_IO00IiIl.Position = UDim2.fromOffset(6, 20)
_IO00IiIl.BackgroundTransparency = 1
_IO00IiIl.Text = "Menunggu..."
_IO00IiIl.TextColor3 = _OiOllL0l.Gold
_IO00IiIl.Font = Enum.Font.GothamBold
_IO00IiIl.TextSize = 12
_IO00IiIl.TextTruncate = Enum.TextTruncate.AtEnd
_IO00IiIl.TextXAlignment = Enum.TextXAlignment.Left
_IO00IiIl.Parent = _iii00ILI

local _0011OIi0 = Instance.new("Frame")
_0011OIi0.Size = UDim2.new(1, 0, 0, 42)
_0011OIi0.Position = UDim2.fromOffset(0, 55)
_0011OIi0.BackgroundColor3 = _OiOllL0l.Card
_0011OIi0.Parent = _IlO0l10I
_I00L0lOO(_0011OIi0, 8)

local _l1L0LIO0 = Instance.new("TextLabel")
_l1L0LIO0.Size = UDim2.new(1, -12, 1, 0)
_l1L0LIO0.Position = UDim2.fromOffset(6, 0)
_l1L0LIO0.BackgroundTransparency = 1
_l1L0LIO0.Text = "Kata Berikutnya: -"
_l1L0LIO0.TextColor3 = _OiOllL0l.Text
_l1L0LIO0.Font = Enum.Font.GothamBold
_l1L0LIO0.TextSize = 10
_l1L0LIO0.TextTruncate = Enum.TextTruncate.AtEnd
_l1L0LIO0.TextXAlignment = Enum.TextXAlignment.Left
_l1L0LIO0.Parent = _0011OIi0

local _O00ILi1L = Instance.new("TextButton")
_O00ILi1L.Size = UDim2.new(1, 0, 0, 30)
_O00ILi1L.Position = UDim2.fromOffset(0, 102)
_O00ILi1L.BackgroundColor3 = _OiOllL0l.Orange
_O00ILi1L.Text = "Next Kata (0/10) • Tulis dan Kirim Manual"
_O00ILi1L.TextColor3 = _OiOllL0l.Text
_O00ILi1L.Font = Enum.Font.GothamBold
_O00ILi1L.TextSize = 8
_O00ILi1L.Parent = _IlO0l10I
_I00L0lOO(_O00ILi1L, 7)

local _1OILILLO = Instance.new("TextButton")
_1OILILLO.Size = UDim2.new(1, 0, 0, 26)
_1OILILLO.Position = UDim2.fromOffset(0, 137)
_1OILILLO.BackgroundColor3 = _OiOllL0l.Row
_1OILILLO.Text = "Auto Check Category: ON"
_1OILILLO.TextColor3 = _OiOllL0l.Accent
_1OILILLO.Font = Enum.Font.GothamBold
_1OILILLO.TextSize = 9
_1OILILLO.Parent = _IlO0l10I
_I00L0lOO(_1OILILLO, 6)

local _OOL1IlIO = Instance.new("TextLabel")
_OOL1IlIO.Size = UDim2.new(1, 0, 0, 28)
_OOL1IlIO.Position = UDim2.fromOffset(0, 194)
_OOL1IlIO.BackgroundColor3 = _OiOllL0l.Row
_OOL1IlIO.Text = "Status: Klik Next Kata lalu tulis & kirim manual"
_OOL1IlIO.TextColor3 = _OiOllL0l.Muted
_OOL1IlIO.Font = Enum.Font.Gotham
_OOL1IlIO.TextSize = 8
_OOL1IlIO.TextTruncate = Enum.TextTruncate.AtEnd
_OOL1IlIO.Parent = _IlO0l10I
_I00L0lOO(_OOL1IlIO, 6)

local function _1lil0lIO(msg, color)
    _OOL1IlIO.Text = "Status: " .. msg
    _OOL1IlIO.TextColor3 = color or _OiOllL0l.Muted
end

local _l1OL01LO = Instance.new("ScrollingFrame")
_l1OL01LO.Size = UDim2.new(1, -16, 1, -74)
_l1OL01LO.Position = UDim2.fromOffset(8, 70)
_l1OL01LO.BackgroundTransparency = 1
_l1OL01LO.ScrollBarThickness = 2
_l1OL01LO.CanvasSize = UDim2.fromOffset(0, 246)
_l1OL01LO.Visible = false
_l1OL01LO.Parent = _lI00i0ii

local _L0ll1iOL = Instance.new("Frame")
_L0ll1iOL.Size = UDim2.new(1, 0, 0, 50)
_L0ll1iOL.Position = UDim2.fromOffset(0, 0)
_L0ll1iOL.BackgroundColor3 = _OiOllL0l.Card
_L0ll1iOL.Parent = _l1OL01LO
_I00L0lOO(_L0ll1iOL, 8)

local _1iiL1iIL = Instance.new("Frame")
_1iiL1iIL.Size = UDim2.fromOffset(38, 38)
_1iiL1iIL.Position = UDim2.fromOffset(6, 6)
_1iiL1iIL.BackgroundColor3 = _OiOllL0l.Row
_1iiL1iIL.Parent = _L0ll1iOL
_I00L0lOO(_1iiL1iIL, 999)
_0IIL00O0(_1iiL1iIL, 2)

local _lilL0iOi = Instance.new("ImageLabel")
_lilL0iOi.Size = UDim2.fromScale(1, 1)
_lilL0iOi.BackgroundTransparency = 1
_lilL0iOi.Image = _l0iO1li0
_lilL0iOi.ScaleType = Enum.ScaleType.Crop
_lilL0iOi.Parent = _1iiL1iIL
_I00L0lOO(_lilL0iOi, 999)

local _il1Ll01I = Instance.new("TextLabel")
_il1Ll01I.Size = UDim2.new(1, -52, 0, 16)
_il1Ll01I.Position = UDim2.fromOffset(50, 6)
_il1Ll01I.BackgroundTransparency = 1
_il1Ll01I.RichText = true
_il1Ll01I.Text = 'STATUS : 🎖️<font color="#2EC470">W</font><font color="#FFFFFF">at</font><font color="#FF8C24">FREE</font>'
_il1Ll01I.TextColor3 = _OiOllL0l.Text
_il1Ll01I.Font = Enum.Font.GothamBold
_il1Ll01I.TextSize = 10
_il1Ll01I.TextXAlignment = Enum.TextXAlignment.Left
_il1Ll01I.Parent = _L0ll1iOL

local _ILiIOlIO = Instance.new("TextLabel")
_ILiIOlIO.Size = UDim2.new(1, -52, 0, 16)
_ILiIOlIO.Position = UDim2.fromOffset(50, 24)
_ILiIOlIO.BackgroundTransparency = 1
_ILiIOlIO.Text = "@" .. _O111ILi0()
_ILiIOlIO.TextColor3 = _OiOllL0l.Muted
_ILiIOlIO.Font = Enum.Font.Gotham
_ILiIOlIO.TextSize = 9
_ILiIOlIO.TextTruncate = Enum.TextTruncate.AtEnd
_ILiIOlIO.TextXAlignment = Enum.TextXAlignment.Left
_ILiIOlIO.Parent = _L0ll1iOL

if LocalPlayer then
    task.spawn(function()
        local ok, _l0LI0LIO = pcall(function()
            return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        end)
        if ok and _l0LI0LIO and _lilL0iOi and _lilL0iOi.Parent then
            _lilL0iOi.Image = _l0LI0LIO
        end
    end)
end

local _ii1OOlLO = Instance.new("Frame")
_ii1OOlLO.Size = UDim2.new(1, 0, 0, 108)
_ii1OOlLO.Position = UDim2.fromOffset(0, 54)
_ii1OOlLO.BackgroundColor3 = _OiOllL0l.Card
_ii1OOlLO.Parent = _l1OL01LO
_I00L0lOO(_ii1OOlLO, 8)

local _1i0OIiI0 = Instance.new("TextLabel")
_1i0OIiI0.Size = UDim2.new(1, -12, 1, -8)
_1i0OIiI0.Position = UDim2.fromOffset(6, 4)
_1i0OIiI0.BackgroundTransparency = 1
_1i0OIiI0.Text = [[
WatFREE: Auto cek kategori, batas 10 kata, tulis & kirim manual.
Ingin akses WatVIP tanpa batas? Ambil Key gratis melalui link Get Key atau beli!
Manfaat WatVIP: Auto isi & kirim otomatis tanpa batas 10 kata, respon cepat & semua kategori.
]]
_1i0OIiI0.TextColor3 = _OiOllL0l.Text
_1i0OIiI0.Font = Enum.Font.Gotham
_1i0OIiI0.TextSize = 8
_1i0OIiI0.LineHeight = 0.94
_1i0OIiI0.TextWrapped = true
_1i0OIiI0.TextXAlignment = Enum.TextXAlignment.Left
_1i0OIiI0.TextYAlignment = Enum.TextYAlignment.Top
_1i0OIiI0.Parent = _ii1OOlLO

local _i1Ii0ill = Instance.new("Frame")
_i1Ii0ill.Size = UDim2.new(1, 0, 0, 74)
_i1Ii0ill.Position = UDim2.fromOffset(0, 166)
_i1Ii0ill.BackgroundColor3 = _OiOllL0l.Card
_i1Ii0ill.Parent = _l1OL01LO
_I00L0lOO(_i1Ii0ill, 8)

local _iII0li1i = Instance.new("ImageLabel")
_iII0li1i.Size = UDim2.fromOffset(13, 13)
_iII0li1i.Position = UDim2.fromOffset(6, 7)
_iII0li1i.BackgroundTransparency = 1
_iII0li1i.Image = _LOLOl1I1
_iII0li1i.ImageColor3 = _OiOllL0l.Accent
_iII0li1i.Parent = _i1Ii0ill

local _LlOlOil1 = Instance.new("TextLabel")
_LlOlOil1.Size = UDim2.new(1, -28, 0, 34)
_LlOlOil1.Position = UDim2.fromOffset(22, 5)
_LlOlOil1.BackgroundTransparency = 1
_LlOlOil1.Text = "Butuh bantuan, lapor bug, atau saran kategori? Join Discord:"
_LlOlOil1.TextColor3 = _OiOllL0l.Text
_LlOlOil1.Font = Enum.Font.Gotham
_LlOlOil1.TextSize = 8
_LlOlOil1.LineHeight = 0.95
_LlOlOil1.TextWrapped = true
_LlOlOil1.TextXAlignment = Enum.TextXAlignment.Left
_LlOlOil1.TextYAlignment = Enum.TextYAlignment.Top
_LlOlOil1.Parent = _i1Ii0ill

local _LLlOI111 = Instance.new("TextButton")
_LLlOI111.Size = UDim2.new(1, -12, 0, 25)
_LLlOI111.Position = UDim2.fromOffset(6, 43)
_LLlOI111.BackgroundColor3 = _OiOllL0l.Accent
_LLlOI111.Text = "Copy Link Discord"
_LLlOI111.TextColor3 = _OiOllL0l.Bg
_LLlOI111.Font = Enum.Font.GothamBold
_LLlOI111.TextSize = 9
_LLlOI111.Parent = _i1Ii0ill
_I00L0lOO(_LLlOI111, 6)

local function _OO0lOOLi()
    _llLliOLl.Visible = not _iiiiiI10
    _0l1I1111.Active = _iiiiiI10
    _LOi0iL00.Active = _iiiiiI10

    if _iiiiiI10 then
        _il1Ll01I.Text = 'STATUS : 👑<font color="#2EC470">W</font><font color="#FFFFFF">at</font><font color="#F5C430">VIP</font>'
        _1IIlOlLi(_iiLII10I and ("Kategori terkunci: " .. _iiLII10I) or "Menunggu kategori...", _OiOllL0l.Green)
    else
        _il1Ll01I.Text = 'STATUS : 🎖️<font color="#2EC470">W</font><font color="#FFFFFF">at</font><font color="#FF8C24">FREE</font>'
        _1IIlOlLi("Terkunci (Butuh Key WatVIP)", _OiOllL0l.Muted)
    end
end

local function _OllLIOL1(tab_name)
    _1ll0O10l = tab_name
    _OIILLLi0.Visible = (tab_name == "vip")
    _IlO0l10I.Visible = (tab_name == "free")
    _l1OL01LO.Visible = (tab_name == "info")

    _iIOii0lO.BackgroundColor3 = (tab_name == "vip") and _OiOllL0l.Row or _OiOllL0l.Card
    vip_tab_label.TextColor3 = (tab_name == "vip") and _OiOllL0l.Text or _OiOllL0l.Muted

    _iOOO0100.BackgroundColor3 = (tab_name == "free") and _OiOllL0l.Row or _OiOllL0l.Card
    free_tab_label.TextColor3 = (tab_name == "free") and _OiOllL0l.Text or _OiOllL0l.Muted

    _0I1iOOI0.BackgroundColor3 = (tab_name == "info") and _OiOllL0l.Row or _OiOllL0l.Card
    info_tab_label.TextColor3 = (tab_name == "info") and _OiOllL0l.Text or _OiOllL0l.Muted

    if tab_name == "vip" then
        _OO0lOOLi()
    end
end

_I1IOI11i.Activated:Connect(function()
    local ok, msg = _IiiliII1(_l1I1llLl.Text)
    if ok then
        _iiiiiI10 = true
        _OO0lOOLi()
        _Ll0L0O1i.Text = msg
        _Ll0L0O1i.TextColor3 = _OiOllL0l.Green
        _I1IOI11i.Text = "WatVIP Aktif!"
        _I1IOI11i.BackgroundColor3 = _OiOllL0l.Green
    else
        _iiiiiI10 = false
        _OO0lOOLi()
        _Ll0L0O1i.Text = msg
        _Ll0L0O1i.TextColor3 = _OiOllL0l.Red
        _I1IOI11i.Text = "Coba Key Lain"
        _I1IOI11i.BackgroundColor3 = _OiOllL0l.Red
        task.delay(1.5, function()
            if _I1IOI11i and _I1IOI11i.Parent and not _iiiiiI10 then
                _I1IOI11i.Text = "Aktifkan Key WatVIP"
                _I1IOI11i.BackgroundColor3 = _OiOllL0l.Green
            end
        end)
    end
end)

_1I11L1L0.Activated:Connect(function()
    local _iiiO0III = _Ol1lIi00(_O0l10L0l)
    if _iiiO0III then
        _1I11L1L0.Text = "Link Get Key Berhasil Disalin!"
        _1I11L1L0.BackgroundColor3 = _OiOllL0l.Green
        _1I11L1L0.TextColor3 = _OiOllL0l.Text
    else
        _1I11L1L0.Text = "Salin Gagal (Cek Executor)"
        _1I11L1L0.BackgroundColor3 = _OiOllL0l.Red
        _1I11L1L0.TextColor3 = _OiOllL0l.Text
    end
    task.delay(2.0, function()
        if _1I11L1L0 and _1I11L1L0.Parent then
            _1I11L1L0.Text = "🔗 Copy Link Get Key"
            _1I11L1L0.BackgroundColor3 = _OiOllL0l.Accent
            _1I11L1L0.TextColor3 = _OiOllL0l.Bg
        end
    end)
end)

_iIOii0lO.Activated:Connect(function() _OllLIOL1("vip") end)
_iOOO0100.Activated:Connect(function() _OllLIOL1("free") end)
_0I1iOOI0.Activated:Connect(function() _OllLIOL1("info") end)

_LLlOI111.Activated:Connect(function()
    local _iiiO0III = _Ol1lIi00(_i0lLII0l)
    if _iiiO0III then
        _LLlOI111.Text = "Link Discord Disalin!"
        _LLlOI111.BackgroundColor3 = _OiOllL0l.Green
        _LLlOI111.TextColor3 = _OiOllL0l.Text
    else
        _LLlOI111.Text = "Salin Gagal (Cek Executor)"
        _LLlOI111.BackgroundColor3 = _OiOllL0l.Red
        _LLlOI111.TextColor3 = _OiOllL0l.Text
    end
    task.delay(1.5, function()
        if _LLlOI111 and _LLlOI111.Parent then
            _LLlOI111.Text = "Copy Link Discord"
            _LLlOI111.BackgroundColor3 = _OiOllL0l.Accent
            _LLlOI111.TextColor3 = _OiOllL0l.Bg
        end
    end)
end)

local _LL0lllIL = Instance.new("ImageButton")
_LL0lllIL.Size = UDim2.fromOffset(48, 48)
_LL0lllIL.Position = UDim2.new(0, 16, 0.25, 0)
_LL0lllIL.BackgroundColor3 = _OiOllL0l.Card
_LL0lllIL.Image = _l0iO1li0
_LL0lllIL.ScaleType = Enum.ScaleType.Crop
_LL0lllIL.Visible = false
_LL0lllIL.Parent = _L1ll1L10
_I00L0lOO(_LL0lllIL, 999)
_0IIL00O0(_LL0lllIL, 2.2)

local function _1lIL1Ii0(frame_to_drag, handle)
    local _0Ii0II1L, dragInput, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            _0Ii0II1L = true
            dragStart = input.Position
            startPos = frame_to_drag.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    _0Ii0II1L = false
                end
            end)
        end
    end)
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and _0Ii0II1L then
            local _l1011iOl = input.Position - dragStart
            frame_to_drag.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + _l1011iOl.X, startPos.Y.Scale, startPos.Y.Offset + _l1011iOl.Y)
        end
    end)
end

_1lIL1Ii0(_lI00i0ii, _i00LILIi)
_1lIL1Ii0(_LL0lllIL, _LL0lllIL)

_llllIlll.Activated:Connect(function()
    _lI00i0ii.Visible = false
    _LL0lllIL.Visible = true
end)

_LL0lllIL.Activated:Connect(function()
    _lI00i0ii.Visible = true
    _LL0lllIL.Visible = false
end)

_1ilOi1lO.Activated:Connect(function()
    _0L00OI01 = false
    _L1ll1L10:Destroy()
end)

local function _IIIi1OL0(str)
    if not str then return "" end
    local s = string.gsub(str, "<[^>]+>", "")
    s = string.gsub(s, "%s+", " ")
    return string.lower(string.match(s, "^%s*(.-)%s*$") or "")
end

local function _0IlOill1(obj)
    local _0OlLI0O0 = obj
    while _0OlLI0O0 do
        if _0OlLI0O0:IsA("ScreenGui") and not _0OlLI0O0.Enabled then
            return false
        end
        if _0OlLI0O0:IsA("GuiObject") and not _0OlLI0O0.Visible then
            return false
        end
        _0OlLI0O0 = _0OlLI0O0.Parent
    end
    return true
end

local function _OLl10OI1()
    local _OO1OIl0L = {}
    if LocalPlayer then
        local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if pg then table.insert(_OO1OIl0L, pg) end
    end
    if type(gethui) == "function" then
        local ok, hui = pcall(gethui)
        if ok and hui then table.insert(_OO1OIl0L, hui) end
    end
    return _OO1OIl0L
end

local function _Iil0OL1L(obj, cat_label)
    local _OLO0iIil = obj.AbsolutePosition
    local _L1OLiLOi = obj.AbsoluteSize
    local _0LiLL0L1 = workspace.CurrentCamera
    local _Ol1iliOl = (_0LiLL0L1 and _0LiLL0L1.ViewportSize.X) or 800

    if _L1OLiLOi.X < 40 or _L1OLiLOi.Y < 12 then
        return -999
    end

    if obj:FindFirstAncestorWhichIsA("ScrollingFrame") or obj:FindFirstAncestorWhichIsA("BillboardGui") or obj:FindFirstAncestorWhichIsA("SurfaceGui") then
        return -999
    end

    local score = 0
    local _0lI0i1L0 = _IIIi1OL0(obj.Text)
    local _IlilL0OO = string.lower(cat_label)

    if _0lI0i1L0 == _IlilL0OO then
        score += 100
    elseif string.find(_0lI0i1L0, _IlilL0OO, 1, true) then
        score += 35
    else
        return -999
    end

    if _OLO0iIil.Y >= 0 and _OLO0iIil.Y <= 140 then
        score += 90
    elseif _OLO0iIil.Y > 140 and _OLO0iIil.Y <= 265 then
        score += 55
    else
        score -= 120
    end

    local _iO0ilOO1 = _OLO0iIil.X + (_L1OLiLOi.X * 0.5)
    local _1L0IlllI = math.abs(_iO0ilOO1 - (_Ol1iliOl * 0.5))
    if _1L0IlllI <= (_Ol1iliOl * 0.35) then
        score += 60
    elseif _1L0IlllI > (_Ol1iliOl * 0.48) then
        score -= 90
    end

    if _L1OLiLOi.X >= 100 then
        score += 25
    end

    return score
end

local function _L1L0OIiL()
    local _LL1OLLOL = nil
    local _10L0LOO1 = 100

    for _, root in ipairs(_OLl10OI1()) do
        for _, v in ipairs(root:GetDescendants()) do
            if not v:IsDescendantOf(_L1ll1L10) and v:IsA("TextLabel") and _0IlOill1(v) then
                local path = v:GetFullName()
                if not string.find(path, "CoreGui") and not string.find(path, "Console") then
                    local _I0LIOO10 = _IIIi1OL0(v.Text)
                    if _I0LIOO10 ~= "" and #_I0LIOO10 <= 60 then
                        for cat, _ in pairs(_OOiI0Lil) do
                            local _IlilL0OO = string.lower(cat)
                            if _I0LIOO10 == _IlilL0OO or string.find(_I0LIOO10, _IlilL0OO, 1, true) then
                                local s = _Iil0OL1L(v, cat)
                                if s > _10L0LOO1 then
                                    _10L0LOO1 = s
                                    _LL1OLLOL = cat
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return _LL1OLLOL
end

local function _LlLlL1Ii(tb)
    local sz = tb.AbsoluteSize
    if sz.X < 50 or sz.Y < 12 then
        return -999
    end

    local score = 20
    local ph = _IIIi1OL0(tb.PlaceholderText)
    local nm = _IIIi1OL0(tb.Name)
    local tx = _IIIi1OL0(tb.Text)

    if string.find(ph, "jawab", 1, true) or string.find(nm, "jawab", 1, true) or string.find(tx, "jawab", 1, true) then
        score += 90
    end
    if string.find(nm, "input", 1, true) or string.find(nm, "answer", 1, true) or string.find(nm, "_1LilIiIO", 1, true) then
        score += 40
    end
    if tb.TextEditable then
        score += 15
    end
    if sz.X >= 120 then
        score += 20
    end

    return score
end

local function _00iilOOl()
    local _0IOIOO1O = nil
    local _10L0LOO1 = 0

    for _, root in ipairs(_OLl10OI1()) do
        for _, v in ipairs(root:GetDescendants()) do
            if not v:IsDescendantOf(_L1ll1L10) and v:IsA("TextBox") and _0IlOill1(v) then
                local path = v:GetFullName()
                if not string.find(path, "CoreGui") and not string.find(path, "Console") then
                    local s = _LlLlL1Ii(v) + 25
                    if s > _10L0LOO1 then
                        _10L0LOO1 = s
                        _0IOIOO1O = v
                    end
                end
            end
        end
    end

    return _0IOIOO1O
end

local function _Liii001i()
    local _IOLi1L1O = {"masukkan", "kirim", "submit", "enter", "send", "jawab"}
    local _ILOLiIl1 = nil
    local _10L0LOO1 = 0

    for _, root in ipairs(_OLl10OI1()) do
        for _, v in ipairs(root:GetDescendants()) do
            if not v:IsDescendantOf(_L1ll1L10) and v:IsA("GuiObject") and _0IlOill1(v) then
                local _0lO0LI1L = _IIIi1OL0(v:IsA("TextLabel") and v.Text or (v:IsA("TextButton") and v.Text or "")) .. " " .. _IIIi1OL0(v.Name)
                for _, d in ipairs(v:GetDescendants()) do
                    if d:IsA("TextLabel") or d:IsA("TextButton") then
                        _0lO0LI1L = _0lO0LI1L .. " " .. _IIIi1OL0(d.Text)
                    end
                end

                local _110OO0LO = false
                for _, kw in ipairs(_IOLi1L1O) do
                    if string.find(_0lO0LI1L, kw, 1, true) then
                        _110OO0LO = true
                        break
                    end
                end

                if _110OO0LO and v.AbsoluteSize.X >= 24 and v.AbsoluteSize.Y >= 16 then
                    local score = 50
                    if v:IsA("TextButton") or v:IsA("ImageButton") then
                        score += 55
                    end
                    if string.find(_0lO0LI1L, "masukkan", 1, true) then
                        score += 50
                    end
                    if score > _10L0LOO1 then
                        _10L0LOO1 = score
                        _ILOLiIl1 = v
                    end
                end
            end
        end
    end

    return _ILOLiIl1
end

local function _LL010OIl(x, y)
    pcall(function()
        VirtualInputManager:SendTouchEvent(1, Enum.UserInputState.Begin.Value, x, y)
        task.wait(0.05)
        VirtualInputManager:SendTouchEvent(1, Enum.UserInputState.End.Value, x, y)
    end)
    pcall(function()
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
        task.wait(0.05)
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
    end)
end

local function _ilL1lO11()
    local _iII1ILL0 = _Liii001i()
    local _i1i111LL = false

    if _iII1ILL0 and _iII1ILL0.Parent then
        local _I0iIIL10 = _iII1ILL0.AbsolutePosition
        local _01L0l1iO = _iII1ILL0.AbsoluteSize
        local _O1iOL11I = GuiService:GetGuiInset()
        local x = _I0iIIL10.X + (_01L0l1iO.X * 0.5) + _O1iOL11I.X
        local y = _I0iIIL10.Y + (_01L0l1iO.Y * 0.5) + _O1iOL11I.Y

        pcall(function()
            if type(firesignal) == "function" then
                if _iII1ILL0:IsA("TextButton") or _iII1ILL0:IsA("ImageButton") then
                    firesignal(_iII1ILL0.Activated)
                    firesignal(_iII1ILL0.MouseButton1Click)
                    _i1i111LL = true
                end
            end
        end)

        _LL010OIl(x, y)
        return true
    end

    local _0LiLL0L1 = workspace.CurrentCamera
    if _0LiLL0L1 then
        local vp = _0LiLL0L1.ViewportSize
        _LL010OIl(vp.X * 0.84, vp.Y * 0.915)
        return true
    end
    return _i1i111LL
end

local function _O00iiOL1(cat, target_set)
    if not cat or not target_set then return end
    local _0LiLL0L1 = workspace.CurrentCamera
    local _Ol1iliOl = (_0LiLL0L1 and _0LiLL0L1.ViewportSize.X) or 800
    local _IILli1lO = (_0LiLL0L1 and _0LiLL0L1.ViewportSize.Y) or 600

    for _, root in ipairs(_OLl10OI1()) do
        for _, v in ipairs(root:GetDescendants()) do
            if not v:IsDescendantOf(_L1ll1L10) and v:IsA("TextLabel") and _0IlOill1(v) then
                local _OLO0iIil = v.AbsolutePosition
                local sz = v.AbsoluteSize
                if _OLO0iIil.X > _Ol1iliOl * 0.25 and _OLO0iIil.X < _Ol1iliOl * 0.72 and _OLO0iIil.Y > _IILli1lO * 0.16 and _OLO0iIil.Y < _IILli1lO * 0.82 and sz.X >= 40 and sz.Y >= 12 then
                    local _0lI0i1L0 = _IIIi1OL0(v.Text)
                    if _0lI0i1L0 ~= "" and not string.find(_0lI0i1L0, "^%+%d+$") then
                        target_set[_0lI0i1L0] = true
                    end
                end
            end
        end
    end
end

local function _I0IOOl0O(cat)
    local _000lI1l0 = _OOiI0Lil[cat]
    if not _000lI1l0 or #_000lI1l0 == 0 then
        _lIlOOIlI[cat] = true
        return nil
    end

    _1OIi1IIi[cat] = _1OIi1IIi[cat] or {}
    _O00iiOL1(cat, _1OIi1IIi[cat])

    local _lI1i10L0 = (_OiO0O0L1[cat] or 0) + 1
    for offset = 0, #_000lI1l0 - 1 do
        local idx = ((_lI1i10L0 + offset - 1) % #_000lI1l0) + 1
        local _ll0O0I1i = _000lI1l0[idx]
        local _OlOi01l1 = _IIIi1OL0(_ll0O0I1i)
        if not _1OIi1IIi[cat][_OlOi01l1] then
            _OiO0O0L1[cat] = idx
            _1OIi1IIi[cat][_OlOi01l1] = true
            return _ll0O0I1i
        end
    end

    _lIlOOIlI[cat] = true
    return nil
end

local _iiI01OLl = false

local function _iO1iiLLO(word)
    if not _iiiiiI10 or _iiI01OLl then return false end

    local _1LilIiIO = _00iilOOl()
    if not _1LilIiIO or not _1LilIiIO.Parent then
        _1IIlOlLi("Menunggu fasa isi jawaban...", _OiOllL0l.Muted)
        return false
    end

    _iiI01OLl = true
    pcall(function()
        _1LilIiIO:CaptureFocus()
        _1LilIiIO.Text = ""
        _1LilIiIO.Text = word
    end)
    task.wait(0.02)

    _ilL1lO11()
    _1IIlOlLi("Kirim: " .. word, _OiOllL0l.Green)

    task.delay(0.2, function()
        _iiI01OLl = false
    end)
    return true
end

local function _il10OOIO(cat)
    local _00l0llIi = (_iiLII10I ~= cat)
    _iiLII10I = cat
    if _00l0llIi then
        _1OIi1IIi[_iiLII10I] = {}
        _OiO0O0L1[_iiLII10I] = 0
        _lIlOOIlI[_iiLII10I] = nil
        _O00iiOL1(_iiLII10I, _1OIi1IIi[_iiLII10I])
    end
    _1I1lOlIL = 0
    _liLO01ll.Text = _iiLII10I
    _liLO01ll.TextColor3 = _OiOllL0l.Green
    if _iiiiiI10 then
        _1IIlOlLi("Kategori terkunci: " .. _iiLII10I, _OiOllL0l.Green)
    end
end

_0l1I1111.Activated:Connect(function()
    if not _iiiiiI10 then return end
    _10OlIlOI = not _10OlIlOI
    if _10OlIlOI then
        _0l1I1111.BackgroundColor3 = _OiOllL0l.Green
        _0l1I1111.Text = "Auto Isi & Kirim: ON"
        if _iiLII10I and _lIlOOIlI[_iiLII10I] then
            _1IIlOlLi("Selesai: Kata kategori habis", _OiOllL0l.Muted)
        else
            _1IIlOlLi("Auto isi & kirim aktif", _OiOllL0l.Green)
        end
    else
        _0l1I1111.BackgroundColor3 = _OiOllL0l.Red
        _0l1I1111.Text = "Auto Isi & Kirim: OFF"
        _1IIlOlLi("Auto isi & kirim OFF", _OiOllL0l.Muted)
    end
end)

_LOi0iL00.Activated:Connect(function()
    if not _iiiiiI10 then return end
    _LlLiI1IL = not _LlLiI1IL
    _00Ll11IO = 0
    _1I1lOlIL = 0
    _l0iLIIl0 = nil
    if _LlLiI1IL then
        _LOi0iL00.Text = "Auto Check Category: ON"
        _LOi0iL00.TextColor3 = _OiOllL0l.Accent
    else
        _LOi0iL00.Text = "Auto Check Category: OFF"
        _LOi0iL00.TextColor3 = _OiOllL0l.Muted
    end
end)

local function _ILLiOl0O()
    if not _LILLi110 then
        _IO00IiIl.Text = "Menunggu..."
        _IO00IiIl.TextColor3 = _OiOllL0l.Gold
        _l1L0LIO0.Text = "Kata Berikutnya: -"
        _O00ILi1L.Text = "Next Kata (0/" .. _0IOlOOLi .. ") • Tulis dan Kirim Manual"
        return
    end

    _IO00IiIl.Text = _LILLi110
    _IO00IiIl.TextColor3 = _OiOllL0l.Orange

    local _i1OIlO1L = _IIllIl1l[_LILLi110] or 0
    _O00ILi1L.Text = "Next Kata (" .. _i1OIlO1L .. "/" .. _0IOlOOLi .. ") • Tulis dan Kirim Manual"

    if _i1OIlO1L >= _0IOlOOLi then
        _l1L0LIO0.Text = "Limit 10 kata tercapai (Ambil Key di Tab Info)"
        _l1L0LIO0.TextColor3 = _OiOllL0l.Gold
        _1lil0lIO("Batas 10 kata WatFREE tercapai", _OiOllL0l.Gold)
        return
    end

    local _000lI1l0 = _OOiI0Lil[_LILLi110]
    _l01O0OOO[_LILLi110] = _l01O0OOO[_LILLi110] or {}
    local _lI1i10L0 = (_L0IOlLIi[_LILLi110] or 0) + 1
    local _llOli1Ol = nil

    if _000lI1l0 and #_000lI1l0 > 0 then
        for offset = 0, #_000lI1l0 - 1 do
            local idx = ((_lI1i10L0 + offset - 1) % #_000lI1l0) + 1
            local _1iIiLOLI = _000lI1l0[idx]
            if not _l01O0OOO[_LILLi110][_IIIi1OL0(_1iIiLOLI)] then
                _llOli1Ol = _1iIiLOLI
                break
            end
        end
    end

    if _llOli1Ol then
        _l1L0LIO0.Text = "Kata Berikutnya: " .. _llOli1Ol
        _l1L0LIO0.TextColor3 = _OiOllL0l.Text
    else
        _l1L0LIO0.Text = "Kata kategori habis"
        _l1L0LIO0.TextColor3 = _OiOllL0l.Muted
    end
end

local function _0ll0lO0L(cat)
    local _00l0llIi = (_LILLi110 ~= cat)
    _LILLi110 = cat
    if _00l0llIi then
        _l01O0OOO[_LILLi110] = {}
        _L0IOlLIi[_LILLi110] = 0
        _IIllIl1l[_LILLi110] = 0
    end
    _0LlLLLi1 = 0
    _ILLiOl0O()
    _1lil0lIO("Kategori terkunci: " .. _LILLi110, _OiOllL0l.Green)
end

_1OILILLO.Activated:Connect(function()
    _OOl1l0iO = not _OOl1l0iO
    _L01IlLOL = 0
    _0LlLLLi1 = 0
    _lLiilLiI = nil
    if _OOl1l0iO then
        _1OILILLO.Text = "Auto Check Category: ON"
        _1OILILLO.TextColor3 = _OiOllL0l.Accent
    else
        _1OILILLO.Text = "Auto Check Category: OFF"
        _1OILILLO.TextColor3 = _OiOllL0l.Muted
    end
end)

_O00ILi1L.Activated:Connect(function()
    if not _LILLi110 then
        _1lil0lIO("Menunggu kategori terdeteksi...", _OiOllL0l.Gold)
        return
    end

    local _i1OIlO1L = _IIllIl1l[_LILLi110] or 0
    if _i1OIlO1L >= _0IOlOOLi then
        _1lil0lIO("Maksimal 10 kata/kategori untuk WatFREE", _OiOllL0l.Gold)
        return
    end

    local _000lI1l0 = _OOiI0Lil[_LILLi110]
    if not _000lI1l0 or #_000lI1l0 == 0 then
        _1lil0lIO("Kata kategori tidak tersedia", _OiOllL0l.Muted)
        return
    end

    _l01O0OOO[_LILLi110] = _l01O0OOO[_LILLi110] or {}
    local _lI1i10L0 = (_L0IOlLIi[_LILLi110] or 0) + 1
    local _I0IOi10I = nil
    local _0I0lOiI0 = nil

    for offset = 0, #_000lI1l0 - 1 do
        local idx = ((_lI1i10L0 + offset - 1) % #_000lI1l0) + 1
        local _1iIiLOLI = _000lI1l0[idx]
        if not _l01O0OOO[_LILLi110][_IIIi1OL0(_1iIiLOLI)] then
            _I0IOi10I = _1iIiLOLI
            _0I0lOiI0 = idx
            break
        end
    end

    if not _I0IOi10I then
        _1lil0lIO("Semua kata kategori sudah dipakai", _OiOllL0l.Muted)
        return
    end

    _L0IOlLIi[_LILLi110] = _0I0lOiI0
    _l01O0OOO[_LILLi110][_IIIi1OL0(_I0IOi10I)] = true
    _IIllIl1l[_LILLi110] = _i1OIlO1L + 1
    _l1L0LIO0.Text = "Kata Dipilih: " .. _I0IOi10I
    _1lil0lIO("Kata: " .. _I0IOi10I .. " (Tulis & kirim manual)", _OiOllL0l.Green)
    _O00ILi1L.Text = "Next Kata (" .. _IIllIl1l[_LILLi110] .. "/" .. _0IOlOOLi .. ") • Tulis dan Kirim Manual"
end)

task.spawn(function()
    while _0L00OI01 do
        task.wait(0.15)
        local raw = _L1L0OIiL()

        if _LlLiI1IL then
            if raw then
                if not _iiLII10I then
                    if raw == _l0iLIIl0 then
                        _00Ll11IO += 1
                    else
                        _l0iLIIl0 = raw
                        _00Ll11IO = 1
                    end
                    if _00Ll11IO >= _lILOOlLi then
                        _il10OOIO(_l0iLIIl0)
                    elseif _1ll0O10l == "vip" and _iiiiiI10 then
                        _liLO01ll.Text = _l0iLIIl0
                        _liLO01ll.TextColor3 = _OiOllL0l.Gold
                        _1IIlOlLi("Mengacak: " .. _l0iLIIl0, _OiOllL0l.Gold)
                    end
                elseif raw == _iiLII10I then
                    _1I1lOlIL = 0
                    _l0iLIIl0 = raw
                    _liLO01ll.Text = _iiLII10I
                    _liLO01ll.TextColor3 = _OiOllL0l.Green
                else
                    if raw == _l0iLIIl0 then
                        _1I1lOlIL += 1
                    else
                        _l0iLIIl0 = raw
                        _1I1lOlIL = 1
                    end
                    if _1I1lOlIL >= _O111OlOO then
                        _il10OOIO(_l0iLIIl0)
                    end
                end
            else
                if not _iiLII10I then
                    _00Ll11IO = 0
                    _l0iLIIl0 = nil
                end
                _1I1lOlIL = 0
            end
        end

        if _OOl1l0iO then
            if raw then
                if not _LILLi110 then
                    if raw == _lLiilLiI then
                        _L01IlLOL += 1
                    else
                        _lLiilLiI = raw
                        _L01IlLOL = 1
                    end
                    if _L01IlLOL >= _lILOOlLi then
                        _0ll0lO0L(_lLiilLiI)
                    elseif _1ll0O10l == "free" then
                        _IO00IiIl.Text = _lLiilLiI
                        _IO00IiIl.TextColor3 = _OiOllL0l.Gold
                        _1lil0lIO("Mengacak: " .. _lLiilLiI, _OiOllL0l.Gold)
                    end
                elseif raw == _LILLi110 then
                    _0LlLLLi1 = 0
                    _lLiilLiI = raw
                    _ILLiOl0O()
                else
                    if raw == _lLiilLiI then
                        _0LlLLLi1 += 1
                    else
                        _lLiilLiI = raw
                        _0LlLLLi1 = 1
                    end
                    if _0LlLLLi1 >= _O111OlOO then
                        _0ll0lO0L(_lLiilLiI)
                    end
                end
            else
                if not _LILLi110 then
                    _L01IlLOL = 0
                    _lLiilLiI = nil
                end
                _0LlLLLi1 = 0
            end
        end
    end
end)

task.spawn(function()
    while _0L00OI01 do
        task.wait(0.25)
        if _iiiiiI10 and _10OlIlOI and not _iiI01OLl then
            if _LlLiI1IL then
                local _LLOLi10i = _L1L0OIiL()
                if _LLOLi10i and _LLOLi10i ~= _iiLII10I then
                    _il10OOIO(_LLOLi10i)
                end
            end

            if _iiLII10I then
                if _lIlOOIlI[_iiLII10I] then
                    _1IIlOlLi("Selesai: Kata kategori habis", _OiOllL0l.Muted)
                else
                    local word = _I0IOOl0O(_iiLII10I)
                    if word then
                        _iO1iiLLO(word)
                    else
                        _1IIlOlLi("Selesai: Kata kategori habis", _OiOllL0l.Muted)
                    end
                end
            end
        end
    end
end)

_OO0lOOLi()