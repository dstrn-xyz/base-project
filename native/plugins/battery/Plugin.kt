/*
 * copyright 2019-2026 dstrn
 * licensed under the apache license, version 2.0
 * https://www.apache.org/licenses/LICENSE-2.0
 *
 * battery plugin: android native implementation
 * matches native/plugins/battery/index.js method names
 */

package com.dframework.native

import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import org.json.JSONObject

class BatteryPlugin(private val context: Context, private val bridge: Bridge) {
    fun handle(method: String, args: JSONObject, callId: String) {
        when (method) {
            "getState" -> bridge.resolve(callId, readState())
            else -> bridge.reject(callId, "battery: unknown method $method")
        }
    }

    private fun readState(): JSONObject {
        val manager = context.getSystemService(Context.BATTERY_SERVICE) as? BatteryManager
        // sticky intent is the only source for charge status without holding a receiver open
        val sticky = context.registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
        val capacity = manager?.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY) ?: -1
        val levelKnown = capacity in 0..100
        val status = sticky?.getIntExtra(BatteryManager.EXTRA_STATUS, BatteryManager.BATTERY_STATUS_UNKNOWN)
            ?: BatteryManager.BATTERY_STATUS_UNKNOWN

        val result = JSONObject()
        result.put("available", levelKnown)
        if (levelKnown) {
            result.put("level", capacity / 100.0)
        } else {
            result.put("level", JSONObject.NULL)
        }
        result.put("state", when (status) {
            BatteryManager.BATTERY_STATUS_FULL -> "full"
            BatteryManager.BATTERY_STATUS_CHARGING -> "charging"
            BatteryManager.BATTERY_STATUS_DISCHARGING -> "discharging"
            else -> "unknown"
        })
        result.put("scale", 1)
        return result
    }
}
