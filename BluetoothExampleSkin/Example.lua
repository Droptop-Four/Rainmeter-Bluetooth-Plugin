--[[
    Example.lua
    Rainmeter Bluetooth Plugin Example Script

    Author: Droptop Four - Bunz
    Description: Example script to demonstrate the use of the Bluetooth plugin for Rainmeter.
    License: GNU GENERAL PUBLIC LICENSE 3.0

    Every second it reads the two section variables of the plugin,
    [&BluetoothStatusMeasure:BluetoothStatus()] and [&BluetoothDevicesMeasure:AvailableDevices()],
    and when they change it fills the variables shown by the skin.
--]]

SLOTS = 3 -- devices shown per page (Device1..Device3 meters in Example.ini)

function Initialize()
    Page = 0
    Devices = {}
    LastStatus = nil
    LastDevices = nil
    Thumbnails = {} -- thumbnail path shown in each slot ("" = none yet)
end

function Update()
    local Status = SKIN:ReplaceVariables('[&BluetoothStatusMeasure:BluetoothStatus()]')
    if (Status ~= LastStatus) then
        LastStatus = Status
        _ShowStatus(Status)
    end

    local DevicesString = SKIN:ReplaceVariables('[&BluetoothDevicesMeasure:AvailableDevices()]')
    if (DevicesString ~= LastDevices) then
        LastDevices = DevicesString
        Devices = _ParseDevices(DevicesString)
        _ShowDevices()
    end

    -- The plugin saves the thumbnails in the background, after the list: pick them up when they appear
    _ShowThumbnails()
end

function PageNext()
    if ((Page + 1) * SLOTS < #Devices) then
        Page = Page + 1
        _ShowDevices()
    end
end

function PagePrevious()
    if (Page > 0) then
        Page = Page - 1
        _ShowDevices()
    end
end

---- [Private functions] ----

-- Points DeviceNThumbnail at img\<name>_thumbnail.jpg only once that file exists:
-- an Image meter with a missing file logs an error on every update, an empty ImageName doesn't
function _ShowThumbnails()
    local Changed = false
    for Slot = 1, SLOTS do
        local Device = Devices[Page * SLOTS + Slot]
        local Path = ""
        if (Device) then
            Path = SKIN:GetVariable("CURRENTPATH") .. "img\\" .. Device.Name .. "_thumbnail.jpg"
            local File = io.open(Path, "rb")
            if (File) then File:close() else Path = "" end
        end
        if (Thumbnails[Slot] ~= Path) then
            Thumbnails[Slot] = Path
            SKIN:Bang("!SetVariable", "Device" .. Slot .. "Thumbnail", Path)
            SKIN:Bang("!UpdateMeter", "Device" .. Slot .. "Thumbnail")
            Changed = true
        end
    end
    if (Changed) then SKIN:Bang("!Redraw") end
end

function _ShowStatus(Status)
    if (Status == "1") then
        SKIN:Bang("!SetVariable", "StatusText", "On")
        SKIN:Bang("!SetVariable", "StatusColor", SKIN:GetVariable("OnColor"))
    elseif (Status == "0") then
        SKIN:Bang("!SetVariable", "StatusText", "Off")
        SKIN:Bang("!SetVariable", "StatusColor", SKIN:GetVariable("OffColor"))
    else
        SKIN:Bang("!SetVariable", "StatusText", "Unknown")
        SKIN:Bang("!SetVariable", "StatusColor", SKIN:GetVariable("DimColor"))
    end
    SKIN:Bang("!UpdateMeter", "AdapterStatus")
    SKIN:Bang("!Redraw")
end

function _ShowDevices()
    local Pages = math.max(1, math.ceil(#Devices / SLOTS))
    if (Page >= Pages) then Page = Pages - 1 end

    for Slot = 1, SLOTS do
        local Device = Devices[Page * SLOTS + Slot]
        local Group = "Device" .. Slot
        if (Device) then
            SKIN:Bang("!SetVariable", Group .. "Name", Device.Name)
            SKIN:Bang("!SetVariable", Group .. "Address", Device.Address)
            SKIN:Bang("!SetVariable", Group .. "Id", Device.Id)
            SKIN:Bang("!SetVariable", Group .. "Info", _DeviceInfo(Device))
            SKIN:Bang("!ShowMeterGroup", Group)
        else
            SKIN:Bang("!HideMeterGroup", Group)
        end
    end

    SKIN:Bang("!SetVariable", "DevicesTitle", "Devices (" .. #Devices .. ")")
    SKIN:Bang("!SetVariable", "PageText", "Page " .. (Page + 1) .. "/" .. Pages)
    if (#Devices == 0) then SKIN:Bang("!ShowMeterGroup", "Empty") else SKIN:Bang("!HideMeterGroup", "Empty") end
    if (Pages > 1) then SKIN:Bang("!ShowMeterGroup", "Pages") else SKIN:Bang("!HideMeterGroup", "Pages") end

    -- Background height: header (152) + 46 per shown device (or the empty text);
    -- with more pages it keeps the full height, the page buttons sit at Y=290 below the 3 slots
    local Shown = math.min(SLOTS, #Devices - Page * SLOTS)
    local Height = 152 + math.max(Shown * 46, 30)
    if (Pages > 1) then Height = 152 + SLOTS * 46 + 34 end
    SKIN:Bang("!SetVariable", "BackgroundHeight", Height)

    SKIN:Bang("!UpdateMeter", "*")
    SKIN:Bang("!Redraw")
end

-- "Connected, Paired, BLE, Mouse, Battery 40%"
function _DeviceInfo(Device)
    local Info = {}
    table.insert(Info, Device.Connected == "1" and "Connected" or "Not connected")
    table.insert(Info, Device.Paired == "1" and "Paired" or "Not paired")
    table.insert(Info, Device.IsBLE == "1" and "BLE" or "Classic")
    if (Device.MinorCategory ~= "" and Device.MinorCategory ~= "Unknown") then
        table.insert(Info, Device.MinorCategory)
    end
    if (Device.HasBatteryLevel == "1") then
        table.insert(Info, "Battery " .. Device.Battery .. "%")
    end
    return table.concat(Info, ", ")
end

-- Devices are separated by ';', the fields of a device by '|':
-- name|address|id|connected|paired|can_pair|major_category|minor_category|has_battery_level|battery|is_ble
function _ParseDevices(DevicesString)
    local Devices = {}
    for DeviceString in DevicesString:gmatch("[^;]+") do
        local Fields = _Split(DeviceString, "|")
        if (#Fields >= 11) then
            table.insert(Devices, {
                Name = Fields[1],
                Address = Fields[2],
                Id = Fields[3],
                Connected = Fields[4],
                Paired = Fields[5],
                CanPair = Fields[6],
                MajorCategory = Fields[7],
                MinorCategory = Fields[8],
                HasBatteryLevel = Fields[9],
                Battery = Fields[10],
                IsBLE = Fields[11],
            })
        end
    end
    return Devices
end

-- Splits keeping empty fields, so the field positions never shift
function _Split(Text, Separator)
    local Fields = {}
    local Start = 1
    while true do
        local Position = Text:find(Separator, Start, true)
        if (not Position) then
            table.insert(Fields, Text:sub(Start))
            return Fields
        end
        table.insert(Fields, Text:sub(Start, Position - 1))
        Start = Position + 1
    end
end
