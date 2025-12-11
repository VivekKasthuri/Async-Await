//
//  ProfilePictureView.swift
//  Example
//
//  Created by Vivekvardhan Kasthuri on 10/6/25.
//

import SwiftUI

struct ProfilePictureView: View {
    @Binding var imageUrl: String
    var body: some View {
        ZStack {
            AsyncImage(url: URL(string: imageUrl)) { img in
                img.resizable(resizingMode: .tile)
            } placeholder: {
                Color.gray
            }
            .clipped()
            .cornerRadius(10.0)
        }
        Spacer()
    }
}


