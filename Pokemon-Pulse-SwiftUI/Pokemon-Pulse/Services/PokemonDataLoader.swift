//
//  PokemonDataLoader.swift
//  Pokemon-Pulse
//
//  Created by Adityasinh on 17/08/26.
//

import Foundation

struct PokemonDataLoader {

    static func loadPokemon() -> [Pokemon] {

        guard let url = Bundle.main.url(
            forResource: "PokemonData",
            withExtension: "json"
        ) else {
            fatalError("PokemonData.json not found")
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([Pokemon].self, from: data)
        } catch {
            fatalError("Failed to load PokemonData.json: \(error)")
        }
    }
}
