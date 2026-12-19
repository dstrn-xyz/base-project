/*
 * copyright 2019-2026 dstrn
 * licensed under the apache license, version 2.0
 * https://www.apache.org/licenses/LICENSE-2.0
 *
 * battery plugin: ios native implementation
 * matches native/plugins/battery/index.js method names
 */

import Foundation
import UIKit

struct BatteryPlugin {
    weak var bridge: Bridge?

    func handle(method: String, params: [String: Any], callId: String) {
        switch method {
        case "getState":
            bridge?.resolve(callId: callId, result: readState())
        default:
            bridge?.reject(callId: callId, error: "battery: unknown method \(method)")
        }
    }

    private func readState() -> [String: Any] {
        let device = UIDevice.current
        let wasMonitoring = device.isBatteryMonitoringEnabled
        device.isBatteryMonitoringEnabled = true
        // restore the global flag so one read does not leave monitoring enabled
        defer { device.isBatteryMonitoringEnabled = wasMonitoring }
        let raw = device.batteryLevel
        // batteryLevel reports -1 until monitoring has a reading so null is the honest level there
        let level: Any = raw < 0 ? NSNull() : Double(raw)
        return [
            "available": raw >= 0,
            "level": level,
            "state": label(device.batteryState),
            "scale": 1,
        ]
    }

    private func label(_ value: UIDevice.BatteryState) -> String {
        switch value {
        case .charging:
            return "charging"
        case .full:
            return "full"
        case .unplugged:
            return "discharging"
        default:
            return "unknown"
        }
    }
}
