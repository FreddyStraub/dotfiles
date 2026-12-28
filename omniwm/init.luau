--!strict
-- AeroSpace shortcuts translated for OmniWM 0.9.6.
-- Spell modifiers out: your Hyper excludes Shift.
local bind = omniwm.keymap.set
local cmd = omniwm.cmd

-- Scratchpad rows can retain a frame even while parked. Consult the slot's
-- visibility as well as the window row before targeting a scratchpad.
local function visibleScratchpad(ctx, window)
    local bar = ctx.workspaceBar
    if not bar or (ctx.truncated and ctx.truncated.workspaceBar) then return false end
    for _, display in ipairs(bar.displays) do
        if display.id == window.monitor then
            for _, slot in ipairs(display.scratchpads) do
                if window.scratchpadSlot == slot.index then
                    return slot.visible == true
                end
                for _, app in ipairs(slot.windows) do
                    for _, member in ipairs(app.windows) do
                        if member.id == window.id then return slot.visible == true end
                    end
                end
            end
        end
    end
    return false
end

-- Include visible floating windows in spatial focus without replacing the tiled
-- engine's tab, scrolling, or monitor-edge behavior for normal tiled navigation.
local function bindFocus(key, direction, axisX, axisY)
    -- Flex command dispatch captures the previously focused window. During
    -- rapid cycling it can reject an otherwise valid native directional focus
    -- as stale. IPC resolves that focus against OmniWM's live state instead.
    local function focusLive()
        omniwm.launch({ "/Applications/OmniWM.app/Contents/MacOS/omniwmctl", "command", "focus", direction })
    end
    bind("Control+Option+Command+" .. key, function(ctx)
        local windows = ctx.workspaceWindows
        if not windows or not ctx.windowId or (ctx.truncated and ctx.truncated.workspaceWindows) then
            focusLive()
            return
        end
        local source = nil
        local origin = nil
        for _, window in ipairs(windows) do
            if window.id == ctx.windowId then source, origin = window, window.frame; break end
        end
        if not source or not origin then focusLive(); return end

        local nearest, nearestScore, centered = nil, math.huge, nil
        for _, window in ipairs(windows) do
            local frame = window.frame
            if window.id ~= source.id and frame and window.visible ~= false and not window.hiddenReason
                and not window.minimized and not window.appHidden and window.monitor == source.monitor
                and (not window.scratchpad and not window.scratchpadSlot or visibleScratchpad(ctx, window)) then
                local dx = frame.x + frame.width / 2 - origin.x - origin.width / 2
                local dy = frame.y + frame.height / 2 - origin.y - origin.height / 2
                local forward = dx * axisX + dy * axisY
                local across = math.abs(dx * axisY - dy * axisX)
                local score = forward + 2 * across
                if forward > 1 and score < nearestScore then
                    nearest, nearestScore = window, score
                elseif math.abs(forward) <= 1 and across <= 1 and window.floating ~= source.floating then
                    centered = window
                end
            end
        end
        local target = nearest or centered
        if target and (source.floating or target.floating) then
            omniwm.dispatch("window", "focus", target.id)
        else
            focusLive()
        end
    end, { reads = { "workspaceWindows", "frames", "details", "workspaceBar" } })
end

bindFocus("H", "left", -1, 0)
bindFocus("J", "down", 0, -1)
bindFocus("K", "up", 0, 1)
bindFocus("L", "right", 1, 0)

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
end, { reads = { "monitors", "workspaces", "frames" } })

-- Intentionally unmapped; see MIGRATION.md:
-- Control+Option+Command+Backspace: flatten-workspace-tree.
-- Control+Option+Command+R: reload-config (OmniWM reloads on save).
