//
//  DogDetailView.swift
//  DoggyAires
//
//  Created by Sasha on 08/10/2026.
//

import SwiftUI

struct DogDetailView: View {
    var body: some View {
        VStack{
            Text("Your dogs")
                .bold()
            HStack{
                Image(systemName: "pawprint.fill")
                Text("Luna\n\nLabrador > 3 years\n")
                    .padding(7)
                    .background(Color.gray.opacity(0.15))
                    .cornerRadius(10)
            }

            HStack{
                Image(systemName: "pawprint.fill")
                Text("Max\n\nGolden > 5 years\n")
                    .padding(13)
                    .background(Color.gray.opacity(0.15))
                    .cornerRadius(10)
            }

        }
    }
}

struct DogDetailView_Previews: PreviewProvider {
    static var previews: some View {
        DogDetailView()
    }
}
