//
//  BasicPokedexDetailView.swift
//  BasicPokedex
//
//  Created by Tina Nguyen on 12/17/25.
//

import SwiftUI

struct BasicPokedexDetailView: View {
    let detail: PokemonDetail
    
    var body: some View {
        VStack(spacing: 20) {
            if let urlString = detail.sprites.frontDefault,
               let url = URL(string: urlString) {
                AsyncImage(url: url) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 150, height: 150)
            }
            
            Text(detail.name.capitalized).font(.title).bold()
            HStack {
                Text("Height: \(detail.height)")
                Text("Weight: \(detail.weight)")
            }
            Text("Type: \(detail.types.first!.type.name)")
        }
        .navigationTitle(detail.name.capitalized)
    }
}
