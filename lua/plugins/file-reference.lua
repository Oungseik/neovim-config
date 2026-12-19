return {
	"file_reference",
	virtual = true,
	keys = {
		{
			"<C-y>",
			function()
				require("features.file_reference").copy()
			end,
			mode = { "n", "x" },
			desc = "Copy file and line reference",
		},
		{
			"<leader>y",
			function()
				require("features.file_reference").copy()
			end,
			mode = { "n", "x" },
			desc = "Copy file and line reference",
		},
	},
}
