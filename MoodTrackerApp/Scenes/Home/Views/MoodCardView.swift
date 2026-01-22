//
//  MoodCardView.swift
//  MoodTrackerApp
//
//  Created by Aida Zakaryan on 14.12.25.
//

import Foundation
import UIKit

class MoodCardView: UIView {
    
    lazy var  emojiIconView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode  = .scaleAspectFill
        return imageView
    }()
    
    lazy var moodNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.openSansBold(size: 18)
        label.textAlignment = .center
        label.textColor = UIColor.lightBlack
        label.textColor = UIColor.moodNameBlack
        return label
    }()
    
    init(mood: MoodType) {
        super.init(frame: .zero)
        
        backgroundColor = mood.backgroundColor
        emojiIconView.image  = mood.emoji
        moodNameLabel.text = mood.displayName
        
        setupUI()
        
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupUI() {
        self.addSubview(emojiIconView)
        self.addSubview(moodNameLabel)
        
        self.layer.cornerRadius = 24
        self.layer.masksToBounds = true
        self.clipsToBounds = false
        self.layer.shadowColor = UIColor.shadow.cgColor
        self.layer.shadowRadius = 2
        
        emojiIconView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(25)
            $0.centerX.equalToSuperview()
            $0.width.equalTo(43)
            $0.height.equalTo(43)
        }
        
        moodNameLabel.snp.makeConstraints {
            $0.top.equalTo(emojiIconView.snp.bottom).offset(18)
            $0.width.equalToSuperview()
        }
    }
}
