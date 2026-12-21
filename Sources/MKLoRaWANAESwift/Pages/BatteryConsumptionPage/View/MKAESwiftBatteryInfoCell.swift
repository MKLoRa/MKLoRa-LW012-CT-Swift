//
//  MKAESwiftBatteryInfoCell.swift
//  MKLoRaWANAESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

// MARK: - Model

public class MKAESwiftBatteryInfoCellModel {

    public var msg: String = ""

    public var workTimes: String = ""

    public var advCount: String = ""

    public var axisWakeupTimes: String = ""

    public var blePostionTimes: String = ""

    public var gpsPostionTimes: String = ""

    public var loraSendCount: String = ""

    public var loraPowerConsumption: String = ""

    public var batteryPower: String = ""

    public var motionStaticUploadReportTime: String = ""

    public var motionMoveUploadReportTime: String = ""

    public init() {}

    /// 对齐 OC `mk_modelSetWithJSON:`
    public func setValuesWithJSON(_ json: [String: Any]) {
        workTimes = MKValid.safeString(json["workTimes"])
        advCount = MKValid.safeString(json["advCount"])
        axisWakeupTimes = MKValid.safeString(json["axisWakeupTimes"])
        blePostionTimes = MKValid.safeString(json["blePostionTimes"])
        gpsPostionTimes = MKValid.safeString(json["gpsPostionTimes"])
        loraSendCount = MKValid.safeString(json["loraSendCount"])
        loraPowerConsumption = MKValid.safeString(json["loraPowerConsumption"])
        batteryPower = MKValid.safeString(json["batteryPower"])
        motionStaticUploadReportTime = MKValid.safeString(json["motionStaticUploadReportTime"])
        motionMoveUploadReportTime = MKValid.safeString(json["motionMoveUploadReportTime"])
    }
}

// MARK: - Cell

public class MKAESwiftBatteryInfoCell: MKSwiftBaseCell {

    public var dataModel: MKAESwiftBatteryInfoCellModel? {
        didSet {
            updateContent()
        }
    }

    // MARK: - Class Methods

    public class func initCellWithTableView(_ tableView: UITableView) -> MKAESwiftBatteryInfoCell {
        let identifier = "MKAESwiftBatteryInfoCellIdenty"

        if let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as? MKAESwiftBatteryInfoCell {

            return cell

        }

        return MKAESwiftBatteryInfoCell(style: .default, reuseIdentifier: identifier)
    }

    // MARK: - Initialization

    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(msgLabel)
        contentView.addSubview(workTimeLabel)
        contentView.addSubview(advCountLabel)
        contentView.addSubview(axisPostionLabel)
        contentView.addSubview(blePostionLabel)
        contentView.addSubview(gpsPostionLabel)
        contentView.addSubview(loraPowerLabel)
        contentView.addSubview(loraSendCountLabel)
        contentView.addSubview(batteryPowerLabel)
        contentView.addSubview(motionStaticLabel)
        contentView.addSubview(motionMoveLabel)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout

    public override func layoutSubviews() {
        super.layoutSubviews()

        msgLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalToSuperview().offset(10)
            make.height.equalTo(MKFont.font(15).lineHeight)
        }

        workTimeLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.msgLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        advCountLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.workTimeLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        axisPostionLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.advCountLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        blePostionLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.axisPostionLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        gpsPostionLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.blePostionLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        loraSendCountLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.gpsPostionLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        loraPowerLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.loraSendCountLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        batteryPowerLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.loraPowerLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        motionStaticLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.batteryPowerLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        motionMoveLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(self.motionStaticLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }
    }

    // MARK: - Private method

    private func updateContent() {
        guard let dataModel = dataModel else { return }

        msgLabel.text = MKValid.safeString(dataModel.msg)
        workTimeLabel.text = MKValid.safeString(dataModel.workTimes) + " s"
        advCountLabel.text = MKValid.safeString(dataModel.advCount) + " times"
        axisPostionLabel.text = MKValid.safeString(dataModel.axisWakeupTimes) + "s"
        blePostionLabel.text = MKValid.safeString(dataModel.blePostionTimes) + "s"
        gpsPostionLabel.text = MKValid.safeString(dataModel.gpsPostionTimes) + "s"
        loraPowerLabel.text = MKValid.safeString(dataModel.loraPowerConsumption) + " mAS"
        loraSendCountLabel.text = MKValid.safeString(dataModel.loraSendCount) + " times"
        batteryPowerLabel.text = String(format: "%.3f %@",
                                        Double(Int(dataModel.batteryPower) ?? 0) * 0.001,
                                        "mAH")
        motionStaticLabel.text = MKValid.safeString(dataModel.motionStaticUploadReportTime) + " peices of payload 1"
        motionMoveLabel.text = MKValid.safeString(dataModel.motionMoveUploadReportTime) + " peices of payload 2"

        setNeedsLayout()
    }

    // MARK: - UI Components

    private lazy var msgLabel: UILabel = {
        let label = UILabel()
        label.textColor = MKColor.defaultText
        label.textAlignment = .left
        label.font = MKFont.font(15)
        return label
    }()

    private lazy var workTimeLabel = fetchValueLabel()

    private lazy var advCountLabel = fetchValueLabel()

    private lazy var axisPostionLabel = fetchValueLabel()

    private lazy var blePostionLabel = fetchValueLabel()

    private lazy var gpsPostionLabel = fetchValueLabel()

    private lazy var loraSendCountLabel = fetchValueLabel()

    private lazy var loraPowerLabel = fetchValueLabel()

    private lazy var batteryPowerLabel = fetchValueLabel()

    private lazy var motionStaticLabel = fetchValueLabel()

    private lazy var motionMoveLabel = fetchValueLabel()

    private func fetchValueLabel() -> UILabel {
        let label = UILabel()
        label.textColor = MKColor.defaultText
        label.textAlignment = .left
        label.font = MKFont.font(13)
        return label
    }
}
