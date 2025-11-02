//
//  ScratchCard.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

enum ScratchCardState: String, Codable {
    case unscratched
    case scratched
    case activated
}

struct ScratchCard: Identifiable, Equatable, Codable {
    let id: UUID
    let state: ScratchCardState
    let revealedCode: String?
    let createdAt: Date
    
    init(
        id: UUID = UUID(),
        state: ScratchCardState = .unscratched,
        revealedCode: String? = nil,
        createdAt: Date = Date()
    ) {
        self.id = id
        self.state = state
        self.revealedCode = revealedCode
        self.createdAt = createdAt
    }
    
    func withState(_ newState: ScratchCardState) -> ScratchCard {
        ScratchCard(id: id, state: newState, revealedCode: revealedCode, createdAt: createdAt)
    }
    
    func withRevealedCode(_ code: String) -> ScratchCard {
        ScratchCard(id: id, state: state, revealedCode: code, createdAt: createdAt)
    }
}
