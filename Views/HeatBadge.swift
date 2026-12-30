// the elements on the screen for the level

import Foundation
import SwiftUI

struct HeatBadge: View {
    let heatlevel : HeatLevel
    
    var body: some View {
        Text(heatlevel.title)
            .font(.headline)
            .padding()
            .background(heatlevel.color)
            .foregroundStyle(.black)
            .clipShape(Capsule())
    }
}
#Preview {
    VStack(spacing: 12) {
        HeatBadge(heatlevel: .safe)
        HeatBadge(heatlevel: .caution)
        HeatBadge(heatlevel: .danger)
        HeatBadge(heatlevel: .extreme)
    }
    .padding()
}



