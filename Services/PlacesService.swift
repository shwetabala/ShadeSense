import Foundation

struct PlacesService {
    
    static func loadCoolSpots() throws -> [CoolSpot] {
        guard let url = Bundle.main.url(forResource: "cooling_centers", withExtension: "json") else {
            throw URLError(.fileDoesNotExist)
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([CoolSpot].self, from: data)
    }
}

