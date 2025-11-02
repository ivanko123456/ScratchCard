//
//  ScratchCardTests.swift
//  ScratchCardTests
//
//  Created by Ivan Fabri on 02/11/2025.
//

import XCTest
@testable import ScratchCard

@MainActor
final class ScratchCardTests: XCTestCase {
    
    var container: TestDIContainer!
    var repository: ScratchCardRepository!
    

    var storage: MockLocalStorage { container.mockStorage }
    var service: MockActivationService { container.mockService }
    
    override func setUp() async throws {
        try await super.setUp()
        container = TestDIContainer()
        repository = ScratchCardRepository(
            localStorage: container.mockStorage,
            activationService: container.mockService
        )
    }
    
    override func tearDown() async throws {
        container = nil
        repository = nil
        try await super.tearDown()
    }
    
    func testCannotScratchCardTwice() async throws {
        storage.cardToReturn = ScratchCard(state: .scratched, revealedCode: "OLD-CODE")

        do {
            _ = try await repository.scratchCard(withCode: "NEW-CODE")
            XCTFail("Prevent double scratch")
        } catch let error as ScratchCardError {
            XCTAssertEqual(error, .alreadyScratched, "Already scratched error")
        }
    }
    
    func testCannotActivateUnscatchedCard() async throws {
        storage.cardToReturn = ScratchCard(state: .unscratched)
        
        do {
            _ = try await repository.activateCard(code: "ANY-CODE")
            XCTFail("Require scratched state before activation")
        } catch let error as ScratchCardError {
            XCTAssertEqual(error, .notScratched, "Throw not scratched error")
        }
    }

    func testCannotActivateCardTwice() async throws {
        storage.cardToReturn = ScratchCard(state: .activated, revealedCode: "CODE")
    
        do {
            _ = try await repository.activateCard(code: "CODE")
            XCTFail("Prevent double activation")
        } catch let error as ScratchCardError {
            XCTAssertEqual(error, .alreadyActivated, "Already activated error")
        }
    }
    
    func testSuccessfulScratchFlow() async throws {
        let code = "SC-A1B2C3D4"
        storage.cardToReturn = ScratchCard(state: .unscratched)
        
        let scratchedCard = try await repository.scratchCard(withCode: code)
        
        XCTAssertEqual(scratchedCard.state, .scratched, "Card scratched")
        XCTAssertEqual(scratchedCard.revealedCode, code, "Correct revealed code")
    }

    func testSuccessfulActivationFlow() async throws {
        let code = "SC-A1B2C3D4"
        storage.cardToReturn = ScratchCard(state: .scratched, revealedCode: code)
        service.shouldSucceed = true
        
        let activatedCard = try await repository.activateCard(code: code)
        
        XCTAssertEqual(activatedCard.state, .activated, "Card activated")
        XCTAssertTrue(service.activatedCodes.contains(code), "Correct code")
    }
    
    func testActivationServiceFailure() async throws {
        let code = "SC-A1B2C3D4"
        storage.cardToReturn = ScratchCard(state: .scratched, revealedCode: code)
        service.shouldSucceed = false
        
        do {
            _ = try await repository.activateCard(code: code)
            XCTFail("Should  fail")
        } catch is APIError {
            XCTAssert(true, "API failed")
        }
    }
}
