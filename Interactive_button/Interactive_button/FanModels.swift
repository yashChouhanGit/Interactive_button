import SwiftUI

enum FanSubStyle: String, CaseIterable {
    case solid  = "Solid"
    case dashed = "Dashed"
    case mixed  = "Mixed"
}

enum FanAnimSpeed: String, CaseIterable {
    case slow   = "Slow"
    case normal = "Normal"
    case fast   = "Fast"

    var response: Double {
        switch self {
        case .slow:   return 0.70
        case .normal: return 0.46
        case .fast:   return 0.22
        }
    }
}
