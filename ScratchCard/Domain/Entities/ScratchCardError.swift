//
//  ScratchCardError.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 02/11/2025.
//

import Foundation

enum ScratchCardError: Error, LocalizedError, Equatable {
    case alreadyScratched
    case notScratched
    case alreadyActivated
    case invalidState
    case repositoryError(String)
    
    var errorDescription: String? {
        switch self {
        case .alreadyScratched:
            return "Card has already been scratched"
        case .notScratched:
            return "Card must be scratched before activation"
        case .alreadyActivated:
            return "Card has already been activated"
        case .invalidState:
            return "Invalid card state for this operation"
        case .repositoryError(let message):
            return message
        }
    }
}
