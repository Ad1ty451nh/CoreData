//
//  PokemonUpdateViewModel.swift
//  Pokemon-Pulse
//
//  Created by Jaimin Raval on 12/08/26.
//
import Foundation
import CoreData
import Combine

final class PokemonUpdateViewModel: ObservableObject {

    private let pokemon: PokemonModel
    private let context: NSManagedObjectContext

    @Published var name: String
    @Published var type: String
    @Published var ability: String
    @Published var color: String
    @Published var gen: Int16
    @Published var level: Int16
    @Published var nature: String
    @Published var attackType: String

    init(
        pokemon: PokemonModel,
        context: NSManagedObjectContext
    ) {

        self.pokemon = pokemon
        self.context = context

        self.name = pokemon.name ?? ""
        self.type = pokemon.type ?? ""
        self.ability = pokemon.ability ?? ""
        self.color = pokemon.color ?? ""
        self.gen = pokemon.gen
        self.level = pokemon.level
        self.nature = pokemon.nature ?? ""
        self.attackType = pokemon.attackType ?? ""
    }

    var isSaveDisabled: Bool {
        name.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func save() -> Bool {

        pokemon.name = name.trimmingCharacters(in: .whitespaces)
        pokemon.type = type.trimmingCharacters(in: .whitespaces)
        pokemon.ability = ability.trimmingCharacters(in: .whitespaces)
        pokemon.color = color.trimmingCharacters(in: .whitespaces)
        pokemon.gen = gen
        pokemon.level = level
        pokemon.nature = nature.trimmingCharacters(in: .whitespaces)
        pokemon.attackType = attackType.trimmingCharacters(in: .whitespaces)

        do {
            try context.save()
            return true
        } catch {
            print("Failed to update Pokemon: \(error.localizedDescription)")
            return false
        }
    }
}
