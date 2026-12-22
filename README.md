# Dotfies

In this repository, you will find my personal collection of dotfiles used to configure my development environment. These files help streamline my workflow and ensure consistency across different machines.
There are linux and windows confiugrations.

## How it works

From there you can run this command:

```bash
stow \<any folder you like\>
```

This will create a symlink.

To verify if the symlink is created go to the first folder in your path and run:

```bash
ls -la
```

If you see somethings like this:

```txt
...
lrwxrwxrwx 1 erpollo erpollo  39 Dec 18 14:52 alacritty -> ../dotfiles/alacritty/.config/alacritty
lrwxrwxrwx 1 erpollo erpollo  25 Dec 18 14:59 i3 -> ../dotfiles/i3/.config/i3
lrwxrwxrwx 1 erpollo erpollo  31 Dec 18 15:03 picom -> ../dotfiles/picom/.config/picom
...
```

This are symlinks.
