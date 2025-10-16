//
//  ContentView.swift
//  Youtube Clone
//
//  Created by Rony Vincent on 16/10/25.
//

import SwiftUI

struct HomePageView: View {
    var body: some View {
        TabView {
            FeedsView()
                .tabItem{
                    Image(systemName: "play.square.stack.fill")
                    Text("Feed")
                }
        }
        .ignoresSafeArea()
        .onAppear(perform: {
            print(Bundle.main.infoDictionary?["API_KEY"] as? String ?? "Cannot find it")
        })
    }
}

#Preview {
    HomePageView()
}
