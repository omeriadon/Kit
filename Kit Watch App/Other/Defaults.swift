//
//  Defaults.swift
//  Kit Watch App
//
//  Created by Adon Omeri on 28/12/2025.
//

import Defaults
import Foundation

extension Defaults.Keys {
    static let metronomeSpeed = Key<Int>("metronomeSpeed", default: 30)
    static let metronomeHaptics = Key<Bool>("metronomeHaptics", default: true)

}
