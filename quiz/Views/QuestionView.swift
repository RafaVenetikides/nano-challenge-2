//
//  QuestionView.swift
//  quiz
//
//  Created by Rafael Venetikides on 24/09/25.
//

import UIKit
import AVKit

protocol QuestionViewDelegate: AnyObject {
    func questionViewDidTapOption(_ option: Option, in view: QuestionView)
    func questionViewAnimationDidFinish(_ view: QuestionView)
}

class QuestionView: UIView {
    
    private var question: Question
    private var optionOne: Option {
        question.firstOption
    }
    private var optionTwo: Option {
        question.secondOption
    }
    
    weak var delegate: QuestionViewDelegate?
    
    private(set) lazy var backgroundImage: UIImageView = {
        let view = UIImageView(image: UIImage(named: "background"))
        view.contentMode = .scaleAspectFill
        view.translatesAutoresizingMaskIntoConstraints = false
        
        return view
    }()
    
    private let questionLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        
        return label
    }()
    
    private let carImage: UIImageView = {
        let car = UIImage(named: "kwid")
        let carView = UIImageView(image: car)
        carView.translatesAutoresizingMaskIntoConstraints = false
        carView.contentMode = .scaleAspectFill
        
        return carView
    }()
    
    private let optionOneView: UIButton = {
        let optionView = UIButton()
        optionView.translatesAutoresizingMaskIntoConstraints = false
        optionView.imageView?.contentMode = .scaleAspectFit

        return optionView
    }()
    
    private let optionTwoView: UIButton = {
        let optionView = UIButton()
        optionView.translatesAutoresizingMaskIntoConstraints = false
        optionView.imageView?.contentMode = .scaleAspectFit
        
        return optionView
    }()

    init(question: Question) {
        self.question = question
        super.init(frame: .zero)
        
        setupLayout()
        backgroundColor = .backgroundGreen
        
        configure()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupLayout() {
        addSubview(backgroundImage)
        
        addSubview(questionLabel)
        addSubview(optionOneView)
        addSubview(optionTwoView)
        addSubview(carImage)
        
        setupConstraints()
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            backgroundImage.topAnchor.constraint(equalTo: topAnchor),
            backgroundImage.bottomAnchor.constraint(equalTo: bottomAnchor),
            backgroundImage.leadingAnchor.constraint(equalTo: leadingAnchor),
            backgroundImage.trailingAnchor.constraint(equalTo: trailingAnchor),
            
            questionLabel.topAnchor.constraint(equalTo: topAnchor, constant: 30),
            questionLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            
            carImage.heightAnchor.constraint(equalToConstant: 90),
            carImage.widthAnchor.constraint(equalToConstant: 175),
            carImage.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 150),
            carImage.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -105),
            
            optionOneView.heightAnchor.constraint(equalToConstant: 90),
            optionOneView.widthAnchor.constraint(equalToConstant: 110),
            optionOneView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -150),
            optionOneView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -200),
            
            optionTwoView.heightAnchor.constraint(equalToConstant: 90),
            optionTwoView.widthAnchor.constraint(equalToConstant: 110),
            optionTwoView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -150),
            optionTwoView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -40)
        ])
    }
    
    func configure() {
        questionLabel.text = question.question
        optionOneView.setImage(UIImage(named: optionOne.image), for: .normal)
        optionTwoView.setImage(UIImage(named: optionTwo.image), for: .normal)
        
        optionOneView.addTarget(self, action: #selector(handleOptionOneTap), for: .touchUpInside)
        optionTwoView.addTarget(self, action: #selector(handleOptionTwoTap), for: .touchUpInside)
    }

    @objc
    private func handleOptionOneTap() {
        delegate?.questionViewDidTapOption(optionOne, in: self)
        animateCarOptionOne()
    }
    
    @objc
    private func handleOptionTwoTap() {
        delegate?.questionViewDidTapOption(optionTwo, in: self)
        animateCarOptionTwo()
    }
    
    func animateCarOptionOne() {
        let path = UIBezierPath()
        let startPoint = carImage.center
        path.move(to: startPoint)
        
        let midpoint = CGPoint(x: bounds.midX, y: carImage.center.y)
        
        path.addLine(to: midpoint)
        
        path.addLine(to: CGPoint(x: optionOneView.center.x - 150, y: optionOneView.center.y))
            
        path.addLine(to: CGPoint(x: bounds.maxX + 200, y: optionOneView.center.y))
        
        let animation = CAKeyframeAnimation(keyPath: "position")
        animation.path = path.cgPath
        animation.duration = 1.5
        animation.fillMode = .forwards
        animation.isRemovedOnCompletion = false
        
        carImage.layer.add(animation, forKey: "carAnimation")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.playExplosion(on: self.optionOneView)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            self.delegate?.questionViewAnimationDidFinish(self)
        }
    }
    
    func animateCarOptionTwo() {
        let path = UIBezierPath()
        let startPoint = carImage.center
        path.move(to: startPoint)
        
        let midpoint = CGPoint(x: bounds.midX - 50, y: carImage.center.y)
        
        path.addLine(to: midpoint)
        
        path.addLine(to: CGPoint(x: optionTwoView.center.x - 150, y: optionTwoView.center.y))
        
        path.addLine(to: CGPoint(x: bounds.maxX + 200, y: optionTwoView.center.y))
        
        let animation = CAKeyframeAnimation(keyPath: "position")
        animation.path = path.cgPath
        animation.duration = 1.5
        animation.fillMode = .forwards
        animation.isRemovedOnCompletion = false
        
        carImage.layer.add(animation, forKey: "carAnimation")
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            self.playExplosion(on: self.optionTwoView)
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            self.delegate?.questionViewAnimationDidFinish(self)
        }
    }
    
    func playExplosion(on target: UIView, scale: CGFloat = 3.0) {
        let width = target.bounds.width * scale
        let height = target.bounds.height * scale
        let explosionView = UIView(frame: CGRect(x: 0, y: 0, width: width, height: height))
        explosionView.center = target.center
        explosionView.clipsToBounds = true
        addSubview(explosionView)
        
        guard let path = Bundle.main.path(forResource: "explosion", ofType:"mov") else { return }
        let url = URL(fileURLWithPath: path)
        
        let player = AVPlayer(url: url)
        let playerLayer = AVPlayerLayer(player: player)
        playerLayer.frame = explosionView.bounds
        playerLayer.videoGravity = .resizeAspectFill
        explosionView.layer.addSublayer(playerLayer)
        
        player.play()
        target.isHidden = true
        
        NotificationCenter.default.addObserver(
                forName: .AVPlayerItemDidPlayToEndTime,
                object: player.currentItem,
                queue: .main
        ) { [weak explosionView, weak target] _ in
            explosionView?.removeFromSuperview()
            target?.isHidden = false
        }
    }
}
