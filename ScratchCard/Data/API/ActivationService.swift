//
//  ActivationService.swift
//  ScratchCard
//
//  Created by Ivan Fabri on 01/11/2025.
//

import Foundation

final class ActivationService: ActivationServiceProtocol {
    private let urlSession: URLSession
    
    init(urlSession: URLSession) {
        self.urlSession = urlSession
    }
    
    func activate(code: String) async throws -> Bool {
        guard var urlComponents = URLComponents(string: "https://api.o2.sk/version") else {
            throw APIError.invalidURL
        }
        
        urlComponents.queryItems = [
            URLQueryItem(name: "code", value: code)
        ]
        
        guard let url = urlComponents.url else {
            throw APIError.invalidURL
        }
        
        do {
            let (data, _) = try await urlSession.data(from: url)
            let response = try JSONDecoder().decode(VersionResponse.self, from: data)
            
            guard let version = Double(response.ios) else {
                throw APIError.decodingError
            }
            
            if version > 6.1 {
                return true
            } else {
                throw APIError.activationFailed
            }
        } catch let error as APIError {
            throw error
        } catch {
            throw APIError.networkError(error)
        }
    }
}
