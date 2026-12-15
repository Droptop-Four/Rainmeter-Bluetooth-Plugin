---
description: Possible options that can be used in the plugin measure.
---

# Options

## Role

The role of operations the plugin performs when its measure is updated.

=== "Role=0"

    !!! info

        This is the default `Role`.

    **Description:** `Get/Update the Bluetooth status and Bluetooth devices`

    **Plugin measure:** `Returns 0`

    **Available bangs:**

    - [UpdateBluetoothStatus](bangs.md#updatebluetoothstatus)
    - [DisableBluetooth](bangs.md#disablebluetooth)
    - [EnableBluetooth](bangs.md#enablebluetooth)
    - [ToggleBluetooth](bangs.md#togglebluetooth)
    - [UpdateDevices](bangs.md#updatedevices)

=== "Role=1"

    **Description:** `Get/Update the Bluetooth status`

    **Plugin measure:** `Returns the Bluetooth status`

    **Available bangs:**

    - [DisableBluetooth](bangs.md#disablebluetooth)
    - [EnableBluetooth](bangs.md#enablebluetooth)
    - [ToggleBluetooth](bangs.md#togglebluetooth)
    - [UpdateBluetoothStatus](bangs.md#updatebluetoothstatus)

=== "Role=2"

    **Description:** `Get/Update the Bluetooth devices`

    **Plugin measure:** `Returns 0`

    **Available bangs:**

    - [UpdateDevices](bangs.md#updatedevices)

```ini title="Example" linenums="1"
[BluetoothMeasure]
Measure=Plugin
Plugin=Bluetooth
Role=0
```

## UpdateAction

The list of bangs to execute when the measure is updated.

```ini title="Example" linenums="1"
[BluetoothMeasure]
Measure=Plugin
Plugin=Bluetooth
UpdateAction=[!Log "Bang1" Debug][!Log "Bang2" Debug]
UpdateDivider=30
```

## OutputFile

The path of a file to save the devices list to.

The file has this structure:

```plaintext title="@Resources/output.txt" linenums="1"
device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]|major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1]
device_name|device_address|device_id|connected[0,1]|paired[0,1]|can_pair[0,1]|major_category|minor_category|has_battery_level[0,1]|battery|is_ble[0,1]
...
```

```ini title="Example" linenums="1"
[BluetoothMeasure]
Measure=Plugin
Plugin=Bluetooth
OutputFile=#CURRENTPATH#\Devices.txt
UpdateDivider=30
```

This example saves the list of devices in `#CURRENTPATH#\Devices.txt`.

## ThumbnailsFolder

The path of the folder to save the devices thumbnails to. The folder is created if it doesn't exist.

The thumbnails are managed by Windows, and are a visual representation of the [major category](section-variables.md#major-category) or, if present, of the [minor category](section-variables.md#minor-category) of the device.

```ini title="Example"
[BluetoothDevicesMeasure]
Measure=Plugin
Plugin=Bluetooth
ThumbnailsFolder=#CURRENTPATH#\img
UpdateDivider=30
```

This example saves the images in the folder `#CURRENTPATH#\img`.

A couple of examples of thumbnails:

- mouse: ![Mouse thumbnail](../assets/Device4_thumbnail.jpg){ height="32" }
- phone: ![Phone thumbnail](../assets/Device1_thumbnail.jpg){ height="32" }
- speaker: ![Speaker thumbnail](../assets/Device3_thumbnail.jpg){ height="32" }
