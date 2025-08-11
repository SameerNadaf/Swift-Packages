//
//  SDWebImageView.swift
//  SwiftSPMsAndSDKs
//
//  Created by Sameer  on 11/08/25.
//

import SwiftUI
import SDWebImageSwiftUI

struct SDImageLoader: View {
    
    let url: String
    var contentMode: ContentMode = .fit
    
    var body: some View {
        ZStack {
            WebImage(url: URL(string: url))
                .onSuccess(perform: { Image, data, cacheType in
                    
                })
                .onFailure(perform: { error in
                    
                })
                .resizable()
                .aspectRatio(contentMode: contentMode)
                
        }
    }
}

#Preview {
    SDImageLoader(url: "https://picsum.photos/id/237/200/300", contentMode: .fill)
        .frame(width: 200, height: 200)
}
