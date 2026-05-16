//
//  FloatingItemsView.swift
//  ImagePickerDemo
//
//  Created by Chirag Patel on 08/05/26.
//

import SwiftUI

struct FloatingItem: View {
    let icon: String
    let color: Color
    var action : ()-> Void
    var body: some View {
        Button {
            action()
        }label: {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 55, height: 55)
                .background(color)
                .clipShape(Circle())
                .shadow(radius: 4)
        }
    }
}

#Preview {
    VStack {
        FloatingItem(icon: "camera", color: .green) {
            print("camera open")
        }
        
        FloatingItem(icon: "pencil", color: .blue){
            
        }
    }
}
