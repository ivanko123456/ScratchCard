//
//  UserDefaultsStorage.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

final class UserDefaultsStorage: LocalStorageProtocol {
    private let userDefaults: UserDefaults
    private let key = "scratch_card_data"
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func saveCard(_ card: ScratchCard) async throws {
        let encoder = JSONEncoder()
        let data = try encoder.encode(card)
        userDefaults.set(data, forKey: key)
    }
    
    func loadCard() async throws -> ScratchCard? {
        guard let data = userDefaults.data(forKey: key) else {
            return nil
        }
        
        let decoder = JSONDecoder()
        return try decoder.decode(ScratchCard.self, from: data)
    }
}
