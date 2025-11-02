//
//  MockClasses.swift
//  ScratchCardTests
//
//  Created by Ivan Fabri on 02/11/2025.
//

import Foundation
@testable import ScratchCard

final class MockLocalStorage: LocalStorageProtocol {
    var cardToReturn: ScratchCard?
    
    func loadCard() async throws -> ScratchCard? {
        return cardToReturn
    }
    
    func saveCard(_ card: ScratchCard) async throws {
        cardToReturn = card
    }
}

final class MockActivationService: ActivationServiceProtocol {
    var shouldSucceed = true
    var activatedCodes: [String] = []
    
    func activate(code: String) async throws -> Bool {
        activatedCodes.append(code)
        if shouldSucceed {
            return true
        } else {
            throw APIError.activationFailed
        }
    }
}
