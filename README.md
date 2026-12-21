# LW013-SB iOS SDK & UI Guide (Swift)

* This package only supports devices based on LW013-SB.
* It is the Swift version of the Objective-C module `MKLoRaWAN-AE`, and contains **both the SDK layer and the UI layer**.

## Contents

| Folder | Description |
| --- | --- |
| `Sources/MKLoRaWANAESwift/SDK` | SDK layer: scanning, connection, data reading and device configuration |
| `Sources/MKLoRaWANAESwift/Common` | Shared objects: bundle resource, connect model, cloud service injection point, notification names |
| `Sources/MKLoRaWANAESwift/Pages` | UI layer: scan page, tab bar page, general/device/LoRa settings pages |
| `Sources/MKLoRaWANAESwift/Assets` | Image resources (`ae_*`) |

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.
* For ease of understanding, let's take a look at the related classes and the relationships between them.

`MKAESwiftCentralManager`: global manager, check system's bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKAESwiftInterface`: when the device is successfully connected, the device data can be read through the interfaces in `MKAESwiftInterface+Read.swift`;

`MKAESwiftInterface` (Config): when the device is successfully connected, you can configure the device through the interfaces in `MKAESwiftInterface+Config.swift`;

## Scanning Stage

In this stage, `MKAESwiftCentralManager` will scan and analyze the advertisement data of LW013-SB devices.

Each scanned device is reported as a dictionary:

```swift
[
    "rssi": -55,                        // Int, RSSI
    "peripheral": CBPeripheral,         // the peripheral, use it to connect
    "deviceName": "LW013-SB",           // String, local name
    "deviceType": "00",                 // String, "00": LR1110, "10": L76
    "txPower": -55,                     // Int (dBm), may be "" if not advertised
    "voltage": "3.333",                 // String, V
    "triggerMode": "1",                 // String
    "lowPower": false,                  // Bool, low power status
    "needPassword": true,               // Bool, whether a password is required to connect
    "macAddress": "AA:BB:CC:DD:EE:FF",  // String
    "connectable": true                 // Bool
]
```

## Connection Stage

The device broadcast information includes whether a password is required when connecting.

1. Enter the password to connect, then call the following method to connect:
   `connectPeripheral(_:password:sucBlock:failedBlock:)`
2. You do not need to enter a password to connect, call the following method to connect:
   `connectPeripheral(_:sucBlock:failedBlock:)`

# Get Started

### Development environment:

* Xcode 16 or higher;
* iOS 18.0 or higher (the package declares `platforms: [.iOS(.v18)]`).

### Import to Project

Swift Package Manager

`MKLoRaWANAESwift` is available through Swift Package Manager. Add the following line to your `Package.swift` dependencies:

```swift
.package(url: "https://github.com/MOKO-iOS-Base-Library/MKLoRaWANSwift-AD.git", branch: "main")
```

Or add it via Xcode: File → Add Package Dependencies... and enter the repository URL.

Then import the module:

```swift
import MKLoRaWANAESwift
```

Add the bluetooth usage description to your `Info.plist`:

```xml
<key>NSBluetoothAlwaysUsageDescription</key>
<string>Bluetooth is required to communicate with the device.</string>
```

## Dependencies

| Package | Purpose |
| --- | --- |
| `MKSwiftBleModule` | BLE base central manager |
| `MKBaseSwiftModule` | Macros / helpers (font, color, layout, validation) |
| `MKSwiftCustomUI` | Base view controller, base table view, cells, alert, picker, HUD |
| `MKLoRaSwiftCommonModule` | Shared LoRa pages (LoRa, LoRa settings, BLE settings, device info, debugger, OTA, about) |
| `SnapKit` | Auto layout |
| `IQKeyboardManagerSwift` | Keyboard avoiding (replaces `MLInputDodger`) |

## Start Developing (SDK)

### Get the shared instance of the manager

```swift
let manager = MKAESwiftCentralManager.shared
```

#### 1. Start scanning task to find devices around you

Set the scan delegate and implement the related delegate methods:

```swift
manager.delegate = self
```

```swift
extension ViewController: MKAESwiftCentralManagerScanDelegate {

    func mk_ae_receiveDevice(_ deviceModel: [String: Any]) {
        // deviceModel is described in "Scanning Stage"
    }

    func mk_ae_startScan() {}

    func mk_ae_stopScan() {}
}
```

Start / stop scanning:

```swift
manager.startScan()
manager.stopScan()
```

#### 2. Connect to device

```swift
/// Connect device function
/// - Parameters:
///   - peripheral: peripheral
///   - password: Device connection password, 8 characters long ascii code
public func connectPeripheral(_ peripheral: CBPeripheral?,
                              password: String,
                              sucBlock: @escaping (CBPeripheral) -> Void,
                              failedBlock: @escaping (Error) -> Void)

/// Connect device function (no password)
public func connectPeripheral(_ peripheral: CBPeripheral?,
                              sucBlock: @escaping (CBPeripheral) -> Void,
                              failedBlock: @escaping (Error) -> Void)
```

