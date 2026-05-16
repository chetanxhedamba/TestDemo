//
//  CustomComponents.swift
//  ImagePickerDemo
//
//  Created by Chirag Patel on 06/05/26.
//

import SwiftUI


struct PrimaryButton : View {
    var title : String
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.brown)
                .foregroundColor(.white)
                .cornerRadius(10)
        }
    }
}


struct SuccessPopupView: View {
    var title : String
    var message : String
    var buttonTitle : String
    var action : ()-> Void
    var body: some View {
        ZStack {
            // Background overlay
            Color.black.opacity(0.3)
                .ignoresSafeArea()
            VStack(spacing: 20) {
                
                Image("tick")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .padding(.top)
                VStack(spacing: 10) {
                    Text(title)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.red)
                    
                    Text(message)
                        .font(.body)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                Button(action: action) {
                    Text(buttonTitle)
                        .foregroundColor(.white)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(15)
                }
                .padding()
                .padding(.top, 10)
            }
            .background(Color.white)   
            .cornerRadius(20)
            .padding()
        }
    }
}

