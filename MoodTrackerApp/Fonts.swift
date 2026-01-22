//
//  Fonts.swift
//  MoodTrackerApp
//
//  Created by Aida Zakaryan on 02.12.25.
//

import Foundation
import UIKit

extension UIFont {
    static func nunitoSemiBold(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "Nunito-SemiBold", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
    
    static func nunitoRegular(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "Nunito-Regular", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
    
    static func openSansRegular(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "SOpenSans-Regular", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
    
    static func openSansBold(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "OpenSans-Bold", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
    
    static func openSansItalic(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "OpenSans-Italic", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
    
    static func openSansLightItalic(size: CGFloat) -> UIFont {
        guard let font = UIFont(name: "OpenSans-LightItalic", size: size) else {
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
}
