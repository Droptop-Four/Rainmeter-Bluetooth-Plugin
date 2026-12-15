# Bluetooth Plugin for Rainmeter

> [!WARNING]
> This plugin is still a WIP (Work In Progress) and it doesn't include all the features that could be useful to have. If you want to see planned features, please check the [Features](#features) section. If you want to help, please check the [Contributing](#contributing) section.

## Installation

Download the latest example rmskin from the [releases](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin/releases) page and install it: the plugin will be in the package.

Else, you can download the zip package from the latest [release](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin/releases) and extract the dll that corresponds to the Windows architecture you are using (x32 or x64) to `%appdata%\Rainmeter\Plugins`.

### Minimum requirements

- Windows 10

## Documentation

Head over to [https://droptop-four.github.io/Rainmeter-Bluetooth-Plugin](https://droptop-four.github.io/Rainmeter-Bluetooth-Plugin) to read the full documentation.

## Basic Usage

> [!NOTE]
> Since this plugin is still a WIP, the usage is subject to change.

The plugin at every update, is going to scan for Bluetooth devices, and update the list of available devices. The plugin is going to store the list of devices in a formatted string, that can be accessed using the `AvailableDevices()` function.

The formatted string is going to be in the following format:

```plaintext
device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1];
```

This is an example of how you can use the plugin in a skin:

```ini
[Bluetooth]
Measure=Plugin
Plugin=Bluetooth
DevicesUpdatedAction=[!CommandMeasure LuaScript "Refresh()"]
UpdateDivider=30    ; Keep a relatively high value, to avoid spamming the plugin with update requests that cannot terminate

[LuaScript]
Measure=Script
ScriptFile=Example.lua
UpdateDivider=-1
```

```lua
function Refresh()
    local DevicesString = SKIN:ReplaceVariables('[&BluetoothMeasure:AvailableDevices()]')
    -- DevicesString = Formatted string of all devices
    -- ("device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1];")

    -- Do something with the devices list
    -- See example skin for an example
end
```

For a complete example, check out the [example skin](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin/tree/main/BluetoothExampleSkin).

## Features

Those are the features we'd like to implement/have in a bluetooth plugin:

- [x] Enable/Disable/Toggle Bluetooth adapter
- [x] List Bluetooth devices
- [ ] Discover Bluetooth devices
- [x] Return the Bluetooth status
- [x] List BluetoothLE devices
- [ ] Discover BluetoothLE devices
- [ ] Connect to devices
- [ ] Disconnect devices
- [ ] Pair devices
- [ ] Unpair devices
- [x] Get device thumbnail

### Device Properties

Those are the returned properties for every device:

- [x] Name
- [x] Address
- [x] Id
- [x] Connected
- [x] Paired
- [x] Can Pair
- [x] Major Category
- [x] Minor Category
- [x] Has Battery Level
- [x] Battery (it's possible that some devices' battery is not displayed)
- [x] Is Bluetooth LE
- [ ] Signal strength

To know more about those properties, read the [docs](https://droptop-four.github.io/Rainmeter-Bluetooth-Plugin/section-variables#device-properties).

## Contributing

If you want to help you are encouraged to fork the repo and do your changes, then open a pull request! **Any help is appreciated!**

If you want to suggest a feature or report a bug, please open an issue!

### Building from source

To build the plugin from source you need the MSVC v143 build tools: Visual Studio 2022 with the "Desktop development with C++" workload, or Visual Studio 2026 with the "MSVC v143 - VS 2022 C++ x64/x86 build tools" individual component.

You can then use the script `Scripts\build.ps1` to build the plugin, passing the solution and the new version:

```powershell
.\Scripts\build.ps1 .\BluetoothPlugin.sln 0.1.0.9
```

The script:

- writes the version into `src\BluetoothPlugin.rc`;
- builds the x86 and x64 versions of the plugin into `build\Release\32-bit` and `build\Release\64-bit`;
- creates `build\RainmeterBluetoothPlugin_<version>_x86_x64_dll.zip` with both DLLs;
- creates `build\BluetoothExampleSkin_<version>.rmskin`, the example skin package with both DLLs and the version set in the skin metadata.

Options:

- `-NoZip` (or `--no-zip`): skip the DLL zip (the `.rmskin` is still created).
- `-Fast` (or `-F`, `--fast`): build only x64 and skip both the zip and the `.rmskin`, for quick local testing.

## License

This project is licensed under the GPL-3.0 License - see the [LICENSE](LICENSE) file for details.
