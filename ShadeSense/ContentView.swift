import SwiftUI

struct ContentView: View {
    @State private var city = City.sanjose
    
    var body: some View {
        TabView {
            Tab("Heat", systemImage: "thermometer.sun") {
                HeatView(city: $city)
            }
            Tab("OptimalTemp", systemImage: "clock") {
                OptimalTempView(city: city)
            }
            Tab("Chill", systemImage: "snowflake") {
                ChillView(city: city)
            }
        }
    }
}

#Preview {
    ContentView()
}
