// ContentView.swift
// Project: MapDemo 
// Compiled with Swift version 6.0
//
// Created by ksd/Kaj Schermer Didriksen on 17/09/2025 at 10.27.
// Copyright © 2025 ksd. All rights reserved.
//
// 

import SwiftUI
import MapKit

struct ContentView: View {
    let initialPosition = MapCameraPosition.camera(
        MapCamera(
            centerCoordinate: CLLocationCoordinate2D(latitude: 56.119821, longitude: 10.158652),
            distance: 600,
            heading: 130,
            pitch: 50
        )
    )

    var body: some View {


        Map(initialPosition: initialPosition) {
            Annotation(
                "EAAA",
                coordinate: CLLocationCoordinate2D(latitude: 56.119821, longitude: 10.158652)
            ) {
                Circle()
                    .fill(Color.red.opacity(0.3))
                    .frame(width: 100, height: 100)
            }
            
            Marker("EAAA", coordinate: CLLocationCoordinate2D(latitude: 56.119821, longitude: 10.158652))
        }
        .mapStyle(
            /// point of intrest kan findes her:
            /// https://developer.apple.com/documentation/mapkit/mkpointofinterestcategory
            .hybrid(
                elevation: .realistic,
                pointsOfInterest: [.school, .university,],
                showsTraffic: true
            )
        )
    }
}

#Preview {
    ContentView()
}
