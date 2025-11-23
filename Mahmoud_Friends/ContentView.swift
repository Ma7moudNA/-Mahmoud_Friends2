//
//  ContentView.swift
//  Mahmoud_Friends
//
//  Created by Mahmoud Al Nakawa on 2025-11-23.
//

import SwiftUI
import CoreLocation

struct ContentView: View {
    
    @State private var name = ""
    @State private var city = ""
    @State private var country = ""
    @State private var phone = ""
    @State private var email = ""
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    private let friendService = FriendService()
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Friend Info")) {
                    TextField("Name", text: $name)
                    TextField("City", text: $city)
                    TextField("Country", text: $country)
                    TextField("Phone (10–12 digits)", text: $phone)
                        .keyboardType(.phonePad)
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                }
                
                Section {
                    Button(action: addFriendTapped) {
                        Text("Add Friend")
                            .frame(maxWidth: .infinity)
                    }
                }
            }
            .navigationTitle("Add Friend")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink("Friends List") {
                        FriendsListView()
                    }
                }
            }
            .alert(alertTitle, isPresented: $showAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(alertMessage)
            }
        }

    }
    
    private func addFriendTapped() {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            showError("Name cannot be empty")
            return
        }
        guard !city.isEmpty, !country.isEmpty else {
            showError("City and country cannot be empty")
            return
        }
        guard phone.count >= 10 && phone.count <= 12 else {
            showError("Phone must be 10–12 characters")
            return
        }
        
        let fullAddress = "\(city), \(country)"
        geocodeAddress(fullAddress)
    }
    
    private func geocodeAddress(_ address: String) {
        let geocoder = CLGeocoder()
        geocoder.geocodeAddressString(address) { placemarks, error in
            if let error = error {
                showError("Geocoding failed: \(error.localizedDescription)")
                return
            }
            
            guard let placemark = placemarks?.first,
                  let location = placemark.location,
                  let iso = placemark.isoCountryCode else {
                showError("Invalid address")
                return
            }
            
            let friend = Friend(
                name: name,
                city: city,
                country: country,
                phone: phone,
                email: email,
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude,
                countryCode: iso.lowercased()
            )
            
            saveFriend(friend)
        }
    }
    
    private func saveFriend(_ friend: Friend) {
        friendService.addFriend(friend) { error in
            if let error = error {
                showError("Failed to save: \(error.localizedDescription)")
            } else {
                alertTitle = "Success"
                alertMessage = "Friend added successfully!"
                showAlert = true
                
                name = ""
                city = ""
                country = ""
                phone = ""
                email = ""
            }
        }
    }
    
    private func showError(_ message: String) {
        alertTitle = "Error"
        alertMessage = message
        showAlert = true
    }
}
