//
//  DIContainer.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol DIContainer: AnyObject {
    @MainActor
    func makeMainViewModel() -> MainViewModel
    
    @MainActor
    func makeScratchViewModel() -> ScratchViewModel
    
    @MainActor
    func makeActivationViewModel() -> ActivationViewModel
}

final class DefaultDIContainer: DIContainer {
    
    private let localStorage: LocalStorageProtocol
    private let activationService: ActivationServiceProtocol
    private let repository: ScratchCardRepositoryProtocol
    
    private let getScratchCardUseCase: GetScratchCardUseCaseProtocol
    private let scratchCardUseCase: ScratchCardUseCaseProtocol
    private let activateCardUseCase: ActivateScratchCardUseCaseProtocol
    private let resetCardUseCase: ResetScratchCardUseCaseProtocol
    
    init() {
        self.localStorage = UserDefaultsStorage()
        self.activationService = ActivationService(urlSession: .shared)
        self.repository = ScratchCardRepository(
            localStorage: localStorage,
            activationService: activationService
        )
        self.getScratchCardUseCase = GetScratchCardUseCase(repository: repository)
        self.scratchCardUseCase = ScratchCardUseCase(repository: repository, operationDelay: 2.0)
        self.activateCardUseCase = ActivateScratchCardUseCase(repository: repository)
        self.resetCardUseCase = ResetScratchCardUseCase(repository: repository)
    }
    
    init(
        localStorage: LocalStorageProtocol,
        activationService: ActivationServiceProtocol
    ) {
        self.localStorage = localStorage
        self.activationService = activationService
        self.repository = ScratchCardRepository(
            localStorage: localStorage,
            activationService: activationService
        )
        self.getScratchCardUseCase = GetScratchCardUseCase(repository: repository)
        self.scratchCardUseCase = ScratchCardUseCase(repository: repository, operationDelay: 0)
        self.activateCardUseCase = ActivateScratchCardUseCase(repository: repository)
        self.resetCardUseCase = ResetScratchCardUseCase(repository: repository)
    }
    
    @MainActor
    func makeMainViewModel() -> MainViewModel {
        MainViewModel(
            getScratchCardUseCase: getScratchCardUseCase,
            resetCardUseCase: resetCardUseCase
        )
    }
    
    @MainActor
    func makeScratchViewModel() -> ScratchViewModel {
        ScratchViewModel(
            getScratchCardUseCase: getScratchCardUseCase,
            scratchCardUseCase: scratchCardUseCase
        )
    }
    
    @MainActor
    func makeActivationViewModel() -> ActivationViewModel {
        ActivationViewModel(
            getScratchCardUseCase: getScratchCardUseCase,
            activateCardUseCase: activateCardUseCase
        )
    }
}
