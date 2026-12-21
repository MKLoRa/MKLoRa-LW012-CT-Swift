//
//  MKAESwiftUpdateModel.swift
//  MKLoRaWANAESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation
import CoreBluetooth

import MKLoRaSwiftCommonModule

public class MKAESwiftUpdateModel: NSObject, MKLoRaSwiftUpdatePageProtocol {

    // MARK: - MKLoRaSwiftUpdatePageProtocol

    public func mk_lora_update_useDFUWapper() -> Bool {
        false
    }

    public func mk_lora_update_peripheral() -> CBPeripheral? {
        MKAESwiftCentralManager.shared.peripheral()
    }

    public func mk_lora_update_startDfuNotificationName() -> String? {
        "mk_ae_startDfuProcessNotification"
    }

    public func mk_lora_update_centralManagerDealloc() {
        MKAESwiftCentralManager.sharedDealloc()
    }

    public func mk_lora_update_cleanUpAfterUpdate() {
        MKAESwiftCentralManager.sharedDealloc()
        NotificationCenter.default.post(name: .mk_ae_centralDeallocNotification, object: nil)
    }
}
