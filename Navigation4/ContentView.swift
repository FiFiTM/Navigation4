//
//  ContentView.swift
//  Navigation4
//
//  Created by Bartosz Pabian on 16/08/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            HomeView()
                .navigationDestination(for: String.self) { destination in
                    if destination == "settings" {
                        SettingsView()
                    }
                }
        }
    }
}

struct HomeView: View {
    var body: some View {
        VStack(spacing: 30) {
            Text("Welcome to My App!")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("This is the home screen with a customized navigation bar.")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
            
            Spacer()
        }
        .padding()
        .navigationTitle("My App")
        .toolbarBackground(.blue, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink("Settings", value: "settings")
                    .foregroundColor(.white)
                    .fontWeight(.medium)
            }
        }
    }
}

struct SettingsView: View {
    var body: some View {
        VStack(spacing: 30) {
            Text("⚙️")
                .font(.system(size: 80))
            
            Text("Settings")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Navigation bar is hidden on this screen!")
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
            
            Text("Use the back gesture or swipe from the left edge to go back.")
                .font(.caption)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Spacer()
        }
        .padding()
        .navigationBarHidden(true)
    }
}

#Preview {
    ContentView()
}
