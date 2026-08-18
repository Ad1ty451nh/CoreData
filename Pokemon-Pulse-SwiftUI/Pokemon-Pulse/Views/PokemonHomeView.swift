//
//  ContentView.swift
//  Pokemon-Pulse
//
//  Created by Jaimin Raval on 12/08/26.
//

import SwiftUI
import CoreData

struct PokemonHomeView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("View All Saved Pokemon", destination: PokemonListView())
                NavigationLink("Add New Pokemon", destination: AddPokemonView())
            }
            .navigationTitle("Pokemons")
        }
    }
}


#Preview {
    PokemonHomeView()
        .environment(
            \.managedObjectContext,
            PersistenceController.preview.container.viewContext
        )
}
