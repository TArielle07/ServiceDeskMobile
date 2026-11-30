//
//  FormulaireTicketView.swift
//  
//
//  Created by Arielle Talabert on 19.10.2026.
//
//  Formulaire présenté dans une .sheet (création ou modification),
//  avec la nouvelle section Localisation.
//

import SwiftUI

struct FormulaireTicketView: View {

    @Environment(\.dismiss) private var dismiss

    // Le formulaire possède son ViewModel → @State
    @State private var viewModel: FormulaireTicketViewModel

    let onSave: (Ticket) -> Void

    // ticket = nil : création / sinon : modification
    init(proprietaireId: UUID, ticket: Ticket? = nil, onSave: @escaping (Ticket) -> Void) {
        let formulaire = FormulaireTicketViewModel(proprietaireId: proprietaireId, ticket: ticket)
        _viewModel = State(initialValue: formulaire)
        self.onSave = onSave
    }

    // LocalizedStringKey : pour que le titre soit traduit
    private var titreEcran: LocalizedStringKey {
        viewModel.estModification ? "formulaire.titre.modifier" : "formulaire.titre.nouveau"
    }

    var body: some View {

        @Bindable var viewModel = viewModel

        NavigationStack {
            Form {
                // Section 1 : la demande
                Section {
                    TextField("champ.titre", text: $viewModel.titre)

                    TextEditor(text: $viewModel.description)
                        .frame(minHeight: 100)
                } header: {
                    Text("formulaire.section.demande")
                } footer: {
                    if !viewModel.titreValide {
                        Text("erreur.titreRequis")
                            .foregroundStyle(.red)
                    }
                }

                // Section 2 : classification
                Section {
                    Picker("champ.categorie", selection: $viewModel.categorie) {
                        ForEach(CategorieTicket.allCases) { valeur in
                            Text(valeur.titre)
                                .tag(valeur)
                        }
                    }

                    Picker("champ.priorite", selection: $viewModel.priorite) {
                        ForEach(PrioriteTicket.allCases) { valeur in
                            Text(valeur.titre)
                                .tag(valeur)
                        }
                    }

                    // Le statut se change seulement en modification
                    if viewModel.estModification {
                        Picker("champ.statut", selection: $viewModel.statut) {
                            ForEach(StatutTicket.allCases) { valeur in
                                Text(valeur.titre)
                                    .tag(valeur)
                            }
                        }
                    }
                } header: {
                    Text("formulaire.section.classement")
                }

                // Section 3 : localisation (V2)
                Section {
                    TextField("champ.batiment", text: $viewModel.batiment)
                    TextField("champ.local", text: $viewModel.local)

                    if let latitude = viewModel.latitude, let longitude = viewModel.longitude {
                        LabeledContent("champ.latitude") {
                            Text(latitude, format: .number.precision(.fractionLength(5)))
                        }
                        LabeledContent("champ.longitude") {
                            Text(longitude, format: .number.precision(.fractionLength(5)))
                        }
                    } else {
                        Label("formulaire.aucunePosition", systemImage: "location.slash")
                            .foregroundStyle(.secondary)
                    }

                    Button {
                        viewModel.utiliserPositionActuelle()
                    } label: {
                        Label("formulaire.utiliserPosition", systemImage: "location.fill")
                    }
                    .disabled(viewModel.localisation.rechercheEnCours)

                    if viewModel.localisation.rechercheEnCours {
                        Label("formulaire.rechercheEnCours", systemImage: "hourglass")
                            .foregroundStyle(.secondary)
                    }

                    if let erreur = viewModel.localisation.messageErreur {
                        Label(LocalizedStringKey(erreur), systemImage: "exclamationmark.triangle")
                            .foregroundStyle(.orange)
                    }
                } header: {
                    Text("formulaire.section.localisation")
                } footer: {
                    if viewModel.localisationValide {
                        Text("formulaire.aideLocalisation")
                    } else {
                        Text("erreur.localisationRequise")
                            .foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle(titreEcran)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("bouton.annuler") {
                        dismiss()
                    }.tint(.red)
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("bouton.enregistrer") {
                        onSave(viewModel.creerTicket())
                        dismiss()
                    }
                    .disabled(!viewModel.estValide)
                }
            }
            .onAppear {
                viewModel.demarrer()   // création : on tente d'abord la position actuelle
            }
        }
    }
}

#Preview {
    FormulaireTicketView(proprietaireId: UUID()) { ticket in
        print(ticket.titre)
    }
}

                      


   
