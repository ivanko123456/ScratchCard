//
//  GetScratchCardUseCase.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol GetScratchCardUseCaseProtocol {
    func execute() async throws -> ScratchCard
}

final class GetScratchCardUseCase: GetScratchCardUseCaseProtocol {
    private let repository: ScratchCardRepositoryProtocol
    
    init(repository: ScratchCardRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() async throws -> ScratchCard {
        return try await repository.getScratchCard()
    }
}
