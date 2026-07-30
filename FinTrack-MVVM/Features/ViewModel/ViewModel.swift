//
//  ViewModel.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation

@MainActor
final class ViewModel {

    private let service: ServiceProtocol

    private(set) var items: [MarketItem] = []
    private(set) var errorMessage: String?

    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?

    init(service: ServiceProtocol) {
        self.service = service
    }

    func fetchData() async {
        do {
            async let currencies = service.fetchTry()
            async let gramGold = service.fetchGold()

            let (currencyResult, goldResult) = try await (
                currencies,
                gramGold
            )

            items = currencyResult.map {
                let tryPrice = 1 / $0.rate

                return MarketItem(
                    name: $0.name,
                    price: String(format: "%.2f ₺", tryPrice)
                )
            }

            items.append(
                MarketItem(
                    name: goldResult.name,
                    price: "\(goldResult.sellingstr) ₺"
                )
            )

            onDataUpdated?()

        } catch {
            let message = error.localizedDescription
            errorMessage = message
            onError?(message)
        }
    }
}
