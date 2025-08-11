//
//  KingFisherView.swift
//  SwiftSPMsAndSDKs
//
//  Created by Sameer  on 11/08/25.
//

import SwiftUI
import Kingfisher

struct KingFisherImageLoader: View {
    
    let url: String
    var contentMode: SwiftUI.ContentMode = .fit
    
    var body: some View {
        KFImage(URL(string: url))
            .placeholder {
                Color.red
            }
            .resizable()
            .onProgress({ receivedSize, totalSize in
                
            })
            .onSuccess({ RetrieveImageResult in
                
            })
            .onFailure({ KingfisherError in
                
            })
//            .cacheMemoryOnly()
//            .lowDataModeSource(.network(lowResolutionURL))
            .aspectRatio(contentMode: contentMode)
        
    }
}

#Preview {
    KingFisherImageLoader(url: "https://picsum.photos/id/237/200/300", contentMode: .fill)
        .frame(width: 200, height: 200)
}
