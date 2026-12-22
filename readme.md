# Lauren's dotfiles setup
This repository contains my personal dotfiles for both MacOS and Linux.

## 1️⃣ Clone this GitHub repo

Clone this repository into `~/.dotfiles`:
```
git clone git@github.com:phantomesse/dotfiles.git ~/.dotfiles
```

## 2️⃣ Use `stow` to place the correct dotfiles
This dotfiles setup uses [GNU Stow](https://www.gnu.org/software/stow/) to
install the dotfiles in the correct locations and to install only the dotfiles
required for each operating system.

### Install GNU Stow
MacOS (install via [Homebrew](https://brew.sh/)):
```
brew install stow
```

Linux:
```
sudo apt-get install stow
```

### Place the dotfiles
When running `stow` commands, ensure that you are in the .dotfiles directory:
```
cd ~/.dotfiles
```

For both MacOS and Linux, install the shared dotfiles:
```
stow shared
```

For Linux-specific dotfiles:
```
stow linux
```

## 3️⃣ Setup terminal things
I use [zsh](https://www.zsh.org/) as my shell instead of the default bash shell
since it is faster and provides more modern configuration. I'm using
[zplug](https://github.com/zplug/zplug) as the plugin manager. It should install
automagically when sourcing `.zshrc`.

To improve the terminal experience, install the following:

* [tmux](https://github.com/tmux/tmux) - a terminal multiplexer that allows
  split screens and multiple panes within the terminal
* [vim-plug](https://github.com/junegunn/vim-plug) - plugin manager for vim
  * Install plugins by opening `vim` and running `:PlugInstall`

Aliases such as the `ls` alias that uses `lolcat` and `colorls` are stored in
`~/bin`. Make sure that they are executable by doing:
```
chmod a+x ~/bin/ls
```
