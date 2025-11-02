//
//  CoordinatorRootView.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 02/11/2025.
//

import SwiftUI

struct CoordinatorRootView: View {
    @State private var coordinator = AppCoordinator()
    @Environment(\.diContainer) private var container
    
    var body: some View {
        NavigationStack(path: $coordinator.path) {
            MainView()
                .navigationDestination(for: AppCoordinator.Destination.self) { destination in
                    switch destination {
                    case .scratch:
                        ScratchView()
                    case .activation:
                        ActivationView()
                    }
                }
        }
        .environment(coordinator)
    }
}
