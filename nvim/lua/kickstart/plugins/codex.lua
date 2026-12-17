return {
  'kkrampis/codex.nvim',
  lazy = true,
  cmd = { 'Codex', 'CodexToggle' },
  keys = {
    { '<leader>cx', '<cmd>CodexToggle<cr>', desc = 'Toggle Codex' },
  },
  opts = {
    -- Uncomment if Neovim can't find the CLI (the option name may differ, check the README):
    -- codex_cmd = 'C:\\Users\\Mezbah\\AppData\\Roaming\\npm\\codex.cmd',
  },
}
