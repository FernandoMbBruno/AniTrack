//
//  AnimeDetailsModel.swift
//  AniTrack
//
//  Created by Fernando Bruno on 30/11/25.
//

import Foundation

struct AnimeDetailsModel: Identifiable {
    let id: Int
    let title: TitleModel
    let seasonYear: Int
    let meanScore: Int
    let popularity: Int
    let bannerImage: String
    let description: String
    let externalLinks: [ExternalLinkModel]
    let streamingEpisodes: [StreamingEpisodeModel]
    let cover: Covers
    let genres: [String]
}

struct TitleModel {
    let english: String
    let romaji: String
}

struct ExternalLinkModel: Hashable {
    let site: String
    let url: String
    let type: String
}

struct StreamingEpisodeModel: Hashable {
    let title: String
    let thumbnail: String
    let site: String
    let url: String
}

struct Covers {
    let medium: String
    let large: String
    let extraLarge: String
}
