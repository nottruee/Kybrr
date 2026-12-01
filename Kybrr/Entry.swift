//
//  Entry.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import Foundation
import SwiftData

@Model
final class Entry {
    var title: String = ""
    var createdAt: Date
    var encryptedText: Data   // AES-256-GCM blob — plaintext never touches disk

    init(text: String, title: String = "", createdAt: Date = .now) throws {
        self.title = title
        self.createdAt = createdAt
        self.encryptedText = try Crypto.encrypt(text, using: Crypto.key())
    }

    func text() throws -> String {
        try Crypto.decrypt(encryptedText, using: Crypto.key())
    }
}

