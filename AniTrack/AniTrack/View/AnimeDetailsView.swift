//
//  AnimeDetailsView.swift
//  AniTrack
//
//  Created by Fernando Bruno on 30/11/25.
//

import SwiftUI

struct AnimeDetailsView<ViewModel: AnimeDetailsViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    @State var animeID: Int
    var body: some View {
        ZStack {
            if !viewModel.isLoading {
                VStack {
                    ScrollView {
                        AnimeDetailsBanner(viewModel: viewModel)
                        TitleDescriptionSection(viewModel: viewModel)
                        AnimeStreamingSection(viewModel: viewModel)
                    }
                    .ignoresSafeArea(edges: .top)
                }
            } else {
                ProgressView()
                    .onAppear {
                        print("Entrou no Loading")
                    }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(AppColor.backgroundColor)
        .onAppear() {
            viewModel.getDetails(animeID: animeID)
        }
    }
}

#Preview {
    AnimeDetailsView(viewModel: AnimeDetailsViewModel(), animeID: 21613)
}

// MARK: Components

struct AnimeDetailsBanner<ViewModel: AnimeDetailsViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: viewModel.animesearchModel?.cover.extraLarge ?? "")) { image in
                switch image {
                case .empty:
                    EmptyView()
                case .success(let image):
                    image
                        .resizable()
                        .frame(width: 400, height: 600)
                        .shadow(radius: 10)
                case .failure(_):
                    ProgressView()
                        .frame(width: 410, height: 400)
                @unknown default:
                    fatalError()
                }
            }
        }
    }
}

struct TitleDescriptionSection<ViewModel: AnimeDetailsViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    
    var body: some View {
        VStack(spacing:10) {
            Text(viewModel.animesearchModel?.title.english ?? "")
                .foregroundStyle(AppColor.white)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .font(AppFont.poppinsSemiBold24)
                .lineLimit(1)
            
            HStack {
                Text("Ano: " + String(viewModel.animesearchModel?.seasonYear ?? 0))
                    .foregroundStyle(AppColor.white)
                Text(String(viewModel.animesearchModel?.streamingEpisodes.count ?? 0) + " Episódios")
                    .foregroundStyle(AppColor.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            .padding(.bottom, 16)
            
            VStack(alignment: .leading) {
                HStack(alignment: .top, spacing: 0) {
                    Text(viewModel.animesearchModel?.description ?? "")
                        .lineLimit(viewModel.seeMoreButtonIsTapped ? nil : 1)
                        .foregroundStyle(AppColor.white)
                        .padding(.leading)
                    
                    if !viewModel.seeMoreButtonIsTapped {
                        Button {
                            viewModel.seeMoreButtonIsTapped.toggle()
                        } label: {
                            Text(" Ver mais")
                                .foregroundColor(.blue)
                                .bold()
                        }
                        .padding(.trailing)
                    }
                }
                if viewModel.seeMoreButtonIsTapped {
                    Button {
                        viewModel.seeMoreButtonIsTapped.toggle()
                    } label: {
                        Text("Ver menos")
                            .foregroundColor(.blue)
                            .bold()
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

struct AnimeStreamingSection<ViewModel: AnimeDetailsViewModelProtocol>: View {
    @ObservedObject var viewModel: ViewModel
    var body: some View {
        VStack {
            Text("Episódios")
                .foregroundStyle(AppColor.white)
                .font(AppFont.poppinsSemiBold20)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Divider()
                .background(Color.white)
                .padding(.bottom, 9)
            
            ForEach(viewModel.animesearchModel?.streamingEpisodes ?? [] , id: \.hashValue) { anime in
                HStack {
                    AsyncImage(url: URL(string: anime.thumbnail)) { image in
                        switch image {
                        case .empty:
                            EmptyView()
                        case .success(let image):
                            ZStack {
                                image
                                    .resizable()
                                    .frame(width: 145, height: 89)
                                    .cornerRadius(11)
                                    .clipped()
                                
                                Rectangle()
                                    .frame(width: 145, height: 89)
                                    .opacity(0.5)
                                
                                Image(systemName: "play.circle")
                                    .foregroundColor(AppColor.white)
                                        .font(.system(size: 30, weight: .bold))
                            }
                        case .failure(_):
                            ProgressView()
                        @unknown default:
                            fatalError()
                        }
                    }
                    VStack {
                        Text(anime.title)
                            .font(AppFont.poppinsSemiBold16)
                            .foregroundStyle(AppColor.white)
                            .lineLimit(1)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .onTapGesture {
                    guard let url = URL(string: anime.url) else { return }
                    UIApplication.shared.open(url)
                }
            }
        }
        .padding()
    }
}
