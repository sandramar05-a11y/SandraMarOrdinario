//
//  Inicio.swift
//  EstudioOrdinario
//
//  Created by WIN603 on 01/12/25.
//

import SwiftUI

struct Inicio: View {
    @State var armas = ArArmasListModel().dummyData()

    var body: some View {
        
        Text("Listado de Personajes")
            .font(.system(size: 30, weight: .bold, design: .default))
        NavigationStack {
            List {
                ForEach(armas) { arma in
                    NavigationLink(
                        destination: DetallePersonajeView(personaje: arma)
                    ) {
                        ArmasDesign(imageURL: arma.image, name: arma.name)
                            .listRowBackground(Color.clear)
                    }
                }
            }
            .scrollContentBackground(.hidden)
        }
        .preferredColorScheme(.dark)
    }
}



#Preview {
    Inicio()
}


