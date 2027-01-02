# Emacs configuration

Install Emacs, Git, Make, Bash, curl and [dot](https://github.com/yantonov/dot).
See the [platform notes](docs/setup.md) for macOS and Windows.

Clone the repository into `~/emacs` so that `~/.emacs` can find `init.el`.

```sh
git clone https://github.com/yantonov/emacs-conf.git ~/emacs
cd ~/emacs
make install
```

`make install` links the configuration and helper commands into your home
directory and installs the modes and themes.

Run `make help-all` to list all targets.
