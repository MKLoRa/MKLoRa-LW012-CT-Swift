//
//  MKAESwiftDebuggerModel.swift
//  MKLoRaWANAESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation

import MKLoRaSwiftCommonModule

public class MKAESwiftDebuggerModel: NSObject, MKLoRaSwiftDebuggerPageProtocol {

    /// 设备mac地址，由控制器赋值
    public var macAddress: String = ""

    private var logBlock: ((String) -> Void)?

    private let databaseName = "MKAELogDB"

    private let tableName = "MKAELogDataTable"

    // MARK: - MKLoRaSwiftDebuggerPageProtocol

    /// 设备连接状态，由 CentralManager 实时提供
    public var isDeviceConnected: Bool {
        MKAESwiftCentralManager.shared.connectStatus == .connected
    }

    public func fetchLogData(sucBlock: @escaping ([[String: Any]]) -> Void,
                             failedBlock: @escaping (NSError) -> Void) {
        MKLoRaSwiftLogDatabaseManager.readLocalLogs(macAddress: macAddress,
                                                    databaseName: databaseName,
                                                    tableName: tableName,
                                                    sucBlock: { logList in
                                                        sucBlock(logList.map { $0 as [String: Any] })
                                                    },
                                                    failedBlock: failedBlock)
    }

    public func deleteAllLogs(sucBlock: @escaping () -> Void,
                              failedBlock: @escaping (NSError) -> Void) {
        MKLoRaSwiftLogDatabaseManager.deleteDatas(macAddress: macAddress,
                                                  databaseName: databaseName,
                                                  tableName: tableName,
                                                  sucBlock: sucBlock,
                                                  failedBlock: failedBlock)
    }

    public func insertLogDatas(_ logList: [[String: Any]],
                               macAddress: String,
                               sucBlock: @escaping () -> Void,
                               failedBlock: @escaping (NSError) -> Void) {
        MKLoRaSwiftLogDatabaseManager.insertLogDatas(logList,
                                                     macAddress: macAddress,
                                                     databaseName: databaseName,
                                                     tableName: tableName,
                                                     sucBlock: sucBlock,
                                                     failedBlock: failedBlock)
    }

    public func startDebuggerMode(logBlock: @escaping (String) -> Void) {
        self.logBlock = logBlock
        MKAESwiftCentralManager.shared.logDelegate = self
        _ = MKAESwiftCentralManager.shared.notifyLogData(true)
    }

    public func stopDebuggerMode() {
        logBlock = nil
        _ = MKAESwiftCentralManager.shared.notifyLogData(false)
    }

    // MARK: - MKLoRaSwiftDebuggerPageProtocol optional

    public func debuggerModeStartNotificationName() -> String? {
        "mk_ae_startDebuggerMode"
    }

    public func debuggerModeStopNotificationName() -> String? {
        "mk_ae_stopDebuggerMode"
    }

    public func popToRootViewControllerNotificationName() -> String? {
        "mk_ae_popToRootViewControllerNotification"
    }

    public func peripheralConnectStateChangedNotificationName() -> String? {
        "mk_ae_peripheralConnectStateChangedNotification"
    }
}

// MARK: - MKAESwiftCentralManagerLogDelegate
extension MKAESwiftDebuggerModel: MKAESwiftCentralManagerLogDelegate {

    public func mk_ae_receiveLog(_ deviceLog: String) {
        guard let logBlock = logBlock, !deviceLog.isEmpty else { return }
        logBlock(deviceLog)
    }
}
