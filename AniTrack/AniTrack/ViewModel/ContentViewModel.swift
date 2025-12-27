//
//  ContentViewModel.swift
//  AniTrack
//
//  Created by Fernando Bruno on 30/11/25.
//

import Foundation
import Combine
import LaunchListAPI
import Apollo

@MainActor
protocol ContentViewModelProtocol: ObservableObject {
    func getQuery()
    func getSearchAnime()
    func getPopularAnimeSeason()
    var animes: [PopularAnimeModel] { get set }
    var isLoading: Bool { get }
    var hasError: Bool { get }
    var isLoadingSearchAnime: Bool { get }
    var searchAnime: String {get set}
    var filteredItems: [AnimeSearchModel] { get }
    var isSearch: Bool { get set }
    var animesearchModel: [AnimeSearchModel] { get }
    var animePopularAnime: [AnimePopularAnimeModel] { get set }
}

final class ContentViewModel: ObservableObject, ContentViewModelProtocol {

    @Published var animes: [PopularAnimeModel] = []
    @Published var animesearchModel: [AnimeSearchModel] = []
    @Published var isLoading: Bool = false
    @Published var searchAnime: String = ""
    @Published var isLoadingSearchAnime: Bool = false
    @Published var hasError: Bool = false
    @Published var isSearch: Bool = false
    @Published var filteredItems: [AnimeSearchModel] = []
    @Published var animePopularAnime: [AnimePopularAnimeModel] = []
    let actualYear = Calendar.current.component(.year, from: Date())


    func getQuery() {
        isLoading = true
        Task {
            do {
                let result = try await Network.shared.apollo.fetch(query: AnimeListQuery(page: 1, perPage: 10))
                print(result)
                let mapped = result.data?.page?.media?.compactMap { item -> PopularAnimeModel? in
                    guard let item = item else { return nil }
                    return PopularAnimeModel(
                        id: item.id,
                        titleRomaji: item.title?.romaji ?? "",
                        titleEnglish: item.title?.english ?? "",
                        cover: item.coverImage?.large ?? ""
                    )
                } ?? []
                
                await MainActor.run {
                    self.animes = mapped
                    self.isLoading = false
                    self.hasError = false
                }

            } catch {
                print("Error: \(error)")
                self.hasError = true
            }
        }
    }
    
    @MainActor
    func getSearchAnime() {
        isLoadingSearchAnime = true
        Task {
            do {
                let result = try await Network.shared.apollo.fetch(
                    query: AnimeListSearchQuery(animeName: .some(searchAnime))
                )

                let mapped = result.data?.page?.media?.compactMap { item -> AnimeSearchModel? in
                    guard let item else { return nil }
                    return AnimeSearchModel(
                        id: item.id,
                        titleRomaji: item.title?.romaji ?? "",
                        titleEnglish: item.title?.english ?? "",
                        cover: item.coverImage?.large ?? ""
                    )
                } ?? []

                self.animesearchModel = mapped
                self.isLoadingSearchAnime = false

            } catch {
                self.isLoadingSearchAnime = false
                print("Error: \(error)")
            }
        }
    }
    
    func getPopularAnimeSeason() {
        Task {
            do {
                let result = try await Network.shared.apollo.fetch(
                    query: AnimeSeasoningQuery(pagePage2: 1, perPage: 10, seasonYear: .some(Int32(actualYear)))
                )

                let mapped = result.data?.page?.media?.compactMap { item -> AnimePopularAnimeModel? in
                    guard let item else { return nil }
                    return AnimePopularAnimeModel(
                        id: item.id,
                        title: AnimePopularTitle(
                            romaji: item.title?.romaji ?? "",
                            english: item.title?.english ?? ""
                        ),
                        coverImage: AnimePopularCover(
                            large: item.coverImage?.large ?? "",
                            extraLarge: item.coverImage?.extraLarge ?? "",
                        )
                    )
                } ?? []

                self.animePopularAnime = mapped

            } catch {
                print("Error: \(error)")
                return
            }
        }
    }

}

