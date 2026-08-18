//
//  AddPokemonView.swift
//  Pokemon-Pulse
//
//  Created by Adityasinh on 17/08/26.
//

import SwiftUI
import CoreData

struct AddPokemonView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var type: String = ""
    @State private var gen: Int16 = 0
    @State private var nature: String = ""
    @State private var level: Int16 = 0
    @State private var color: String = ""
    @State private var attackType: String = ""
    @State private var ability: String = ""
    @State private var img: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Pokemon Details") {
                    TextField("Name", text: $name)
                    TextField("Type", text: $type)
                    TextField("Generation",value: $gen,format: .number)
                    TextField("Nature", text: $nature)
                    TextField("Level", value: $level, format: .number)
                    TextField("Color", text: $color)
                    TextField("Attack Type", text: $attackType)
                    TextField("Ability", text: $ability)
                    TextField("Image", text: $img)
                }
            }
            .navigationTitle("Add Pokemon")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
    private func save(){
        let pokemon = PokemonModel(context:  viewContext)
        pokemon.id = UUID()
        pokemon.name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        pokemon.type = type.trimmingCharacters(in: .whitespacesAndNewlines)
        pokemon.gen = Int16(gen)
        pokemon.nature = nature.trimmingCharacters(in: .whitespacesAndNewlines)
        pokemon.level = Int16(level)
        pokemon.color = color.trimmingCharacters(in: .whitespacesAndNewlines)
        pokemon.attackType = attackType.trimmingCharacters(in: .whitespacesAndNewlines)
        pokemon.ability = ability.trimmingCharacters(in: .whitespacesAndNewlines)
        pokemon.img = img
        do {
            try viewContext.save()
        } catch {
            print("Failed to save folder: \(error.localizedDescription)")
        }
        dismiss()
    }
}
#Preview {
    AddPokemonView()
}
