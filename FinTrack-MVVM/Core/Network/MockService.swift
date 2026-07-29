//
//  MockService.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 29.07.2026.
//

import Foundation

final class MockService: ServiceProtocol {
    func fetchTry() async throws -> [CurrencyElement] {
        [
            CurrencyElement(
                code: "USD",
                name: "Dolar",
                rate: 0.023
            ),
            
            CurrencyElement(
                code: "EUR",
                name: "Euro",
                rate: 0.020
            )
        ]
    }

    func fetchGold() async throws -> GoldElement {
        GoldElement(
            name: "Gram Altın",
            sellingstr: "6.100,00"
        )
    }
}
