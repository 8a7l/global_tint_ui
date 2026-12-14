-- SPDX-License-Identifier: GPL-3.0-only
-- Copyright (C) 2026 8a7l
-- mods/global_tint_ui/init.lua

local BASE_COLORS = {
    warm   = "#5A3A10", cool   = "#3A5AA8", noir   = "#1A1A20",
    red    = "#6A1A1A", orange = "#6A3A10", yellow = "#6A6A1A",
    green  = "#1A5A2A", cyan   = "#1A5A5A", blue   = "#1A2A6A",
    purple = "#4A1A6A", magenta= "#6A1A4A",
}

-- Додаємо функцію перевірки, чи рядок є валідним HEX-кольором
local function is_valid_hex(hex)
    return hex:match("^#%x%x%x%x%x%x$") ~= nil
end

-- Зберігаємо базовий колір гравця в метаданих
local function save_user_tint(player, color_val, percent)
    local meta = player:get_meta()
    meta:set_string("global_tint:color", color_val or "")
    meta:set_int("global_tint:percent", percent or 0)
    
    if color_val ~= "" and percent > 0 then
        global_tint.set_user_tint(player, color_val, percent)
    else
        global_tint.set_user_tint(player, "", 0)
    end
end

core.register_chatcommand("tint", {
    params = "<color|#hex> <1-100> | list | off",
    description = "Screen tinting. Example: /tint cool 12 or /tint #FF00FF 15",
    func = function(name, param)
        local player = core.get_player_by_name(name)
        if not player then return false, "Player not found" end

        param = param:match("^%s*(.-)%s*$")
        
        if param == "" or param == "list" then
            local lines = {"Available presets:"}
            local sorted_colors = {}
            for cname, _ in pairs(BASE_COLORS) do table.insert(sorted_colors, cname) end
            table.sort(sorted_colors)
            for _, cname in ipairs(sorted_colors) do table.insert(lines, "  " .. cname) end
            
            table.insert(lines, "\nCustom hex colors are also supported!")
            table.insert(lines, "Usage: /tint <color|#hex> <1-100>")
            table.insert(lines, "Disable: /tint off")
            
            local cur_color = player:get_meta():get_string("global_tint:color")
            local cur_percent = player:get_meta():get_int("global_tint:percent")
            
            table.insert(lines, "\nYour current setting:")
            if cur_color ~= "" and cur_percent > 0 then
                table.insert(lines, "  " .. cur_color .. " at " .. cur_percent .. "%")
            else
                table.insert(lines, "  Disabled")
            end
            return true, table.concat(lines, "\n")
        end
        
        if param == "off" then
            save_user_tint(player, "", 0)
            return true, "Your tint is disabled"
        end

        local cname, pstr = param:match("^(%S+)%s*(%d*)$")
        
        if cname then
            local actual_hex = nil
            
            if BASE_COLORS[cname] then
                actual_hex = BASE_COLORS[cname]
            elseif is_valid_hex(cname) then
                actual_hex = cname
            end

            if actual_hex then
                local percent = tonumber(pstr) or 10
                if percent < 1 then percent = 1 end
                if percent > 100 then percent = 100 end
                
                save_user_tint(player, actual_hex, percent)
                return true, "Your tint: " .. cname .. " at " .. percent .. "%"
            end
        end
        
        return false, "Unknown color. Use a preset name or a #RRGGBB hex code."
    end,
})

-- Відновлення при вході
core.register_on_joinplayer(function(player)
    global_tint.init_player(player)
    local meta = player:get_meta()
    local saved_color = meta:get_string("global_tint:color")
    local saved_percent = meta:get_int("global_tint:percent")
    
    core.after(0.3, function()
        local p = core.get_player_by_name(player:get_player_name())
        if p and saved_color ~= "" and saved_percent > 0 then
            global_tint.set_user_tint(p, saved_color, saved_percent)
        end
    end)
end)

core.register_on_leaveplayer(function(player)
    global_tint.on_leave(player)
end)