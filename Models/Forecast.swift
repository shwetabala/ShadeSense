// format for the open meteo data -> data model
//should match the open_meteo data exactly json

import Foundation

struct Forecast: Codable {
    let hourly : Hourly
    let daily : Daily
    let utc_offset_seconds : Int
    
    //to handle dubai versus sanjose timezone
    var currentHour: Int {
            var calendar = Calendar.current
            calendar.timeZone = TimeZone(secondsFromGMT: utc_offset_seconds)!
            return calendar.component(.hour, from: Date())
        }
}

struct Hourly : Codable {
    let temperature_2m : [Double]
    let apparent_temperature : [Double]
    let time : [String]
    let uv_index : [Double]
}
    
struct Daily : Codable {
    let time : [String]
    let temperature_2m_min : [Double]
}

