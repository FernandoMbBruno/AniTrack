//
//  AnimeSearchModel.swift
//  AniTrack
//
//  Created by Fernando Bruno on 30/11/25.
//

import Foundation

struct AnimeSearchModel: Codable, Identifiable {
    var id: Int
    let titleRomaji: String
    let titleEnglish: String
    let cover: String
}
