//
//  PokemonDetail.swift
//  BasicPokedex
//
//  Created by Tina Nguyen on 12/16/25.
//

struct PokemonDetail: Decodable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let types: [PokemonTypeSlot]
    let abilities: [PokemonAbilitySlot]
    let sprites: PokemonSprites
}

struct PokemonTypeSlot: Decodable {
    let slot: Int
    let type: NamedAPIResource
}

struct PokemonAbilitySlot: Decodable {
    let isHidden: Bool
    let ability: NamedAPIResource

    enum CodingKeys: String, CodingKey {
        case isHidden = "is_hidden"
        case ability
    }
}

struct PokemonSprites: Decodable {
    let frontDefault: String?

    enum CodingKeys: String, CodingKey {
        case frontDefault = "front_default"
    }
}

struct NamedAPIResource: Decodable {
    let name: String
    let url: String
}

