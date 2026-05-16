//
//  ContentView.swift
//  ImagePickerDemo
//
//  Created by Chirag Patel on 05/05/26.
//

import SwiftUI

//struct ContentView: View {
//    @State private var currentImage : UIImage = UIImage(named: "placeholder") ?? UIImage()
//    @State private var showPhotoLibrary : Bool = false
//    @State private var showShareSheet : Bool = false
//    @State private var showPopup = false
//    var body: some View {
//        ZStack {
//         
//            VStack {
//                
//                Image(uiImage: currentImage)
//                    .resizable()
//                    .scaledToFit()
//
//                HStack {
//                    PrimaryButton(title: "Select Image", action: {
//                        showPhotoLibrary.toggle()
//                    })
//                    .sheet(isPresented: $showPhotoLibrary, content: {
//                        ImagePicker(sourceType: .photoLibrary,selectedImage: $currentImage)
//                    })
//                    Spacer()
//                    PrimaryButton(title: "Share", action: {
//                        showShareSheet.toggle()
//                    })
//                    .sheet(isPresented: $showShareSheet, content: {
//                        ShareSheet(contents: [currentImage])
//                    })
//    //
//    //                Spacer()
//                }.padding(10)
//                PrimaryButton(title: "Show Success popup", action: {
//                    showPopup.toggle()
//                })
//            }
//            .padding()
//            
//            if showPopup {
//                SuccessPopupView(title: "Success!", message: "Your payment was successful.A receipt for this purchase has been sent to your email.", buttonTitle: "Go Back") {
//                    showPopup = false
//                }
//            }
//        }
//    }
//}


import SwiftUI

struct ContentView: View {

    @State private var isExpanded = false

    var body: some View {

        ZStack(alignment: .bottomTrailing) {

            Color.white
                .ignoresSafeArea()

            VStack(spacing: 16) {

                if isExpanded {

                    FloatingItem1(
                        icon: "pencil",
                        color: .blue
                    )

                    FloatingItem1(
                        icon: "camera",
                        color: .green
                    )

                    FloatingItem1(
                        icon: "person",
                        color: .orange
                    )
                }

                // Main Floating Button
                Button {

                    withAnimation(.spring(duration: 0.5)) {
                        isExpanded.toggle()
                    }

                } label: {

                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundColor(.white)
                        .rotationEffect(
                            .degrees(isExpanded ? 45 : 0)
                        )
                        .frame(width: 65, height: 65)
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                }
            }
            .padding()
        }
    }
}

struct FloatingItem1: View {

    let icon: String
    let color: Color

    var body: some View {

        Button {

        } label: {

            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 55, height: 55)
                .background(color)
                .clipShape(Circle())
                .shadow(radius: 4)
        }
        .transition(.move(edge: .trailing).combined(with: .opacity))
    }
}
#Preview {
    ContentView()
}
