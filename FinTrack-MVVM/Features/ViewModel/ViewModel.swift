//
//  ViewModel.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation
import RxSwift
import RxRelay

@MainActor
final class ViewModel {

    private let service: ServiceProtocol

    let items = BehaviorRelay<[MarketItem]>(value: [])
    let errorMessage = PublishRelay<String>()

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

            let mappedItems = currencyResult.map {
                let tryPrice = 1 / $0.rate

                return MarketItem(
                    name: $0.name,
                    price: String(format: "%.2f ₺", tryPrice)
                )
            }

            let goldItem = MarketItem(
                name: goldResult.name,
                price: "\(goldResult.sellingstr) ₺"
            )

            items.accept(mappedItems + [goldItem])

        } catch {
            errorMessage.accept(error.localizedDescription)
        }
    }
}
