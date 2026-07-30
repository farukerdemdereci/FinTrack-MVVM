//
//  ViewModelDelegate.swift
//  FinTrack-MVVM
//
//  Created by Faruk on 29.07.2026.
//

import Foundation

protocol ViewModelDelegate: AnyObject {
    func viewModelDidUpdateData()
    func viewModelDidReceiveError(_ message: String)
}
