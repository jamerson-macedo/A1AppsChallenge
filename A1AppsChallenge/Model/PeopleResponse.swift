//
//  PeopleResponse.swift
//  A1AppsChallenge
//
//  Created by Jamerson Macedo on 19/09/25.
//
import Foundation

struct PeopleResponse: Decodable {
    let data: [Person]
}

struct Person: Decodable, Identifiable, Hashable {
    var id: String { email }
    let image: String
    let email: String
    let name: String
    let age: Int
    let dob: String
}
