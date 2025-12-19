//
//  Presenter.swift
//  MVP Example
//
//  Created by Amankeldi Zhetkergen on 19.12.2025.
//
import Foundation

class CounterPresenter {

    weak var view: CounterViewInput?
    private var counter = Counter(value: 0)

    init(view: CounterViewInput) {
        self.view = view
    }
}

extension CounterPresenter: CounterViewOutput {

    func didTapIncrement() {
        counter.value += 1
        view?.updateCounter(counter.value)
        
        if counter.value >= 10 {
            view?.showMessage("Достигнуто 10!")
        }
    }

    func didTapReset() {
        counter.value = 0
        view?.updateCounter(counter.value)
    }
}
