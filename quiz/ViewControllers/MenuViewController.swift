//
//  MenuViewController.swift
//  quiz
//
//  Created by Rafael Venetikides on 28/09/25.
//

import UIKit

class MenuViewController: UIViewController {
    
    private let menuView = MenuView()
    
    override func loadView() {
        self.view = menuView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        menuView.startButton.addTarget(self, action: #selector(startGame), for: .touchUpInside)
        menuView.helpButton.addTarget(self, action: #selector(showHelp), for: .touchUpInside)
    }
    
    @objc private func startGame() {
        let quizVC = QuestionViewController()
        quizVC.modalPresentationStyle = .fullScreen
        present(quizVC, animated: false)
    }
    
    @objc private func showHelp() {
        let alert = UIAlertController(title: "História", message: "O Skoof perdeu os freios e esta correndo desgovernado pela PUCPR. Você precisa escolher qual caminho percorrer, mas os objetos atropelados serão destruidos!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Fechar", style: .default))
        present(alert, animated: true)
    }
    
}
