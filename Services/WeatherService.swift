// gets the actual forecast data and decodes it

import Foundation

struct WeatherService {
    /*get the forecast
     (async allows function asynchronous work like network request
     throws means function can throw errors)
     */
    func getForecast(latitude: Double, longitude: Double) async throws -> Forecast{
        //url as a string
        let urlString = "https://api.open-meteo.com/v1/forecast?latitude=\(latitude)&longitude=\(longitude)&hourly=temperature_2m,apparent_temperature,uv_index&daily=temperature_2m_min&temperature_unit=fahrenheit&timezone=auto&forecast_days=5"
        
        //used to ensure the string is a valid url (throws exceptions if it isnt)
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        // get the data (_ tells swift to ignore value)
        let (data, _) = try await URLSession.shared.data(from: url)
        //json parsing
        let jsondec = JSONDecoder()
        let response : Forecast
        response = try jsondec.decode(Forecast.self,from:data )
        return response
        
    }
}
