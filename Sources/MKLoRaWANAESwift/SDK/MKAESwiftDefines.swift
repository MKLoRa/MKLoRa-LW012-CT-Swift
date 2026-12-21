//
//  MKAESwiftDefines.swift
//  MKLoRaWANAESwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation

// MARK: - 通知名

public extension Notification.Name {

    /// 设备连接状态变化通知
    static let mk_ae_peripheralConnectStateChangedNotification =
        Notification.Name("mk_ae_peripheralConnectStateChangedNotification")

    /// 蓝牙中心状态变化通知
    static let mk_ae_centralManagerStateChangedNotification =
        Notification.Name("mk_ae_centralManagerStateChangedNotification")

    /// 设备断开连接的类型通知
    ///
    /// After connecting the device, if no password is entered within one minute, it returns 0x01.
    /// After successful password change, it returns 0x02, the device has no data communication
    /// for three consecutive minutes, it returns 0x03, and the shutdown protocol is sent to make
    /// the device shut down and return 0x04. Reset the device, return 0x05.
    static let mk_ae_deviceDisconnectTypeNotification =
        Notification.Name("mk_ae_deviceDisconnectTypeNotification")
}

// MARK: - 枚举

/// 设备连接状态（对应 OC `mk_ae_centralConnectStatus`）
public enum MKAESwiftCentralConnectStatus: Int, Sendable {
    case unknow = 0
    case connecting
    case connected
    case connectedFailed
    case disconnect
}

/// 蓝牙中心状态（对应 OC `mk_ae_centralManagerStatus`）
public enum MKAESwiftCentralManagerStatus: Int, Sendable {
    case unable = 0
    case enable
}

/// 设备工作模式（对应 OC `mk_ae_deviceMode`）
public enum MKAESwiftDeviceMode: Int, Sendable {
    /// Standby mode
    case standbyMode = 0
    /// Periodic mode
    case periodicMode
    /// Timing mode
    case timingMode
    /// Motion Mode
    case motionMode
    /// Time-Segmented Mode
    case timeSegmentedMode
}

/// 定位策略（对应 OC `mk_ae_positioningStrategy`）
public enum MKAESwiftPositioningStrategy: Int, Sendable {
    /// BLE
    case ble = 0
    /// GPS
    case gps
    /// BLE + GPS
    case bleAndGps_1
    /// BLE * GPS
    case bleAndGps_2
    /// BLE & GPS
    case bleAndGps_3
}

/// 过滤条件之间的关系（对应 OC `mk_ae_filterRelationship`）
public enum MKAESwiftFilterRelationship: Int, Sendable {
    case null = 0
    case mac
    case advName
    case rawData
    case advNameAndRawData
    case macAndAdvNameAndRawData
    case advNameOrRawData
}

/// 按 TLM 版本过滤（对应 OC `mk_ae_filterByTLMVersion`）
public enum MKAESwiftFilterByTLMVersion: Int, Sendable {
    /// Do not filter data.
    case null = 0
    /// Unencrypted TLM data.
    case version0
    /// Encrypted TLM data.
    case version1
}

/// 按其他条件过滤（对应 OC `mk_ae_filterByOther`）
public enum MKAESwiftFilterByOther: Int, Sendable {
    /// Filter by A condition.
    case a = 0
    /// Filter by A & B condition.
    case ab
    /// Filter by A | B condition.
    case aOrB
    /// Filter by A & B & C condition.
    case abc
    /// Filter by (A & B) | C condition.
    case abOrC
    /// Filter by A | B | C condition.
    case aOrBOrC
}

/// 数据格式（对应 OC `mk_ae_dataFormat`）
public enum MKAESwiftDataFormat: Int, Sendable {
    case das = 0
    case customer
}

/// 定位系统（对应 OC `mk_ae_positioningSystem`）
public enum MKAESwiftPositioningSystem: Int, Sendable {
    case gps = 0
    case beidou
    case gpsAndBeidou
}

/// LoRaWAN 频段（对应 OC `mk_ae_loraWanRegion`）
public enum MKAESwiftLoRaWANRegion: Int, Sendable {
    case as923 = 0
    case au915
    case eu868
    case kr920
    case in865
    case us915
    case ru864
    case as923_1
    case as923_2
    case as923_3
    case as923_4
}

/// LoRaWAN 入网方式（对应 OC `mk_ae_loraWanModem`）
public enum MKAESwiftLoRaWANModem: Int, Sendable {
    case abp = 0
    case otaa
}

/// LoRaWAN 消息类型（对应 OC `mk_ae_loraWanMessageType`）
public enum MKAESwiftLoRaWANMessageType: Int, Sendable {
    /// Non-acknowledgement frame.
    case unconfirmMessage = 0
    /// Confirm the frame.
    case confirmMessage
}

/// 蓝牙发射功率（对应 OC `mk_ae_txPower`）
public enum MKAESwiftTxPower: Int, Sendable {
    /// -40dBm
    case neg40dBm = 0
    /// -20dBm
    case neg20dBm
    /// -16dBm
    case neg16dBm
    /// -12dBm
    case neg12dBm
    /// -8dBm
    case neg8dBm
    /// -4dBm
    case neg4dBm
    /// 0dBm
    case zero0dBm
    /// 3dBm
    case three3dBm
    /// 4dBm
    case four4dBm
}

