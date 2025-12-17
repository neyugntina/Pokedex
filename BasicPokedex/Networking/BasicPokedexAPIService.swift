//
//  Networking.swift
//  BasicPokedex
//
//  Created by Tina Nguyen on 12/16/25.
//
import Combine
import Foundation

protocol BasicPokedexAPIServiceProtocol {
    func fetchPokemon(url: String?) async throws -> Pokedex
    func fetchPokemonDetail(url: String?) async throws -> PokemonDetail
}

final class BasicPokedexAPIService: BasicPokedexAPIServiceProtocol {
    func fetchPokemon(url: String?) async throws -> Pokedex {
        let urlString = url ?? "https://pokeapi.co/api/v2/pokemon/"
        
        guard let requestURL = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: requestURL)
            
            if let response = response as? HTTPURLResponse, response.statusCode != 200 {
                print("Error fetching data from API with status code: \(response.statusCode)")
                throw URLError(.badURL)
            }
            
            let PokemonData: Pokedex = try JSONDecoder().decode(Pokedex.self, from: data)
                return PokemonData
        } catch {
            print("Error decoding JSON: \(error)")
            throw URLError(.badServerResponse)
        }
    }
    
    func fetchPokemonDetail(url: String?) async throws -> PokemonDetail {
        guard let urlString = url, let requestURL = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        do {
            let (data, response) = try await URLSession.shared.data(from: requestURL)
            
            if let response = response as? HTTPURLResponse, response.statusCode != 200 {
                print("Error fetching data from API with status code: \(response.statusCode)")
                throw URLError(.badURL)
            }
            
            let PokemonDetails: PokemonDetail = try JSONDecoder().decode(PokemonDetail.self, from: data)
            return PokemonDetails
        } catch {
            print("Error decoding JSON: \(error)")
            throw URLError(.badServerResponse)
        }
    }
}
