//
//  InicioView.swift
//  DoggyAires
//
//  Created by Sofi on 06/10/2026.
//

import SwiftUI

struct InicioView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var messageForUser = ""
    @State private var isPasswordVisible = false
    private let colorGreen = Color(red:0.417, green: 0.475, blue: 0.365)
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack {
            Color(red: 0.96, green: 0.92, blue: 0.86)
                .ignoresSafeArea()
            VStack(alignment: .leading){
                Button{
                    dismiss()
                }label: {
                    Image(systemName: "arrow.left")
                        .font(.system(size: 30.0))
                        .foregroundColor(.black)
                        .padding(.top, 60)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                VStack{
                    Text("Hello!")
                        .padding(.trailing, 60)
                        .font(.system(size: 40, weight: .semibold))
                    Text("Enter to your account")
                        .foregroundColor(.gray)
                        .padding(.bottom, 80)
                }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 50)

                RoundedRectangle(cornerRadius: 8)
                    .stroke(colorGreen, lineWidth: 3)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .overlay(alignment: .center) {
                        TextField("  Email", text: $email)
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .onChange(of: email) { newValue in
                                messageForUser = ""
                            }
                    }

                RoundedRectangle(cornerRadius: 8)
                    .stroke(colorGreen, lineWidth: 3)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .overlay(alignment: .center) {
                        HStack{
                            if isPasswordVisible {
                                TextField("  Password", text: $password)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                            }else{
                                SecureField("  Password", text: $password)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                            }

                            Button{
                                isPasswordVisible.toggle()
                            } label: {
                                !isPasswordVisible
                                    ? Image(systemName: "eye.slash.fill")
                                    .foregroundColor(.black)
                                    : Image(systemName: "eye")
                                    .foregroundColor(.black)
                            }
                        }
                            .onChange(of: password) { newValue in
                                messageForUser = ""
                            }
                            .padding(.horizontal, 12)
                    }

                RoundedRectangle(cornerRadius: 8)
                    .foregroundColor(colorGreen)
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                    .overlay(alignment: .center) {
                        Button{
                            if !email.isEmpty && !password.isEmpty{
                                if (!email.contains(".") || !email.contains("@")) && password.count < 8{
                                    messageForUser = "Invalid email address\n" + "Password must be at least 8 characters"
                                }else if password.count < 8{
                                    messageForUser = "Password must be at least 8 characters"
                                }else if !email.contains("@") || !email.contains("."){
                                    messageForUser = "Invalid email address"
                                }else{
                                    messageForUser = "Looks good! Sign-in is coming soon"
                                }
                            }else if email.isEmpty && password.isEmpty{
                                messageForUser = "Enter your email and password"
                            }else if email.isEmpty{
                                messageForUser = "Enter your email"
                            }else if  password.isEmpty{
                                messageForUser = "Enter your password"
                            }
                        } label: {
                            Text("Enter")
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                    }
                NavigationLink(destination: SignUpView()) {
                    Text("Don't have an account? Sign up")
                        .fontWeight(.bold)
                        .foregroundColor(colorGreen)
                }
                Button{
                    print("forgot")
                }label: {
                    Text("Forgot password?")
                        .foregroundColor(colorGreen)
                        .font(.system(size: 19, weight: .semibold))
                        .frame(maxWidth: .infinity, alignment: .leading)
                }

                Text(messageForUser)
                    .foregroundColor(Color(red:0.247, green: 0.149, blue: 0.090))
                    .font(.system(size: 19, weight: .semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()

            }//1 vstack
                .navigationBarBackButtonHidden(true)
                .navigationBarHidden(true)
                .padding(.horizontal, 10)
        }
    }
}

struct InicioView_Previews: PreviewProvider {
    static var previews: some View {
        InicioView()
    }
}
