//
//  ImageLoader.swift
//  SwiftSPMsAndSDKs
//
//  Created by Sameer  on 11/08/25.
//

import SwiftUI

struct ImageLoader: View {
    
    let url: String
    var contentMode: ContentMode = .fit
    
    var body: some View {
        KingFisherImageLoader(url: url, contentMode: contentMode)
    }
}

#Preview {
    let url: String = "https://picsum.photos/id/237/200/300"
    VStack {
        ImageLoader(url: url, contentMode: .fill)
            .frame(width: 200, height: 200)
    }
}
