//
//  ContentView.swift
//  AniTrack
//
//  Created by Fernando Bruno on 29/11/25.
//

import SwiftUI

struct ContentView<ViewModel: ContentViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    VStack {
                        TopSearch(viewModel: viewModel)
                        ScrollView {
                            TopAnimesSection(viewModel: viewModel)
                            TopSeasonAnimesSection(viewModel: viewModel)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppColor.backgroundColor)
        }
        .ignoresSafeArea(.keyboard)
        .onAppear {
            viewModel.getQuery()
            viewModel.getPopularAnimeSeason()
            print(viewModel.isLoading.description)
        }
    }
}

#Preview {
    ContentView(viewModel: ContentViewModel())
}

// MARK: - Components
struct TopSearch<ViewModel: ContentViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    var body: some View {
        VStack {
            HStack {
                TextField(
                    "",
                    text: $viewModel.searchAnime,
                    prompt: Text("Digite seu Anime")
                        .foregroundStyle(AppColor.white)
                )
                .autocorrectionDisabled()
                .foregroundStyle(.white)
                .tint(.white)
                .onChange(of: viewModel.searchAnime) {
                    viewModel.getSearchAnime()
                }
            }
            ScrollView {
                ForEach(viewModel.animesearchModel) { anime in
                    NavigationLink(value: anime.id) {
                        VStack {
                            HStack {
                                AsyncImage(url: URL(string: anime.cover)) { cover in
                                    switch cover {
                                    case .empty:
                                        EmptyView()
                                            .frame(width: 100, height: 130)
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .frame(width: 100, height: 130)
                                    case .failure(_):
                                        ProgressView()
                                    @unknown default:
                                        fatalError()
                                    }
                                }
                                Text(anime.titleRomaji == "" ? anime.titleEnglish : anime.titleRomaji)
                                    .foregroundStyle(AppColor.white)
                                    .font(AppFont.poppinsRegular15)
                                    .padding(.horizontal)
                                    .lineLimit(1)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(AppColor.backgroundColumnSearch)
                            .cornerRadius(5)
                        }
                    }
                }
                .navigationDestination(for: Int.self) { id in
                    AnimeDetailsView(viewModel: AnimeDetailsViewModel(), animeID: id)
                }
            }
            .frame(height: viewModel.searchAnime != "" ? 400 : 0)
        }
        .padding()
    }
}

struct TopSeasonAnimesSection<ViewModel: ContentViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    
    var body: some View {
        VStack {
            Text("Top Animes in Season")
                .font(AppFont.poppinsSemiBold20)
                .foregroundStyle(AppColor.white)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(viewModel.animePopularAnime) { anime in
                        NavigationLink {
                            AnimeDetailsView(
                                viewModel: AnimeDetailsViewModel(),
                                animeID: anime.id
                            )
                        } label: {
                            AsyncImage(url: URL(string: anime.coverImage.extraLarge)) { image in
                                switch image {
                                case .empty:
                                    EmptyView()
                                case .success(let image):
                                    VStack {
                                        image
                                            .resizable()
                                            .frame(width: 150, height: 220)
                                            .cornerRadius(5)
                                        Text(anime.title.english)
                                            .font(AppFont.poppinsRegular13)
                                            .foregroundStyle(AppColor.white)
                                            .frame(width: 150, alignment: .leading)
                                            .lineLimit(1)
                                    }
                                case .failure(_):
                                    ProgressView()
                                @unknown default:
                                    fatalError()
                                }
                            }
                        }
                    }
                }
            }
        }
        .padding()
    }
}

struct TopAnimesSection<ViewModel: ContentViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    
    var body: some View {
        VStack {
            Text("Top Hits Anime")
                .font(AppFont.poppinsSemiBold20)
                .foregroundStyle(AppColor.white)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 20) {
                    ForEach(viewModel.animes) { anime in
                        NavigationLink {
                            AnimeDetailsView(
                                viewModel: AnimeDetailsViewModel(),
                                animeID: anime.id
                            )
                        } label: {
                            AsyncImage(url: URL(string: anime.cover)) { image in
                                switch image {
                                case .success(let image):
                                    VStack {
                                        image
                                            .resizable()
                                            .frame(width: 150, height: 220)
                                            .cornerRadius(5)
                                        Text(anime.titleEnglish)
                                            .font(AppFont.poppinsRegular13)
                                            .foregroundStyle(AppColor.white)
                                            .frame(width: 150, alignment: .leading)
                                            .lineLimit(1)
                                    }
                                case .empty:
                                    EmptyView()
                                case .failure:
                                    ProgressView()
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        }
                    }
                }
            }
        }
        .padding(.leading)
    }
}

// MARK: Extensions
extension View {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),to: nil, from: nil, for: nil)
    }
    
    func dismissKeyboardOnTap() -> some View {
        self.onTapGesture {
            self.hideKeyboard()
        }
    }
}

//MARK: Functions
extension ContentView {
    func hideKeyboard() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                        to: nil, from: nil, for: nil)
    }
}

