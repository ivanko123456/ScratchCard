//
//  TestDIContainer.swift
//  ScratchCardTests
//
//  Created by Ivan Fabri on 02/11/2025.
//

import Foundation
@testable import ScratchCard

@MainActor
final class TestDIContainer: DIContainer {
    let mockStorage: MockLocalStorage
    let mockService: MockActivationService
    private let container: DefaultDIContainer
    
    init() {
        self.mockStorage = MockLocalStorage()
        self.mockService = MockActivationService()
        self.container = DefaultDIContainer(
            localStorage: mockStorage,
            activationService: mockService
        )
    }
    
    func makeMainViewModel() -> MainViewModel {
        container.makeMainViewModel()
    }
    
    func makeScratchViewModel() -> ScratchViewModel {
        container.makeScratchViewModel()
    }
    
    func makeActivationViewModel() -> ActivationViewModel {
        container.makeActivationViewModel()
    }
    
    func makeRepository() -> ScratchCardRepositoryProtocol {
        return ScratchCardRepository(
            localStorage: mockStorage,
            activationService: mockService
        )
    }
}
