//
//  ViewController.swift
//  quiz
//
//  Created by Rafael Venetikides on 22/09/25.
//

import UIKit

class QuestionViewController: UIViewController {

    private let repository = QuestionsRepository()
    private var questionView: QuestionView!
    
    private var selectedOptions: [Option] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if let firstQuestion = repository.currentQuestion() {
            questionView = QuestionView(question: firstQuestion)
            questionView.delegate = self
            self.view = questionView
        }
    }
}

extension QuestionViewController: QuestionViewDelegate {
    
    func questionViewDidTapOption(_ option: Option,in view: QuestionView) {
        selectedOptions.append(option)
    }
    
    func questionViewAnimationDidFinish(_ view: QuestionView) {
        if let next = repository.nextQuestion() {
            self.questionView = QuestionView(question: next)
            self.questionView.delegate = self
            self.view = self.questionView
        } else {
            repository.reset()
            let endVC = EndGameViewController(selectedOptions: selectedOptions)
            endVC.modalPresentationStyle = .fullScreen
            present(endVC, animated: false)
        }
    }
}
