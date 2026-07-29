//
//  Service.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation

final class Service: ServiceProtocol {
    func fetch<T: Decodable>(url: String) async throws -> T {
        guard let url = URL(string: url) else {
            throw ServiceError.invalidURL
        }
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        request.setValue("\(API.key)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw ServiceError.invalidResponse
        }
        
        guard 200...299 ~= httpResponse.statusCode else {
            throw ServiceError.invalidStatusCode(httpResponse.statusCode)
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw ServiceError.decodingError
        }
    }
    
    func fetchTry() async throws -> [CurrencyElement] {
        let response: CurrencyResponse =  try await fetch(
            url: "https://api.collectapi.com/economy/currencyToAll?int=10&base=TRY")
        return response.result.data.filter {
            $0.code == "USD" || $0.code == "EUR"
        }
    }
    
    func fetchGold() async throws -> GoldElement {
        let response: GoldResponse = try await fetch(
            url: "https://api.collectapi.com/economy/goldPrice")

        guard let gramGold = response.result.first(where: {
            $0.name == "Gram Altın"
        }) else {
            throw ServiceError.itemNotFound
        }
        return gramGold
    }
}
