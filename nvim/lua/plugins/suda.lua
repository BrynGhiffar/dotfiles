-- suda.vim: read/write files with elevated privileges
-- :SudaRead / :SudaWrite (e.g. `nvim /etc/hosts` then `:SudaWrite`)
return {
	"lambdalisue/suda.vim",
	cmd = { "SudaRead", "SudaWrite" },
}
