# nvim

## Install Instructions

> Install requires [neovim](https://github.com/neovim/neovim) 0.12+. Always review the code before installing a configuration.

Backup your existing config:

```sh
# required

mv ~/.config/nvim{,.bak}
# or if you don't want to backup your old config:
# rm -rf ~/.config/nvim

# optional but recommended
mv ~/.local/share/nvim{,.bak}
mv ~/.local/state/nvim{,.bak}
mv ~/.cache/nvim{,.bak}
# or if you don't want to backup your old files:
# rm -rf ~/.local/share/nvim
# rm -rf ~/.local/state/nvim
# rm -rf ~/.cache/nvim
```

Clone the repository and install the plugins:

```sh
git clone https://github.com/ojas-bhagavath/nvim.git ~/.config/nvim/
```

Remove the `.git` repo to make it your own:

```sh
rm -rf ~/.config/nvim/.git
```

Start neovim!

```sh
nvim
```

