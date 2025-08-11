//
//  ImagePrefetcher.swift
//  SwiftSPMsAndSDKs
//
//  Created by Sameer  on 11/08/25.
//

import Foundation
import SDWebImageSwiftUI
import Kingfisher

class ImagePrefetcher {
    static let instance = ImagePrefetcher()
    private let prefetcher = SDWebImagePrefetcher()
    
    private init() {}
    
    func startFetching(urls: [URL]) {
        prefetcher.prefetchURLs(urls)
    }
    
    func stopPrefetching() {
        prefetcher.cancelPrefetching()
    }
}

class ImagePrefetcher2 {
    static let instance = ImagePrefetcher2()
    private var prefetcher: [[URL]: Kingfisher.ImagePrefetcher] = [:]
    
    private init() {}
    
    func startFetching(urls: [URL]) {
        prefetcher[urls] = Kingfisher.ImagePrefetcher(urls: urls)
        prefetcher[urls]?.start()
    }
    
    func stopPrefetching(urls: [URL]) {
        prefetcher[urls]?.stop()
    }
}
