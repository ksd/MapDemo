// camera.swift
// Project: MapDemo 
// Compiled with Swift version 6.0
//
// Created by ksd/Kaj Schermer Didriksen on 22/09/2025 at 12.02.
// Copyright © 2025 ksd. All rights reserved.
//
// 

import SwiftUI
import MapKit

struct MapLocation: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let distance: Double

    static func == (lhs: MapLocation, rhs: MapLocation) -> Bool {
        lhs.id == rhs.id
    }
}

enum City: CaseIterable {

    case paris
    case newYork
    case tokyo
    case naples
    case berlin
    case eaaa

    var mapLocation: MapLocation {
        var name: String
        var coordinate: CLLocationCoordinate2D
        var distance: Double

        switch self {
            case .eaaa:
                name = "Erhvervsakademi Aarhus"
                coordinate = CLLocationCoordinate2D(latitude: 56.119821, longitude: 10.158652)
                distance = 1000
            case .paris:
                name = "Paris"
                coordinate = CLLocationCoordinate2D(latitude: 48.858844, longitude: 2.294351)
                distance = 2000
            case .newYork:
                name = "New York"
                coordinate = CLLocationCoordinate2D(latitude: 40.7128, longitude: -74.0060)
                distance = 2000
            case .tokyo:
                name = "Tokyo"
                coordinate = CLLocationCoordinate2D(latitude: 35.6895, longitude: 139.6917)
                distance = 2000
            case .naples:
                name = "Naples"
                coordinate = CLLocationCoordinate2D(latitude: 40.841235, longitude: 14.2551)
                distance = 2000
            case .berlin:
                name = "Berlin"
                coordinate = CLLocationCoordinate2D(latitude: 52.520008, longitude: 13.40495)
                distance = 2000
        }

        return MapLocation(
            name: name,
            coordinate: coordinate,
            distance: distance
        )
    }
}

struct CameraView: View {

    @State private var selectedLocation: MapLocation = City.paris.mapLocation
    @State private var isPresented = false

    @State private var cameraPosition: MapCameraPosition = .camera(
        MapCamera(
            centerCoordinate: City.eaaa.mapLocation.coordinate,
            distance: City.eaaa.mapLocation.distance,
            heading: 100,
            pitch: 45
        )
    )

    var body: some View {
        VStack {
            Map(position: $cameraPosition) {
                ForEach(City.allCases.map(\.mapLocation)) { mapLocation in
                    //Marker(mapLocation.name, coordinate: mapLocation.coordinate)
                    Annotation(mapLocation.name, coordinate: mapLocation.coordinate){
                        Image(systemName: "mappin.circle")
                            .font(.largeTitle)
                            .foregroundStyle(.red)
                            .onTapGesture {
                                selectedLocation = City.allCases.randomElement()!.mapLocation
                            }
                    }

                }
            }
            .mapStyle(.standard)


            // Once the selected location changes, updates the map camera position
            .onChange(of: selectedLocation) { _, newLocation in
                cameraPosition = MapCameraPosition.camera(
                    MapCamera(
                        centerCoordinate: newLocation.coordinate,
                        distance: 2000,
                        heading: 0,
                        pitch: 45
                    )
                )
            }
        }
    }
}

#Preview {
    CameraView()
}
