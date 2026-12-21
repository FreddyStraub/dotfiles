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

-- With exactly two displays, send the active workspace to the other one.
bind("Control+Option+Command+Tab", function(ctx)
    local monitors = ctx.monitors
    local workspaces = ctx.workspaces
    if not monitors or #monitors ~= 2 or not workspaces or not ctx.workspace then return end

    for _, workspace in workspaces do
        if workspace.name == ctx.workspace and workspace.monitor then
            local first, second = monitors[1], monitors[2]
            if workspace.monitor ~= first.id and workspace.monitor ~= second.id then return end
            local from, to = first.frame, second.frame
            if workspace.monitor == second.id then from, to = to, from end
            if not from or not to then return end

            local dx = (to.x + to.width / 2) - (from.x + from.width / 2)
            local dy = (to.y + to.height / 2) - (from.y + from.height / 2)
            local horizontalGap = math.max(to.x - (from.x + from.width), from.x - (to.x + to.width))
            local verticalGap = math.max(to.y - (from.y + from.height), from.y - (to.y + to.height))
            if dx == 0 and dy == 0 then return end
            local target = { id = workspace.id }
            local options = { force = true }
            if horizontalGap >= verticalGap and dx ~= 0 then
                omniwm.dispatch("workspace", "move-to-monitor", target, dx > 0 and "right" or "left", options)
            elseif dy ~= 0 then
                omniwm.dispatch("workspace", "move-to-monitor", target, dy > 0 and "up" or "down", options)
            end
            return
        end
    end
end, { reads = { "monitors", "workspaces" } })

-- Intentionally unmapped; see MIGRATION.md:
-- Control+Option+Command+Backspace: flatten-workspace-tree.
-- Control+Option+Command+R: reload-config (OmniWM reloads on save).
