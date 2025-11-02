//
//  APIResponse.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

struct VersionResponse: Codable {
    let ios: String
}

enum APIError: Error, LocalizedError {
    case invalidURL
    case networkError(Error)
    case decodingError
    case activationFailed
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid API URL"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .decodingError:
            return "Failed to decode response"
        case .activationFailed:
            return "Activation failed. iOS version must be greater than 6.1"
        }
    }
}
