`whitespace-mode` highlights lines past column 80 by default because its stock `whitespace-style` contains `lines`; remove that symbol to stop it, or retune `whitespace-line-column` / the toggles below.

## Why you see it

Your Emacs config does not set any `whitespace-*` variable, so the stock defaults apply. From `whitespace.el`:

```elisp
(defcustom whitespace-style
  '(face
    tabs spaces trailing lines space-before-tab newline
    indentation empty space-after-tab
    space-mark tab-mark newline-mark
    missing-newline-at-eof)
```

The `lines` entry is the long-line highlighting. Note it also carries `space-mark tab-mark newline-mark`, which display whitespace as visible glyphs rather than only colouring it.

## The knobs

| Variable | Meaning | Default |
|---|---|---|
| `whitespace-style` | list of things to visualize; `lines` causes the highlight | includes `lines` |
| `whitespace-line-column` | column threshold; `nil` means use `fill-column` | `80` |
| `whitespace-line` (face) | how the offending text looks | — |
| `whitespace-global-modes` | which modes `global-whitespace-mode` applies to | `t` |
| `whitespace-enable-predicate` | function deciding whether to enable in a buffer | — |

Three mutually exclusive long-line styles, in priority order — `lines` beats `lines-tail` beats `lines-char`:

- `lines` — whole line gets the `whitespace-line` face
- `lines-tail` — only the part past the column
- `lines-char` — only the first character past the column

The threshold is resolved as `(or whitespace-line-column fill-column)` in `whitespace-lines-regexp`, so setting it to `nil` makes it track `fill-column` per mode.

## Ways to control it

**1. Drop long-line highlighting entirely** (add to your init file):

```elisp
(setq whitespace-style '(face tabs spaces trailing
                         space-before-tab newline
                         space-after-tab missing-newline-at-eof))
```

Surgically, per buffer, via a hook:

```elisp
(add-hook 'prog-mode-hook
          (lambda ()
            (setq-local whitespace-style
                        (delq 'lines (copy-sequence whitespace-style)))))
```

Any `whitespace-style` change needs `whitespace-mode` restarted to take effect. Only `fill-column`, `indent-tabs-mode`, `tab-width` and `whitespace-line-column` are watched automatically (`whitespace--watched-vars`).

**2. Keep it but move the rule or soften the face** (add to your init file):

```elisp
(setq whitespace-line-column 120)
(custom-set-faces
 '(whitespace-line ((t (:foreground unspecified :underline nil)))))
```

**3. Interactive per-buffer toggle.** `whitespace-mode` ships no keymap, so nothing is bound by default; call the commands directly:

- `M-x whitespace-toggle-options` — press `l` (whole line), `L` (tail), `C-l` (single char), `x` (restore original style)
- `M-x global-whitespace-toggle-options` — same chars, global variant

Suggested binding (add to your init file):

```elisp
(global-set-key (kbd "C-c w") #'whitespace-toggle-options)
```

**4. Scope the mode to certain modes** (only matters if you enable `global-whitespace-mode`; add to your init file):

```elisp
(setq whitespace-global-modes '(not org-mode markdown-mode help-mode))
```

## Shortest fix

Delete `lines` from `whitespace-style` (option 1). If you do want a column guide, keep `lines-char` or `lines-tail` instead and set `whitespace-line-column` to your real limit.
