//
//  ServiceError.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 28.07.2026.
//

import Foundation

enum ServiceError: Error {
    case invalidURL
    case invalidResponse
    case invalidStatusCode(Int)
    case decodingError
    case itemNotFound
}
