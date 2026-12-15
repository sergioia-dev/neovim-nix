-- LOMBOK_JAR = "${pkgs.lombok}/share/java/lombok.jar"; example of environment variable with nix
-- The Nix wrapper puts jdtls on PATH, so enable unconditionally. Workspace and
-- config directories are created per project when the first client starts.
local root_markers = {
	".git",
	"pom.xml",
	"build.gradle",
	"build.gradle.kts",
	"settings.gradle",
	"settings.gradle.kts",
	"mvnw",
	"gradlew",
}

vim.lsp.config("jdtls", {
	filetypes = { "java" },
	root_dir = function(bufnr, on_dir)
		on_dir(vim.fs.root(bufnr, root_markers) or vim.fn.getcwd())
	end,
	cmd = function(dispatchers, config)
		local project_name = vim.fn.fnamemodify(config.root_dir or vim.fn.getcwd(), ":p:h:t")
		local workspace_dir = vim.fn.stdpath("cache") .. "/jdtls/workspace/" .. project_name
		local config_dir = vim.fn.stdpath("cache") .. "/jdtls/config/" .. project_name

		vim.fn.mkdir(workspace_dir, "p")
		vim.fn.mkdir(config_dir, "p")

		local cmd = {
			"jdtls",
			"-configuration",
			config_dir,
			"-data",
			workspace_dir,
		}

		if vim.env.LOMBOK_JAR then
			table.insert(cmd, "--jvm-arg=-javaagent:" .. vim.env.LOMBOK_JAR)
		end

		return vim.lsp.rpc.start(cmd, dispatchers)
	end,
})

vim.lsp.enable("jdtls")
