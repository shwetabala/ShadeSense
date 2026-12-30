import Foundation
import CoreLocation

struct CoolSpot : Codable, Identifiable {
    let name: String
    let type: String
    let address: String
    let latitude: Double
    let longitude: Double
    
    var id: String { name } //Identifiable requires id
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    func distanceMiles(from userLocation: CLLocation) -> Double {
        let spotLocation = CLLocation(latitude: latitude, longitude: longitude)
        return spotLocation.distance(from: userLocation) / 1609.34
    }
    
}
