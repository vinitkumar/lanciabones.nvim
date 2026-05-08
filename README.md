# lanciabones.nvim

A small Neovim colorscheme based on
[zenbones.nvim](https://github.com/zenbones-theme/zenbones.nvim), with the palette
and overrides derived from
[owickstrom/nixos vim/colors/lancia.lua](https://github.com/owickstrom/nixos/blob/master/vim/colors/lancia.lua).

## Screenshots

### Dark

![lanciabones dark mode screenshot](screenshots/lanciabones-dark.png)

### Light

![lanciabones light mode screenshot](screenshots/lanciabones-light.png)

## Requirements

- Neovim
- [lush.nvim](https://github.com/rktjmp/lush.nvim)
- [zenbones.nvim](https://github.com/zenbones-theme/zenbones.nvim)

## Installation

With lazy.nvim:

```lua
{
  "vinitkumar/lanciabones.nvim",
  dependencies = {
    "rktjmp/lush.nvim",
    "zenbones-theme/zenbones.nvim",
  },
  lazy = false,
  priority = 1000,
}
```

Then enable it:

```vim
set termguicolors
set background=dark " or light
colorscheme lanciabones
```

## Updating From Upstream Lancia

This repo keeps the upstream file at `upstream/lancia.lua` and generates the
installable colorscheme at `colors/lanciabones.lua`.

Pull the latest upstream file and regenerate the colorscheme:

```sh
./scripts/sync-lancia.sh
```

Use a local checkout instead:

```sh
./scripts/sync-lancia.sh /path/to/nixos/vim/colors/lancia.lua
```

Review the diff after syncing:

```sh
git diff -- upstream/lancia.lua colors/lanciabones.lua
```

The sync step only renames `colors_name` from `lancia` to `lanciabones`; the
rest of the upstream colorscheme remains intentionally close to the source.

The `Upstream check` GitHub Actions workflow runs weekly and can also be
triggered manually. It fails when the generated files differ from the latest
upstream source, which gives you a clear signal to run the sync script and
commit the update.