```swift
let peripheral = deviceModel["peripheral"] as? CBPeripheral
MKAESwiftCentralManager.shared.connectPeripheral(peripheral,
                                                 password: "12345678",
                                                 sucBlock: { peripheral in
    // connected
}, failedBlock: { error in
    // (error as NSError).userInfo["errorInfo"]
})
```

Disconnect the device:

```swift
MKAESwiftCentralManager.shared.disconnect()
```

#### 3. Get state

```swift
// .enable / .unable
let status = MKAESwiftCentralManager.shared.centralStatus()

// .unknow / .connecting / .connected / .connectedFailed / .disconnect
let connectStatus = MKAESwiftCentralManager.shared.connectStatus
```

Notifications:

* `mk_ae_centralManagerStateChangedNotification` — the bluetooth status of the phone changes.
* `mk_ae_peripheralConnectStateChangedNotification` — the device connection status changes.
* `mk_ae_deviceDisconnectTypeNotification` — the disconnect reason, read `userInfo["type"]`:

```swift
@objc private func disconnectTypeNotification(_ note: Notification) {
    let type = note.userInfo?["type"] as? String
    /*
     After connecting the device, if no password is entered within one minute, it returns 0x01.
     The device has no data communication for three consecutive minutes, it returns 0x02,
     and the shutdown protocol is sent to make the device shut down and return 0x03.
     Reset the device, return 0x04. After successful password change, it returns 0x05.
     */
}
```

#### 4. Monitor the log of device operation

```swift
let success = MKAESwiftCentralManager.shared.notifyLogData(true)
MKAESwiftCentralManager.shared.logDelegate = self
```

```swift
extension ViewController: MKAESwiftCentralManagerLogDelegate {

    func mk_ae_receiveLog(_ deviceLog: String) {
        // deviceLog is an ASCII string.
    }
}
```

#### 5. Read data from the device

All read interfaces are declared in `MKAESwiftInterface+Read.swift`. Every interface uses the same callback style:

```swift
MKAESwiftInterface.ad_readDeviceModel(sucBlock: { returnData in
    if let result = returnData as? [String: Any],
       let data = result["result"] as? [String: Any] {
        print(data)
    }
}, failedBlock: { error in
    // handle error
})
```

```swift
// Read the mac address: {"macAddress": "AA:BB:CC:DD:EE:FF"}
MKAESwiftInterface.ad_readMacAddress(sucBlock: { returnData in
}, failedBlock: { error in
})

// Read the alarm reporting data logic by alarm type
MKAESwiftInterface.ad_readAlarmReportingDataLogic(.type1, sucBlock: { returnData in
}, failedBlock: { error in
})
```

Read interfaces are grouped as follows (the full list and the returned dictionary of each interface are documented in the source file):

| Group | Count | Examples |
| --- | --- | --- |
| Device Service Information | 5 | `ae_readDeviceModel`, `ae_readFirmware`, `ae_readHardware`, `ae_readSoftware`, `ae_readManufacturer` |
| System | 11 | `ae_readMacAddress`, `ae_readTimeZone`, `ae_readHeartbeatInterval`, `ae_readIndicatorSettings`, `ae_readMagnetTurnOnMethod` |
| Battery | 12 | `ae_readBatteryVoltage`, `ae_readLowPowerPayloadStatus`, `ae_readLowPowerAlarmVoltageThreshold` |
| Bluetooth | 7 | `ae_readAdvInterval`, `ae_readTxPower`, `ae_readDeviceName`, `ae_readConnectationNeedPassword` |
| LoRaWAN | 21 | `ae_readLorawanRegion`, `ae_readLorawanModem`, `ae_readLorawanDEVEUI`, `ae_readLorawanAPPEUI`, `ae_readLorawanAPPKEY`, `ae_readLorawanCH`, `ae_readLorawanDR` |
| Alarm | 9 | `ae_readAlarmFunctionSwitch`, `ae_readAlarmReportInterval`, `ae_readAlarmReportingDataLogic`, `ae_readAlarmExitLongPressTime` |

#### 6. Configure the device

All configuration interfaces are declared in `MKAESwiftInterface+Config.swift`:

```swift
MKAESwiftInterface.ad_configDeviceName("LW013-SB", sucBlock: {
    // success
}, failedBlock: { error in
    // failure
})

MKAESwiftInterface.ad_configLorawanRegion(.eu868, sucBlock: {
}, failedBlock: { error in
})
```

## Start Developing (UI)

### Entry point

`MKAESwiftModuleRouter` replaces the Objective-C `CTMediator` target:

