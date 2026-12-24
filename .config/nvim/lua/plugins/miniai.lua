return {
  'echasnovski/mini.ai',
  version = '*',
  config = function()
    require('mini.ai').setup({
      mappings = {
        around_next = 'aN',
        inside_next = 'iN',
        around_last = 'aL',
        inside_last = 'iL',
      },
    })
  end
}
