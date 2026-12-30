import SwiftUI
import MapKit
import CoreLocation

struct ChillView: View {
    @State private var spots: [CoolSpot] = []
    @State private var errorMessage: String?
    let city : City
    
    // downtown san jose
    private let userLocation = CLLocation(latitude: 37.3382, longitude: -121.8863)
    
    // closest spots first
    private var sortedSpots: [CoolSpot] {
        spots.sorted { a, b in
            a.distanceMiles(from: userLocation) < b.distanceMiles(from: userLocation)
        }
    }
    
    var body: some View {
        if city == .sanjose {
            VStack(spacing: 0) {
                Map(initialPosition: .region(MKCoordinateRegion(
                    center: userLocation.coordinate,
                    span: MKCoordinateSpan(latitudeDelta: 0.25, longitudeDelta: 0.25)
                ))) {
                    ForEach(spots) { spot in
                        Marker(spot.name, systemImage: "snowflake", coordinate: spot.coordinate)
                            .tint(.blue)
                    }
                }
                .frame(height: 300)
                
                if let errorMessage {
                    Text(errorMessage)
                        .foregroundStyle(.secondary)
                        .padding()
                    Spacer()
                } else {
                    List {
                        Section {
                            ForEach(sortedSpots) { spot in
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(spot.name)
                                            .font(.headline)
                                        Text("\(typeLabel(spot.type)) · \(String(format: "%.1f", spot.distanceMiles(from: userLocation))) mi")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                    Spacer()
                                    if let url = directionsURL(for: spot) {
                                        Link("Directions", destination: url)
                                            .font(.caption.bold())
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        } footer: {
                            Text("Locations used as cooling centers during past heat advisories. Check hours before you go.")
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .task {
                do {
                    spots = try PlacesService.loadCoolSpots()
                } catch {
                    errorMessage = "Couldn't load cool spots."
                    print(error)
                }
            }
        } else {
            Text("Cool spots are currently available for Santa Clara County. Switch to San José to see nearby cooling centers.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding()
        }
    }
    
    // "cooling_center" -> "Cooling Center"
    private func typeLabel(_ type: String) -> String {
        type.replacingOccurrences(of: "_", with: " ").capitalized
    }
    
    // Opens Apple Maps with directions to the spot
    private func directionsURL(for spot: CoolSpot) -> URL? {
        URL(string: "https://maps.apple.com/?daddr=\(spot.latitude),\(spot.longitude)")
    }
}


#Preview {
    ChillView(city :.sanjose)
}

