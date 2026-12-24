//
//  WelcomeView.swift
//  DoggyAires
//
//  Created by Sasha on 13/10/2026.
//

import SwiftUI

struct WelcomeView: View {
    var body: some View {
        NavigationView {
            GeometryReader { geometry in
                ZStack {
                    Color(red: 0.96, green: 0.92, blue: 0.86)
                        .ignoresSafeArea()
                    VStack(spacing: 15){
                        Image(systemName: "pawprint.fill")
                            .font(.system(size: 70.0))
                        Text("DoggyAires")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        Text("Happy dogs. Peaceful owners")
                            .padding(5)
                            .font(.title2)
                        Image("DogView")
                            .resizable()
                            .scaledToFill()
                            .frame(height: geometry.size.height * 0.40)
                            .frame(width: geometry.size.width)
                            .clipped()
                        Button{
                            print("BUTTON PRESSED")
                        } label: {
                            Text("Start")
                                .font(.system(size: 35, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: 200)
                                .background(Color(red: 0.25, green: 0.36, blue: 0.29))
                                .cornerRadius(15)
                        }
                        NavigationLink(destination: InicioView()) {
                            Text("I have an account")
                                .font(.system(size: 28, weight: .semibold))
                                .foregroundColor(Color(red: 0.25, green: 0.36, blue: 0.29))
                                .frame(maxWidth: .infinity)
                        }
                    }
                        .padding(.top, -250)
                }
            }
        }
            .navigationViewStyle(StackNavigationViewStyle())
    }
}
struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
            .previewInterfaceOrientation(.portrait)
    }
}
