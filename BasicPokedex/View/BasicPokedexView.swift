//
//  BasicPokedexView.swift
//  BasicPokedex
//
//  Created by Tina Nguyen on 12/17/25.
//

import SwiftUI

struct BasicPokedexView: View {
    @StateObject private var viewModel = BasicPokedexViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.pokemon) { pokemon in
                if let detail = viewModel.pokemonDetail[pokemon.name] {
                    NavigationLink(destination: BasicPokedexDetailView(detail: detail)) {
                        HStack {
                            AsyncImage(url: URL(string: detail.sprites.frontDefault ?? "")) { image in
                                image.resizable()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 50, height: 50)
                            .cornerRadius(8)

                            Text(pokemon.name.capitalized)
                        }
                    }
                } else {
                    HStack {
                        Text(pokemon.name.capitalized)
                        Spacer()
                        ProgressView()
                    }
                    .onAppear {
                        Task {
                            await viewModel.fetchPokemonDetail(url: pokemon.url)
                        }
                    }
                }
            }
            .navigationTitle("Pokédex")
            .task {
                await viewModel.fetchPokemon()
            }
        }
    }
}
