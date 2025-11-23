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
    
    func fetchFriends(completion: @escaping (Result<[Friend], Error>) -> Void) {
        db.collection("friends").getDocuments { snapshot, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            var result: [Friend] = []
            
            snapshot?.documents.forEach { doc in
                let data = doc.data()
                if let name = data["name"] as? String,
                   let city = data["city"] as? String,
                   let country = data["country"] as? String,
                   let phone = data["phone"] as? String,
                   let email = data["email"] as? String,
                   let latitude = data["latitude"] as? Double,
                   let longitude = data["longitude"] as? Double,
                   let countryCode = data["countryCode"] as? String,
                   let id = data["id"] as? String {
                    
                    let f = Friend(
                        id: id,
                        name: name,
                        city: city,
                        country: country,
                        phone: phone,
                        email: email,
                        latitude: latitude,
                        longitude: longitude,
                        countryCode: countryCode
                    )
                    result.append(f)
                }
            }
            
            completion(.success(result))
        }
    }
}
