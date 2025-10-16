//
//  Video.swift
//  Youtube Clone
//
//  Created by Rony Vincent on 16/10/25.
//

import Foundation

struct Video: Decodable,Identifiable {
    var id: String
    var snippet: Snippet?
}

struct Snippet: Decodable {
    var title: String
    var description: String
    var thumbnails: Thumbnails?
    var resourceId: ResourceID?
}

struct ResourceID: Decodable {
    var videoId: String
}

struct Thumbnails: Decodable{
    var medium: ThumbnailsSize?
    
}

struct ThumbnailsSize: Decodable {
    var width: Int
    var height: Int
    var url: String
}
