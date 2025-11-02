//
//  MainViewModel.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation
import Combine
import SwiftUI

@MainActor
final class MainViewModel: ObservableObject {
    @Published var scratchCard: ScratchCard?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let getScratchCardUseCase: GetScratchCardUseCaseProtocol
    private let resetCardUseCase: ResetScratchCardUseCaseProtocol
    
    init(getScratchCardUseCase: GetScratchCardUseCaseProtocol, resetCardUseCase: ResetScratchCardUseCaseProtocol) {
        self.getScratchCardUseCase = getScratchCardUseCase
        self.resetCardUseCase = resetCardUseCase
    }
    
    func loadCard() async {
        isLoading = true
        errorMessage = nil
        
        do {
            scratchCard = try await getScratchCardUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    var stateDescription: String {
        guard let card = scratchCard else { return "Loading..." }
        
        switch card.state {
        case .unscratched:
            return "Unscratched"
        case .scratched:
            return "Code: \(card.revealedCode ?? "N/A")"
        case .activated:
            return "Activated"
        }
    }
    
    func resetAndLoadCard() async {
        isLoading = true
        errorMessage = nil
        
        do {
            scratchCard = try await resetCardUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    var cardStateColor: Color {
        guard let card = scratchCard else { return .gray }
        
        switch card.state {
        case .unscratched:
            return .blue
        case .scratched:
            return .orange
        case .activated:
            return .green
        }
    }
}
