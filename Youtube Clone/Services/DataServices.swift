//
//  DataServices.swift
//  Youtube Clone
//
//  Created by Rony Vincent on 16/10/25.
//

import Foundation


struct DataServices {
    
    
    private let apiKey = Bundle.main.infoDictionary?["API_KEY"] as? String
    
    func getVideos() async -> [Video] {
        
        guard apiKey != nil else {
            return [Video]()
        }
        
        let urlString = "https://www.googleapis.com/youtube/v3/playlistItems?part=snippet&playlistId=PLhiTvfuyx_TFGkgoBYgvRNU9GDc8oajI0&key=\(apiKey!)"
        
        let url = URL(string: urlString)
        
        if let url = url {
            let request = URLRequest(url: url)
            let session = URLSession.shared
            do {
                ///Sending the request with URLSession
                let (data, response) = try await session.data(for: request)
                ///Showing result
                print(data)
                print(response)
                let decoder = JSONDecoder()
                let playlist = try decoder.decode(Playlist.self, from: data)
                return playlist.items
                
            } catch  {
                ///Handling errors
                print (error)
            }
        }
        
        return [Video]()
    }
}
