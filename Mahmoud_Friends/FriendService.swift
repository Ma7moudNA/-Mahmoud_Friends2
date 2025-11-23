//
//  FriendService.swift
//  Mahmoud_Friends
//
//  Created by Mahmoud Al Nakawa on 2025-11-23.
//

import Foundation
import FirebaseFirestore

class FriendService {
    private let db = Firestore.firestore()
    
    func addFriend(_ friend: Friend, completion: @escaping (Error?) -> Void) {
        db.collection("friends")
            .document(friend.id)
            .setData([
                "id": friend.id,
                "name": friend.name,
                "city": friend.city,
                "country": friend.country,
                "phone": friend.phone,
                "email": friend.email,
                "latitude": friend.latitude,
                "longitude": friend.longitude,
                "countryCode": friend.countryCode
            ]) { error in
                completion(error)
            }
    }
}