/// 蓝牙定位机制（对应 OC `mk_ae_bluetoothFixMechanism`）
public enum MKAESwiftBluetoothFixMechanism: Int, Sendable {
    case timePriority = 0
    case rssiPriority
}

/// 运动检测状态（对应 OC `mk_ae_detectionStatus`）
public enum MKAESwiftDetectionStatus: Int, Sendable {
    case noMotionDetected = 0
    case motionDetected
    case all
}

/// 传感器灵敏度（对应 OC `mk_ae_sensorSensitivity`）
public enum MKAESwiftSensorSensitivity: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

/// 门磁状态（对应 OC `mk_ae_doorStatus`）
public enum MKAESwiftDoorStatus: Int, Sendable {
    case close = 0
    case open
    case all
}

/// 延迟响应状态（对应 OC `mk_ae_delayResponseStatus`）
public enum MKAESwiftDelayResponseStatus: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

// MARK: - 协议

/// 指示灯开关状态（对应 OC `mk_ae_indicatorSettingsProtocol`）
public protocol MKAESwiftIndicatorSettingsProtocol: AnyObject {
    var deviceState: Bool { get set }
    var lowPower: Bool { get set }
    var networkCheck: Bool { get set }
    var broadcast: Bool { get set }
    var inFix: Bool { get set }
    var fixSuccessful: Bool { get set }
    var failToFix: Bool { get set }
}

/// 定时模式上报时间点（对应 OC `mk_ae_timingModeReportingTimePointProtocol`）
public protocol MKAESwiftTimingModeReportingTimePointProtocol: AnyObject {
    /// 0~23
    var hour: Int { get set }
    /// 0-59
    var minuteGear: Int { get set }
}

/// 时间段模式的时间段设置（对应 OC `mk_ae_timeSegmentedModeTimePeriodSettingProtocol`）
public protocol MKAESwiftTimeSegmentedModeTimePeriodSettingProtocol: AnyObject {
    /// 0~24
    var startHour: Int { get set }
    /// 0-59
    var startMinuteGear: Int { get set }
    /// 0~24
    var endHour: Int { get set }
    /// 0-59
    var endMinuteGear: Int { get set }
    /// Report Interval   30s - 86400s
    var interval: Int { get set }
}

/// BLE 过滤原始数据（对应 OC `mk_ae_BLEFilterRawDataProtocol`）
public protocol MKAESwiftBLEFilterRawDataProtocol: AnyObject {
    /// The currently filtered data type, refer to the definition of different Bluetooth data types by the
    /// International Bluetooth Organization, 1 byte of hexadecimal data
    var dataType: String { get set }
    /// Data location to start filtering.
    var minIndex: Int { get set }
    /// Data location to end filtering.
    var maxIndex: Int { get set }
    /// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be
    /// maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the
    /// requirements.MAX length:29 Bytes
    var rawData: String { get set }
}

/// 扫描代理（对应 OC `mk_ae_centralManagerScanDelegate`）
public protocol MKAESwiftCentralManagerScanDelegate: AnyObject {

    /// 扫描到新设备
    ///
    /// ```
    /// [
    ///   "rssi": -55,
    ///   "peripheral": CBPeripheral,
    ///   "deviceName": "LW008-MT",
    ///   "deviceType": "00",        // "00": LR1110  "10": L76
    ///   "txPower": -55,            // dBm
    ///   "workMode": "0",           // 0 (Standby Mode), 1 (Timing Mode), 2 (Periodic Mode), 3 (Motion Mode)
    ///   "voltage": "3.333",        // V
    ///   "moved": true,             // 从上一次 lora 上报到当前广播时刻是否有移动
    ///   "lowPower": false,         // 是否处于低电状态
    ///   "needPassword": true,
    ///   "idle": false,             // 设备是否处于空闲状态
    ///   "macAddress": "AA:BB:CC:DD:EE:FF",
    ///   "connectable": true
    /// ]
    /// ```
    func mk_ae_receiveDevice(_ deviceModel: [String: Any])
}

public extension MKAESwiftCentralManagerScanDelegate {

    /// 开始扫描
    func mk_ae_startScan() {}

    /// 停止扫描
    func mk_ae_stopScan() {}
}

/// 设备存储数据代理（对应 OC `mk_ae_storageDataDelegate`）
public protocol MKAESwiftStorageDataDelegate: AnyObject {
    func mk_ae_receiveStorageData(_ content: String)
}

/// 日志代理（对应 OC `mk_ae_centralManagerLogDelegate`）
public protocol MKAESwiftCentralManagerLogDelegate: AnyObject {
    func mk_ae_receiveLog(_ deviceLog: String)
}

// MARK: - 错误构造

public enum MKAESwiftError {

    /// 中心管理器错误（domain: com.moko.MPCentralManager）
    public static func centralManager(_ message: String) -> NSError {
        NSError(domain: "com.moko.MPCentralManager",
                code: -999,
                userInfo: ["errorInfo": message])
    }

    /// 通信任务超时错误（domain: com.moko.operationError）
    public static func operation(_ message: String) -> NSError {
        NSError(domain: "com.moko.operationError",
                code: -999,
                userInfo: ["errorInfo": message])
    }
}
