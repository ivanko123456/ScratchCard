//
//  ScratchViewModel.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation
import Combine

@MainActor
final class ScratchViewModel: ObservableObject {
    @Published var scratchCard: ScratchCard?
    @Published var isScratching = false
    @Published var errorMessage: String?
    @Published var showErrorAlert = false
    
    private let getScratchCardUseCase: GetScratchCardUseCaseProtocol
    private let scratchCardUseCase: ScratchCardUseCaseProtocol
    private var scratchTask: Task<Void, Never>?
    
    init(
        getScratchCardUseCase: GetScratchCardUseCaseProtocol,
        scratchCardUseCase: ScratchCardUseCaseProtocol
    ) {
        self.getScratchCardUseCase = getScratchCardUseCase
        self.scratchCardUseCase = scratchCardUseCase
    }
    
    func loadCard() async {
        do {
            scratchCard = try await getScratchCardUseCase.execute()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func performScratch() {
        guard !isScratching else { return }
        
        scratchTask = Task {
            isScratching = true
            errorMessage = nil
            showErrorAlert = false
            
            do {
                let scratchedCard = try await scratchCardUseCase.execute()
                scratchCard = scratchedCard
            } catch is CancellationError {
                print("Scratch operation cancelled")
            } catch {
                errorMessage = error.localizedDescription
                showErrorAlert = true
            }
            
            isScratching = false
        }
    }
    
    func cancelScratch() {
        scratchTask?.cancel()
        scratchTask = nil
        isScratching = false
    }
    
    var canScratch: Bool {
        scratchCard?.state == .unscratched && !isScratching
    }
}
