//
//  EndGameViewController.swift
//  quiz
//
//  Created by Rafael Venetikides on 28/09/25.
//

import UIKit

class EndGameViewController: UIViewController {
    
    private let endView: EndGameView
    private let selectedOptions: [Option]
    
    init(selectedOptions: [Option]) {
        self.selectedOptions = selectedOptions
        self.endView = EndGameView(selectedOptions: selectedOptions)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        self.view = endView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        endView.backToMenuButton.addTarget(self, action: #selector(backToMenuTapped), for: .touchUpInside)
    }
    
    @objc
    private func backToMenuTapped() {
        view.window?.rootViewController?.dismiss(animated: false)
    }
}
