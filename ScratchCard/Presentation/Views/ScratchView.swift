//
//  ScratchView.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import SwiftUI

struct ScratchView: View {
    @Environment(\.diContainer) var container
    
    var body: some View {
        ScratchViewContainer(viewModel: container.makeScratchViewModel())
    }
}

struct ScratchViewContainer: View {
    @StateObject private var viewModel: ScratchViewModel
    
    init(viewModel: ScratchViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        VStack(spacing: 40) {
            cardStatusSection
            scratchButton
            Spacer()
        }
        .navigationTitle("Scratch Card")
        .navigationBarTitleDisplayMode(.inline)
        .task { await viewModel.loadCard() }
        .onDisappear { viewModel.cancelScratch() }
        .alert("Scratch Error",
               isPresented: $viewModel.showErrorAlert,
               actions: { Button("OK", role: .cancel) {} },
               message: { Text(viewModel.errorMessage ?? "Unknown error occurred") })
    }
    
    @ViewBuilder
    private var cardStatusSection: some View {
        if let card = viewModel.scratchCard {
            CardStatusSection(card: card, codeLabel: "Revealed Code:")
        }
    }
    
    private var scratchButton: some View {
        Button(action: viewModel.performScratch) {
            ScratchButtonContent(
                isScratching: viewModel.isScratching,
                canScratch: viewModel.canScratch
            )
        }
        .disabled(!viewModel.canScratch)
        .padding(.horizontal)
    }
}

private struct ScratchButtonContent: View {
    let isScratching: Bool
    let canScratch: Bool
    
    var body: some View {
        HStack {
            if isScratching {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                Text("Scratching...")
            } else {
                Text("Scratch")
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(backgroundColor)
        .foregroundColor(.white)
        .cornerRadius(10)
    }
    
    private var backgroundColor: Color {
        canScratch ? .orange : .gray
    }
}


