import SwiftUI

struct OptimalTempView: View {
    @State private var forecast : Forecast?
    @State private var hours = 4
    let city : City
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Plan your time outside")
                .font(.title2.bold())
            
            Text("How long do you need to be outdoors?")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Stepper("Time outside: \(hours) hr", value: $hours, in: 1...16)
            
            if let data = forecast {
                let currentHour = data.currentHour
                let windows = OptimalTemp.bestWindows(forecast: data, hours: hours, currentHour: currentHour)
                if windows.isEmpty {
                    Text("No window fits between 5 AM and 9 PM. Try a shorter duration.")
                        .foregroundStyle(.secondary)
                } else {
                    List(windows, id: \.startIndex) { window in
                        HStack {
                            VStack(alignment: .leading, spacing :4) {
                                Text(dayLabel(window.dayOffset))
                                    .font(.headline)
                                Text("\(timeLabel(data, window.startIndex)) - \(timeLabel(data, window.startIndex + window.hours))")
                                Text("Peak feels-like: \(Int(window.peakTemp))°F")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            HeatBadge(heatlevel: window.level)
                        }
                        .padding(.vertical, 4)
                    }
                    .listStyle(.plain)
                }
            } else {
                ProgressView()
                    .frame(maxWidth: .infinity)
            }
        }
        .padding()
        .frame(maxHeight: .infinity, alignment: .top)
        .task(id: city) {
            do {
                forecast = try await WeatherService().getForecast(latitude: city.latitude, longitude: city.longitude)
            } catch {
                print(error)
            }
        }
    }
    
    // "Today", "Tomorrow", then the weekday name (e.g. "Tuesday")
    private func dayLabel(_ offset: Int) -> String {
        switch offset {
        case 0:
            return "Today"
        case 1:
            return "Tomorrow"
        default:
            let date = Calendar.current.date(byAdding: .day, value: offset, to: Date()) ?? Date()
            return date.formatted(.dateTime.weekday(.wide))
        }
    }
    // Turns "2026-10-25T06:00" into "06:00"
    private func timeLabel(_ data: Forecast, _ index: Int) -> String {
        String(data.hourly.time[index].suffix(5))
    }
        
}


#Preview {
    OptimalTempView(city: .sanjose)
}
