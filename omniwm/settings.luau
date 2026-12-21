--!strict
-- Migrated from ../aerospace/aerospace.toml for OmniWM 0.9.6.
-- Custom bindings live in init.luau. See MIGRATION.md for differences.
local settings: OmniWMSettings = {
    general = {
        hotkeysEnabled = true,
        ipcEnabled = true,
        hyperKeyModifiers = "Control+Option+Command",
        defaultLayoutType = "dwindle",
        systemHyperTrigger = "Caps Lock",
        animationsEnabled = true,
        focusBorderFadeIn = false,
        restoreReopenedAppWindows = true,
    },
    -- Avoid also enabling OmniWM's unrelated default global shortcuts.
    hotkeys = {
        { id = "moveWorkspaceToMonitor.left", binding = "Hyper+Shift+Left Arrow" },
        { id = "moveWorkspaceToMonitor.right", binding = "Hyper+Shift+Right Arrow" },
        { id = "moveWorkspaceToMonitor.up", binding = "Hyper+Shift+Up Arrow" },
        { id = "moveWorkspaceToMonitor.down", binding = "Hyper+Shift+Down Arrow" },
        { id = "undo", binding = "Hyper+Z" },
    },
    niri = { moveWindowStacksIntoColumn = true },
    gaps = {
        size = 12,
        outer = { left = 16, right = 16, top = 8, bottom = 16 },
        fullscreenUsesOuterGaps = true,
    },
    workspaces = {
        { id = "C504A540-F338-4911-9620-25489C87EB01", name = "1", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "C504A540-F338-4911-9620-25489C87EB02", name = "2", layoutType = "dwindle", monitorAssignment = { type = "secondary" } },
        { id = "C504A540-F338-4911-9620-25489C87EB03", name = "3", layoutType = "default", monitorAssignment = { type = "tertiary" } },
        { id = "C504A540-F338-4911-9620-25489C87EB04", name = "4", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "C504A540-F338-4911-9620-25489C87EB05", name = "5", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "C504A540-F338-4911-9620-25489C87EB06", name = "6", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "C504A540-F338-4911-9620-25489C87EB07", name = "7", displayName = "Agent", layoutType = "default", monitorAssignment = { type = "main" } },
        { id = "C504A540-F338-4911-9620-25489C87EB08", name = "8", displayName = "Present", layoutType = "default", monitorAssignment = { type = "main" } },
    },
    borders = {
        color = {
            blue = 1,
            green = 1,
            red = 1,
        },
        width = 2.5,
        aboveWindows = false,
        inactiveWindowDimming = {
            enabled = false,
            strength = 0.05,
        },
        enabled = true,
        glow = {
            enabled = false,
            opacity = 0.6,
            radius = 8,
        },
    },
    focus = {
        crossesMonitorAtEdge = true,
        moveCrossesMonitorAtEdge = true,
    },
    workspaceBar = {
        enabled = false,
    },
    dwindle = {
        smartSplit = false,
    },
    appearance = {
        tabRailAppIcons = true,
        tabRailMode = "overlay",
    },
    quakeTerminal = {
        provider = "ghostty",
        widthPercent = 40,
        backgroundEffect = "standardBlur",
        opacity = 1,
        monitorMode = "mouseCursor",
        backgroundBlurRadius = 0,
    },
    appTheming = {
        terminalColors = "palette",
    },
    statusBar = {
        enabled = true,
        showLayout = true,
        showWorkspaceName = true,
        pillStyle = true,
        showAllMonitors = true,
        showStateBadges = false,
        useWorkspaceId = false,
        showAppNames = false,
        showIcon = false,
    },
    windowSwitcher = {
        enabled = true,
        order = "lastUsed",
        showFooter = true,
    },
    gestures = {
        workspaceSwipeEnabled = true,
    },
}
return settings
