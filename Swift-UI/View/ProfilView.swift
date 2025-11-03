//
//  ProfilView.swift
//  Swift-UI
//
//  Created by HUON Roland on 03/11/2025.
//

import SwiftUI

struct ProfilView: View {
    @State var listFriends = [
        User(avatar: "Avatar", pseudo: "Pseudo 1", firstName: "Prénom", lastName: "Nom", email: "email@gmail.com"),
        User(avatar: "Avatar", pseudo: "Pseudo 2", firstName: "Prénom", lastName: "Nom", email: "email@gmail.com"),
        User(avatar: "Avatar", pseudo: "Pseudo 3", firstName: "Prénom", lastName: "Nom", email: "email@gmail.com"),
        User(avatar: "Avatar", pseudo: "Pseudo 4", firstName: "Prénom", lastName: "Nom", email: "email@gmail.com"),
        User(avatar: "Avatar", pseudo: "Pseudo 5", firstName: "Prénom", lastName: "Nom", email: "email@gmail.com")
    ]
    @State var text = ""
    
    var body: some View {
        VStack (alignment: .leading, spacing: 30){
            HStack(alignment: .top){
                Text("Profil")
                    .font(.title)
                    .bold()
                Spacer()
                HStack (alignment: .center){
                    Text("Pseudo")
                        .bold()
                        .foregroundColor(.black)
                    Image("Avatar")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 40)
                        .clipShape(.circle)
                    NavigationLink {
                        
                    } label: {
                        Label("Modify", systemImage: "pencil")
                            .foregroundColor(.blue)
                    }
                }
                
            }
            HStack(){
                Image("Avatar")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 100)
                    .clipShape(.circle)
                VStack(alignment: .leading, spacing: 10){
                    Text("Pseudo")
                        .foregroundStyle(.black)
                        .bold()
                        .multilineTextAlignment(.leading)
                    HStack(alignment: .center, spacing: 5){
                        Text("Prénom")
                        Text("Nom")
                    }
                    Text("email@gmail.com")
                }
            }
            VStack(){
                List{
                    Text("Vos amis sont connectés")
                    ForEach(listFriends.indices, id: \.self){ index in
                        HStack(alignment: .top){
                            Image(listFriends[index].avatar)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 50)
                                .clipShape(.circle)
                            VStack(alignment: .leading, spacing: 5){
                                HStack(alignment: .center, spacing: 5){
                                    Text(listFriends[index].pseudo)
                                        .bold()
                                    Text(listFriends[index].email)
                                }
                                HStack(alignment: .center, spacing: 5){
                                    Text(listFriends[index].firstName)
                                    Text(listFriends[index].lastName)
                                }
                                
                            }
                        }
                    }
                }
            }
        }
        .padding()
        Spacer()
    }
}

#Preview {
    ProfilView()
}

