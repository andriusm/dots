
-- function urldecode(str)
--     str = string.gsub(str, '+', ' ')
--     str = string.gsub(str, '%%(%x%x)', function(h)
--         return string.char(tonumber(h, 16))
--     end)
--     return str
-- end

local M = {}

local function transform_selection(transform)
    local start_pos = vim.api.nvim_buf_get_mark(0, '<')
    local end_pos = vim.api.nvim_buf_get_mark(0, '>')
    local start_row, start_col = start_pos[1] - 1, start_pos[2]
    local end_row, end_col = end_pos[1] - 1, end_pos[2]
    local last_line = vim.api.nvim_buf_get_lines(0, end_row, end_row + 1, true)[1]

    if vim.fn.visualmode() == 'V' then
        start_col = 0
        end_col = #last_line
    elseif end_col < #last_line then
        end_col = end_col + 1 + vim.str_utf_end(last_line, end_col + 1)
    else
        end_col = #last_line
    end

    local lines = vim.api.nvim_buf_get_text(0, start_row, start_col, end_row, end_col, {})
    local text = transform(table.concat(lines, '\n'))
    vim.api.nvim_buf_set_text(0, start_row, start_col, end_row, end_col, vim.split(text, '\n', { plain = true }))
end

function _G.urldecode_selection()
    transform_selection(function(text)
        return (text:gsub('+', ' '):gsub('%%(%x%x)', function(h)
            return string.char(tonumber(h, 16))
        end))
    end)
end

-- --------------------------------------------------------------------------------

local b='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'

local function base64_decode(data)
    data = data:gsub('[^'..b..'=]', '')
    return (data:gsub('.', function(x)
        if x == '=' then return '' end
        local r, f = '', (b:find(x) - 1)
        for i = 6, 1, -1 do r = r .. (f % 2^i - f % 2^(i - 1) > 0 and '1' or '0') end
        return r
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(x)
        if #x ~= 8 then return '' end
        local c = 0
        for i = 1, 8 do c = c + (x:sub(i, i) == '1' and 2^(8 - i) or 0) end
        return string.char(c)
    end))
end

local function base64_encode(data)
    return ((data:gsub('.', function(x)
        local r, b = '', x:byte()
        for i = 8, 1, -1 do r = r .. (b % 2^i - b % 2^(i - 1) > 0 and '1' or '0') end
        return r;
    end)..'0000'):gsub('%d%d%d?%d?%d?%d?', function(x)
        if (#x < 6) then return '' end
        local c = 0
        for i = 1, 6 do c = c + (x:sub(i, i) == '1' and 2^(6 - i) or 0) end
        return b:sub(c + 1, c + 1)
    end)..({ '', '==', '=' })[#data % 3 + 1])
end

-- Function to encode selected text in Neovim
function _G.encode_base64_selection()
    transform_selection(base64_encode)
end

-- Function to decode selected text in Neovim
function _G.decode_base64_selection()
    transform_selection(base64_decode)
end

return M
