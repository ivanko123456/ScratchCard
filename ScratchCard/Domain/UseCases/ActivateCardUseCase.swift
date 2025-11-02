//
//  ActivateCardUseCase.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol ActivateScratchCardUseCaseProtocol {
    func execute(code: String) async throws -> ScratchCard
}

final class ActivateScratchCardUseCase: ActivateScratchCardUseCaseProtocol {
    private let repository: ScratchCardRepositoryProtocol
    
    init(repository: ScratchCardRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(code: String) async throws -> ScratchCard {
        return try await repository.activateCard(code: code)
    }
}
