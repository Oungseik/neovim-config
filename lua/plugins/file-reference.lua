return {
	"file_reference",
	virtual = true,
	keys = {
		{
			"<leader>y",
			function()
				require("file_reference").copy()
			end,
			mode = { "n", "x" },
			desc = "Copy file and line reference",
		},
	},
}
