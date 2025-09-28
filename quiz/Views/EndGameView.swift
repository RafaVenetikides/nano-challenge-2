//
//  EndGameView.swift
//  quiz
//
//  Created by Rafael Venetikides on 28/09/25.
//

import UIKit

class EndGameView: UIView {
    
    private let backgoundImage: UIImageView = {
        let view = UIImageView(image: UIImage(named: "endBackground"))
        view.translatesAutoresizingMaskIntoConstraints = false
        view.contentMode = .scaleAspectFill
        
        return view
    }()
    
    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        sv.spacing = 12
        sv.alignment = .center
        sv.axis = .horizontal
        
        return sv
    }()
    
    private(set) lazy var endGameLabel: UILabel = {
        let label = UILabel()
        label.text = "Fim de jogo!"
        label.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private(set) lazy var destroyedLabel: UILabel = {
        let view = UILabel()
        view.text = "Você destruiu:"
        view.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        view.textAlignment = .center
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private(set) lazy var backToMenuButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Voltar ao menu", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        button.backgroundColor = .helpButton
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 12
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.black.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    init(selectedOptions: [Option]) {
        super.init(frame: .zero)
        backgroundColor = .white
        
        setupLayout()
        
        for option in selectedOptions {
            let imageView = UIImageView(image: UIImage(named: option.image))
            imageView.contentMode = .scaleAspectFit
            imageView.widthAnchor.constraint(equalToConstant: 80).isActive = true
            imageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
            stackView.addArrangedSubview(imageView)
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupLayout() {
        addSubview(backgoundImage)
        addSubview(endGameLabel)
        addSubview(destroyedLabel)
        addSubview(stackView)
        addSubview(backToMenuButton)
        
        setupConstaints()
    }
    
    func setupConstaints(){
        NSLayoutConstraint.activate([
            backgoundImage.topAnchor.constraint(equalTo: topAnchor),
            backgoundImage.bottomAnchor.constraint(equalTo: bottomAnchor),
            backgoundImage.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgoundImage.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            endGameLabel.bottomAnchor.constraint(equalTo: destroyedLabel.topAnchor, constant: -20),
            endGameLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            destroyedLabel.bottomAnchor.constraint(equalTo: stackView.topAnchor, constant: -50),
            destroyedLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            stackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            stackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            backToMenuButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            backToMenuButton.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 50),
            backToMenuButton.widthAnchor.constraint(equalToConstant: 200),
            backToMenuButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
}
