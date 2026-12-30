import Foundation

struct WorkWindow {
    let dayOffset: Int     // 0 = today, 1 = tomorrow, 2 = day after
    let startIndex: Int    // index to the hourly arrays
    let hours: Int         // length of the window
    let peakTemp: Double   // hottest temp in the window

    var level: HeatLevel {
        return HeatLevel.fromAdjusted(peakTemp)
    }
}

struct OptimalTemp {
    static let workdayStart = 5   // 5 AM
    static let workdayEnd = 21    // 9 PM

    // For each of the next 3 days, finds the window whose hottest hour is the coolest
    static func bestWindows(forecast: Forecast, hours: Int, currentHour: Int) -> [WorkWindow] {
        var results: [WorkWindow] = []
        let hourly = forecast.hourly

        for day in 0..<3 {
            // today can't start in past; other days start at 5 AM
            let earliest = (day == 0) ? max(currentHour, workdayStart) : workdayStart
            // The window must end by 9 PM
            let latest = workdayEnd - hours
            //check the work window
            if earliest > latest {
                continue
            }

            var best: WorkWindow? = nil // optional

            for startHour in earliest...latest {
                let startIndex = day * 24 + startHour

                // find hottest hour in this window
                var peak = -Double.infinity
                for i in startIndex..<(startIndex + hours) {
                    let adjusted = HeatLevel.adjustedTemp(
                        apptemp: hourly.apparent_temperature[i],
                        uv: hourly.uv_index[i]
                    )
                    peak = max(peak, adjusted)
                }

                // keep window if its peak beats the best so far
                if let currentBest = best {
                    if peak < currentBest.peakTemp {
                        best = WorkWindow(
                            dayOffset: day,
                            startIndex: startIndex,
                            hours: hours,
                            peakTemp: peak
                        )
                    }
                } else {
                    // no best window exists yet --> first
                    best = WorkWindow(
                        dayOffset: day,
                        startIndex: startIndex,
                        hours: hours,
                        peakTemp: peak
                    )
                }
            }

            if let best = best {
                results.append(best)
            }
        }
        return results
    }
}
