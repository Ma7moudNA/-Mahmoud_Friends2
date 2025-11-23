//
//  Friend.swift
//  Mahmoud_Friends
//
//  Created by Mahmoud Al Nakawa on 2025-11-23.
//

import Foundation

struct Friend: Identifiable, Codable {
    var id: String = UUID().uuidString
    var name: String
    var city: String
    var country: String
    var phone: String
    var email: String
    var latitude: Double
    var longitude: Double
    var countryCode: String
}
