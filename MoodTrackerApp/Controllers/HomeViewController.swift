//
//  ViewController.swift
//  MoodTrackerApp
//
//  Created by Aida Zakaryan on 24.11.25.
//

import UIKit
import SnapKit

class HomeViewController: UIViewController {
    
    var mainStack = UIStackView()

    private let headerLabel: UILabel = {
        let label = UILabel()
        label.text = "How do you feel today?"
        label.font = UIFont.proTextRegular(size: 18)
        return label
    }()
    
    private var  settingImage: UIImageView = {
        let image = UIImage(named: "setting_icon")
        let imageView = UIImageView(image: image)
        return imageView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.white
        
        setupMoodCards()
        
        addAllSubViews()
        setupLayout()
       
    }
    
    private func addAllSubViews() {
        view.addSubview(headerLabel)
        view.addSubview(settingImage)
        view.addSubview(mainStack)
    }
    
    private func setupMoodCards () {
        let happyCard = MoodCardView(mood: .happy)
        let sadCard = MoodCardView(mood: .sad)
        let anxiousCard = MoodCardView(mood: .anxious)
        let calmCard = MoodCardView(mood: .calm)
        let angryCard = MoodCardView(mood: .angry)
        let excitedCard = MoodCardView(mood: .excited)
        
        
        let row1 = createRow(with: [happyCard, sadCard])
        let row2 = createRow(with: [anxiousCard, calmCard])
        let row3 = createRow(with: [angryCard, excitedCard])
        
        mainStack = UIStackView(arrangedSubviews: [row1, row2, row3])
        mainStack.axis = .vertical
        mainStack.spacing = 16
        mainStack.distribution = .fillEqually
        
//        view.addSubview(mainStack)
        
    }

    private func createRow(with cards: [MoodCardView]) -> UIStackView {
        let stack = UIStackView(arrangedSubviews: cards)
        stack.axis = .horizontal
        stack.spacing = 16
        stack.distribution = .fillEqually
        return stack
    }
    
    private func setupLayout() {
        headerLabel.snp.makeConstraints {
            $0.top.equalTo(self.view.safeAreaLayoutGuide).offset(25)
            $0.leading.equalToSuperview().offset(25)
        }
        
        settingImage.snp.makeConstraints {
            $0.top.equalTo(self.view.safeAreaLayoutGuide).offset(28)
            $0.trailing.equalToSuperview().offset(-25)
        }
        
        mainStack.snp.makeConstraints {
            $0.top.equalTo(headerLabel).offset(45)
            $0.trailing.equalToSuperview().offset(-25)
            $0.leading.equalToSuperview().offset(25)
            $0.height.equalTo(460)
        }
    }
    
    
    

}

