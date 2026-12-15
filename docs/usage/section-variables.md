---
description: Possible section variables that can be used.
---

# Section variables

## `[&BluetoothMeasure:BluetoothStatus()]` { #bluetoothstatus }

Returns the status of the Bluetooth adapter:

- `0` if the Bluetooth adapter is **off**
- `1` if the Bluetooth adapter is **on**

## `[&BluetoothMeasure:AvailableDevices()]` { #availabledevices }

Returns the list of devices as a formatted string.

Every device is separated by `;`, and every item of a device is separated by `|`.

It's useful, for example, in a Lua script as in the [example skin](https://github.com/Droptop-Four/Rainmeter-Bluetooth-Plugin/tree/main/BluetoothExampleSkin).

### Device properties

```plaintext
device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]|major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1];
```

#### Device name

The name of the device.

#### Device address

The address of the device. At the moment it is not used for anything; in the future it could be used for pairing/unpairing or connection/disconnection operations.

#### Device Id

The id of the device. At the moment it is not used for anything; in the future it could be used for pairing/unpairing or connection/disconnection operations.

#### Connected

Whether the device is connected.

#### Paired

Whether the device is paired.

#### Can Pair

Whether it's possible to pair the device.

#### Major Category

The major category of the device. Can be useful to change the appearance of the device.

- For Bluetooth Classic devices: [learn.microsoft.com](https://learn.microsoft.com/en-us/uwp/api/windows.devices.bluetooth.bluetoothmajorclass?view=winrt-26100#fields)
- For Bluetooth LE devices: [learn.microsoft.com](https://learn.microsoft.com/en-us/uwp/api/windows.devices.bluetooth.bluetoothleappearancecategories?view=winrt-26100#properties)

#### Minor Category

The minor category of the device. Can be useful to change the appearance of the device.

- For Bluetooth Classic devices: [learn.microsoft.com](https://learn.microsoft.com/en-us/uwp/api/windows.devices.bluetooth.bluetoothminorclass?view=winrt-26100#fields)
- For Bluetooth LE devices: [learn.microsoft.com](https://learn.microsoft.com/en-us/uwp/api/windows.devices.bluetooth.bluetoothleappearancesubcategories?view=winrt-26100#properties)

#### Has Battery Level

Whether the plugin was able to obtain the battery level of the device.

#### Battery

The battery percentage of the device, if present. It's possible that some devices' battery is not displayed.

#### Is BLE

Whether the device has Bluetooth Low Energy capabilities.
