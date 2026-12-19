/*
 * copyright 2019-2026 dstrn
 * licensed under the apache license, version 2.0
 * https://www.apache.org/licenses/LICENSE-2.0
 *
 * battery plugin: desktop rust implementation
 * reads the linux power_supply sysfs node, the only battery source reachable
 * with the template dependency set
 * matches native/plugins/battery/index.js method names
 */

pub fn handle(method: &str, _params: &serde_json::Value) -> (bool, serde_json::Value, serde_json::Value) {
    match method {
        "getState" => get_state(),
        _ => (false, serde_json::json!(null), serde_json::json!(format!("battery: unknown method {}", method))),
    }
}

#[cfg(target_os = "linux")]
fn get_state() -> (bool, serde_json::Value, serde_json::Value) {
    let base = "/sys/class/power_supply/BAT0";
    let capacity = std::fs::read_to_string(format!("{}/capacity", base))
        .ok()
        .and_then(|raw| raw.trim().parse::<f64>().ok())
        .filter(|percent| (0.0..=100.0).contains(percent));
    let status = std::fs::read_to_string(format!("{}/status", base))
        .ok()
        .map(|raw| raw.trim().to_string());

    let state = match status.as_deref() {
        Some("Charging") => "charging",
        Some("Full") => "full",
        Some("Discharging") => "discharging",
        _ => "unknown",
    };
    let level = capacity.map(|percent| percent / 100.0);

    let result = serde_json::json!({
        "available": level.is_some(),
        "level": level,
        "state": state,
        "scale": 1,
    });
    (true, result, serde_json::json!(null))
}

#[cfg(not(target_os = "linux"))]
fn get_state() -> (bool, serde_json::Value, serde_json::Value) {
    // no battery api among the template crates so report the method as unknown and let the js reference answer
    (false, serde_json::json!(null), serde_json::json!("battery: unknown method getState"))
}
