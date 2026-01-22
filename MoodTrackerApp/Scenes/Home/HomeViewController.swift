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
        label.textColor  = UIColor.lightBlack
        label.font = UIFont.nunitoSemiBold(size: 18)
        return label
    }()
    
    private var  settingImage: UIImageView = {
        let image = UIImage(named: "setting_icon")
        let imageView = UIImageView(image: image)
        return imageView
    }()
    
    private var addNoteButton: UIButton = {
        
        var config = UIButton.Configuration.filled()
        config.title = "Add a note"
        config.image = UIImage(named: "plus_icon")
        config.baseBackgroundColor = UIColor.buttonPurple
        config.baseForegroundColor = UIColor.white
        config.imagePadding = 15
        config.imagePlacement = .leading
        config.titleAlignment = .center
        config.contentInsets = NSDirectionalEdgeInsets(top: 20, leading: 0, bottom: 20, trailing: 0)
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer({ attribute in
            var attr = attribute
            attr.font = UIFont.openSansBold(size: 18)
            return attr
        })
        
        let button = UIButton(configuration: config)
        button.layer.masksToBounds = true 
        button.layer.cornerRadius = 24
        button.layer.shadowColor = UIColor.buttonShadow.cgColor
        button.layer.shadowOpacity = 0.1
        button.layer.shadowOffset = .zero
        
        return button
    }()
    
    private var quotesLabel: UILabel = {
        let label = UILabel()
        label.text = "\"Every day may not be good, but there is something good in every day.\""
        label.textColor  = UIColor.lightBlack
        label.textAlignment = .center
        label.numberOfLines = 0
        label.font = UIFont.openSansItalic(size: 18)
        return label
    }()
    
    private var authorLabel: UILabel = {
        let label = UILabel()
        label.text = "- Alice Morse Earle"
        label.textAlignment = .center
        label.textColor = UIColor.lightGray
        label.numberOfLines = 0
        label.font = UIFont.openSansLightItalic(size: 16)
        return label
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
        view.addSubview(addNoteButton)
        view.addSubview(quotesLabel)
        view.addSubview(authorLabel)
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
        mainStack.spacing = 13
        mainStack.distribution = .fillEqually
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
            $0.top.equalTo(self.view.safeAreaLayoutGuide).offset(25)
            $0.trailing.equalToSuperview().offset(-25)
            $0.width.equalTo(24)
            $0.height.equalTo(24)
        }
        
        mainStack.snp.makeConstraints {
            $0.top.equalTo(headerLabel.snp.bottom).offset(30)
            $0.trailing.equalToSuperview().offset(-25)
            $0.leading.equalToSuperview().offset(25)
            $0.height.equalTo(460)
        }
        
        addNoteButton.snp.makeConstraints {
            $0.top.equalTo(mainStack.snp.bottom).offset(25)
            $0.leading.equalToSuperview().offset(25)
            $0.trailing.equalToSuperview().offset(-25)
        }
        
        quotesLabel.snp.makeConstraints {
            $0.top.equalTo(addNoteButton.snp.bottom).offset(30)
            $0.leading.equalToSuperview().offset(50)
            $0.trailing.equalToSuperview().offset(-50)
        }
        
        authorLabel.snp.makeConstraints {
            $0.top.equalTo(quotesLabel.snp.bottom).offset(7)
            $0.leading.equalToSuperview().offset(50)
            $0.trailing.equalToSuperview().offset(-50)
        }
    }
    

}

