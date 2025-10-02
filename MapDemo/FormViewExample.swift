// FormViewExample.swift
// Project: MapDemo 
// Compiled with Swift version 6.0
//
// Created by ksd/Kaj Schermer Didriksen on 25/09/2025 at 10.28.
// Copyright © 2025 ksd. All rights reserved.
//
// 

import SwiftUI
import CoreLocationUI
import MapKit

struct FormViewExample: View {
    @State private var location: String = ""

    var body: some View {
        Form {
            Section {
                CurrentLocationButton()
            }
        }
    }
}


struct CurrentLocationButton: View {
    @State private var locationManager = LocationManager()

    var body: some View {
        HStack {
            if let place = locationManager.place {
                Text("\(place)")
            }
            if #available(iOS 15.0, *) {
                LocationButton(.currentLocation) {
                    locationManager.requestLocation()
                }
                .symbolVariant(.fill)
                .labelStyle(.iconOnly)
                .foregroundStyle(.white)
                .cornerRadius(20)
                .font(.system(size: 12))
            }
        }

    }
}



@Observable
class LocationManager: NSObject, CLLocationManagerDelegate {

    private let manager = CLLocationManager()
    var place: String?

    override init() {
        super.init()
        manager.delegate = self
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        lookupCurrentLocation { placemark in
            self.place = placemark
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("Failed to find user's location: \(error.localizedDescription)")
    }

    func requestLocation() {
        manager.requestWhenInUseAuthorization()
        manager.startUpdatingLocation()
    }

    func lookupCurrentLocation(completion: @escaping (String) -> Void) {
        if let lastLocation = manager.location {
            if let request = MKReverseGeocodingRequest(location: lastLocation) {
                Task {
                    let mapitems = try? await request.mapItems
                    if let mapitem = mapitems?.first {
                        let location = "\(mapitem.name ?? "no name"), \(mapitem.address!.fullAddress))"
                        completion(location)
                    }
                }
            }
        }
    }

}


#Preview {
    FormViewExample()
}
