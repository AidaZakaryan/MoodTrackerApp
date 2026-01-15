//
//  Fonts.swift
//  MoodTrackerApp
//
//  Created by Aida Zakaryan on 02.12.25.
//

import Foundation
import UIKit

extension UIFont {
    
    static func proTextRegular(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "SFProText-Regular", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
    
    static func proTextBold(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "SF-Pro-Text-Bold", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
}
