import Foundation
import SwiftUI

enum HeatLevel {
    // four levels of heat
    case extreme
    case danger
    case safe
    case caution
    
    // account for UV adjustment
    static func adjustedTemp(apptemp: Double, uv: Double) -> Double {
        if uv >= 8 {
            return apptemp + 10
        }
        return apptemp
    }

    // account for temperature
    static func fromAdjusted(_ temp: Double) -> HeatLevel {
        switch temp {
        case ..<80:
            return .safe
        case 80..<90:
            return .caution
        case 90..<103:
            return .danger
        default:
            return .extreme
        }
    }

    // level output
    static func level(apptemp: Double, uv: Double) -> HeatLevel {
        return fromAdjusted(adjustedTemp(apptemp: apptemp, uv: uv))
    }
    
    // attributes
    var color: Color {
        switch self {
        case .safe:
            return .green
        case .caution:
            return .yellow
        case .danger:
            return .orange
        case .extreme:
            return .red
        }
    }
    
    var title: String {
        switch self {
        case .safe:
            return "Safe"
        case .caution:
            return "Caution"
        case .danger:
            return "Danger"
        case .extreme:
            return "Extreme"
        }
    }
    
    var advice: String {
        switch self {
        case .safe:
            return "Heat risk is low. Stay hydrated and take breaks if you’re working hard outdoors."
        case .caution:
            return "Heat can tire you faster than usual. Drink water regularly, take breaks in the shade, and wear light, loose clothing."
        case .danger:
            return "Limit time outdoors. Drink a cup of water every 15–20 minutes, rest in shade often, and avoid heavy work during the hottest hours."
        case .extreme:
            return "Avoid outdoor activity if you can. Get to an air-conditioned place, check on others, and call 911 if someone is confused, stops sweating, or faints."
        }
    }
    
    
}


