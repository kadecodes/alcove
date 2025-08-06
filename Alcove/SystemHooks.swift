//
//  SystemHooks.swift
//  Alcove
//
//  Created by Kenny Adenusi on 8/5/25.
//

import Foundation
import CoreAudio
// Add this import for display services
import CoreGraphics

func getSystemVolume() -> Float {
    // ... your existing volume code (no changes needed here)
    var defaultOutputDeviceID = AudioDeviceID(0)
    var propertyAddress = AudioObjectPropertyAddress(
        mSelector: kAudioHardwarePropertyDefaultOutputDevice,
        mScope: kAudioObjectPropertyScopeGlobal,
        mElement: kAudioObjectPropertyElementMain
    )
    var size = UInt32(MemoryLayout.size(ofValue: defaultOutputDeviceID))

    let status = AudioObjectGetPropertyData(
        AudioObjectID(kAudioObjectSystemObject),
        &propertyAddress,
        0,
        nil,
        &size,
        &defaultOutputDeviceID
    )

    guard status == noErr else { return -1 }

    propertyAddress = AudioObjectPropertyAddress(
        mSelector: kAudioDevicePropertyVolumeScalar,
        mScope: kAudioDevicePropertyScopeOutput,
        mElement: 0
    )

    var volume: Float = 0
    size = UInt32(MemoryLayout.size(ofValue: volume))

    AudioObjectGetPropertyData(
        defaultOutputDeviceID,
        &propertyAddress,
        0,
        nil,
        &size,
        &volume
    )

    return volume
}

// --- UPDATED FUNCTION ---
func getBrightness() -> Float {
    var brightness: Float = 0.0
    let service = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IODisplayConnect"))
    
    // Using a private API for simplicity as public APIs are very complex.
    // This is a common practice in utilities that need this functionality.
    IODisplayGetFloatParameter(service, 0, kIODisplayBrightnessKey as CFString, &brightness)
    
    IOObjectRelease(service)
    return brightness
}

func isDNDEnabled() -> Bool {
    // ... your existing DND code (no changes needed here)
    let task = Process()
    task.executableURL = URL(fileURLWithPath: "/usr/bin/defaults")
    task.arguments = ["-currentHost", "read", "com.apple.notificationcenterui", "doNotDisturb"]

    let pipe = Pipe()
    task.standardOutput = pipe

    do {
        try task.run()
    } catch {
        print("Error running task: \(error)")
        return false
    }

    let data = pipe.fileHandleForReading.readDataToEndOfFile()
    let output = String(data: data, encoding: .utf8) ?? ""

    return output.contains("1")
}
