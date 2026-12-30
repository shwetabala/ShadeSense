import Foundation

enum City: CaseIterable, Hashable {
    case sanjose
    case dubai

    var name: String {
        switch self {
        case .sanjose:
            return "San José"
        case .dubai:
            return "Dubai"
        }
    }

    var latitude: Double {
        switch self {
        case .sanjose:
            return 37.34
        case .dubai:
            return 25.20
        }
    }

    var longitude: Double {
        switch self {
        case .sanjose:
            return -121.89
        case .dubai:
            return 55.27
        }
    }
}
