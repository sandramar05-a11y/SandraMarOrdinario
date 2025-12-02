//
//  DetallePersonajeView.swift
//  SandraMarOridnariodos
//
//  Created by WIN603 on 01/12/25.
//

import SwiftUI


struct DetallePersonajeView: View {
    let personaje: Armas

    var body: some View {
        VStack{
            Text("\(personaje.id)")
                .padding(.bottom,15)
            
            Text(personaje.name)
                .font(.largeTitle)
                .bold()
                .foregroundColor(.white)

            
            HStack(spacing:30){
                
                
                AsyncImage(url: URL(string: personaje.image)) { img in
                    img.resizable().scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 200, height: 200)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                
                

                VStack{
                    
                    Text("Age")
                        .padding(.bottom,10)
                    Text("\(personaje.age)")
                    
                }
                
                VStack{
                    Text("Race")
                        .padding(.bottom,10)
                    Text("\(personaje.race)")
                }
                
                

            }
            
        }
        .padding()
        .preferredColorScheme(.dark)

 

    }
}

#Preview {
    DetallePersonajeView(
        personaje: Armas(id: 1,
                         image: "https://www.demonslayer-api.com/api/v1/characters/images/2.webp",
                         name: "Nezuko",
                         age: "14",
                         gender: "Female",
                         race: "Demon")
    )
}