```swift
// Scan page (the root page of the module)
let scanController = MKAESwiftModuleRouter.scanController()

// About page
let aboutController = MKAESwiftModuleRouter.aboutController()
```

Or create it directly:

```swift
let controller = MKAESwiftScanController()
let navController = MKSwiftBaseNavigationController(rootViewController: controller)
window?.rootViewController = navController
```

### Page flow

```
MKAESwiftScanController
        │  (password verification + connect)
        ▼
MKAESwiftTabBarController
        ├── LORA    : MKLoRaSwiftController      + MKAESwiftLoRaPageModel
        ├── GENERAL : MKAESwiftGeneralController  → Alarm Report Settings / Bluetooth Settings
        └── DEVICE  : MKAESwiftDeviceSettingController
                       ├── Battery Consumption Information
                       ├── Indicator Settings
                       ├── On/Off Settings
                       ├── Debugger Mode
                       ├── Firmware Update (DFU)
                       └── Selftest (triple tap on the device information area)
```

Pages implemented in this package:

| Page | Controller |
| --- | --- |
| Scan | `MKAESwiftScanController` |
| Tab bar | `MKAESwiftTabBarController` |
| General settings | `MKAESwiftGeneralController` |
| Device settings | `MKAESwiftDeviceSettingController` |
| Alarm report settings | `MKAESwiftAlarmReportSettingsController` |
| Alarm type settings (V1.0.7+) | `MKAESwiftAlarmTypeSettingsV107Controller` |
| Alarm type settings | `MKAESwiftAlarmTypeSettingsController` |
| Battery consumption | `MKAESwiftBatteryConsumptionController` |
| Indicator settings | `MKAESwiftIndicatorSettingsController` |
| On/Off settings | `MKAESwiftOnOffSettingsController` |
| Message type | `MKAESwiftMessageTypeController` |
| Selftest | `MKAESwiftSelftestController` |

Pages shared with other LoRa products come from `MKLoRaSwiftCommonModule`, for example
`MKLoRaSwiftController`, `MKLoRaSwiftFullSettingController`, `MKLoRaSwiftApplicationController`,
`MKLoRaSwiftBleSettingsController`, `MKLoRaSwiftDeviceInfoController`, `MKLoRaSwiftDebuggerController`
and `MKLoRaSwiftUpdateController`. Each of them accepts a `pageProtocol` object that is implemented by
this package (`MKAESwiftLoRaPageModel`, `MKAESwiftLoRaSettingModel`, `MKAESwiftLoRaAppSettingModel`,
`MKAESwiftBleSettingsModel`, `MKAESwiftDeviceInfoModel`, `MKAESwiftDebuggerModel`, `MKAESwiftUpdateModel`).

### Cloud service (MOKO IoT DM)

The Objective-C module depends on `MKIoTDM_iOS` for login and for creating devices on the cloud.
The Swift package does not bundle that module; instead the capability is injected:

```swift
MKAESwiftCloudService.shared.service = MyCloudService()
```

`MKAESwiftCloudServiceProtocol` requires `account`, `isLoggedIn`, `showLogin(from:completion:)`,
`showLogout(from:completion:)` and `addLoRaDevice(params:sucBlock:failedBlock:)`.
When no implementation is injected, the LoRa settings page works in "not logged in" mode and
`Server Platform` related operations report an error.

### Keyboard handling

`MLInputDodger` is replaced by `IQKeyboardManagerSwift`. Pages that contain text fields call
`MKLoRaSwiftKeyboardManager.registerDodgeView(view)` in `viewDidLoad`, the same way as
`MKLoRaSwiftCommonModule`.

## Migration notes (Objective-C → Swift)

| Objective-C | Swift |
| --- | --- |
| `MKADCentralManager` | `MKAESwiftCentralManager` |
| `MKADInterface` / `MKADInterface+MKADConfig` | `MKAESwiftInterface` / `MKAESwiftInterface+Config` |
| `MKADXxxController` / `Model` / `Cell` | `MKAESwiftXxxController` / `Model` / `Cell` |
| `protocol` property of a controller | `pageProtocol` |
| `LOADICON(@"MKLoRaWAN-AE", ..., @"ad_xxxIcon.png")` | `MKAESwiftResource.icon(name: "ad_xxxIcon")` |
| `CTMediator` target `Target_LoRaWANAD_Module` | `MKAESwiftModuleRouter` |
| `MKADTabBarController.delegate` | `MKAESwiftTabBarController.adDelegate` |
| `MKIoTDM_iOS` | `MKAESwiftCloudService` injection point |
| `MLInputDodger` | `IQKeyboardManagerSwift` |
| Masonry | SnapKit |

## Changelog

### 1.0.0

* First Swift release, converted from the Objective-C module `MKLoRaWAN-AE`.
* SDK layer: 121 interfaces, 78 read operations and 74 configuration branches.
* UI layer: scan page, tab bar page and all AD specific settings pages.
