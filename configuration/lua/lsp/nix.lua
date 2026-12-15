vim.lsp.config("nixd", {
	cmd = { "nixd" },
	filetypes = { "nix" },
	root_markers = { "flake.nix", ".git" },
	settings = {
		nixd = {
			formatting = {
				command = { "nixfmt" },
			},
			options = {
				nixos = {
					expr = [[(builtins.getFlake "/home/sia/Nix-Ecosystem").nixosConfigurations.desktop-personal.options]],
				},
				["home-manager"] = {
					expr = [[(builtins.getFlake "/home/sia/Nix-Ecosystem").homeConfigurations.personal.options]],
				},
			},
		},
	},
})

vim.lsp.enable("nixd")
