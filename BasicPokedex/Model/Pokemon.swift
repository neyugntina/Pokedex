//
//  Pokemon.swift
//  BasicPokedex
//
//  Created by Tina Nguyen on 12/16/25.
//

struct Pokedex: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [Pokemon]
}

struct Pokemon: Codable, Identifiable {
    let name: String
    let url: String
    var id: String { url }
}
