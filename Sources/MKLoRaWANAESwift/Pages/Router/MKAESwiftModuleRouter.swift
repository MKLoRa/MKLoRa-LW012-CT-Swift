//
//  MKAESwiftModuleRouter.swift
//  MKLoRaWANAESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKLoRaSwiftCommonModule

/// 模块页面路由（替代 OC CTMediator 的 `Target_LoRaWANAE_Module`）
///
/// OC 通过 `Action_LoRaWANAE_Module_ScanController:` / `Action_LoRaWANAE_Module_AboutController:`
/// 对外提供页面，Swift 直接用静态方法返回控制器，宿主自行决定 push 还是 present。
@MainActor
public enum MKAESwiftModuleRouter {

    /// 扫描页面
    /// - Parameter deviceType: 设备类型，对应 OC 的 `vc.deviceType = [params[@"deviceType"] integerValue]`
    public static func scanController(deviceType: Int = 0) -> UIViewController {
        let vc = MKAESwiftScanController()
        vc.deviceType = deviceType
        return vc
    }

    /// 关于页面
    public static func aboutController() -> UIViewController {
        let vc = MKLoRaSwiftAboutController()
        vc.pageProtocol = MKAESwiftAboutModel()
        return vc
    }
}
