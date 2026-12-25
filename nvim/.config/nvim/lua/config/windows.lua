local border = "rounded"

vim.keymap.set("n", "K", function()
	vim.lsp.buf.hover({ border = border })
end, { desc = "LSP hover" })

vim.keymap.set("i", "<C-s>", function()
	vim.lsp.buf.signature_help({ border = border })
end, { desc = "LSP signature help" })

vim.diagnostic.config({
	float = { border = border },
})
