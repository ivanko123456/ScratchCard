//
//  LocalStorageProtocol.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

protocol LocalStorageProtocol {
    func saveCard(_ card: ScratchCard) async throws
    func loadCard() async throws -> ScratchCard?
}
