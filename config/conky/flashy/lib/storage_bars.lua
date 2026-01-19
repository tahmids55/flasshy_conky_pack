--[[
    Flashy Storage Bars - Rounded progress bars like preview
]]

require 'cairo'

-- Helper to draw rounded rectangle
function draw_rounded_bar(cr, x, y, w, h, radius, bg_color, fg_color, value)
    -- Draw Background
    cairo_new_sub_path(cr)
    cairo_arc(cr, x + w - radius, y + radius, radius, -math.pi/2, 0)
    cairo_arc(cr, x + w - radius, y + h - radius, radius, 0, math.pi/2)
    cairo_arc(cr, x + radius, y + h - radius, radius, math.pi/2, math.pi)
    cairo_arc(cr, x + radius, y + radius, radius, math.pi, -math.pi/2)
    cairo_close_path(cr)
    
    cairo_set_source_rgba(cr, bg_color[1], bg_color[2], bg_color[3], bg_color[4])
    cairo_fill(cr)

    -- Draw Foreground (Progress)
    if value > 0 then
        local bar_w = (w * (value / 100))
        if bar_w < radius * 2 then bar_w = radius * 2 end -- Min width to keep shape
        if bar_w > w then bar_w = w end

        cairo_new_sub_path(cr)
        cairo_arc(cr, x + bar_w - radius, y + radius, radius, -math.pi/2, 0)
        cairo_arc(cr, x + bar_w - radius, y + h - radius, radius, 0, math.pi/2)
        cairo_arc(cr, x + radius, y + h - radius, radius, math.pi/2, math.pi)
        cairo_arc(cr, x + radius, y + radius, radius, math.pi, -math.pi/2)
        cairo_close_path(cr)
        
        cairo_set_source_rgba(cr, fg_color[1], fg_color[2], fg_color[3], fg_color[4])
        cairo_fill(cr)
    end
end

function conky_draw_storage_bars()
    if conky_window == nil then return end
    local cs = cairo_xlib_surface_create(conky_window.display, conky_window.drawable, conky_window.visual, conky_window.width, conky_window.height)
    local cr = cairo_create(cs)

    -- COLORS (R,G,B,A)
    local bg_col = {0.2, 0.2, 0.2, 0.5}   -- Dark Grey Background
    local red_col = {1, 0.28, 0.34, 1}    -- #FF4757 Vibrant Red
    local green_col = {0.18, 0.84, 0.45, 1} -- #2ED573 Neon Green

    -- VALUES
    local sys_val = tonumber(conky_parse('${fs_used_perc /}')) or 0
    local home_val = tonumber(conky_parse('${fs_used_perc /home}')) or 0

    -- DIMENSIONS
    local bar_w = 175
    local bar_h = 20
    local radius = 10
    local start_x = 42
    
    -- HOME BAR (Green) - Between Text Lines
    draw_rounded_bar(cr, start_x, 510, bar_w, bar_h, radius, bg_col, green_col, home_val)

    cairo_destroy(cr)
    cairo_surface_destroy(cs)
end
