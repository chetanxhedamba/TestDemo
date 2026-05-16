//
//  DemoView.swift
//  ImagePickerDemo
//
//  Created by Chirag Patel on 06/05/26.
//

import SwiftUI

struct CardView: View {
    
    @State private var isBig = false
    @State private var changeColor = false
    @State private var move = false

    @State private var rotate = false

    var body: some View {
//        VStack {
//            Spacer()
//            Image(systemName: "gear")
//                .font(.system(size: 80))
//                .rotationEffect(.degrees(rotate ? 0 : 360))
//                .onAppear {
//                    rotate = true
//                }
//                .animation(
//                    .linear(duration: 2)
//                    .repeatForever(autoreverses: false),
//                    value: rotate
//                )
//            
//            Spacer()
//            Circle()
//                .frame(width: 100, height: 100)
//                .offset(x: move ? 120 : -120)
//            
//            
//            Button("Move") {
//                withAnimation {
//                    move.toggle()
//                }
//            }
//            
//            
//            
//            RoundedRectangle(cornerRadius: 20)
//                .fill(changeColor ? .green : .red)
//                .frame(width: 200, height: 60)
//            
//                .onTapGesture {
//                    changeColor = true
//                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
//                        changeColor = false
//                    }
//                }
//            
//                .animation(.easeInOut(duration: 0.2),
//                           value: changeColor)
//            
//            
//            Circle()
//                .fill(.blue)
//                .frame(width: isBig ? 200 : 100, height: isBig ? 200 : 100)
//                .onTapGesture {
//                    isBig.toggle()
//                }
//                .animation(.easeInOut, value: isBig)
//        }
        
        ZStack {
            LinearGradient(
                colors: [.blue, .purple],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                Image(systemName: "moon.fill")
                    .font(.largeTitle)

                Text("Glass UI")
                    .font(.title)
                    .bold()
            }
            .padding(40)
            .background(.ultraThinMaterial)
            .cornerRadius(25)
            .overlay(
                RoundedRectangle(cornerRadius: 25)
                    .stroke(Color.white.opacity(0.9), lineWidth: 3)
            )
        }
    }
    
//    @State private var offset = CGSize.zero
//
//    var body: some View {
//        VStack {
//            Text("Drag Me")
//                .font(.title)
//                .padding()
//        }
//        .frame(width: 250, height: 150)
//        .background(Color.white)
//        .cornerRadius(20)
//        .shadow(radius: 5)
//        .offset(offset)
//        .gesture(
//            DragGesture()
//                .onChanged { value in
//                    offset = value.translation
//                }
//                .onEnded { _ in
//                    withAnimation {
//                        offset = .zero
//                    }
//                }
//        )
//    }
}

#Preview {
    CardView()
}
