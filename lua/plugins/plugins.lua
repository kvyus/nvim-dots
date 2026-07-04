local function transparency()
   vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end
return {
   {
      "windwp/nvim-autopairs",
      config = true
   },

   {
      "rebelot/kanagawa.nvim",
      priority = 1000,
      config = function()
	 vim.cmd("colorscheme kanagawa-dragon")
	 transparency()
      end
   },

   {
      "catgoose/nvim-colorizer.lua",
      event = "BufReadPre",
      opts = {},
   },

   {
      "lukas-reineke/indent-blankline.nvim",
      main = "ibl",
      ---@module "ibl"
      ---@type ibl.config
      opts = {},
   },

   {
      "folke/trouble.nvim",
      opts = {},
      cmd = "Trouble",
      keys = {
	 {
	    "<leader>xx",
	    "<cmd>Trouble diagnostics toggle<cr>",
	    desc = "Diagnostics (Trouble)",
	 },
	 {
	    "<leader>xX",
	    "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
	    desc = "Buffer Diagnostics (Trouble)",
	 },
	 {
	    "<leader>cs",
	    "<cmd>Trouble symbols toggle focus=false<cr>",
	    desc = "Symbols (Trouble)",
	 },
	 {
	    "<leader>cl",
	    "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
	    desc = "LSP Definitions / references / ... (Trouble)",
	 },
	 {
	    "<leader>xL",
	    "<cmd>Trouble loclist toggle<cr>",
	    desc = "Location List (Trouble)",
	 },
	 {
	    "<leader>xQ",
	    "<cmd>Trouble qflist toggle<cr>",
	    desc = "Quickfix List (Trouble)",
	 },
      },
   },
   {
      "folke/which-key.nvim",
      event = "VeryLazy",
      opts = {
	 -- your configuration comes here
	 -- or leave it empty to use the default settings
	 -- refer to the configuration section below
      },
      keys = {
	 {
	    "<leader>?",
	    function()
	       require("which-key").show({ global = false })
	    end,
	    desc = "Buffer Local Keymaps (which-key)",
	 },
      },
   }
}
