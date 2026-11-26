//
//  FormulaireTicketView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//

import SwiftUI

struct FormulaireTicketView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: FormulaireTicketViewModel
    
    let onSave: (Ticket) -> Void
    
    init(ticket: Ticket? = nil, onSave: @escaping (Ticket) -> Void){
        _viewModel = State(initialValue: FormulaireTicketViewModel(ticket: ticket))
        self.onSave = onSave
    }
    var body: some View {


            @Bindable var viewModel = viewModel


            NavigationStack {
                Form {
                    Section {
                        TextField("Titre", text: $viewModel.titre)


                        TextEditor(text: $viewModel.description)
                            .frame(minHeight: 100)
                    } header: {
                        Text("Demande")
                    }


                    Section {
                        Picker("Catégorie", selection: $viewModel.categorie) {
                            ForEach(CategorieTicket.allCases) { valeur in
                                Text(valeur.libelle)
                                    .tag(valeur)
                            }
                        }


                        Picker("Priorité", selection: $viewModel.priorite) {
                            ForEach(PrioriteTicket.allCases) { valeur in
                                Text(valeur.libelle)
                                    .tag(valeur)
                            }
                        }


                        // Le statut se change seulement en modification
                        if viewModel.estModification {
                            Picker("Statut", selection: $viewModel.statut) {
                                ForEach(StatutTicket.allCases) { valeur in
                                    Text(valeur.libelle)
                                        .tag(valeur)
                                }
                            }
                        }
                    } header: {
                        
                        Text("Classification")
                    }
                }
                .navigationTitle(viewModel.estModification ? "Modifier le ticket" : "Nouveau ticket")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Annuler") {
                            dismiss()
                        }
                        .tint(.red)
                    }


                    ToolbarItem(placement: .confirmationAction) {
                        Button("Enregistrer") {
                            onSave(viewModel.creerTicket())
                            dismiss()
                        }
                        .disabled(!viewModel.estValide)
                    }
                }
            }
        }
    }


    #Preview {
        FormulaireTicketView { ticket in
            print(ticket.titre)
        }
    }




   
