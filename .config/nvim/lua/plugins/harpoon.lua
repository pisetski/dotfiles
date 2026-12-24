return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local harpoon = require("harpoon")

    -- REQUIRED
    harpoon:setup()
    -- REQUIRED

    vim.keymap.set("n", "<space>a", function() harpoon:list():add() end)
    vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

    -- Toggle previous & next buffers stored within Harpoon list
    vim.keymap.set("n", "<C-]>", function() harpoon:list():prev() end)
    vim.keymap.set("n", "<C-[>", function() harpoon:list():next() end)
    -- Without its own mapping, <Esc> falls back to the <C-[> one
    vim.keymap.set("n", "<Esc>", "<Esc>")

    harpoon:extend({
      UI_CREATE = function(cx)
        vim.keymap.set("n", "<C-c>", function()
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { buffer = cx.bufnr })

        vim.keymap.set("n", "<C-v>", function()
          harpoon.ui:select_menu_item({ vsplit = true })
        end, { buffer = cx.bufnr })

        vim.keymap.set("n", "<C-x>", function()
          harpoon.ui:select_menu_item({ split = true })
        end, { buffer = cx.bufnr })

        vim.keymap.set("n", "<C-t>", function()
          harpoon.ui:select_menu_item({ tabedit = true })
        end, { buffer = cx.bufnr })
      end,
    })
  end
}
