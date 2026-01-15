//
//  MoodType.swift
//  MoodTrackerApp
//
//  Created by Aida Zakaryan on 14.12.25.
//

import Foundation
import UIKit


enum MoodType: String, Codable, CaseIterable {
    case happy
    case sad
    case anxious
    case calm
    case angry
    case excited
    
    var emoji: UIImage {
        switch self {
            case .happy:
                return UIImage(named: "happy_emoji")!
            case .sad:
                return UIImage(named: "sad_emoji")!
            case .anxious:
                return UIImage(named: "anxious_emoji")!
            case .calm:
                return UIImage(named: "calm_emoji")!
            case .angry:
                return UIImage(named: "angry_emoji")!
            case .excited:
                return UIImage(named: "excited_emoji")!
        }
    }
    
    var displayName: String {
        return rawValue.capitalized
    }
    
    var backgroundColor: UIColor {
        switch self {
            case .happy:
                return UIColor.happy
            case .sad:
                return UIColor.sad
            case .anxious:
                return UIColor.anxious
            case .calm:
                return UIColor.calm
            case .angry:
                return UIColor.angry
            case .excited:
                return UIColor.excited
        }
    }
}
