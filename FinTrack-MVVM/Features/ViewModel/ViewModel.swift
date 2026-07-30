//
//  ViewModel.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation

@MainActor
final class ViewModel {
    weak var delegate: ViewModelDelegate?

    private let service: ServiceProtocol

    private(set) var items: [MarketItem] = []
    private(set) var errorMessage: String?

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

            delegate?.viewModelDidUpdateData()

        } catch {
            delegate?.viewModelDidReceiveError(
                 error.localizedDescription
             )
        }
    }
}
