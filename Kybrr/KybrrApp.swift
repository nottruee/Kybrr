//
//  KybrrApp.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import SwiftUI
import SwiftData

@main
struct KybrrApp: App {
    var body: some Scene {
        WindowGroup {
            LockGate()
        }
        .modelContainer(for: Entry.self)
    }
}
