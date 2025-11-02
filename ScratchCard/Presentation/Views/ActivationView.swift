//
//  ActivationView.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import SwiftUI

struct ActivationView: View {
    @Environment(\.diContainer) var container
    
    var body: some View {
        ActivationViewContainer(viewModel: container.makeActivationViewModel())
    }
}

struct ActivationViewContainer: View {
    @StateObject private var viewModel: ActivationViewModel
    
    init(viewModel: ActivationViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack(spacing: 40) {
            cardStatusSection
            activationButton
            Spacer()
        }
        .navigationTitle("Activate Card")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.loadCard() }
        .alert("Activation Error",
               isPresented: $viewModel.showErrorAlert,
               actions: { Button("OK", role: .cancel) {} },
               message: { Text(viewModel.errorMessage ?? "Unknown error occurred") })
    }
    
    @ViewBuilder
    private var cardStatusSection: some View {
        if let card = viewModel.scratchCard {
            CardStatusSection(card: card, codeLabel: "Code to Activate:")
        }
    }
    
    private var activationButton: some View {
        Button(action: viewModel.activateCard) {
            ActivationButtonContent(
                isActivating: viewModel.isActivating,
                canActivate: viewModel.canActivate
            )
        }
        .disabled(!viewModel.canActivate)
        .padding(.horizontal)
    }
}

private struct ActivationButtonContent: View {
    let isActivating: Bool
    let canActivate: Bool
    
    var body: some View {
        HStack {
            if isActivating {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                Text("Activating...")
            } else {
                Text("Activate")
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(backgroundColor)
        .foregroundColor(.white)
        .cornerRadius(10)
    }
    
    private var backgroundColor: Color {
        canActivate ? .green : .gray
    }
}
