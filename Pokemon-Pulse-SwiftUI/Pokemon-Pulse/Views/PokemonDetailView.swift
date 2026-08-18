//
//  PokemonDetailView.swift
//  Pokemon-Pulse
//
//  Created by Jaimin Raval on 12/08/26.
//

import SwiftUI
import CoreData

struct PokemonDetailView: View {

    let pokemon: PokemonModel

    var body: some View {

        ScrollView {

            VStack(spacing: 16) {

                PokemonArtworkView(
                    urlString: pokemon.img ?? ""
                )
                .frame(width: 220, height: 220)

                Text(pokemon.name ?? "Unknown")
                    .font(.title.bold())

                Text(pokemon.type ?? "-")
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 12) {

                    row("Ability", pokemon.ability ?? "-")
                    row("Attack Type", pokemon.attackType ?? "-")
                    row("Color", pokemon.color ?? "-")
                    row("Nature", pokemon.nature ?? "-")
                    row("Level", "\(pokemon.level)")
                    row("Generation", "\(pokemon.gen)")
                }
                .padding()
            }
        }
        .navigationTitle(pokemon.name ?? "Pokemon")
    }
    // small helper, keeps body readable
    private func row(_ label: String, _ value: String) -> some View {

        HStack {
            Text(label)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
        }
    }
}
