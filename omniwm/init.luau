--!strict
-- AeroSpace shortcuts translated for OmniWM 0.9.6.
-- Spell modifiers out: your Hyper excludes Shift.
local bind = omniwm.keymap.set
local cmd = omniwm.cmd

-- Focus navigation.
bind("Control+Option+Command+H", cmd.focus("left"))
bind("Control+Option+Command+J", cmd.focus("down"))
bind("Control+Option+Command+K", cmd.focus("up"))
bind("Control+Option+Command+L", cmd.focus("right"))

-- Move the focused window: reorder, stack, or extract depending on layout.
bind("Shift+Command+H", cmd.move("left"))
bind("Shift+Command+J", cmd.move("down"))
bind("Shift+Command+K", cmd.move("up"))
bind("Shift+Command+L", cmd.move("right"))

-- AeroSpace join shortcuts: stack in Niri, join/extract tabs in Dwindle.
bind("Shift+Command+Left Arrow", cmd.move("left"))
bind("Shift+Command+Down Arrow", cmd.move("down"))
bind("Shift+Command+Up Arrow", cmd.move("up"))
bind("Shift+Command+Right Arrow", cmd.move("right"))

-- Accordion equivalent in Niri: toggle tabs for the focused column.
bind("Control+Option+Command+T", cmd.toggleColumnTabbed())

-- Smart resizing uses OmniWM's step, rather than AeroSpace's 50 pixels.
bind("Control+Option+Command+Left Arrow", cmd.resizeFocused("shrink"))
bind("Control+Option+Command+Right Arrow", cmd.resizeFocused("grow"))
bind("Control+Option+Command+B", cmd.balanceSizes())

-- Toggle the active workspace between Niri and Dwindle.
bind("Control+Option+Command+A", cmd.toggleWorkspaceLayout())
-- AeroSpace's actual `fullscreen` command is WM fullscreen, despite its comment.
bind("Control+Option+Shift+Command+F", cmd.toggleFullscreen())
bind("Control+Option+Command+F", cmd.toggleFocusedWindowFloating())
bind("Control+Option+Command+Q", cmd.closeFocusedWindow())

-- Quick terminal and first scratchpad slot.
bind("Control+Option+Command+C", cmd.toggleQuakeTerminal())
bind("Control+Option+Command+S", cmd.scratchpad("toggle", 1))
bind("Control+Option+Shift+Command+S", cmd.scratchpad("assign", 1))

-- Workspace overview.
bind("Control+Option+Command+O", cmd.toggleOverview())

-- Numeric workspaces. Move shortcuts do not also switch workspace.
bind("Control+Option+Command+1", cmd.switchWorkspace(1))
bind("Control+Option+Command+2", cmd.switchWorkspace(2))
bind("Control+Option+Command+3", cmd.switchWorkspace(3))
bind("Control+Option+Command+4", cmd.switchWorkspace(4))
bind("Control+Option+Command+5", cmd.switchWorkspace(5))
bind("Control+Option+Command+6", cmd.switchWorkspace(6))
bind("Control+Option+Shift+Command+1", cmd.moveToWorkspace(1))
bind("Control+Option+Shift+Command+2", cmd.moveToWorkspace(2))
bind("Control+Option+Shift+Command+3", cmd.moveToWorkspace(3))
bind("Control+Option+Shift+Command+4", cmd.moveToWorkspace(4))
bind("Control+Option+Shift+Command+5", cmd.moveToWorkspace(5))
bind("Control+Option+Shift+Command+6", cmd.moveToWorkspace(6))

-- Named workspaces use numeric IDs with display labels in settings.luau.
bind("Control+Option+Command+Space", cmd.switchWorkspace(7))
bind("Control+Option+Command+P", cmd.switchWorkspace(8))
bind("Control+Option+Shift+Command+Space", cmd.moveToWorkspace(7))
bind("Control+Option+Shift+Command+P", cmd.moveToWorkspace(8))

-- Intentionally unmapped; see MIGRATION.md:
-- Control+Option+Command+Backspace: flatten-workspace-tree.
-- Control+Option+Command+R: reload-config (OmniWM reloads on save).
-- Control+Option+Command+Tab: move workspace to next monitor with wraparound.
