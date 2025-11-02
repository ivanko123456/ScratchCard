//
//  ScratchCardRepository.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

final class ScratchCardRepository: ScratchCardRepositoryProtocol {
    private let localStorage: LocalStorageProtocol
    private let activationService: ActivationServiceProtocol
    
    init(
        localStorage: LocalStorageProtocol,
        activationService: ActivationServiceProtocol
    ) {
        self.localStorage = localStorage
        self.activationService = activationService
    }
    
    func getScratchCard() async throws -> ScratchCard {
        if let card = try await localStorage.loadCard() {
            return card
        }
        
        let newCard = ScratchCard()
        try await localStorage.saveCard(newCard)
        return newCard
    }
    
    func saveScratchCard(_ card: ScratchCard) async throws {
        try await localStorage.saveCard(card)
    }
    
    func scratchCard(withCode code: String) async throws -> ScratchCard {
        var card = try await getScratchCard()
        
        guard card.state == .unscratched else {
            throw ScratchCardError.alreadyScratched
        }
        
        card = card.withRevealedCode(code).withState(.scratched)
        
        try await saveScratchCard(card)
        return card
    }
    
    func activateCard(code: String) async throws -> ScratchCard {
        var card = try await getScratchCard()
        
        guard card.state == .scratched else {
            if card.state == .activated {
                throw ScratchCardError.alreadyActivated
            } else {
                throw ScratchCardError.notScratched
            }
        }
        
        let isActivated = try await activationService.activate(code: code)
        
        if isActivated {
            card = card.withState(.activated)
            try await saveScratchCard(card)
            return card
        } else {
            throw APIError.activationFailed
        }
    }
    
    func resetCard() async throws -> ScratchCard {
        let newCard = ScratchCard()
        try await localStorage.saveCard(newCard)
        return newCard
    }
}
