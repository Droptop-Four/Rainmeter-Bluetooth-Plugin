---
description: Documentation for the Bluetooth plugin for Rainmeter.
---

# Bluetooth plugin for Rainmeter

`Bluetooth.dll` lets a Rainmeter skin turn the Bluetooth adapter on and off and list the Bluetooth devices around, with their connection state, category and battery level.

[Install](installation.md){ .md-button .md-button--primary }
[Usage](usage/index.md){ .md-button }

!!! info "Work in progress"

    This plugin is still a WIP and doesn't include all the features that could be useful to have. See the [features](#features) below, and [contributing](#contributing) if you want to help.

## Features

These are the features we'd like to have in a Bluetooth plugin:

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

### Device properties

These are the properties returned for every device (see [Device properties](usage/section-variables.md#device-properties)):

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

## Contributing

If you want to help, fork the [repository](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin), make your changes and open a pull request. Any help is appreciated!

If you want to suggest a feature or report a bug, please open an issue.

## License

This project is licensed under the GPL-3.0 License. See the [LICENSE](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin/blob/main/LICENSE) file for details.
