//
//  FriendMapView.swift
//  Mahmoud_Friends
//
//  Created by Mahmoud Al Nakawa on 2025-11-23.
//

import SwiftUI
import MapKit

struct FriendMapView: View {
    let friend: Friend
    @StateObject private var locationManager = LocationManager()
    
    @State private var region: MKCoordinateRegion
    
    init(friend: Friend) {
        self.friend = friend
        _region = State(initialValue: MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: friend.latitude, longitude: friend.longitude),
            span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
        ))
    }
    
    var body: some View {
        Map(coordinateRegion: $region, annotationItems: annotations) { item in
            MapMarker(coordinate: item.coordinate, tint: item.isFriend ? .red : .blue)
        }
        .navigationTitle(friend.name)
        .onReceive(locationManager.$userLocation) { userCoord in
            // keep center on friend, but we still show user marker as annotation
            if let _ = userCoord {
                // no-op, region already centered on friend
            }
        }
    }
    
    private var annotations: [MapAnnotationItem] {
        var items: [MapAnnotationItem] = [
            MapAnnotationItem(coordinate: CLLocationCoordinate2D(latitude: friend.latitude,
                                                                 longitude: friend.longitude),
                              isFriend: true)
        ]
        
        if let user = locationManager.userLocation {
            items.append(MapAnnotationItem(coordinate: user, isFriend: false))
        }
        
        return items
    }
}

struct MapAnnotationItem: Identifiable {
    let id = UUID()
    let coordinate: CLLocationCoordinate2D
    let isFriend: Bool
}
