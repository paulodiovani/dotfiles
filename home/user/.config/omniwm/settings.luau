--!strict
local settings: OmniWMSettings = {
    appRules = {
        {
            bundleId = "com.apple.systempreferences",
            id = "FA641DC8-2637-4AB2-8C2E-DAB480B0F688",
            initialContainerPrimarySpan = 0.3333333333333333,
            layout = "tile",
        },
        -- Tile the Slack huddle window, whose AX title is "- <workspace> - Slack"
        {
            bundleId = "com.tinyspeck.slackmacgap",
            id = "C6604EE5-0890-42D5-810C-31020922FABA",
            layout = "tile",
            titleRegex = "^- ",
        },
    },
    borders = {
        -- #58595c, same as the niri border
        color = {
            alpha = 1,
            blue = 0.361,
            green = 0.349,
            red = 0.345,
        },
        enabled = true,
        width = 1,
    },
    focus = {
        crossesMonitorAtEdge = true,
        followsMouse = true,
        followsMouseOnlyFullyVisible = true,
        followsWindowToMonitor = true,
        moveCrossesMonitorAtEdge = true,
        moveMouseToFocusedWindow = true,
    },
    gaps = {
        size = 0,
    },
    general = {
        ipcEnabled = true,
    },
    gestures = {
        invertDirection = false,
        mouseResizeModifier = "command",
    },
    hotkeys = {
        {
            binding = "Option+1",
            id = "switchWorkspace.0",
        },
        {
            binding = "Option+Shift+1",
            id = "moveToWorkspace.0",
        },
        {
            binding = "Option+2",
            id = "switchWorkspace.1",
        },
        {
            binding = "Option+Shift+2",
            id = "moveToWorkspace.1",
        },
        {
            binding = "Option+3",
            id = "switchWorkspace.2",
        },
        {
            binding = "Option+Shift+3",
            id = "moveToWorkspace.2",
        },
        {
            binding = "Option+4",
            id = "switchWorkspace.3",
        },
        {
            binding = "Option+Shift+4",
            id = "moveToWorkspace.3",
        },
        {
            binding = "Option+5",
            id = "switchWorkspace.4",
        },
        {
            binding = "Option+Shift+5",
            id = "moveToWorkspace.4",
        },
        {
            binding = "Option+6",
            id = "switchWorkspace.5",
        },
        {
            binding = "Option+Shift+6",
            id = "moveToWorkspace.5",
        },
        {
            binding = "Option+7",
            id = "switchWorkspace.6",
        },
        {
            binding = "Option+Shift+7",
            id = "moveToWorkspace.6",
        },
        {
            binding = "Option+8",
            id = "switchWorkspace.7",
        },
        {
            binding = "Option+Shift+8",
            id = "moveToWorkspace.7",
        },
        {
            binding = "Option+9",
            id = "switchWorkspace.8",
        },
        {
            binding = "Option+Shift+9",
            id = "moveToWorkspace.8",
        },
        {
            binding = "Control+Option+Tab",
            id = "workspaceBackAndForth",
        },
        {
            binding = "Control+Option+Down Arrow",
            id = "switchWorkspace.next",
        },
        {
            binding = "Control+Option+Up Arrow",
            id = "switchWorkspace.previous",
        },
        {
            binding = "Command+Left Arrow",
            id = "focus.left",
        },
        {
            binding = "Command+Down Arrow",
            id = "focus.down",
        },
        {
            binding = "Command+Up Arrow",
            id = "focus.up",
        },
        {
            binding = "Command+Right Arrow",
            id = "focus.right",
        },
        {
            binding = "Option+Tab",
            id = "focusPrevious",
        },
        {
            binding = "Control+Shift+Command+Up Arrow",
            id = "moveWindowToWorkspaceUp",
        },
        {
            binding = "Control+Shift+Command+Down Arrow",
            id = "moveWindowToWorkspaceDown",
        },
        {
            binding = "Control+Option+Shift+Page Up",
            id = "moveColumnToWorkspaceUp",
        },
        {
            binding = "Control+Option+Shift+Page Down",
            id = "moveColumnToWorkspaceDown",
        },
        {
            binding = "Shift+Command+Left Arrow",
            id = "move.left",
        },
        {
            binding = "Shift+Command+Down Arrow",
            id = "move.down",
        },
        {
            binding = "Shift+Command+Up Arrow",
            id = "move.up",
        },
        {
            binding = "Shift+Command+Right Arrow",
            id = "move.right",
        },
        {
            binding = "Command+Grave",
            id = "focusMonitorNext",
        },
        {
            binding = "Control+Option+Left Arrow",
            id = "focusMonitorPrevious",
        },
        {
            binding = "Control+Command+Grave",
            id = "focusMonitorLast",
        },
        {
            binding = "Control+Option+Shift+Left Arrow",
            id = "moveWorkspaceToMonitor.left",
        },
        {
            binding = "Control+Option+Shift+Right Arrow",
            id = "moveWorkspaceToMonitor.right",
        },
        {
            binding = "Option+Shift+F",
            id = "toggleFullscreen",
        },
        {
            binding = "Control+Option+Home",
            id = "moveColumnToFirst",
        },
        {
            binding = "Control+Option+End",
            id = "moveColumnToLast",
        },
        {
            binding = "Option+Shift+T",
            id = "toggleColumnTabbed",
        },
        {
            binding = "Command+Home",
            id = "focusColumnFirst",
        },
        {
            binding = "Command+End",
            id = "focusColumnLast",
        },
        {
            binding = "Command+1",
            id = "focusColumn.0",
        },
        {
            binding = "Command+2",
            id = "focusColumn.1",
        },
        {
            binding = "Command+3",
            id = "focusColumn.2",
        },
        {
            binding = "Command+4",
            id = "focusColumn.3",
        },
        {
            binding = "Command+5",
            id = "focusColumn.4",
        },
        {
            binding = "Command+6",
            id = "focusColumn.5",
        },
        {
            binding = "Command+7",
            id = "focusColumn.6",
        },
        {
            binding = "Command+8",
            id = "focusColumn.7",
        },
        {
            binding = "Command+9",
            id = "focusColumn.8",
        },
        {
            binding = "Shift+Command+1",
            id = "moveColumnToIndex.1",
        },
        {
            binding = "Shift+Command+2",
            id = "moveColumnToIndex.2",
        },
        {
            binding = "Shift+Command+3",
            id = "moveColumnToIndex.3",
        },
        {
            binding = "Shift+Command+4",
            id = "moveColumnToIndex.4",
        },
        {
            binding = "Shift+Command+5",
            id = "moveColumnToIndex.5",
        },
        {
            binding = "Shift+Command+6",
            id = "moveColumnToIndex.6",
        },
        {
            binding = "Shift+Command+7",
            id = "moveColumnToIndex.7",
        },
        {
            binding = "Shift+Command+8",
            id = "moveColumnToIndex.8",
        },
        {
            binding = "Shift+Command+9",
            id = "moveColumnToIndex.9",
        },
        {
            binding = "Command+Period",
            id = "cycleSizeForward",
        },
        {
            binding = "Command+Comma",
            id = "cycleSizeBackward",
        },
        {
            binding = "Shift+Command+F",
            id = "toggleContainerFullPrimarySpan",
        },
        {
            binding = "Control+Option+F",
            id = "expandContainerToAvailablePrimarySpan",
        },
        {
            binding = "Control+Command+R",
            id = "resetWindowSecondarySpan",
        },
        {
            binding = "Shift+Command+Minus",
            id = "resizeContainerPrimarySpan.shrink",
        },
        {
            binding = "Shift+Command+Equal",
            id = "resizeContainerPrimarySpan.grow",
        },
        {
            binding = "Control+Command+Minus",
            id = "resizeWindowSecondarySpan.shrink",
        },
        {
            binding = "Control+Command+Equal",
            id = "resizeWindowSecondarySpan.grow",
        },
        {
            binding = "Shift+Command+B",
            id = "balanceSizes",
        },
        {
            binding = "Control+Option+Space",
            id = "openCommandPalette",
        },
        {
            binding = "Option+Shift+R",
            id = "raiseAllFloatingWindows",
        },
        {
            binding = "Shift+Command+Space",
            id = "toggleFocusedWindowFloating",
        },
        {
            binding = "Shift+Command+Q",
            id = "closeFocusedWindow",
        },
        {
            binding = "Control+Option+M",
            id = "openMenuAnywhere",
        },
        {
            binding = "Control+Escape",
            id = "toggleQuakeTerminal",
        },
        {
            binding = "Option+Shift+L",
            id = "toggleWorkspaceLayout",
        },
        {
            binding = "Shift+Command+O",
            id = "toggleOverview",
        },
    },
    monitors = {
        ranking = {
            {
                displayUUID = "F899F1F3-208F-4654-8100-E1A5609DBDA2",
                name = "LF24T35",
            },
            {
                displayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
                name = "Built-in Retina Display",
            },
        },
    },
    niri = {
        containerPrimarySpanPresets = {
            0.3333333333333333,
            0.5,
            0.6666666666666666,
            1,
        },
        defaultContainerPrimarySpan = 1,
    },
    quakeTerminal = {
        animationDuration = 0,
        heightPercent = 40,
        opacity = 0.95,
        position = "top",
        widthPercent = 100,
    },
    routing = {
        arrangements = {
            {
                id = "725A70D9-3C85-4778-B573-94B7FD6505FB",
                monitors = {
                    {
                        gridColumn = 0,
                        gridRow = 0,
                        monitorDisplayUUID = "37D8832A-2D66-02CA-B9F7-8F30A301B230",
                        monitorName = "Built-in Retina Display",
                    },
                    {
                        gridColumn = 1,
                        gridRow = 0,
                        monitorDisplayUUID = "F899F1F3-208F-4654-8100-E1A5609DBDA2",
                        monitorName = "LF24T35",
                    },
                },
            },
        },
        mode = "custom",
    },
    windowSwitcher = {
        enabled = true,
    },
    workspaceBar = {
        hideEmptyWorkspaces = true,
        notchMode = "rightOfNotch",
        showLabels = false,
    },
}
return settings
