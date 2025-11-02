//
//  ResetCardUseCase.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 02/11/2025.
//

import Foundation

protocol ResetScratchCardUseCaseProtocol {
    func execute() async throws -> ScratchCard
}

final class ResetScratchCardUseCase: ResetScratchCardUseCaseProtocol {
    private let repository: ScratchCardRepositoryProtocol
    
    init(repository: ScratchCardRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> ScratchCard {
        return try await repository.resetCard()
    }
}
