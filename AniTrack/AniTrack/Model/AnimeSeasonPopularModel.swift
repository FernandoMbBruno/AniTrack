//
//  AnimePopularAnimeModel.swift
//  AniTrack
//
//  Created by Fernando Bruno on 27/12/25.
//

import Foundation


struct AnimePopularAnimeModel: Identifiable {
    let id: Int
    let title: AnimePopularTitle
    let coverImage: AnimePopularCover
}

struct AnimePopularTitle: Hashable {
    let romaji: String
    let english: String
}

struct AnimePopularCover: Hashable {
    let large: String
    let extraLarge: String
}

