//
//  question.swift
//  quiz
//
//  Created by Rafael Venetikides on 24/09/25.
//

import Foundation

struct Question {
    let id: Int
    let question: String
    let firstOption: Option
    let secondOption: Option
}

extension Question {
    static func mock() -> Self {
        Question(id: 0, question: "Test question", firstOption: Option(text: "Object 1", image: "macbook"), secondOption: Option(text: "Object 2", image: "iphone"))
    }
}
