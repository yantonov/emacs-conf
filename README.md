# Emacs configuration

This is my personal Emacs configuration, including the modes, themes and
helper commands I use.

## Table of contents

- [Installation](#installation)
  - [Prerequisites](#prerequisites)
  - [Install the configuration](#install-the-configuration)

## Installation

### Prerequisites

Install Emacs, Git, Make, Bash and curl. Install [dot](https://github.com/yantonov/dot)
and make sure it is on your `PATH`.

See the [platform notes](docs/setup.md) for macOS and Windows.

### Install the configuration

Clone the repository into `~/emacs` so that `~/.emacs` can find `init.el`.

```sh
git clone https://github.com/yantonov/emacs-conf.git ~/emacs
cd ~/emacs
make install
```

`make install` links the configuration and helper commands into your home
directory and installs the modes and themes.

Run `make help-all` to list all targets.
