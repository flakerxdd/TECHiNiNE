
    -- Fuhhh...
    -- Who would've thought I'd make a brand-new version of TECHiNiNE?
    -- Like,,, the last version was released on 2026-12-30
    -- The project was started on 2025-09-04 (hooray! TECHiNiNE's anniversary is in 8 months!! 
    -- Fuuhhh man, I’m going to make the ultimate TECHiNiNE (I’ll have forgotten all about it by tomorrow)).
    -- And so.. MEET THE:

    --[[

              ____________________  ___ _   ___ _   ________
             /_  __/ ____/ ____/ /_/ / / | / / / | / / ____/
              / / / __/ / /   / __  / /  |/ / /  |/ / __/
             / / / /___/ /___/ / / / / /|  / / /|  / /___
            /_/ /_____/_____/_/ /_/_/_/ |_/_/_/ |_/_____/   4.0.0.10

        =-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-made by Flakerxdd-=-=-=-=-=-=-=-

        A brand-new TECHiNiNE that I'm going to release for its second anniversary.
        buuut uuhhh.. I HAVEN'T RELEASED ANY OTHER TECHiNiNE VERSIONS YET??.. |；-_-|

        soo I think I'll publish this as a secondary version. 
        But if anyone is reading this - just know, this is the fourth version if we're using classic numbering. 
        IT'S THE 8TH MAJOR VERSION IF WE'RE COUNTING EVERYYY SINGLE ONE!!

        License: zlib. Check the "LICENSE" file next to main.lua.
        TECHiNiNE4 is also using third-party libraries. their licenses are located in "LICENSE" too,

    --]]

    --[[
    
    Notes:

    2026-12-31:
        I was wondering,,, What if I announce the project on 2027-07-26?

    ]] 

    -- TECHI9 4.0 Source Code


-- REQUIRES
local LuaIniParser = require("modules.LIP")

local LuaFileSystem = require("modules.LFSFFI")


-- INI
_G["ini_unpacked"] = {}

function IniOpen(path, fileid)
    local tempini = LuaIniParser.load(path)
    _G["ini_unpacked"][fileid] = tempini
end

function IniIsRealKey(file, tablef, key)
    local f = _G["ini_unpacked"][file]
    if not f then return false end
    local t = f[tablef]
    if not t then return false end
    return t[key] ~= nil
end

function IniReadKey(file, tablef, key)
    local f = _G["ini_unpacked"][file]
    if not f then return nil, "INI file not opened: " .. tostring(file) end
    local t = f[tablef]
    if not t then return nil, "Section not found: " .. tostring(tablef) end
    return t[key]
end

function IniWriteKey(file, tablef, key, new)
    local f = _G["ini_unpacked"][file]
    if not f then
        print("You haven't even uploaded file, where are you even writing at?")
        return
    end
    if not f[tablef] then
        f[tablef] = {}
    end
    f[tablef][key] = new
end

function IniGenIni(file, content)
    if type(content) ~= "table" then
        print("You must use table for INI generation.")
        return false -- PLEASE BRO JUST USE THE TABLES ALREADY
    end

    _G["ini_unpacked"][file] = content
    return true
end

function IniSave(file, fileid)
    LuaIniParser.save(file, _G["ini_unpacked"][fileid])
end


-- LUA Functions
_G["lua_chunks"] = {}

function LuaDCompile(chunk, chunkname) -- it's NOT DECOMPILE. it's Dynamic Compile. it's running the compiled code tho.
    local fn, err = load(chunk, "=" .. chunkname, "t")
    return assert(
        fn,
        "Invalid chunk code/Engine-side error: " .. tostring(err)
    )()
end

function LuaGenChunk(chunkbody, chunkname, chunkargs)
    return LuaDCompile(
        string.format("_G['lua_chunks'][%q] = function(%s) %s end", chunkname, chunkargs or "", chunkbody or ""),
        "TemporaryEngineChunk"
    )
end

function LuaCallChunk(chunkname, ...)
    if _G["lua_chunks"][chunkname] ~= nil then
        _G["lua_chunks"][chunkname](...)
    end
end

function LuaChunkComposite(chunk1, chunk2)
    local f1 = _G["lua_chunks"][chunk1]
    local f2 = _G["lua_chunks"][chunk2]

    if not f1 or not f2 then
        return nil, "Something missing: " .. tostring(chunk1) .. ", " .. tostring(chunk2)
    end

    local composite = function(...)
        f1(...)
        f2(...)
    end

    _G["lua_chunks"][chunk1] = composite
    return composite
end

function LuaIsChunkReal(chunkname)
    return _G["lua_chunks"][chunkname] ~= nil
end


    -- LOVE2D Program

function love.load()
    print("techi4 loaded.")
end

function love.update(dt)
    LuaCallChunk("OnUpdate", dt)
end

function love.draw()

end

function love.keypressed(key, index, isrepeat)
    if isrepeat then
        LuaCallChunk("OnKeyRepeat", key)
    end

    LuaCallChunk("OnKeyPress", key)
end
