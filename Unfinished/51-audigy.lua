-- To be placed in /etc/wireplumber/main.lua.d directory, if it doesn't exist you must create one.

table.insert(alsa_monitor.rules, {
    matches = {
        { { "device.name", "matches", "alsa_card.pci-0000_0a_02.0*" } },
    },
    apply_properties = {
        ["device.profile"] = "pro-audio",
    },
})

table.insert(alsa_monitor.rules, {
    matches = {
        { { "node.name", "matches", "alsa_output.pci-0000_0a_02.0*pro-*" } },
    },
    apply_properties = {
        ["priority.session"] = 2000,
    },
})
