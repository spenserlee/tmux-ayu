# tmux-ayu

A [tmux](https://github.com/tmux/tmux) theme based on the
[Ayu](https://github.com/shatur/neovim-ayu) colorscheme.

Three variants: **dark**, **light**, and **mirage**.

The status line layout mirrors the nordic/everforest ports: session name +
user on the left, date/time with seconds on the right, clean window list
in between.

## Installation

### Tmux Plugin Manager (TPM)

Add to your `.tmux.conf`:

```bash
set -g @plugin 'spenserlee/tmux-ayu'
set -g @tmux-ayu 'dark'   # or 'light', 'mirage'
```

Then hit `prefix + I` to fetch and source it.

### Manual

```bash
run-shell ~/path/to/tmux-ayu/ayu.tmux
```

## Variants

| Variant | Conf file              | Background | Foreground |
|---------|------------------------|------------|------------|
| Dark    | `tmux-ayu-dark.conf`   | `#0a0e14`  | `#b3b1ad`  |
| Light   | `tmux-ayu-light.conf`  | `#fafafa`  | `#6c7680`  |
| Mirage  | `tmux-ayu-mirage.conf` | `#1f2430`  | `#cbccc6`  |
