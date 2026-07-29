//
//  ServiceProtocol.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 29.07.2026.
//

import Foundation

protocol ServiceProtocol {
    func fetchTry() async throws -> [CurrencyElement]
    func fetchGold() async throws -> GoldElement
}
