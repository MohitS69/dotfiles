### The new way without too much config
- go to the site of lua language server and install it.
  - `brew install lua-language-server`
  - `brew install typescript-language-server`
  - You will find options like these.
- no go to neovim-lspconfig repo. This is maintained by neovim organization
  - go to lsp folder 
  - you will find configuration files for the multiple `LSP`s.
  - just click on the `lua_ls`
  - this is just a base configuration, so most of the things are going to be connected
    - you can customize it to your liking.
  - just copy the content of this file
  - now create a folder called `lsp` inside main nvim folder which is at `.config/nvim`.
  - now create a file inside this `lsp` folder with the same name `lua_ls.lua`.
  - now you have to just write a line in your config somewhere `vim.lsp.enable({"lua_ls"})`
    - btw `{}` this is just an array in lua.
    - which means you can put multiple lsp file names.
- lsp server configuration keeps on changing. And what we did we have maunally copied the text of lsp file and pasted inside `lua_ls.lua`.
- **And it is not going to work for long run I have to update the configuration manually.**
#### Solution
- so we will install the plug `nvim-lspconfig`
- we will need to create the `lsp` directory inside it `lua_ls.lua` file and we have to just return the overrides instead of whole junk and this plugin will handle merging.
- And we don't need to create a file like `lua_ls.lua` if we don't want to override something.
- Ok so are we going to install every server manully by running a command. We can automate this using mason
- so we will intall `mason.nvim` 
  - this will install the lsps inside this directory `~/.local/share/nvim/mason`
  - It has it's own managing system so you will find multiple folders.
- And to glue them both the plugins we will need another plugin `mason-lspconfig-nvim`
- replace the `vim.lsp.enable({"lua_ls"})` line with this below code.
```lua
reuire("mason-lspconfig").setup({
    ensure_installed = {"lua_ls"}
})
```
- **so this will work for lsp, that ensure_installed line is enough** but what if you want to also provide diagnostic server like `eslist_d`
- if you put this inside the `ensure_insatlled` array you will get error like it is not a lsp server.
- We will install the `mason-tool-installer` which will fix this thing.
- And we will not call the `ensure_installed` from the `mason-lspconfig` we will put this line inside `mason-tool-installer` 

```lua
reuire("mason-tool-installer").setup({
    ensure_installed = {"lua_ls","eslint_d"}
})
```

(Video link)[https://www.youtube.com/watch?v=yI9R13h9IEE&t=391s]
