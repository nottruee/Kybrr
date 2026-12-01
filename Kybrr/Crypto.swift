//
//  Crypto.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import Foundation
import CryptoKit

enum CryptoError: Error {
    case sealingFailed
}

enum Crypto {
    /// Returns the stored key, creating one on first launch.
    static func key() throws -> SymmetricKey {
        if let existing = try Keychain.loadKey() {
            return existing
        }
        let fresh = SymmetricKey(size: .bits256)
        try Keychain.saveKey(fresh)
        return fresh
    }

    static func encrypt(_ text: String, using key: SymmetricKey) throws -> Data {
        let sealed = try AES.GCM.seal(Data(text.utf8), using: key)
        guard let combined = sealed.combined else {
            throw CryptoError.sealingFailed
        }
        return combined   // nonce + ciphertext + auth tag in one blob
    }

    static func decrypt(_ data: Data, using key: SymmetricKey) throws -> String {
        let box = try AES.GCM.SealedBox(combined: data)
        let plain = try AES.GCM.open(box, using: key)
        return String(decoding: plain, as: UTF8.self)
    }
}
