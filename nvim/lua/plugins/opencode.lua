return {
  "nickjvandyke/opencode.nvim",
  dependencies = {
    { "folke/snacks.nvim", opts = { input = {}, picker = {}, terminal = {} } },
  },
  keys = {
    -- Toggle OpenCode TUI (abre/cierra el terminal con opencode)
    {
      "<leader>aa",
      function()
        require("snacks.terminal").toggle("/home/farid/.opencode/bin/opencode", {
          win = { position = "right", enter = false },
        })
        -- Esperar un poco a que OpenCode inicie y se conecte
        vim.defer_fn(function()
          vim.notify("OpenCode TUI abierto. Esperá unos segundos y usá go{motion} o <leader>am")
        end, 2000)
      end,
      mode = { "n", "t" },
      desc = "Toggle OpenCode TUI",
    },
    -- Mention: go{motion} envía líneas al prompt de OpenCode
    {
      "goo",
      function()
        local ok, result = pcall(require, "opencode")
        if not ok then
          vim.notify("opencode.nvim no está cargado", vim.log.levels.ERROR)
          return ""
        end
        return require("opencode").operator() .. "_"
      end,
      mode = { "n" },
      expr = true,
      desc = "Mention line to OpenCode",
    },
    {
      "go",
      function()
        local ok, result = pcall(require, "opencode")
        if not ok then
          vim.notify("opencode.nvim no está cargado", vim.log.levels.ERROR)
          return ""
        end
        return require("opencode").operator()
      end,
      mode = { "n", "x" },
      expr = true,
      desc = "Mention motion to OpenCode",
    },
    -- Mention current buffer
    {
      "<leader>am",
      function()
        local path = vim.api.nvim_buf_get_name(0)
        if path == "" then
          vim.notify("No hay archivo para mencionar", vim.log.levels.WARN)
          return
        end
        local ok, mention = pcall(require("opencode").mention, path)
        if not ok or not mention then
          vim.notify(
            "OpenCode no está conectado. Presioná <leader>aa para abrirlo",
            vim.log.levels.INFO,
            { title = "opencode" }
          )
        else
          vim.notify("Buffer mencionado en OpenCode")
        end
      end,
      mode = { "n" },
      desc = "Mention buffer to OpenCode",
    },
  },
  config = function()
    ---@type opencode.Opts
    vim.g.opencode_opts = {
      reload = {
        enabled = true,
      },
      quickfix = {
        enabled = true,
        open = "first",
      },
    }
    vim.o.autoread = true
  end,
}