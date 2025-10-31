//
//----------------------------------------------
// Original project: TabView Enhancements
// by  Stewart Lynch on 2025-08-03
//
// Follow me on Mastodon: https://iosdev.space/@StewartLynch
// Follow me on Threads: https://www.threads.net/@stewartlynch
// Follow me on Bluesky: https://bsky.app/profile/stewartlynch.bsky.social
// Follow me on X: https://x.com/StewartLynch
// Follow me on LinkedIn: https://linkedin.com/in/StewartLynch
// Email: slynch@createchsol.com
// Subscribe on YouTube: https://youTube.com/@StewartLynch
// Buy me a ko-fi:  https://ko-fi.com/StewartLynch
//----------------------------------------------
// Copyright © 2025 CreaTECH Solutions. All rights reserved.


import SwiftUI

struct StartTab: View {
    @SceneStorage("selectedTab") var selectedTab: Int = 0
    var body: some View {
        VStack {
            TabView(selection: $selectedTab) {
                PeopleListView()
                    .tabItem {
                        Image(systemName: "person.2.fill")
                        Text("People List")
                    }
                    .tag(0)
                
                Second_Tab()
                    .tabItem {
                        Image(systemName: "2.circle")
                        Text("Second")
                    }
                    .tag(1)
                
                Third_Tab()
                    .tabItem {
                        Image(systemName: "3.circle")
                        Text("Third")
                    }
                    .tag(2)
                
                // Conditional search tab - only show when on People List tab or when search is selected
                if selectedTab == 0 || selectedTab == 3 {
                    PeopleListView()
                        .tabItem {
                            Image(systemName: "magnifyingglass")
                            Text("Search")
                        }
                        .tag(3)
                }
            }
            
            // Bottom accessory for iOS 16 compatibility
            HStack {
                Spacer()
                Text("\(Image(systemName: "swift")) Made with SwiftUI")
                    .foregroundColor(.orange)
                    .font(.caption)
                Spacer()
            }
            .padding(.bottom, 8)
            .background(.ultraThinMaterial)
        }
    }
}

#Preview {
    StartTab()
        .environmentObject(DataManager())
}
