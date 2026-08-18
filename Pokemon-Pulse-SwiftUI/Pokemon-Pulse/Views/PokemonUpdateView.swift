//
//  PokemonUpdateView.swift
//  Pokemon-Pulse
//
//  Created by Jaimin Raval on 12/08/26.
//

import SwiftUI
import CoreData

struct PokemonUpdateView: View {

    @StateObject private var viewModel: PokemonUpdateViewModel
    @Environment(\.dismiss) private var dismiss

    init(
        pokemon: PokemonModel,
        context: NSManagedObjectContext
    ) {
        _viewModel = StateObject(
            wrappedValue: PokemonUpdateViewModel(
                pokemon: pokemon,
                context: context
            )
        )
    }

    var body: some View {

        Form {

            Section("Pokemon Details") {

                TextField(
                    "Name",
                    text: $viewModel.name
                )

                TextField(
                    "Type",
                    text: $viewModel.type
                )

                TextField(
                    "Ability",
                    text: $viewModel.ability
                )

                TextField(
                    "Color",
                    text: $viewModel.color
                )

                TextField(
                    "Generation",
                    value: $viewModel.gen,
                    format: .number
                )

                TextField(
                    "Level",
                    value: $viewModel.level,
                    format: .number
                )

                TextField(
                    "Nature",
                    text: $viewModel.nature
                )

                TextField(
                    "Attack Type",
                    text: $viewModel.attackType
                )
            }
        }
        .navigationTitle("Update Pokemon")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {

            ToolbarItem(placement: .cancellationAction) {

                Button("Cancel") {
                    dismiss()
                }
            }

            ToolbarItem(placement: .confirmationAction) {

                Button("Save") {

                    if viewModel.save() {
                        dismiss()
                    }
                }
                .disabled(viewModel.isSaveDisabled)
            }
        }
    }
}
