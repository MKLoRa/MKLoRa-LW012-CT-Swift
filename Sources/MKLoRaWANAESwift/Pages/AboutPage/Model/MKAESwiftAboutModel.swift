//
//  MKAESwiftAboutModel.swift
//  MKLoRaWANAESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// About 页面数据模型（对应 OC `MKAEAboutModel`）
public class MKAESwiftAboutModel: MKLoRaSwiftAboutPageProtocol {

    public var appName = ""

    public var appVersionLabel = ""

    public var firmwareLabel = ""

    public init() {
        appName = "LW012-CT"
        // 与 OC 一致：AE 的 App 版本号写死在模型里
        appVersionLabel = "APP Version:1.0.4"
        firmwareLabel = "FW Version:V1.0"
    }

    public var aboutIcon: UIImage? {
        MKAESwiftResource.icon(name: "ae_aboutIcon")
    }

    public var bottomIcon: UIImage? {
        MKAESwiftResource.icon(name: "ae_aboutBottomIcon")
    }
}
