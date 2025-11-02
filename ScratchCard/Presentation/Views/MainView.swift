//
//  MainView.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import SwiftUI

struct MainView: View {
    @Environment(\.diContainer) var container
    
    var body: some View {
        MainViewContainer(viewModel: container.makeMainViewModel())
    }
}

struct MainViewContainer: View {
    @StateObject private var viewModel: MainViewModel
    @Environment(AppCoordinator.self) private var coordinator
    
    init(viewModel: MainViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack(spacing: 30) {
            MainCardStatusSection(
                isLoading: viewModel.isLoading,
                stateDescription: viewModel.stateDescription,
                stateColor: viewModel.cardStateColor
            )
            
            ActionButtonsSection(
                onScratch: coordinator.navigateToScratch,
                onActivate: coordinator.navigateToActivation,
                onReset: handleReset
            )
            
            ErrorMessageView(errorMessage: viewModel.errorMessage)
            
            Spacer()
        }
        .task {
            await viewModel.loadCard()
        }
    }
    
    private func handleReset() {
        Task {
            await viewModel.resetAndLoadCard()
        }
    }
}

private struct MainCardStatusSection: View {
    let isLoading: Bool
    let stateDescription: String
    let stateColor: Color
    
    var body: some View {
        VStack(spacing: 10) {
            Text("Card Status")
                .font(.headline)
            
            if isLoading {
                ProgressView()
            } else {
                StatusBadge(
                    text: stateDescription,
                    color: stateColor
                )
            }
        }
        .padding()
    }
}

private struct StatusBadge: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(.title2)
            .fontWeight(.bold)
            .foregroundColor(color)
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(color.opacity(0.1))
            )
    }
}

private struct ActionButtonsSection: View {
    let onScratch: () -> Void
    let onActivate: () -> Void
    let onReset: () -> Void
    
    var body: some View {
        VStack(spacing: 20) {
            ActionButton(
                title: "Scratch Card",
                action: onScratch,
                backgroundColor: .blue
            )
            
            ActionButton(
                title: "Activate Card",
                action: onActivate,
                backgroundColor: .green
            )
            
            ActionButton(
                title: "Reset Card",
                action: onReset,
                backgroundColor: .red
            )
        }
        .padding(.horizontal)
    }
}

private struct ActionButton: View {
    let title: String
    let action: () -> Void
    let backgroundColor: Color
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .frame(maxWidth: .infinity)
                .padding()
                .background(backgroundColor)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}

private struct ErrorMessageView: View {
    let errorMessage: String?
    
    var body: some View {
        if let error = errorMessage {
            Text(error)
                .foregroundColor(.red)
                .font(.caption)
                .padding()
                .multilineTextAlignment(.center)
        }
    }
}
