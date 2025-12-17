//
//  BasicPokedexViewModel.swift
//  BasicPokedex
//
//  Created by Tina Nguyen on 12/16/25.
//

import Combine
import Foundation

class BasicPokedexViewModel: ObservableObject {
    @Published var pokemon: [Pokemon] = []
    @Published var pokemonDetail: [String: PokemonDetail] = [:]
    
    private var nextUrl: String?
    private let service: BasicPokedexAPIServiceProtocol
    
    init(service: BasicPokedexAPIServiceProtocol = BasicPokedexAPIService()) {
        self.service = service
    }
    
    func fetchPokemon() async {
        do {
            let page = try await service.fetchPokemon(url: nextUrl)
            pokemon.append(contentsOf: page.results)
            nextUrl = page.next
        } catch {
            print("could not fetch pokemon")
        }
    }
    
    func fetchPokemonDetail(url: String) async {
        do {
            let detail = try await service.fetchPokemonDetail(url: url)
            DispatchQueue.main.async { [weak self] in
                self?.pokemonDetail[detail.name] = detail
            }
        } catch {
            print("could not fetch pokemon detail")
        }
    }
    
}
