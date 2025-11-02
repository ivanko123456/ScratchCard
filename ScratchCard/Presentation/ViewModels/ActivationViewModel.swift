//
//  ActivationViewModel.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation
import Combine

@MainActor
final class ActivationViewModel: ObservableObject {
    @Published var scratchCard: ScratchCard?
    @Published var isActivating = false
    @Published var errorMessage: String?
    @Published var showErrorAlert = false
    
    private let getScratchCardUseCase: GetScratchCardUseCaseProtocol
    private let activateCardUseCase: ActivateScratchCardUseCaseProtocol
    private var activationTask: Task<Void, Never>?
    
    init(
        getScratchCardUseCase: GetScratchCardUseCaseProtocol,
        activateCardUseCase: ActivateScratchCardUseCaseProtocol
    ) {
        self.getScratchCardUseCase = getScratchCardUseCase
        self.activateCardUseCase = activateCardUseCase
    }
    
    func loadCard() async {
        do {
            scratchCard = try await getScratchCardUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func activateCard() {
        guard let code = scratchCard?.revealedCode, !isActivating else { return }
        
        activationTask = Task {
            isActivating = true
            errorMessage = nil
            showErrorAlert = false
            
            do {
                let activatedCard = try await activateCardUseCase.execute(code: code)
                scratchCard = activatedCard
            } catch {
                errorMessage = error.localizedDescription
                showErrorAlert = true
            }
            
            isActivating = false
        }
    }
    
    var canActivate: Bool {
        scratchCard?.state == .scratched && !isActivating
    }
}
