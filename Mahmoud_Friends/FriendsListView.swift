//
//  FriendsListView.swift
//  Mahmoud_Friends
//
//  Created by Mahmoud Al Nakawa on 2025-11-23.
//

import SwiftUI

struct FriendsListView: View {
    @StateObject private var viewModel = FriendsViewModel()
    
    var body: some View {
        List {
            if viewModel.isLoading {
                ProgressView("Loading friends...")
            } else if let error = viewModel.errorMessage {
                Text("Error: \(error)")
                    .foregroundColor(.red)
            } else if viewModel.friends.isEmpty {
                Text("No friends added yet.")
                    .foregroundColor(.gray)
            } else {
                ForEach(viewModel.friends) { friend in
                    NavigationLink(destination: FriendMapView(friend: friend)) {
                        FriendRow(friend: friend)
                    }
                }
            }
        }
        .navigationTitle("Friends List")
        .onAppear {
            viewModel.loadFriends()
        }
    }
}

struct FriendRow: View {
    let friend: Friend
    
    var body: some View {
        HStack(spacing: 12) {
            // Flag image from flagcdn
            let code = friend.countryCode.lowercased()
            let url = URL(string: "https://flagcdn.com/80x60/\(code).png")
            
            AsyncImage(url: url) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width: 40, height: 30)
            .cornerRadius(4)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(friend.name)
                    .font(.headline)
                Text(friend.phone)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text("\(friend.city), \(friend.country)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
