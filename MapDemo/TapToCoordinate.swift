// TapToCoordinate.swift
// Project: MapDemo
// Compiled with Swift version 6.0
//
// Created by ksd/Kaj Schermer Didriksen on 26/09/2025 at 11.36.
// Copyright © 2025 ksd. All rights reserved.
//
//

import SwiftUI
import MapKit

extension CLLocationCoordinate2D {
    static let vibyTorv = CLLocationCoordinate2D(latitude: 56.12917, longitude: 10.16409)
    static let elefantPorten = CLLocationCoordinate2D(latitude: 55.667320, longitude: 12.532236)
    static let userLocationCoordinate = CLLocationCoordinate2D(
        latitude: 56.119906,
        longitude: 10.158906
    )
}


struct TapToCoordinate: View {
    @State private var route: MKRoute?
    @State private var lookAroundScene: MKLookAroundScene?

    var body: some View {
            Map() {
                Annotation(
                    "Pølsehuset",
                    coordinate: .vibyTorv
                ) {
                    Circle()
                        .fill(Color.accentColor)
                        .frame(width: 30, height: 30)
                        .overlay {
                            Image(systemName: "mappin.circle")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        }
                        .onTapGesture {
                            lookAroundScene = nil
                            getDirections()
                        }
                        .onTapGesture(count: 2) {
                            getlookAroundScene()
                        }
                }

                Marker(
                    "Erhvervsakademi Århus",
                    systemImage: "graduationcap",
                    coordinate: .userLocationCoordinate
                )


                if let route {
                    MapPolyline(route)
                        .stroke(.blue, lineWidth: 5)
                }
            }
            .mapStyle(.standard(elevation: .realistic, pointsOfInterest: .including([.cafe])))
            .safeAreaInset(edge: .bottom, content: {
                if let lookAroundScene {
                    LookAroundPreview(initialScene: lookAroundScene)
                        .frame(height: 128)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .padding([.top, .horizontal])
                }
            })
        }
    }


extension TapToCoordinate {
    func getDirections() {
        route = nil
        let request = MKDirections.Request()
        request.transportType = .walking
        request.source = MKMapItem(
            location: CLLocation(
                latitude: CLLocationCoordinate2D.userLocationCoordinate.latitude,
                longitude: CLLocationCoordinate2D.userLocationCoordinate.longitude
            ),
            address: nil
        )
        request.destination = MKMapItem(
            location: CLLocation(
                latitude: CLLocationCoordinate2D.vibyTorv.latitude,
                longitude: CLLocationCoordinate2D.vibyTorv.longitude
            ),
            address: nil
        )
        Task {
            let directions = MKDirections(request: request)
            let response = try? await directions.calculate()
            withAnimation {
                route = response?.routes.first
            }
        }
    }
}

extension TapToCoordinate {
    func getlookAroundScene() {
        lookAroundScene = nil
        Task {
            let request = MKLookAroundSceneRequest(coordinate: .elefantPorten)
            lookAroundScene = try? await request.scene

        }
    }
}

#Preview {
    TapToCoordinate()
}


