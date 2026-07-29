//
//  Gold.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation

struct GoldResponse: Codable {
    let success: Bool
    let result: [GoldElement]
}

struct GoldElement: Codable {
    let name: String
    let sellingstr: String
}
