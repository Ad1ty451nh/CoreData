//
//  PokemonListView.swift
//  Pokemon-Pulse
//
//  Created by Jaimin Raval on 12/08/26.
//

import SwiftUI
import CoreData

struct PokemonListView: View {
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(
        sortDescriptors: [
            NSSortDescriptor(
                keyPath: \PokemonModel.name,
                ascending: true
            )
        ],
        animation: .default
    )
    private var pokemons: FetchedResults<PokemonModel>
    
    @State private var pokemonToEdit: PokemonModel?
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(pokemons) { pokemon in
                    
                    HStack(alignment: .top, spacing: 16) {
                        
                        if let urlString = pokemon.img,
                           let url = URL(string: urlString) {
                            
                            AsyncImage(url: url) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                    
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFill()
                                    
                                case .failure:
                                    Image(systemName: "photo")
                                        .foregroundColor(.gray)
                                    
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            .frame(width: 80, height: 80)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 8)
                            )
                            
                        } else {
                            
                            Image(systemName: "photo")
                                .frame(width: 80, height: 80)
                                .foregroundColor(.gray)
                        }
                        
                        VStack(alignment: .leading, spacing: 4) {
                            
                            Text(pokemon.name ?? "Unnamed")
                                .font(.headline)
                            
                            Text("Ability: \(pokemon.ability ?? "-")")
                                .font(.subheadline)
                            
                            Text("Attack Type: \(pokemon.attackType ?? "-")")
                                .font(.subheadline)
                            
                            Text("Color: \(pokemon.color ?? "-")")
                                .font(.subheadline)
                            
                            Text("Generation: \(pokemon.gen)")
                                .font(.subheadline)
                            
                            Text("Level: \(pokemon.level)")
                                .font(.subheadline)
                            
                            Text("Nature: \(pokemon.nature ?? "-")")
                                .font(.subheadline)
                            
                            Text("Type: \(pokemon.type ?? "-")")
                                .font(.subheadline)
                        }
                    }
                    .padding(.vertical, 4)
                    
                    .swipeActions(edge: .leading) {
                        Button {
                            pokemonToEdit = pokemon
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)
                    }
                }
                .onDelete(perform: deletePokemon)
            }
            .navigationTitle("List Pokemon")
            
            .navigationDestination(item: $pokemonToEdit) { pokemon in
                PokemonUpdateView(
                    pokemon: pokemon,
                    context: viewContext
                )
            }
        }
    }
    
    private func deletePokemon(at offsets: IndexSet) {
        offsets
            .map { pokemons[$0] }
            .forEach(viewContext.delete)
        
        do {
            try viewContext.save()
        } catch {
            print(
                "Failed to delete pokemon: \(error.localizedDescription)"
            )
        }
    }
}

#Preview {
    PokemonListView()
}
