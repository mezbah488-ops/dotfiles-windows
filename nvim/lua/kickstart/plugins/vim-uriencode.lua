-- lazy.nvim plugin spec for vim-uriencode
-- Place in your plugins directory (e.g. lua/plugins/vim-uriencode.lua)

return {
  'shota3506/vim-uriencode',
  cmd = { 'URIEncode', 'URIDecode' }, -- lazy-load only when these commands are used
  keys = {
    { '<leader>ue', ':URIEncode<CR>', mode = 'v', desc = 'URI encode selection' },
    { '<leader>ud', ':URIDecode<CR>', mode = 'v', desc = 'URI decode selection' },
  },
}
