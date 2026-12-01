//
//  Keychain.swift
//  Kybrr
//
//  Created by Cole on 11/22/26.
//

import Foundation
import Security
import CryptoKit

enum KeychainError: Error {
    case unexpectedStatus(OSStatus)
    case dataConversion
}

enum Keychain {
    // ⚠️ Set to your bundle ID (target → General → Identity) BEFORE you save
    // any real entries. Never change it later — the key becomes unfindable.
    private static let service = "net.nottrue.kybrr"
    private static let account = "journal-master-key"

    static func saveKey(_ key: SymmetricKey) throws {
        let keyData = key.withUnsafeBytes { Data($0) }
        SecItemDelete(deleteQuery() as CFDictionary)   // avoid duplicate errors

        let addQuery: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: keyData,
            // device-only: key never leaves this iPhone, not even in backups
            kSecAttrAccessible as String: kSecAttrAccessibleWhenUnlockedThisDeviceOnly
        ]
        let status = SecItemAdd(addQuery as CFDictionary, nil)
        guard status == errSecSuccess else {
            throw KeychainError.unexpectedStatus(status)
        }
    }

    static func loadKey() throws -> SymmetricKey? {
        var item: CFTypeRef?
        let status = SecItemCopyMatching(fetchQuery() as CFDictionary, &item)

        if status == errSecItemNotFound { return nil }
        guard status == errSecSuccess else {
            throw KeychainError.unexpectedStatus(status)
        }
        guard let data = item as? Data else {
            throw KeychainError.dataConversion
        }
        return SymmetricKey(data: data)
    }

    private static func deleteQuery() -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
    }

    private static func fetchQuery() -> [String: Any] {
        var query = deleteQuery()
        query[kSecReturnData as String] = true
        query[kSecMatchLimit as String] = kSecMatchLimitOne
        return query
    }
}
