# AeroSpace to OmniWM

Source: `../aerospace/aerospace.toml`. Target: installed OmniWM 0.9.6.
Active configuration: `~/.config/omniwm`, linked to this directory.

The AeroSpace shortcuts below are adapted for OmniWM. Your original config is unchanged.
Hyper means Control + Option + Command, without Shift.

| Keys | OmniWM behavior |
| --- | --- |
| Hyper + H/J/K/L | Focus left/down/up/right, including visible floating windows |
| Shift + Command + H/J/K/L | Move focused window left/down/up/right |
| Hyper + Left/Right | Shrink/grow focused split using OmniWM's resize step |
| Hyper + B | Balance sizes |
| Shift + Command + arrows | Stack/extract or reorder in Niri; join/extract a tab group in Dwindle |
| Hyper + T | Toggle tabs on the focused Niri column |
| Hyper + A | Switch the active workspace between Niri and Dwindle |
| Hyper + Tab | Move the active workspace to the other display when exactly two are connected |
| Hyper + Shift + arrows | Move the active workspace to the adjacent display |
| Hyper + C | Toggle Quake terminal |
| Hyper + O | Toggle Overview |
| Hyper + Z | Undo a Niri layout change |
| Hyper + S | Show or hide scratchpad 1 |
| Hyper + Shift + S | Assign or unassign the focused window to scratchpad 1 |
| Hyper + Shift + F | Toggle WM fullscreen |
| Hyper + F | Toggle floating |
| Hyper + Q | Close focused window |
| Hyper + 1–6 | Focus workspace 1–6 |
| Hyper + Shift + 1–6 | Move window to workspace 1–6 |
| Hyper + Space / P | Focus Agent / Present |
| Hyper + Shift + Space / P | Move window to Agent / Present |

## Differences

- Dwindle is a binary split layout, not AeroSpace's container tree. Movement uses `move`, which acts on the focused window and joins or extracts tabs in Dwindle. Resizing uses OmniWM's step rather than exactly 50 pixels.
- Dwindle is the default; all configured workspaces use it unless switched with Hyper + A. In Niri on a landscape display, use Shift + Command + Left/Right to stack or extract a window and Up/Down to reorder it within its column. Hyper + T toggles tabs. AeroSpace's arbitrary nested layouts are not reproduced. Hyper + Backspace remains unassigned.
- Hyper + R is unassigned because OmniWM watches and reloads the files when saved.
- Hyper + Tab uses OmniWM’s local automation interface. It does nothing unless exactly two displays are connected. Use Hyper + Shift + arrows for directional moves or when more displays are connected. Moves do not rewrite the workspace’s Home Monitor.
- Agent and Present have internal numeric names 7 and 8, with matching display labels.
- Workspaces 1/2/3 are assigned to main/secondary/tertiary monitor roles. This approximates the original assignment; it does not reproduce the built-in-first and regex fallback rules. Adjust monitor ranking in OmniWM Settings for your displays.
- The source comment describes native macOS fullscreen, but the actual AeroSpace command is `fullscreen`. The translation preserves WM fullscreen; change `toggleFullscreen()` to `toggleNativeFullscreen()` if native fullscreen was intended.
- Inner gap is 12 on both axes because OmniWM exposes one global size; outer gaps match the source.
- The explicit Settings hotkey list uses Hyper + Z for Undo and leaves other default global bindings off, except that OmniWM may retain its default Redo binding. Custom shortcuts are listed under Script Shortcuts. Local palette/overview shortcuts retain defaults.
- AeroSpace login startup is disabled; its JankyBorders hook is kept for manual AeroSpace launches. OmniWM offers its own startup and border settings.

## Activation and verification

Quit AeroSpace before enabling OmniWM, so both apps do not register the same shortcuts and manage the same windows. Open OmniWM, complete its permissions/setup, and start it. Check the status menu for configuration issues and Settings → Keyboard Shortcuts → Script Shortcuts for the bindings.

The migration targets OmniWM 0.9.6. Run `./scripts/apply-omniwm.sh` from the repo root to apply it without touching other dotfiles.

References: [configuration](https://omniwm.app/config/configuration/), [settings](https://omniwm.app/config/settings-reference/), [commands](https://omniwm.app/reference/cli/commands/).

In Niri, a sideways move from a stack first extracts the window into its own column. Repeat toward the adjacent target column to insert it. Up/down reorders windows within a stack on a landscape display.
