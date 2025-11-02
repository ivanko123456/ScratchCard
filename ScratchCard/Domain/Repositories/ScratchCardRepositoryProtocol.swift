//
//  ScratchCardRepositoryProtocol.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol ScratchCardRepositoryProtocol {
    func getScratchCard() async throws -> ScratchCard
    func saveScratchCard(_ card: ScratchCard) async throws
    func scratchCard(withCode code: String) async throws -> ScratchCard
    func activateCard(code: String) async throws -> ScratchCard
    func resetCard() async throws -> ScratchCard
}
