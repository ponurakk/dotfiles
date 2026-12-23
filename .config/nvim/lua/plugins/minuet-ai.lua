return {
  "milanglacier/minuet-ai.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    require("minuet").setup({
      provider = "openai_fim_compatible",

      n_completions = 3,
      context_window = 32768,
      request_timeout = 5,

      provider_options = {
        openai_fim_compatible = {
          api_key = "TERM",
          name = "Ollama",
          end_point = "http://localhost:11434/v1/completions",
          model = "qwen2.5-coder:1.5b",
          optional = {
            max_tokens = 128,
            top_p = 0.9,
          },
        },
      },

      presets = {
        -- Best quality
        qwen_3b = {
          provider = "openai_fim_compatible",
          n_completions = 2,
          context_window = 32768,
          request_timeout = 10,

          provider_options = {
            openai_fim_compatible = {
              model = "qwen2.5-coder:3b",
              optional = {
                max_tokens = 128,
                top_p = 0.9,
              },
            },
          },
        },

        -- Balanced speed and quality
        qwen_1_5b = {
          provider = "openai_fim_compatible",
          n_completions = 3,
          context_window = 32768,
          request_timeout = 5,

          provider_options = {
            openai_fim_compatible = {
              model = "qwen2.5-coder:1.5b",
              optional = {
                max_tokens = 128,
                top_p = 0.9,
              },
            },
          },
        },

        -- Fastest completions
        qwen_0_5b = {
          provider = "openai_fim_compatible",
          n_completions = 3,
          context_window = 32768,
          request_timeout = 3,

          provider_options = {
            openai_fim_compatible = {
              model = "qwen2.5-coder:0.5b",
              optional = {
                max_tokens = 128,
                top_p = 0.9,
              },
            },
          },
        },
      },

      virtualtext = {
        auto_trigger_ft = {},
        keymap = {
          accept = "<A-\\>",
          accept_line = "<S-Tab>",
          accept_n_lines = "<C-Tab>",
          prev = "<A-[>",
          next = "<A-]>",
          dismiss = "<A-e>",
        },
      },
    })
  end,
}
