//
//  LockGate.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import LocalAuthentication
import SwiftUI

@MainActor
struct LockGate: View {
    @Environment(\.scenePhase) private var scenePhase

    @State private var isUnlocked = false
    @State private var noAuthAvailable = false

    var body: some View {
        Group {
            if isUnlocked || noAuthAvailable {
                ContentView()
            } else {
                VStack(spacing: 16) {
                    /*Image(systemName: "lock.shield")
                        .font(.system(size: 56))
                        .foregroundStyle(.tint)*/
                    Text("Journal locked")
                        .font(.title2)
                    Button("Unlock") { Task { await authenticate() } }
                        .buttonStyle(.borderedProminent)
                }
            }
        }
        .task { await authenticate() }
        // Relock whenever the app leaves the foreground
        .onChange(of: scenePhase) { _, phase in
            if phase != .active { isUnlocked = false }
        }
    }

    private func authenticate() async {
        let context = LAContext()
        var error: NSError?

        // No passcode/biometrics set on this device at all →
        // a permanently locked journal would be unopenable, so just open.
        guard context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) else {
            noAuthAvailable = true
            return
        }

        // .deviceOwnerAuthentication = Face ID/Touch ID, falls back to passcode
        if let success = try? await context.evaluatePolicy(
            .deviceOwnerAuthentication,
            localizedReason: "Unlock your journal"
        ) {
            isUnlocked = success
        }
    }
}
