//
//  FeedsView.swift
//  Youtube Clone
//
//  Created by Rony Vincent on 16/10/25.
//

import SwiftUI

struct FeedsView: View {
    
    @State private var videos = [Video]()
    @State private var selectedVideo: Video?
    
    var body: some View {

        List(videos) { video in
            VideoRowView(video: video).listRowSeparator(.hidden)
                .onTapGesture {
                    selectedVideo = video
                    print(video.snippet?.resourceId?.videoId)
                }
        }
        .listStyle(.plain)
        ///add padding if needed
        .scrollIndicators(.hidden)
        .task{
            self.videos = await DataServices().getVideos()
        }
        .sheet(item: $selectedVideo, content: {
            v in
            VideoDetailsView(video: v)
            
        })
    }
    
}

