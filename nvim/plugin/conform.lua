if vim.g.did_load_conform then
	return
end
vim.g.did_load_conform = true

require("conform").setup({
	notify_on_error = false,
	format_on_save = function(bufnr)
		-- Disable "format_on_save lsp_fallback" for languages that don't
		-- have a well standardized coding style. You can add additional
		-- languages here or re-enable it for the disabled ones.
		local disable_filetypes = { c = true, cpp = true }
		if disable_filetypes[vim.bo[bufnr].filetype] then
			return nil
		else
			return {
				timeout_ms = 500,
				lsp_format = "fallback",
			}
		end
	end,
	formatters_by_ft = {
		lua = { "stylua" },
		rust = { "rustfmt" },
		json = { "fixjson" },
		toml = { "taplo" },
		nix = { "alejandra" },
		yaml = { "yamlfmt" },
		markdown = { "rumdl" },
	},
	formatters = {
		yamlfmt = {
			args = {
				"-formatter",
				"retain_line_breaks_single=true",
				"-formatter",
				"trim_trailing_whitespace=true",
				"-formatter",
				"include_document_start=true",
				"-",
			},
		},
		rumdl = {
			append_args = { "--config", "MD013.reflow=true" },
		},
	},
})
