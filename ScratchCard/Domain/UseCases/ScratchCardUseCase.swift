//
//  ScratchCardUseCase.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol ScratchCardUseCaseProtocol {
    func execute() async throws -> ScratchCard
}

final class ScratchCardUseCase: ScratchCardUseCaseProtocol {
    private let repository: ScratchCardRepositoryProtocol
    private let operationDelay: TimeInterval
    
    init(repository: ScratchCardRepositoryProtocol, operationDelay: TimeInterval = 0) {
        self.repository = repository
        self.operationDelay = operationDelay
    }
    
    func execute() async throws -> ScratchCard {
        if operationDelay > 0 {
            try await Task.sleep(nanoseconds: UInt64(operationDelay * 1_000_000_000))
        }
        
        let code = generateActivationCode()
        return try await repository.scratchCard(withCode: code)
    }
    
    private func generateActivationCode() -> String {
        let uuid = UUID().uuidString.replacingOccurrences(of: "-", with: "")
        let first8 = String(uuid.prefix(8)).uppercased()
        return "SC-\(first8)"
    }
}
