// full heat tab (combined of everything)

import Foundation
import SwiftUI

struct HeatView: View {
    @State private var forecast : Forecast? //optional
    @Binding var city: City
    
    var body: some View {
        VStack(spacing: 20) {
            Picker("City", selection: $city) {
                ForEach(City.allCases, id: \.self) { city in
                    Text(city.name).tag(city)
                }
            }
            .pickerStyle(.segmented)
            if let newdata = forecast {
                let curhour = newdata.currentHour
                let hourtemp = newdata.hourly.apparent_temperature[curhour]
                let houruv = newdata.hourly.uv_index[curhour]
                let level = HeatLevel.level(apptemp: hourtemp, uv: houruv)
                
                HeatBadge(heatlevel : level)
                Text("\(Int(hourtemp))°F")
                    .font(.system(size: 60, weight: .bold))
                
                Text(level.advice)
                    .multilineTextAlignment(.center)
                
                Text("Tonight's low: \(Int(newdata.daily.temperature_2m_min[1]))°F")
                
                List {
                    ForEach(curhour..<(curhour + 24), id: \.self) { index in
                        let temp = newdata.hourly.apparent_temperature[index]
                        let uv = newdata.hourly.uv_index[index]
                        let hourLevel = HeatLevel.level(apptemp: temp, uv: uv)

                        HStack {
                            Text(String(newdata.hourly.time[index].suffix(5)))
                            Spacer()
                            Text("\(Int(temp))°F")
                            HeatBadge(heatlevel: hourLevel)
                        }
                    }
                }
                .listStyle(.plain)
            } else {
                ProgressView()
            }
        }
        .task(id: city) {
            do {
                let testing = WeatherService()
                let result = try await testing.getForecast(latitude: city.latitude, longitude: city.longitude)
                forecast = result
            } catch {
                print(error)
            }
        }
        .padding()
    }
}

#Preview {
    HeatView(city: .constant(.sanjose))
}
