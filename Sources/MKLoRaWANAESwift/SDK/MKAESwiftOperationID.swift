//
//  MKAESwiftOperationID.swift
//  MKLoRaWANAESwiftSDK
//
//  Created by aa on 2026/12/21.
//

import Foundation

/// 通信任务 ID（对应 OC `mk_ae_taskOperationID`）
public enum MKAESwiftTaskOperationID: Int, CaseIterable, Sendable {
    case `default` = 0
    /// 读取产品型号
    case readDeviceModel = 1
    /// 读取固件版本
    case readFirmware = 2
    /// 读取硬件类型
    case readHardware = 3
    /// 读取软件版本
    case readSoftware = 4
    /// 读取厂商信息
    case readManufacturer = 5
    /// 读取产品类型
    case readDeviceType = 6
    /// 读取mac地址
    case readMacAddress = 7
    /// 读取时区
    case readTimeZone = 8
    /// 读取设备心跳间隔
    case readHeartbeatInterval = 9
    /// 读取指示灯开关状态
    case readIndicatorSettings = 10
    /// 读取霍尔关机功能
    case readHallPowerOffStatus = 11
    /// 读取关机信息上报状态
    case readShutdownPayloadStatus = 12
    /// 读取三轴唤醒条件
    case readThreeAxisWakeupConditions = 13
    /// 读取运动检测判断条件
    case readThreeAxisMotionParameters = 14
    /// 读取电池电量
    case readBatteryVoltage = 15
    /// 读取产测状态
    case readPCBAStatus = 16
    /// 读取自检故障原因
    case readSelftestStatus = 17
    /// 读取电池电量消耗
    case readBatteryInformation = 18
    /// 读取上一周期电池电量消耗
    case readLastCycleBatteryInformation = 19
    /// 读取所有周期电池电量消耗
    case readAllCycleBatteryInformation = 20
    /// 读取低电触发心跳开关状态
    case readLowPowerPayloadStatus = 21
    /// 读取低电状态下低电信息包上报间隔
    case readLowPowerPayloadInterval = 22
    /// 读取低电判定条件1对应低电电压值
    case readLowPowerCondition1VoltageThreshold = 23
    /// 读取低电判定条件1对应最小采样间隔
    case readLowPowerCondition1MinSampleInterval = 24
    /// 读取低电判定条件1对应连续采样次数
    case readLowPowerCondition1SampleTimes = 25
    /// 读取低电判定条件2对应低电电压值
    case readLowPowerCondition2VoltageThreshold = 26
    /// 读取低电判定条件2对应最小采样间隔
    case readLowPowerCondition2MinSampleInterval = 27
    /// 读取低电判定条件2对应连续采样次数
    case readLowPowerCondition2SampleTimes = 28
    /// 读取连接是否需要密码
    case readConnectationNeedPassword = 29
    /// 读取连接密码
    case readPassword = 30
    /// 读取蓝牙广播超时时间
    case readBroadcastTimeout = 31
    /// 读取Beacon模式开关
    case readBeaconStatus = 32
    /// 读取广播间隔
    case readAdvInterval = 33
    /// 读取蓝牙TX Power
    case readTxPower = 34
    /// 读取广播名称
    case readDeviceName = 35
    /// 读取工作模式
    case readWorkMode = 36
    /// 读取待机模式定位策略
    case readStandbyModePositioningStrategy = 37
    /// 读取定期模式定位策略
    case readPeriodicModePositioningStrategy = 38
    /// 读取定期模式上报间隔
    case readPeriodicModeReportInterval = 39
    /// 读取定时模式定位策略
    case readTimingModePositioningStrategy = 40
    /// 读取定时模式时间点
    case readTimingModeReportingTimePoint = 41
    /// 读取运动模式-运动开始事件信息开关
    case readMotionModeEventsNotifyEventOnStart = 42
    /// 读取运动模式-运动开始定位开关
    case readMotionModeEventsFixOnStart = 43
    /// 读取运动开始定位策略
    case readMotionModePosStrategyOnStart = 44
    /// 读取运动开始定位上报次数
    case readMotionModeNumberOfFixOnStart = 45
    /// 读取运动模式-运动中事件信息开关
    case readMotionModeEventsNotifyEventInTrip = 46
    /// 读取运动模式-运动中定位开关
    case readMotionModeEventsFixInTrip = 47
    /// 读取运动中定位策略
    case readMotionModePosStrategyInTrip = 48
    /// 读取运动中定位间隔
    case readMotionModeReportIntervalInTrip = 49
    /// 读取运动模式-运动结束事件信息开关
    case readMotionModeEventsNotifyEventOnEnd = 50
    /// 读取运动模式-运动结束定位开关
    case readMotionModeEventsFixOnEnd = 51
    /// 读取运动结束定位策略
    case readMotionModePosStrategyOnEnd = 52
    /// 读取运动结束定位间隔
    case readMotionModeReportIntervalOnEnd = 53
    /// 读取运动结束定位次数
    case readMotionModeNumberOfFixOnEnd = 54
    /// 读取运动结束判断时间
    case readMotionModeTripEndTimeout = 55
    /// 读取运动模式-静止定位开关
    case readMotionModeEventsFixOnStationaryState = 56
    /// 读取运动静止状态定位策略
    case readPosStrategyOnStationary = 57
    /// 读取运动禁止状态上报间隔
    case readReportIntervalOnStationary = 58
    /// 读取定时+定期模式-定位策略
    case readTimeSegmentedModeStrategy = 59
    /// 读取定时+定期模式-定时时间段
    case readTimeSegmentedModeTimePeriodSetting = 60
    /// 读取RSSI过滤规则
    case readRssiFilterValue = 61
    /// 读取广播内容过滤逻辑
    case readFilterRelationship = 62
    /// 读取过滤设备类型开关
    case readFilterTypeStatus = 63
    /// 读取精准过滤MAC开关
    case readFilterByMacPreciseMatch = 64
    /// 读取反向过滤MAC开关
    case readFilterByMacReverseFilter = 65
    /// 读取MAC过滤列表
    case readFilterMACAddressList = 66
    /// 读取精准过滤ADV Name开关
    case readFilterByAdvNamePreciseMatch = 67
    /// 读取反向过滤ADV Name开关
    case readFilterByAdvNameReverseFilter = 68
    /// 读取ADV Name过滤列表
    case readFilterAdvNameList = 69
    /// 读取iBeacon类型过滤开关
    case readFilterByBeaconStatus = 70
    /// 读取iBeacon类型Major范围
    case readFilterByBeaconMajorRange = 71
    /// 读取iBeacon类型Minor范围
    case readFilterByBeaconMinorRange = 72
    /// 读取iBeacon类型UUID
    case readFilterByBeaconUUID = 73
    /// 读取UID类型过滤开关
    case readFilterByUIDStatus = 74
    /// 读取UID类型过滤的Namespace ID
    case readFilterByUIDNamespaceID = 75
    /// 读取UID类型过滤的Instance ID
    case readFilterByUIDInstanceID = 76
    /// 读取URL类型过滤开关
    case readFilterByURLStatus = 77
    /// 读取URL过滤的内容
    case readFilterByURLContent = 78
    /// 读取TLM过滤开关
    case readFilterByTLMStatus = 79
    /// 读取TLM过滤类型
    case readFilterByTLMVersion = 80
    /// 读取BXP-iBeacon类型过滤开关
    case readFilterByBXPBeaconStatus = 81
    /// 读取BXP-iBeacon类型Major范围
    case readFilterByBXPBeaconMajorRange = 82
    /// 读取BXP-iBeacon类型Minor范围
    case readFilterByBXPBeaconMinorRange = 83
    /// 读取BXP-iBeacon类型UUID
    case readFilterByBXPBeaconUUID = 84
    /// 读取BeaconX Pro-ACC设备过滤开关
    case readBXPAccFilterStatus = 85
    /// 读取BeaconX Pro-T&H设备过滤开关
    case readBXPTHFilterStatus = 86
    /// 读取BXP-DeviceInfo过滤条件开关
    case readBXPDeviceInfoFilterStatus = 87
    /// 读取BXP-Button过滤条件开关
    case readBXPButtonFilterStatus = 88
    /// 读取BXP-Button报警过滤开关
    case readBXPButtonAlarmFilterStatus = 89
    /// 读取BXP-T&S TagID类型开关
    case readFilterByBXPTagIDStatus = 90
    /// 读取BXP-T&S TagID类型精准过滤tagID开关
    case readPreciseMatchTagIDStatus = 91
    /// 读取读取BXP-T&S TagID类型反向过滤tagID开关
    case readReverseFilterTagIDStatus = 92
    /// 读取BXP-T&S TagID过滤规则
    case readFilterBXPTagIDList = 93
    /// 读取BXP-TOF设备过滤开关
    case readFilterBXPTofStatus = 94
    /// 读取BXP-TOF设备过滤MFG code
    case readFilterBXPTofMfgCodeList = 95
    /// 读取PIR过滤开关
    case readFilterByPirStatus = 96
    /// 读取PIR设备过滤sensor_detection_status
    case readFilterByPirDetectionStatus = 97
    /// 读取PIR设备过滤sensor_sensitivity
    case readFilterByPirSensorSensitivity = 98
    /// 读取PIR设备过滤door_status
    case readFilterByPirDoorStatus = 99
    /// 读取PIR设备过滤delay_response_status
    case readFilterByPirDelayResponseStatus = 100
    /// 读取PIR设备Major过滤范围
    case readFilterByPirMajorRange = 101
    /// 读取PIR设备Minor过滤范围
    case readFilterByPirMinorRange = 102
    /// 读取Other过滤条件开关
    case readFilterByOtherStatus = 103
    /// 读取Other过滤条件的逻辑关系
    case readFilterByOtherRelationship = 104
    /// 读取Other的过滤条件列表
    case readFilterByOtherConditions = 105
    /// 读取离线定位功能开关状态
    case readOfflineFixStatus = 106
    /// 读取GPS极限上传开关
    case readGpsLimitUploadStatus = 107
    /// 读取室外蓝牙定位上报间隔
    case readOutdoorBLEReportInterval = 108
    /// 读取室外GPS定位上报间隔
    case readOutdoorGPSReportInterval = 109
    /// 读取蓝牙定位机制
    case readBluetoothFixMechanism = 110
    /// 读取蓝牙定位超时时间
    case readBlePositioningTimeout = 111
    /// 读取蓝牙定位成功MAC数量
    case readBlePositioningNumberOfMac = 112
    /// 读取蓝牙beacon电压上报开关
    case readBeaconVoltageReportInBleFix = 113
    /// 读取GPS定位超时时间
    case readGPSFixPositioningTimeout = 114
    /// 读取GPS定位PDOP
    case readGPSFixPDOP = 115
    /// 关机
    case powerOff = 116
    /// 配置设备重新入网
    case restartDevice = 117
    /// 设备恢复出厂设置
    case factoryReset = 118
    /// 配置时间戳
    case configDeviceTime = 119
    /// 配置时区
    case configTimeZone = 120
    /// 配置设备心跳间隔
    case configHeartbeatInterval = 121
    /// 配置指示灯开关状态
    case configIndicatorSettings = 122
    /// 配置霍尔关机功能
    case configHallPowerOffStatus = 123
    /// 配置关机信息上报状态
    case configShutdownPayloadStatus = 124
    /// 配置三轴唤醒条件
    case configThreeAxisWakeupConditions = 125
    /// 配置运动检测判断
    case configThreeAxisMotionParameters = 126
    /// 清除电池电量数据
    case batteryReset = 127
    /// 配置低电触发心跳开关状态
    case configLowPowerPayloadStatus = 128
    /// 配置低电状态下低电信息包上报间隔
    case configLowPowerPayloadInterval = 129
    /// 配置低电判定条件1对应低电电压值
    case configLowPowerCondition1VoltageThreshold = 130
    /// 配置低电判定条件1对应最小采样间隔
    case configLowPowerCondition1MinSampleInterval = 131
    /// 配置低电判定条件1对应连续采样次数
    case configLowPowerCondition1SampleTimes = 132
    /// 配置低电判定条件2对应低电电压值
    case configLowPowerCondition2VoltageThreshold = 133
    /// 配置低电判定条件2对应最小采样间隔
    case configLowPowerCondition2MinSampleInterval = 134
    /// 配置低电判定条件2对应连续采样次数
    case configLowPowerCondition2SampleTimes = 135
    /// 配置是否需要连接密码
    case configNeedPassword = 136
    /// 配置连接密码
    case configPassword = 137
    /// 配置蓝牙广播超时时间
    case configBroadcastTimeout = 138
    /// 配置Beacon模式开关
    case configBeaconStatus = 139
    /// 配置广播间隔
    case configAdvInterval = 140
    /// 配置蓝牙TX Power
    case configTxPower = 141
    /// 配置蓝牙广播名称
    case configDeviceName = 142
    /// 配置工作模式
    case configWorkMode = 143
    /// 配置待机模式定位策略
    case configStandbyModePositioningStrategy = 144
    /// 配置定期模式定位策略
    case configPeriodicModePositioningStrategy = 145
    /// 配置定期模式上报间隔
    case configPeriodicModeReportInterval = 146
    /// 配置定时模式定位策略
    case configTimingModePositioningStrategy = 147
    /// 配置定时模式时间点
    case configTimingModeReportingTimePoint = 148
    /// 配置运动模式-运动开始事件信息开关
    case configMotionModeEventsNotifyEventOnStart = 149
    /// 配置运动模式-运动开始定位开关
    case configMotionModeEventsFixOnStart = 150
    /// 配置运动开始定位策略
    case configMotionModePosStrategyOnStart = 151
    /// 配置运动开始定位上报次数
    case configMotionModeNumberOfFixOnStart = 152
    /// 配置运动模式-运动中事件信息开关
    case configMotionModeEventsNotifyEventInTrip = 153
    /// 配置运动模式-运动中定位开关
    case configMotionModeEventsFixInTrip = 154
    /// 配置运动中定位策略
    case configMotionModePosStrategyInTrip = 155
    /// 配置运动中定位间隔
    case configMotionModeReportIntervalInTrip = 156
    /// 配置运动模式-运动结束事件信息开关
    case configMotionModeEventsNotifyEventOnEnd = 157
    /// 配置运动模式-运动结束定位开关
    case configMotionModeEventsFixOnEnd = 158
    /// 配置运动结束定位策略
    case configMotionModePosStrategyOnEnd = 159
    /// 配置运动结束定位间隔
    case configMotionModeReportIntervalOnEnd = 160
    /// 配置运动结束定位次数
    case configMotionModeNumberOfFixOnEnd = 161
    /// 配置运动结束判断时间
    case configMotionModeTripEndTimeout = 162
    /// 配置运动模式-静止定位开关
    case configMotionModeEventsFixOnStationaryState = 163
    /// 配置运动静止状态定位策略
    case configPosStrategyOnStationary = 164
    /// 配置运动禁止状态上报间隔
    case configReportIntervalOnStationary = 165
    /// 配置定时+定期模式-定位策略
    case configTimeSegmentedModeStrategy = 166
    /// 配置定时+定期模式-定时时间段
    case configTimeSegmentedModeTimePeriodSetting = 167
    /// 配置rssi过滤规则
    case configRssiFilterValue = 168
    /// 配置广播内容过滤逻辑
    case configFilterRelationship = 169
    /// 配置精准过滤MAC开关
    case configFilterByMacPreciseMatch = 170
    /// 配置反向过滤MAC开关
    case configFilterByMacReverseFilter = 171
    /// 配置MAC过滤规则
    case configFilterMACAddressList = 172
    /// 配置精准过滤Adv Name开关
    case configFilterByAdvNamePreciseMatch = 173
    /// 配置反向过滤Adv Name开关
    case configFilterByAdvNameReverseFilter = 174
    /// 配置Adv Name过滤规则
    case configFilterAdvNameList = 175
    /// 配置iBeacon类型过滤开关
    case configFilterByBeaconStatus = 176
    /// 配置iBeacon类型过滤的Major范围
    case configFilterByBeaconMajor = 177
    /// 配置iBeacon类型过滤的Minor范围
    case configFilterByBeaconMinor = 178
    /// 配置iBeacon类型过滤的UUID
    case configFilterByBeaconUUID = 179
    /// 配置UID类型过滤的开关状态
    case configFilterByUIDStatus = 180
    /// 配置UID类型过滤的Namespace ID
    case configFilterByUIDNamespaceID = 181
    /// 配置UID类型过滤的Instance ID
    case configFilterByUIDInstanceID = 182
    /// 配置URL类型过滤的开关状态
    case configFilterByURLStatus = 183
    /// 配置URL类型过滤的内容
    case configFilterByURLContent = 184
    /// 配置TLM过滤开关
    case configFilterByTLMStatus = 185
    /// 配置TLM过滤数据类型
    case configFilterByTLMVersion = 186
    /// 配置BXP-iBeacon类型过滤开关
    case configFilterByBXPBeaconStatus = 187
    /// 配置BXP-iBeacon类型过滤的Major范围
    case configFilterByBXPBeaconMajor = 188
    /// 配置BXP-iBeacon类型过滤的Minor范围
    case configFilterByBXPBeaconMinor = 189
    /// 配置BXP-iBeacon类型过滤的UUID
    case configFilterByBXPBeaconUUID = 190
    /// 配置BeaconX Pro-ACC设备过滤开关
    case configBXPAccFilterStatus = 191
    /// 配置BeaconX Pro-TH设备过滤开关
    case configBXPTHFilterStatus = 192
    /// 配置BXP-DeviceInfo过滤开关
    case configFilterByBXPDeviceInfoStatus = 193
    /// 配置BXP-Button过滤开关
    case configFilterByBXPButtonStatus = 194
    /// 配置BXP-Button类型过滤内容
    case configFilterByBXPButtonAlarmStatus = 195
    /// 配置BXP-T&S TagID类型过滤开关
    case configFilterByBXPTagIDStatus = 196
    /// 配置BXP-T&S TagID类型精准过滤Tag-ID开关
    case configPreciseMatchTagIDStatus = 197
    /// 配置BXP-T&S TagID类型反向过滤Tag-ID开关
    case configReverseFilterTagIDStatus = 198
    /// 配置BXP-T&S TagID过滤规则
    case configFilterBXPTagIDList = 199
    /// 配置BXP-TOF设备过滤开关
    case configFilterByTofStatus = 200
    /// 配置BXP-TOF设备过滤开关
    case configFilterBXPTofList = 201
    /// 配置PIR设备过滤开关
    case configFilterByPirStatus = 202
    /// 配置PIR设备过滤sensor_detection_status
    case configFilterByPirDetectionStatus = 203
    /// 配置PIR设备过滤sensor_sensitivity
    case configFilterByPirSensorSensitivity = 204
    /// 配置PIR设备过滤door_status
    case configFilterByPirDoorStatus = 205
    /// 配置PIR设备过滤delay_response_status
    case configFilterByPirDelayResponseStatus = 206
    /// 配置PIR设备Major过滤范围
    case configFilterByPirMajor = 207
    /// 配置PIR设备Minor过滤范围
    case configFilterByPirMinor = 208
    /// 配置Other过滤关系开关
    case configFilterByOtherStatus = 209
    /// 配置Other过滤条件逻辑关系
    case configFilterByOtherRelationship = 210
    /// 配置Other过滤条件列表
    case configFilterByOtherConditions = 211
    /// 连接设备时候发送密码
    case connectPassword = 212
    /// 读取LoRaWAN网络状态
    case readLorawanNetworkStatus = 213
    /// 读取LoRaWAN频段
    case readLorawanRegion = 214
    /// 读取LoRaWAN入网类型
    case readLorawanModem = 215
    /// 读取LoRaWAN DEVEUI
    case readLorawanDEVEUI = 216
    /// 读取LoRaWAN APPEUI
    case readLorawanAPPEUI = 217
    /// 读取LoRaWAN APPKEY
    case readLorawanAPPKEY = 218
    /// 读取LoRaWAN DEVADDR
    case readLorawanDEVADDR = 219
    /// 读取LoRaWAN APPSKEY
    case readLorawanAPPSKEY = 220
    /// 读取LoRaWAN NWKSKEY
    case readLorawanNWKSKEY = 221
    /// 读取ADR_ACK_LIMIT
    case readLorawanADRACKLimit = 222
    /// 读取ADR_ACK_DELAY
    case readLorawanADRACKDelay = 223
    /// 读取LoRaWAN CH
    case readLorawanCH = 224
    /// 读取LoRaWAN DR
    case readLorawanDR = 225
    /// 读取LoRaWAN数据发送策略
    case readLorawanUplinkStrategy = 226
    /// 读取dutycyle
    case readLorawanDutyCycleStatus = 227
    /// 读取同步时间同步间隔
    case readLorawanDevTimeSyncInterval = 228
    /// 读取网络确认间隔
    case readLorawanNetworkCheckInterval = 229
    /// 读取心跳包上行配置
    case readHeartbeatPayloadData = 230
    /// 读取低电信息包上行配置
    case readLowPowerPayloadData = 231
    /// 读取事件信息包上行配置
    case readEventPayloadData = 232
    /// 读取定位包上行配置
    case readPositioningPayloadData = 233
    /// 读取震动检测包上行配置
    case readShockPayloadData = 234
    /// 读取闲置检测包上行配置
    case readManDownDetectionPayloadData = 235
    /// 读取防拆报警检测包上行配置
    case readTamperAlarmPayloadData = 236
    /// 读取GPS极限定位包上行配置
    case readGPSLimitPayloadData = 237
    /// 读取下行请求定位策略
    case readDownlinkPositioningStrategy = 238
    /// 读取震动检测状态
    case readShockDetectionStatus = 239
    /// 读取震动检测阈值
    case readShockThresholds = 240
    /// 读取震动上法间隔
    case readShockDetectionReportInterval = 241
    /// 读取震动次数判断间隔
    case readShockTimeout = 242
    /// 读取闲置功能使能
    case readManDownDetection = 243
    /// 读取闲置超时时间
    case readIdleDetectionTimeout = 244
    /// 读取防拆报警开关
    case readTamperAlarmStatus = 245
    /// 读取防拆报警阈值
    case readTamperAlarmThresholds = 246
    /// 读取防拆报警上传间隔
    case readTamperAlarmReportInterval = 247
    /// 配置LoRaWAN的region
    case configRegion = 248
    /// 配置LoRaWAN的入网类型
    case configModem = 249
    /// 配置LoRaWAN的devEUI
    case configDEVEUI = 250
    /// 配置LoRaWAN的appEUI
    case configAPPEUI = 251
    /// 配置LoRaWAN的appKey
    case configAPPKEY = 252
    /// 配置LoRaWAN的DevAddr
    case configDEVADDR = 253
    /// 配置LoRaWAN的APPSKEY
    case configAPPSKEY = 254
    /// 配置LoRaWAN的NwkSKey
    case configNWKSKEY = 255
    /// 配置ADR_ACK_LIMIT
    case configLorawanADRACKLimit = 256
    /// 配置ADR_ACK_DELAY
    case configLorawanADRACKDelay = 257
    /// 配置LoRaWAN的CH值
    case configCHValue = 258
    /// 配置LoRaWAN的DR值
    case configDRValue = 259
    /// 配置LoRaWAN数据发送策略
    case configUplinkStrategy = 260
    /// 配置LoRaWAN的duty cycle
    case configDutyCycleStatus = 261
    /// 配置LoRaWAN的同步指令间隔
    case configTimeSyncInterval = 262
    /// 配置LoRaWAN的LinkCheckReq间隔
    case configNetworkCheckInterval = 263
    /// 配置心跳包上行配置
    case configHeartbeatPayload = 264
    /// 配置低电信息包上行配置
    case configLowPowerPayload = 265
    /// 配置事件信息包上行配置
    case configEventPayloadWithMessageType = 266
    /// 配置定位包上行配置
    case configPositioningPayload = 267
    /// 配置震动检测包上行配置
    case configShockPayload = 268
    /// 配置闲置检测包上行配置
    case configManDownDetectionPayload = 269
    /// 配置防拆报警检测包上行配置
    case configTamperAlarmPayload = 270
    /// 配置GPS极限定位包上行配置
    case configGPSLimitPayload = 271
    /// 配置下行请求定位策略
    case configDownlinkPositioningStrategyy = 272
    /// 配置震动检测使能
    case configShockDetectionStatus = 273
    /// 配置震动检测阈值
    case configShockThresholds = 274
    /// 配置震动上发间隔
    case configShockDetectionReportInterval = 275
    /// 配置震动次数判断间隔
    case configShockTimeout = 276
    /// 配置闲置功能使能
    case configManDownDetectionStatus = 277
    /// 配置闲置超时时间
    case configIdleDetectionTimeout = 278
    /// 闲置状态清除
    case configIdleStutasReset = 279
    /// 配置防拆报警开关
    case configTamperAlarmStatus = 280
    /// 配置防拆报警阈值
    case configTamperAlarmThresholds = 281
    /// 配置防拆报警上报间隔
    case configTamperAlarmReportInterval = 282
    /// 配置离线定位功能开关状态
    case configOfflineFix = 283
    /// 配置GPS极限上传开关
    case configGpsLimitUploadStatus = 284
    /// 配置室外蓝牙定位上报间隔
    case configOutdoorBLEReportInterval = 285
    /// 配置室外GPS定位上报间隔
    case configOutdoorGPSReportInterval = 286
    /// 配置蓝牙定位机制
    case configBluetoothFixMechanism = 287
    /// 配置蓝牙定位超时时间
    case configBlePositioningTimeout = 288
    /// 配置蓝牙定位mac数量
    case configBlePositioningNumberOfMac = 289
    /// 配置蓝牙beacon电压上报开关
    case configBeaconVoltageReportInBleFixStatus = 290
    /// 配置GPS定位超时时间
    case configGPSFixPositioningTimeout = 291
    /// 配置GPS定位PDOP
    case configGPSFixPDOP = 292
    /// 读取多少天本地存储的数据
    case readNumberOfDaysStoredData = 293
    /// 清除存储的所有数据
    case clearAllDatas = 294
    /// 暂停/恢复数据传输
    case pauseSendLocalData = 295
}
