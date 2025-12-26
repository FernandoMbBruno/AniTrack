//
//  AnimeDetailsViewModel.swift
//  AniTrack
//
//  Created by Fernando Bruno on 30/11/25.
//

import Foundation
import Combine
import LaunchListAPI
import Apollo

protocol AnimeDetailsViewModelProtocol: ObservableObject {
    var isLoading: Bool { get }
    var seeMoreButtonIsTapped: Bool { get set }
    var animesearchModel: AnimeDetailsModel? { get set }
    func getDetails(animeID: Int)
}

final class AnimeDetailsViewModel: ObservableObject, AnimeDetailsViewModelProtocol  {
    
    @Published var isLoading: Bool = false
    @Published var animesearchModel: AnimeDetailsModel? = nil
    @Published var seeMoreButtonIsTapped: Bool = false
    
    
    func getDetails(animeID: Int) {
        Task {
            await MainActor.run {
                self.isLoading = true
            }

            do {
                let result = try await Network.shared.apollo.fetch(
                    query: AnimeSelectedQuery(animeID: .some(Int32(animeID)))
                )
                
                guard let media = result.data?.media else {
                    await MainActor.run { self.isLoading = false }
                    return
                }

                let mapped = AnimeDetailsModel(
                    id: media.id,
                    title: TitleModel (
                        english: media.title?.english ?? "",
                        romaji: media.title?.romaji ?? ""
                    ),
                    seasonYear: Int(media.seasonYear ?? 0),
                    meanScore: Int(media.meanScore ?? 0),
                    popularity: Int(media.popularity ?? 0),
                    bannerImage: media.bannerImage ?? "",
                    description: media.description ?? "",
                    externalLinks: media.externalLinks?.compactMap { item in
                        guard let item else { return nil }
                        return ExternalLinkModel(
                            site: item.site,
                            url: item.url ?? "",
                            type: item.type?.rawValue ?? ""
                        )
                    } ?? [],
                    streamingEpisodes: media.streamingEpisodes?.compactMap { ep in
                        guard let ep else { return nil }
                        return StreamingEpisodeModel(
                            title: ep.title ?? "",
                            thumbnail: ep.thumbnail ?? "",
                            site: ep.site ?? "",
                            url: ep.url ?? ""
                        )
                    } ?? [],
                    cover: Covers(
                        medium: media.coverImage?.medium ?? "",
                        large: media.coverImage?.large ?? "",
                        extraLarge: media.coverImage?.extraLarge ?? ""
                    ),
                    genres: media.genres as? [String] ?? []
                )

                await MainActor.run {
                    self.animesearchModel = mapped
                    self.isLoading = false
                }

            } catch {
                print("Error: \(error)")
                await MainActor.run { self.isLoading = false }
            }
        }
    }
}
