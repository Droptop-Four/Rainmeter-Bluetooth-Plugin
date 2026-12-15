---
description: Possible bangs that can be used.
---

# Bangs

## UpdateBluetoothStatus

Manually updates the status of the Bluetooth adapter. The status can be read with [`[&BluetoothMeasure:BluetoothStatus()]`](section-variables.md#bluetoothstatus).

!!! warning

    Available if the [Role](options.md#role) is set to `1` or `0`.

```ini title="Example bang"
[!CommandMeasure "BluetoothMeasure" "UpdateBluetoothStatus"]
```

## DisableBluetooth

Disables the Bluetooth adapter.

!!! warning

    Available if the [Role](options.md#role) is set to `1` or `0`.

```ini title="Example bang"
[!CommandMeasure "BluetoothMeasure" "DisableBluetooth"]
```

## EnableBluetooth

Enables the Bluetooth adapter.

!!! warning

    Available if the [Role](options.md#role) is set to `1` or `0`.

```ini title="Example bang"
[!CommandMeasure "BluetoothMeasure" "EnableBluetooth"]
```

## ToggleBluetooth

Toggles the Bluetooth adapter.

!!! warning

    Available if the [Role](options.md#role) is set to `1` or `0`.

```ini title="Example bang"
[!CommandMeasure "BluetoothMeasure" "ToggleBluetooth"]
```

## UpdateDevices

Manually starts the update of the devices stored inside the plugin. They can be read with [`[&BluetoothMeasure:AvailableDevices()]`](section-variables.md#availabledevices).

!!! warning

    Available if the [Role](options.md#role) is set to `2` or `0`.

```ini title="Example bang"
[!CommandMeasure "BluetoothMeasure" "UpdateDevices"]
```
