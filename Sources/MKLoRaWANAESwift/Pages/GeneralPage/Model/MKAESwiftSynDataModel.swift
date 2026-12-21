//
//  MKAESwiftSynDataModel.swift
//  MKLoRaWANAESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule
import MKSwiftBleModule
import MKLoRaSwiftCommonModule

public class MKAESwiftSynDataModel: NSObject, MKLoRaSwiftSynDataPageProtocol, MKAESwiftStorageDataDelegate {

    private var receiveHandler: ((String) -> Void)?

    private lazy var formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "YYYY/MM/dd hh:mm:ss"
        return formatter
    }()

    // MARK: - 设备通信

    public func readNumberOfDaysStoredData(days: Int,
                                           sucBlock: @escaping () -> Void,
                                           failedBlock: @escaping (NSError) -> Void) {
        MKAESwiftInterface.ae_readNumberOfDaysStoredData(days, sucBlock: sucBlock, failedBlock: { error in
            failedBlock(error as NSError)
        })
    }

    public func pauseSendLocalData(_ pause: Bool,
                                   sucBlock: @escaping () -> Void,
                                   failedBlock: @escaping (NSError) -> Void) {
        MKAESwiftInterface.ae_pauseSendLocalData(pause, sucBlock: sucBlock, failedBlock: { error in
            failedBlock(error as NSError)
        })
    }

    public func clearAllDatas(sucBlock: @escaping () -> Void,
                              failedBlock: @escaping (NSError) -> Void) {
        MKAESwiftInterface.ae_clearAllDatas(sucBlock: sucBlock, failedBlock: { error in
            failedBlock(error as NSError)
        })
    }

    public func startReceiveStorageData(handler: @escaping (String) -> Void) {
        receiveHandler = handler
        _ = MKAESwiftCentralManager.shared.notifyStorageData(true)
        MKAESwiftCentralManager.shared.dataDelegate = self
    }

    public func stopReceiveStorageData() {
        _ = MKAESwiftCentralManager.shared.notifyStorageData(false)
    }

    public func keepAlive() {
        MKAESwiftInterface.ae_readThreeAxisWakeupConditions(sucBlock: { _ in
        }, failedBlock: { _ in
        })
    }

    // MARK: - 数据解析

    public func parseSynDataSummary(_ content: String) -> [String: Any] {
        let number = MKSwiftBleSDKAdopter.getDecimalWithHex(content, range: NSRange(location: 10, length: 2))
        let totalSum = MKSwiftBleSDKAdopter.getDecimalStringWithHex(content, range: NSRange(location: 12, length: 4))
        return [
            "dataNumber": number,
            "totalSum": MKValid.safeString(totalSum),
        ]
    }

    public func parseSynDataContent(_ content: String) -> [[String: Any]] {
        guard content.count > 12 else { return [] }
        let contentString = String(content[content.index(content.startIndex, offsetBy: 12)...])

        var index = 0
        var dataList: [[String: Any]] = []
        let date = formatter.string(from: Date())
        for _ in 0 ..< contentString.count {
            if index >= contentString.count {
                break
            }
            let subLen = MKSwiftBleSDKAdopter.getDecimalWithHex(contentString, range: NSRange(location: index, length: 2))
            index += 2
            if contentString.count < (index + subLen * 2) {
                break
            }
            let subContent = (contentString as NSString).substring(with: NSRange(location: index, length: subLen * 2))
            index += subLen * 2
            let dic: [String: Any] = [
                "date": date,
                "rawData": subContent,
            ]
            dataList.append(dic)
        }
        return dataList
    }

    // MARK: - 本地缓存

    public func readLocalData(sucBlock: @escaping ([[String: Any]]) -> Void,
                              failedBlock: @escaping (NSError) -> Void) {
        MKLoRaSwiftSyncDatabaseManager.readDataList(databaseName: "LoRaWANMTDB",
                                                    tableName: "LoRaWANMTTable",
                                                    sucBlock: sucBlock,
                                                    failedBlock: failedBlock)
    }

    @discardableResult
    public func clearLocalData() -> Bool {
        MKLoRaSwiftSyncDatabaseManager.clearDataTable(databaseName: "LoRaWANMTDB",
                                                      tableName: "LoRaWANMTTable")
    }

    public func saveLocalDataList(_ dataList: [[String: Any]],
                                  sucBlock: @escaping () -> Void,
                                  failedBlock: @escaping (NSError) -> Void) {
        MKLoRaSwiftSyncDatabaseManager.insertDataList(dataList,
                                                      databaseName: "LoRaWANMTDB",
                                                      tableName: "LoRaWANMTTable",
                                                      sucBlock: sucBlock,
                                                      failedBlock: failedBlock)
    }

    // MARK: - 页面配置

    public var synDataPageTitle: String {
        "Local Data Sync"
    }

    public var synDataPageExportFileName: String {
        "LoRaWAN-MT Data.txt"
    }

    public var synDataPageDaysKey: String {
        "ae_readRecordDataDayNumKey"
    }

    public var synDataPageTotalSumKey: String {
        "ae_recordDataTotalSumKey"
    }

    public var synDataPageShowMacAddress: Bool {
        false
    }

    public var synDataPageShowRSSI: Bool {
        false
    }

    public var synDataPageShowDeviceType: Bool {
        false
    }

    public var synDataPageExportDetail: Bool {
        false
    }

    public var synDataPagePauseOnBack: Bool {
        true
    }

    public func synDataPageIcon(type: MKLoRaSwiftSynDataPageIconType) -> UIImage? {
        switch type {
        case .syncEnable:
            return MKAESwiftResource.icon(name: "ae_sync_enableIcon")
        case .syncDisable:
            return MKAESwiftResource.icon(name: "ae_sync_disableIcon")
        case .deleteEnable:
            return MKAESwiftResource.icon(name: "ae_delete_enableIcon")
        case .deleteDisable:
            return MKAESwiftResource.icon(name: "ae_delete_disableIcon")
        case .exportEnable:
            return MKAESwiftResource.icon(name: "ae_export_enableIcon")
        case .exportDisable:
            return MKAESwiftResource.icon(name: "ae_export_disableIcon")
        }
    }

    // MARK: - MKAESwiftStorageDataDelegate

    public func mk_ae_receiveStorageData(_ content: String) {
        receiveHandler?(content)
    }
}
