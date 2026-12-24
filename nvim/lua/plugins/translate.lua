return {
  "nyuun571/translate.nvim",
  opts = {
    endpoint = "http://localhost:8080",
    model = "plamo-3-translate-2b",
    source_lang = "en",
    target_lang = "ja",
    timeout = 30,
  },
  keys = {
    {
      "<leader>tw",
      function()
        require("translate").translate_word()
      end,
      desc = "カーソル下の単語を翻訳",
    },
    {
      "<leader>tl",
      function()
        require("translate").translate_line()
      end,
      desc = "現在の行を翻訳",
    },
    {
      "<leader>t",
      function()
        require("translate").translate_visual()
      end,
      mode = "x",
      desc = "選択範囲を翻訳",
    },
  },
}

