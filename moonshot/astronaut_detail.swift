//
//  astronaut_detail.swift
//  first_project
//
//  Created by Mian Faseeh on 14/11/2026.
//

import SwiftUI

struct astronaut_detail: View {
    let astronaut : Astronaut
    var body: some View {
        ScrollView{
            VStack{
                Image(astronaut.id)
                    .resizable()
                    .scaledToFit()
                Text(astronaut.description)
                    .padding()
                
            }
        }
        .background(.darkBackGroundColor)
        .navigationTitle(astronaut.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    let astronaut : [String : Astronaut] = Bundle.main.decode("astronauts.json")
    astronaut_detail(astronaut: astronaut["aldrin"]!)
        .preferredColorScheme(.dark)
}
