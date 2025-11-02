//
//  ScratchCardApp.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import SwiftUI

@main
struct ScratchCardApp: App {
    private let container = DefaultDIContainer()

    var body: some Scene {
        WindowGroup {
            CoordinatorRootView()
                .environment(\.diContainer, container)
        }
    }
}
