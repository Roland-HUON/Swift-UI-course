//
//  Swift_UIApp.swift
//  Swift-UI
//
//  Created by HUON Roland on 03/11/2025.
//

import SwiftUI

@main
struct Swift_UIApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                NavigationLink("Détails d'un produit"){
                    ContentView()
                }
                NavigationLink("Profil"){
                    ProfilView()
                }
                .navigationTitle("Accueil")
            }
        }
    }
}
