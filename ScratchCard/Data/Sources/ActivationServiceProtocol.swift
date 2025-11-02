//
//  ActivationServiceProtocol.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol ActivationServiceProtocol {
    func activate(code: String) async throws -> Bool
}
