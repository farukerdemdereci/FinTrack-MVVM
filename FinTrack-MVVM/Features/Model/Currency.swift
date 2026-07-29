//
//  Currency.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation

struct CurrencyResponse: Codable {
    let success: Bool
    let result: CurrencyResult
}

struct CurrencyResult: Codable {
    let data: [CurrencyElement]
}

struct CurrencyElement: Codable {
    let code: String
    let name: String
    let rate: Double
}
