# tmux-ayu

A [tmux](https://github.com/tmux/tmux) theme based on the
[Ayu](https://github.com/shatur/neovim-ayu) colorscheme.

Three variants: **dark**, **light**, and **mirage**.

## Variants

| Variant | File                   | Background | Foreground |
|---------|------------------------|------------|------------|
| Dark    | `tmux-ayu-dark.tmux`   | `#0a0e14`  | `#b3b1ad`  |
| Light   | `tmux-ayu-light.tmux`  | `#fafafa`  | `#6c7680`  |
| Mirage  | `tmux-ayu-mirage.tmux` | `#1f2430`  | `#cbccc6`  |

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

## Options

Set these in `.tmux.conf` before the plugin loads:

| Option                 | Default                                        | Description            |
|------------------------|------------------------------------------------|------------------------|
| `@ayu_widgets`         | `#(free -h \| awk '/^Mem:/{print \$3}')`      | Widget text (right)    |
| `@ayu_time_format`     | `%T`                                           | strftime time format   |
| `@ayu_date_format`     | `%d.%m.%Y`                                     | strftime date format   |
| `@ayu_status_interval` | `5`                                            | Status refresh seconds |

## Widgets

The `@ayu_widgets` option accepts any tmux format string. The default shows
current memory usage. For richer metrics install
[tmux-plugin-sysstat](https://github.com/samoshkin/tmux-plugin-sysstat) and
set:

```bash
set -g @ayu_widgets "CPU #{sysstat_cpu} MEM #{sysstat_mem}"
```
