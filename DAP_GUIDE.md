# nvim-dap Python Debugging Guide

## Setup Complete! 🎉

Your NvChad configuration now includes full Python debugging support using nvim-dap, which mirrors your VSCode launch.json configurations.

## Prerequisites

Ensure `debugpy` is installed in your Python environment:
```bash
pip install debugpy
```

## Starting a Debug Session

### Method 1: Using Function Keys (VSCode-style)
1. Open a Python file
2. Set breakpoints with `<F9>` or `<leader>db`
3. Press `<F5>` to start debugging
4. Select a configuration from the menu

### Method 2: Using Leader Keys
1. Set breakpoints: `<leader>db`
2. Start debugging: `<leader>dc`
3. Select your configuration

## Available Configurations

All your VSCode configurations have been ported:

- **Python: SIFTS candidates tests** - Run pytest with coverage
- **Python: SIFTS candidates - save-taxonomy**
- **Python: SIFTS candidates - train**
- **Python: SIFTS candidates - persist-model-version**
- **Python: SIFTS candidates - run-example**
- **Python: SIFTS candidates - explore-dataset**
- **Python: SIFTS candidates - update-mappers**
- **Python: SIFTS - run for test root** (prompts for directory)
- **Python: SIFTS - run from config** (prompts for config path)
- **Python: SIFTS - run summarization** (prompts for directory)
- **Python: Current File** - Debug the currently open file
- **Python: Debug Tests** - Debug the test file you're in

## Keybindings

### Function Keys (VSCode-compatible)
- `<F5>` - Start/Continue debugging
- `<F9>` - Toggle breakpoint (standard vim mapping)
- `<F10>` - Step Over
- `<F11>` - Step Into
- `<F12>` - Step Out

### Leader + d (Debug) Keys
| Key | Action |
|-----|--------|
| `<leader>db` | Toggle breakpoint |
| `<leader>dB` | Conditional breakpoint |
| `<leader>dc` | Continue/Start |
| `<leader>dC` | Run to cursor |
| `<leader>di` | Step into |
| `<leader>dO` | Step over |
| `<leader>do` | Step out |
| `<leader>dt` | Terminate session |
| `<leader>dr` | Toggle REPL |
| `<leader>du` | Toggle Debug UI |
| `<leader>dl` | Run last configuration |
| `<leader>dp` | Pause execution |
| `<leader>de` | Evaluate expression (normal/visual mode) |
| `<leader>dw` | Hover widgets |
| `<leader>dj` | Down stack frame |
| `<leader>dk` | Up stack frame |

### Python-Specific Test Debugging
| Key | Action |
|-----|--------|
| `<leader>dn` | Debug nearest test method (cursor position) |
| `<leader>df` | Debug test class |

## Debug UI Layout

When debugging starts, the UI automatically opens with:

**Left Panel:**
- Scopes (variables)
- Breakpoints
- Call stacks
- Watches

**Bottom Panel:**
- REPL console
- Debug console

## Workflow Example

### Debugging a Test File
1. Open `candidates/test/test_something.py`
2. Place cursor on a test function
3. Press `<leader>dn` to debug just that test
4. OR press `<F5>` and select "Python: SIFTS candidates tests"

### Debugging with Config File
1. Press `<F5>`
2. Select "Python: SIFTS - run from config"
3. Enter path: `config.yaml`
4. Debugger starts with your config

### Interactive Debugging
1. Set breakpoint: `<leader>db`
2. Start debugging: `<F5>`
3. When stopped at breakpoint:
   - Hover over variables to inspect
   - Use `<leader>de` to evaluate expressions
   - View variables in left panel
   - Step through code with `<F10>`/`<F11>`
   - Type in REPL to execute Python code

## Tips

1. **Conditional Breakpoints**: Use `<leader>dB` to set breakpoints that only trigger when a condition is true
   ```
   Enter: x > 100
   ```

2. **Run to Cursor**: Place cursor on a line and press `<leader>dC` to run until that line

3. **Virtual Text**: Variable values appear inline as you debug

4. **REPL**: Toggle with `<leader>dr` to execute Python code in the debug context

5. **Quick Test Debug**: With cursor on a test function, `<leader>dn` debugs just that test

6. **Restart Last**: After fixing code, press `<leader>dl` to rerun the same configuration

## UI Navigation

Within the Debug UI panels:
- `<CR>` or double-click to expand/collapse
- `o` to open
- `e` to edit a variable
- `d` to remove watch
- `r` to open in REPL
- `q` or `<Esc>` to close floating windows

## Comparison with VSCode

| VSCode | nvim-dap |
|--------|----------|
| F5 | `<F5>` or `<leader>dc` |
| F9 | `<leader>db` |
| F10 | `<F10>` or `<leader>dO` |
| F11 | `<F11>` or `<leader>di` |
| Shift+F11 | `<F12>` or `<leader>do` |
| Debug sidebar | `<leader>du` (toggle) |
| Run to cursor | `<leader>dC` |
| Restart | `<leader>dl` |

## Troubleshooting

1. **"debugpy not found"**: Install with `pip install debugpy`
2. **No configurations appear**: Restart Neovim after setup
3. **UI doesn't open**: Manually toggle with `<leader>du`
4. **Can't set breakpoints**: Ensure file is saved and in Python filetype

## Next Steps

1. Restart Neovim to load the new plugins: `:Lazy sync`
2. Open a Python file and try `<leader>db` to set a breakpoint
3. Press `<F5>` to see your configurations

Enjoy debugging in Neovim! 🐛
