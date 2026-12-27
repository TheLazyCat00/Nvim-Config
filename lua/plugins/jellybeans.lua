-- jellybeans without cold colours: yellow packages, grey punctuation, and one
-- colour for variables, parameters and fields.
local package_color = "#fbd587" -- yellow, as functions; "#d0a5a0" is rose, "#c6b6ee" is lavender

return {
	"WTFox/jellybeans.nvim",
	lazy = false,
	priority = 1000,
	opts = {
		italics = false,
		on_highlights = function(hl, c)
			local function set(color, groups)
				for _, group in ipairs(groups) do
					hl[group] = { fg = color }
				end
			end
			set(package_color, { "@module", "@module.builtin", "@lsp.type.namespace" })
			set(c.koromiko, { "@type.builtin" }) -- the orange of other types
			set(c.foreground, { "@variable.parameter", "@lsp.type.parameter" })
			set("#8c8f94", { "Operator", "@operator", "@punctuation.bracket", "@punctuation.delimiter", "@lsp.type.operator" })
		end,
	},
}
