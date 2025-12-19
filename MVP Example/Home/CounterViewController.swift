//
//  ViewController.swift
//  MVP Example
//
//  Created by Amankeldi Zhetkergen on 19.12.2025.
//

import UIKit

class CounterViewController: UIViewController {
    
    var output: CounterViewOutput!
    
    private let label: UILabel = {
        $0.textAlignment = .center
        $0.font = UIFont.systemFont(ofSize: 40)
        $0.text = "0"
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UILabel())
    
    private lazy var incrementButton = {
        $0.setTitle("+1", for: .normal)
        $0.addTarget(self, action: #selector(incrementTapped), for: .touchUpInside)
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UIButton(type: .system))
    
    private lazy var resetButton = {
        $0.setTitle("Reset", for: .normal)
        $0.addTarget(self, action: #selector(resetTapped), for: .touchUpInside)
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UIButton(type: .system))

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI() {
        view.backgroundColor = .white
        
        view.addSubview(label)
        view.addSubview(incrementButton)
        view.addSubview(resetButton)
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            incrementButton.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 40),
            incrementButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            resetButton.topAnchor.constraint(equalTo: incrementButton.bottomAnchor, constant: 40),
            resetButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }

    @objc func incrementTapped() {
        output.didTapIncrement()
    }

    @objc func resetTapped() {
        output.didTapReset()
    }
}

extension CounterViewController: CounterViewInput {
    func updateCounter(_ value: Int) {
        label.text = "\(value)"
    }

    func showMessage(_ message: String) {
        let alert = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
