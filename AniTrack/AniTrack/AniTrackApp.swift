//
//  AniTrackApp.swift
//  AniTrack
//
//  Created by Fernando Bruno on 29/11/25.
//

import SwiftUI

@main
struct AniTrackApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: ContentViewModel())
        }
    }
}
