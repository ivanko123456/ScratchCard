//
//  SharedComponents.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import SwiftUI

struct CardStatusSection: View {
    let card: ScratchCard
    let codeLabel: String
    
    init(card: ScratchCard, codeLabel: String = "Code:") {
        self.card = card
        self.codeLabel = codeLabel
    }
    
    var body: some View {
        VStack(spacing: 20) {
            CardStatusIcon(state: card.state)
            CardStatusMessage(state: card.state)
            
            if let code = card.revealedCode {
                CodeDisplayView(code: code, label: codeLabel)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(borderStyle)
        .padding(.horizontal)
    }
    
    private var borderStyle: some View {
        RoundedRectangle(cornerRadius: 16)
            .stroke(Color.gray.opacity(0.3), lineWidth: 2)
    }
}

struct CardStatusIcon: View {
    let state: ScratchCardState
    
    var body: some View {
        Image(systemName: config.iconName)
            .font(.system(size: 80))
            .foregroundColor(config.color)
    }
    
    private var config: CardStatusConfig {
        CardStatusConfig(state: state)
    }
}

struct CardStatusMessage: View {
    let state: ScratchCardState
    
    var body: some View {
        Text(config.message)
            .font(.headline)
    }
    
    private var config: CardStatusConfig {
        CardStatusConfig(state: state)
    }
}

struct CodeDisplayView: View {
    let code: String
    let label: String
    
    init(code: String, label: String = "Code:") {
        self.code = code
        self.label = label
    }
    
    var body: some View {
        VStack(spacing: 5) {
            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(code)
                .font(.system(.body, design: .monospaced))
                .fontWeight(.bold)
                .padding()
                .background(codeBackground)
        }
    }
    
    private var codeBackground: some View {
        RoundedRectangle(cornerRadius: 8)
            .fill(Color.blue.opacity(0.1))
    }
}

struct CardStatusConfig {
    let iconName: String
    let color: Color
    let message: String
    
    init(state: ScratchCardState) {
        switch state {
        case .unscratched:
            self.iconName = "rectangle.fill"
            self.color = .gray
            self.message = "Ready to Scratch"
            
        case .scratched:
            self.iconName = "rectangle.and.hand.point.up.left.fill"
            self.color = .blue
            self.message = "Ready to Activate"
            
        case .activated:
            self.iconName = "checkmark.circle.fill"
            self.color = .green
            self.message = "Successfully Activated!"
        }
    }
}
