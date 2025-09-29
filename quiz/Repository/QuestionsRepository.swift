//
//  QuestionsRepository.swift
//  quiz
//
//  Created by Rafael Venetikides on 27/09/25.
//

import Foundation

class QuestionsRepository {
    private var questions: [Question] = {
       return [
        Question(
            id: 0,
            question: "Você prefere destruir seu iPhone ou seu Macbook?",
            firstOption: Option(text: "iPhone", image: "iphone"),
            secondOption: Option(text: "Macbook", image: "macbook")
        ),
        Question(
            id: 1,
            question: "Você prefere destruir os legos do Luiz ou as pelúcias da academy?",
            firstOption: Option(text: "Legos do Luiz", image: "lego"),
            secondOption: Option(text: "Pelúcias da academy", image: "pelucia")
        ),
        Question(
            id: 2,
            question: "Você prefere destruir o Frehse ou sua bolsa da academy?",
            firstOption: Option(text: "Frehse", image: "frehse"),
            secondOption: Option(text: "Bolsa da academy", image: "bolsa")
        ),
        Question(
            id: 3,
            question: "Você prefere destruir seus conhecimentos em programação ou em design?",
            firstOption: Option(text: "Programação", image: "swift"),
            secondOption: Option(text: "Design", image: "figma")
        ),
        Question(
            id: 4,
            question: "Você prefere destruir a bridge ou o playday?",
            firstOption: Option(text: "Bridge", image: "bridge"),
            secondOption: Option(text: "Playday", image: "playday")
        ),
        Question(
            id: 5,
            question: "Você prefere destruir os Studio Display ou as mesas reguláveis?",
            firstOption: Option(text: "Studio Display", image: "monitor"),
            secondOption: Option(text: "Mesas reguláveis", image: "table")
        )
       ]
    }()
    
    private var currentIndex: Int = 0
    
    func currentQuestion() -> Question? {
        guard currentIndex < questions.count else { return nil }
        return questions[currentIndex]
    }
    
    func nextQuestion() -> Question? {
        currentIndex += 1
        return currentQuestion()
    }
    
    func reset() {
        currentIndex = 0
    }
}
