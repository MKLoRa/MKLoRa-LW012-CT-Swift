//
//  MKAESwiftTaskAdopterKey.swift
//  MKLoRaWANAESwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation

/// 任务解析字典的 key（对应 OC `mk_ae_totalNumKey` / `mk_ae_totalIndexKey` / `mk_ae_contentKey`）
public enum MKAESwiftTaskAdopterKey {
    /// 分帧数据总条数
    public static let totalNum = "mk_ae_totalNumKey"
    /// 分帧数据当前序号
    public static let totalIndex = "mk_ae_totalIndexKey"
    /// 分帧数据内容
    public static let content = "mk_ae_contentKey"
}
