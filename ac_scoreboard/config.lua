-----------------------------------------------------------------
-- Visit https://docs.acscripts.dev/scoreboard for documentation
-----------------------------------------------------------------

return {
    settings = {
        title = {
            text = 'Underground Scoreboard',
            logo = 'https://cdn.discordapp.com/attachments/1462213213121675425/1472242479473623212/logo.png?ex=6991dc28&is=69908aa8&hm=03ac4f459bc10e2a297858e30bad9ccc32428afa65c5296092d8b94520fff72b&',
        },

        side = 'right',

        showOverlay = false,

        closeOnEscape = true,

        closeOnOutsideClick = true,

        uppercaseNames = true,

        highlightEmptyGroups = true,

        compactPlayers = false,

        compactGroups = false,

        playerColumns = 1,

        groupColumns = 1,
    },

    visibleSections = {
        groups = true,
        groupCount = true,
        players = true,
        playerNames = true,
        playerIds = true,
        statusIndicators = true,
        footer = true,
    },

    -- Command name for opening the scoreboard
    commandName = 'scoreboard',

    -- Default keybind for the '/scoreboard' command
    commandKey = 'DELETE',

    -- Whether to include off-duty players in group count (if not defined in the group row itself)
    includeOffDuty = false,

    -- Group list shown in the scoreboard
    groups = {
        {
            label = 'Police',
            groups = {'police', 'sheriff'},
            includeOffDuty = false,
            icon = 'ic:round-local-police',
        },
        {
            label = 'EMS',
            groups = {'ambulance'},
            includeOffDuty = false,
        },
        {
            label = 'Mechanics',
            groups = {'lsc', 'bennys', 'hayes'},
            includeOffDuty = true,
            icon = 'mdi:wrench',
        },
        {
            label = 'Taxi',
            groups = {'taxi'},
        },
    },

    -- Status indicators shown in the scoreboard
    statusIndicators = {
        {
            id = 'house_robbery',
            label = 'House robbery',
            icon = 'mdi:house',
            defaultState = true,
        },
        {
            id = 'store_robbery',
            label = 'Store robbery',
            icon = 'mdi:store',
            defaultState = false,
        },
        {
            id = 'bank_robbery',
            label = 'Bank robbery',
            icon = 'mdi:bank',
            groupTrigger = {
                groups = {'police', 'sheriff'},
                minimumCount = 12,
                includeOffDuty = true,
            },
        },
    },
}
