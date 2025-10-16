//
//  VideoDetailsView.swift
//  Youtube Clone
//
//  Created by Rony Vincent on 16/10/25.
//

import SwiftUI
import YouTubePlayerKit

struct VideoDetailsView: View {
    
    var video: Video
    
    var body: some View {
        GeometryReader {proxy in
            VStack(alignment: .leading, content: {
                ///Video Player
                let youtubePlayer =  YouTubePlayer(
                    source: .video(id: video.snippet?.resourceId?.videoId ?? ""),
//                    parameters:.init(
//                        autoPlay: true
//                    ),
                )

                YouTubePlayerView(youtubePlayer) {state in
                    if case .idle = state {
                        ProgressView()
                    }
                    else {EmptyView()}}
                .frame(width: proxy.size.width,
                       height: proxy.size.width/1.7778)
                ///Title and description
                ScrollView{
                    VStack(alignment: .leading, spacing: 30){
                        Text(video.snippet?.title ?? "No title!")
                            .font(.headline)
                            .bold()
                        Text(video.snippet?.description ?? "NO DISCRIPTION added")
                            .font(.subheadline)
                    }
                }
                .padding()
                .scrollIndicators(.hidden)
                ///
            })
        }
        
    }
}
