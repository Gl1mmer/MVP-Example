//
//  Protocols.swift
//  MVP Example
//
//  Created by Amankeldi Zhetkergen on 19.12.2025.
//

import Foundation

// Presenter -> View
protocol CounterViewInput: AnyObject {
    func updateCounter(_ value: Int)
    func showMessage(_ message: String)
}

// View -> Presenter
protocol CounterViewOutput: AnyObject {
    func didTapIncrement()
    func didTapReset()
}
