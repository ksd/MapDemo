// MapKitView.swift
// Project: MapDemo 
// Compiled with Swift version 6.0
//
// Created by ksd/Kaj Schermer Didriksen on 22/09/2025 at 12.40.
// Copyright © 2025 ksd. All rights reserved.
//
// 

import SwiftUI
import MapKit

struct MapKitView: View {

    @State private var position = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 51.5072, longitude: 0.1276),
            span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
        )
    )

    var body: some View {
        VStack {
            Map(position: $position)
            HStack(spacing: 50) {
                Button("Washington") {
                    position = MapCameraPosition.region(
                        MKCoordinateRegion(
                            center: CLLocationCoordinate2D(latitude: 47.7511, longitude: -120.7401),
                            span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                        )
                    )
                }

                HStack(spacing: 50) {
                    Button("London") {
                        position = MapCameraPosition.region(
                            MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: 51.5072, longitude: 0.1276),
                                span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                            ))
                    }

                    Button("Tokyo") {
                        position = MapCameraPosition.region(
                            MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: 35.6897, longitude: 139.6922),
                                span: MKCoordinateSpan(latitudeDelta: 1, longitudeDelta: 1)
                            )
                        )
                    }
                }
            }
        }}
}

#Preview {
    MapKitView()
}
