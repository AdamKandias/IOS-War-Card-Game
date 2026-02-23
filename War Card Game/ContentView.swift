//
//  ContentView.swift
//  War Card Game
//
//  Created by AdamKandias on 24/02/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var playerCard = "card13"
    @State var computerCard = "card2"
    @State var playerScore = 0
    @State var computerScore = 0
    
    var body: some View {
        ZStack {
            Image("background-plain").ignoresSafeArea()

            VStack {
                Spacer()
                
                Image("logo")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                
                Spacer()
                
                HStack {
                    Spacer()

                    Image(playerCard)
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    
                    Spacer()

                    Image(computerCard)
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Spacer()
                }
             
                Spacer()
                
                Button {
                    dealCards()
                } label: {
                    Image("button").resizable().scaledToFit().frame(width: 200).accessibilityLabel("Deal")
                }
                
                Spacer()
                
                HStack {
                    Spacer()
                    VStack{
                        Text("Player").font(.headline).padding(.bottom, 1)
                        Text(String(playerScore)).font(.largeTitle.bold())
                    }
                    Spacer()
                    VStack{
                        Text("Computer").font(.headline).padding(.bottom, 1)
                        Text(String(computerScore)).font(Font.largeTitle.bold())
                    }
                    Spacer()
                }.foregroundStyle(.white)
                
                Spacer()
            }
            .padding()
        }
    }
    
    func dealCards() {
        let playerValue = Int.random(in: 2...14)
        
        playerCard = "card\(playerValue)"
        
        let computerValue = Int.random(in: 2...14)
        
        computerCard = "card\(computerValue)"
        
        if playerValue > computerValue {
            playerScore += 1
        } else if computerValue > playerValue {
            computerScore += 1
        }
    }
}

#Preview {
    ContentView()
}
