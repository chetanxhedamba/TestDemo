//
//  FloatingButtonDemoView.swift
//  ImagePickerDemo
//
//  Created by Chirag Patel on 08/05/26.
//

import SwiftUI

struct FloatingButtonDemoView: View {
    @State private var isExpanded = false
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            Color.white
                .ignoresSafeArea()
            VStack(spacing: 16) {
  
                if isExpanded {

                    FloatingItem(
                        icon: "pencil",
                        color: .blue
                    ) {}

                    FloatingItem(
                        icon: "camera",
                        color: .green
                    ){}

                    FloatingItem(
                        icon: "person",
                        color: .orange
                    ){}
                }
                Button {
                    withAnimation(.bouncy(duration: 0.5)) {
                        isExpanded.toggle()
                    }

                }label: {
                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundColor(.white)
//                        .rotationEffect(
//                            .degrees(isExpanded ? 55 : 0)
//                        )
                        .frame(width: 70, height: 70)
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 9)
                }
            }
            .padding()
        }
    }
}

#Preview {
    FloatingButtonDemoView()
}
