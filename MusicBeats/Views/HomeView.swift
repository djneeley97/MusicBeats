//
//  HomeView.swift
//  MusicBeats
//
//  Created by daniel neeley on 3/16/26.
//

import SwiftUI

struct HomeView: View {
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                Backgrounds.gradient3.ignoresSafeArea()
                
                VStack {
                    
                }
            }
            .toolbar {
                ToolbarItem {
                    Button("logout", systemImage: "rectangle.portrait.and.arrow.right"){
                        isLoggedIn = false
                    }
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
