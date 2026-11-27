return {
  {
    "davidgranstrom/scnvim",
    ft = "supercollider",

    config = function()
      local scnvim = require("scnvim")
      local map = scnvim.map
      local map_expr = scnvim.map_expr

      scnvim.setup({
        ensure_installed = true,

        keymaps = {
          ["<localleader>s"] = map("sclang.start"),
          ["<localleader>b"] = map_expr("s.boot"),

          ["<localleader>e"] = {
            map("editor.send_block", "n"),
            map("editor.send_selection", "x"),
          },

          ["<localleader>l"] = map("editor.send_line", "n"),

          ["<localleader>k"] = map("sclang.hard_stop", { "n", "x", "i" }),
        },

        postwin = {
          float = {
            enabled = true,
          },
        },
      })
    end,
  },
}
