return {
  'kylechui/nvim-surround',
  version = '*',
  event = 'VeryLazy',
  config = function()
    require('nvim-surround').setup {}

    -- Direct bracket-key surround in visual mode
    local brackets = { '(', ')', '{', '}', '[', ']' }
    for _, char in ipairs(brackets) do
      vim.keymap.set('v', char, '<Plug>(nvim-surround-visual)' .. char, { desc = 'Surround with ' .. char })
    end
  end,
}
