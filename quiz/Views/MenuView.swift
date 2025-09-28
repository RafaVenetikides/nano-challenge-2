//
//  MenuView.swift
//  quiz
//
//  Created by Rafael Venetikides on 28/09/25.
//

import UIKit

class MenuView: UIView {
    
    private(set) lazy var backgroundImage: UIImageView = {
        let view = UIImageView(image: UIImage(named: "background"))
        view.contentMode = .scaleAspectFill
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private(set) lazy var titleLabel: UILabel = {
        let view = UILabel()
        view.text = "Dilema do"
        view.font = UIFont.systemFont(ofSize: 48, weight: .bold)
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private(set) lazy var logoView: UIImageView = {
        let view = UIImageView(image: UIImage(named: "logo"))
        view.contentMode = .scaleAspectFit
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private(set) lazy var startButton: UIButton = {
        let view = UIButton()
        view.setTitle("Começar", for: .normal)
        view.setTitleColor(.black, for: .normal)
        view.backgroundColor = .startButton
        view.layer.cornerRadius = 12
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.black.cgColor
        view.clipsToBounds = true
        view.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        view.titleLabel?.textColor = .black
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private(set) lazy var helpButton: UIButton = {
        let view = UIButton()
        view.setTitle("Ajuda", for: .normal)
        view.setTitleColor(.black, for: .normal)
        view.backgroundColor = .helpButton
        view.layer.cornerRadius = 12
        view.layer.borderWidth = 1
        view.layer.borderColor = UIColor.black.cgColor
        view.clipsToBounds = true
        view.titleLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        view.titleLabel?.textColor = .black
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private let carImage: UIImageView = {
        let car = UIImage(named: "kwid")
        let carView = UIImageView(image: car)
        carView.translatesAutoresizingMaskIntoConstraints = false
        carView.contentMode = .scaleAspectFill
        
        return carView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .backgroundGreen
        setupLayout()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupLayout() {
        addSubview(backgroundImage)
        
        addSubview(titleLabel)
        addSubview(logoView)
        addSubview(startButton)
        addSubview(helpButton)
        addSubview(carImage)
        
        setupConstraints()
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            backgroundImage.topAnchor.constraint(equalTo: topAnchor),
            backgroundImage.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundImage.trailingAnchor.constraint(equalTo: trailingAnchor),
            backgroundImage.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            titleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 148),
            titleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 10),
            titleLabel.widthAnchor.constraint(equalToConstant: 250),
            titleLabel.heightAnchor.constraint(equalToConstant: 50),
            logoView.centerXAnchor.constraint(equalTo: titleLabel.centerXAnchor),
            logoView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: -90),
            logoView.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor, constant: -30),
            logoView.trailingAnchor.constraint(equalTo: titleLabel.trailingAnchor),

            carImage.heightAnchor.constraint(equalToConstant: 90),
            carImage.widthAnchor.constraint(equalToConstant: 175),
            carImage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 150),
            carImage.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -105),
            
            startButton.heightAnchor.constraint(equalToConstant: 50),
            startButton.widthAnchor.constraint(equalToConstant: 110),
            startButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -150),
            startButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -200),
            
            helpButton.heightAnchor.constraint(equalToConstant: 50),
            helpButton.widthAnchor.constraint(equalToConstant: 110),
            helpButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -150),
            helpButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -40)
        ])
    }
}
