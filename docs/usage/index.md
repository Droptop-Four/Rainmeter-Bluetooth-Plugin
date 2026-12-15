---
description: How to use the Bluetooth plugin in a skin.
---

# Usage

!!! note

    Since this plugin is still a WIP, the usage is subject to change.

At every update, the plugin scans for Bluetooth devices and updates its list of available devices. The list is stored in a formatted string, which you read with the `AvailableDevices()` section variable.

Every device is separated by `;`, and every item of a device by `|`:

```plaintext title="Device format"
device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]|major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1];
```

This is an example of how to use the plugin in a skin:

```ini title="Skin" linenums="1"
[Bluetooth]
Measure=Plugin
Plugin=Bluetooth
UpdateAction=[!CommandMeasure LuaScript "Refresh()"]
UpdateDivider=30    ; Keep a relatively high value, to avoid spamming the plugin with update requests that cannot terminate

[LuaScript]
Measure=Script
ScriptFile=Example.lua
UpdateDivider=-1
```

```lua title="Example.lua" linenums="1"
function Refresh()
    local DevicesString = SKIN:ReplaceVariables('[&Bluetooth:AvailableDevices()]')
    -- DevicesString = Formatted string of all devices
    -- ("device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]|major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1];")

    -- Do something with the devices list
    -- See example skin for an example
end
```

For a complete example, check out the [example skin](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin/tree/main/BluetoothExampleSkin).

## Reference

- [Options](options.md): the measure options (`Role`, `UpdateAction`, `OutputFile`, `ThumbnailsFolder`).
- [Section variables](section-variables.md): `BluetoothStatus()` and `AvailableDevices()`, with the device properties.
- [Bangs](bangs.md): the `!CommandMeasure` commands.
