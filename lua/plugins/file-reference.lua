local function copy_reference()
	require("features.file_reference").copy()
end

return {
	"file_reference",
	virtual = true,
	keys = {
		{ "<C-y>", copy_reference, mode = { "n", "x" }, desc = "Copy file and line reference" },
		{ "<leader>y", copy_reference, mode = { "n", "x" }, desc = "Copy file and line reference" },
	},
}
