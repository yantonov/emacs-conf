# Setup details

## Configuration links

`make setup-emacs-config` runs `dot link` from [home/](../home/). This links
[`~/.emacs`](../home/.emacs) and the helper commands in [`~/.local/bin`](../home/.local/bin/).
If you manage your own `~/.emacs`, you can skip this target and add the
following line to your file instead. This leaves the helper commands unlinked.

```elisp
(load (concat (getenv "HOME") "/emacs/init.el"))
```

## Installing modes

To install only the modes and themes, run `make install-modes` from
`~/emacs`. This runs [setup.sh](../install/setup.sh) from the directory
containing the installers.

Some installers replace existing mode and theme directories. Save any local
changes before reinstalling.

## macOS

If you installed Emacs in `/Applications/Emacs.app`, the configuration target
also links the available `emacs` and `emacsclient` executables into
`~/.local/bin`. It preserves existing files and symlinks at those paths.
Run `make setup-emacs-link` to perform just this step. It does nothing on
other platforms.

If Emacs launched from Spotlight cannot find a command that works in your
terminal, compare `M-: (getenv "PATH")` in Emacs with `echo "$PATH"` in
your shell. To pass your shell's search path to newly launched GUI apps
for this login session, run the following command and relaunch Emacs.

```sh
launchctl setenv PATH "$PATH"
```

## Windows

Set `HOME` to your user directory (for example, `C:/Users/username`) before
opening Git Bash. Check that `emacs`, `make`, `curl` and `dot` are available
there, then follow the [README instructions](../README.md).
