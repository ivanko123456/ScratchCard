//
//  AppCoordinator.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import SwiftUI
import Observation

@Observable
final class AppCoordinator {
    var path = NavigationPath()
    
    enum Destination: Hashable {
        case scratch
        case activation
    }
    
    func navigateToScratch() {
        path.append(Destination.scratch)
    }
    
    func navigateToActivation() {
        path.append(Destination.activation)
    }
    
    func pop() {
        path.removeLast()
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
