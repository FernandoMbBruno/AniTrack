// @generated
// This file was automatically generated and should not be edited.

@_exported import ApolloAPI
@_spi(Execution) @_spi(Unsafe) import ApolloAPI

public struct AnimeSelectedQuery: GraphQLQuery {
  public static let operationName: String = "AnimeSelected"
  public static let operationDocument: ApolloAPI.OperationDocument = .init(
    definition: .init(
      #"query AnimeSelected($animeID: Int) { Media(id: $animeID, isAdult: false) { __typename seasonYear meanScore popularity averageScore id title { __typename english romaji } bannerImage description externalLinks { __typename site url type } streamingEpisodes { __typename title thumbnail site url } genres coverImage { __typename medium large extraLarge } } }"#
    ))

  public var animeID: GraphQLNullable<Int32>

  public init(animeID: GraphQLNullable<Int32>) {
    self.animeID = animeID
  }

  @_spi(Unsafe) public var __variables: Variables? { ["animeID": animeID] }

  public struct Data: LaunchListAPI.SelectionSet {
    @_spi(Unsafe) public let __data: DataDict
    @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

    @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { LaunchListAPI.Objects.Query }
    @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
      .field("Media", Media?.self, arguments: [
        "id": .variable("animeID"),
        "isAdult": false
      ]),
    ] }
    @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
      AnimeSelectedQuery.Data.self
    ] }

    /// Media query
    public var media: Media? { __data["Media"] }

    /// Media
    ///
    /// Parent Type: `Media`
    public struct Media: LaunchListAPI.SelectionSet {
      @_spi(Unsafe) public let __data: DataDict
      @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

      @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { LaunchListAPI.Objects.Media }
      @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
        .field("__typename", String.self),
        .field("seasonYear", Int?.self),
        .field("meanScore", Int?.self),
        .field("popularity", Int?.self),
        .field("averageScore", Int?.self),
        .field("id", Int.self),
        .field("title", Title?.self),
        .field("bannerImage", String?.self),
        .field("description", String?.self),
        .field("externalLinks", [ExternalLink?]?.self),
        .field("streamingEpisodes", [StreamingEpisode?]?.self),
        .field("genres", [String?]?.self),
        .field("coverImage", CoverImage?.self),
      ] }
      @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
        AnimeSelectedQuery.Data.Media.self
      ] }

      /// The season year the media was initially released in
      public var seasonYear: Int? { __data["seasonYear"] }
      /// Mean score of all the user's scores of the media
      public var meanScore: Int? { __data["meanScore"] }
      /// The number of users with the media on their list
      public var popularity: Int? { __data["popularity"] }
      /// A weighted average score of all the user's scores of the media
      public var averageScore: Int? { __data["averageScore"] }
      /// The id of the media
      public var id: Int { __data["id"] }
      /// The official titles of the media in various languages
      public var title: Title? { __data["title"] }
      /// The banner image of the media
      public var bannerImage: String? { __data["bannerImage"] }
      /// Short description of the media's story and characters
      public var description: String? { __data["description"] }
      /// External links to another site related to the media
      public var externalLinks: [ExternalLink?]? { __data["externalLinks"] }
      /// Data and links to legal streaming episodes on external sites
      public var streamingEpisodes: [StreamingEpisode?]? { __data["streamingEpisodes"] }
      /// The genres of the media
      public var genres: [String?]? { __data["genres"] }
      /// The cover images of the media
      public var coverImage: CoverImage? { __data["coverImage"] }

      /// Media.Title
      ///
      /// Parent Type: `MediaTitle`
      public struct Title: LaunchListAPI.SelectionSet {
        @_spi(Unsafe) public let __data: DataDict
        @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

        @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { LaunchListAPI.Objects.MediaTitle }
        @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("english", String?.self),
          .field("romaji", String?.self),
        ] }
        @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          AnimeSelectedQuery.Data.Media.Title.self
        ] }

        /// The official english title
        public var english: String? { __data["english"] }
        /// The romanization of the native language title
        public var romaji: String? { __data["romaji"] }
      }

      /// Media.ExternalLink
      ///
      /// Parent Type: `MediaExternalLink`
      public struct ExternalLink: LaunchListAPI.SelectionSet {
        @_spi(Unsafe) public let __data: DataDict
        @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

        @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { LaunchListAPI.Objects.MediaExternalLink }
        @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("site", String.self),
          .field("url", String?.self),
          .field("type", GraphQLEnum<LaunchListAPI.ExternalLinkType>?.self),
        ] }
        @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          AnimeSelectedQuery.Data.Media.ExternalLink.self
        ] }

        /// The links website site name
        public var site: String { __data["site"] }
        /// The url of the external link or base url of link source
        public var url: String? { __data["url"] }
        public var type: GraphQLEnum<LaunchListAPI.ExternalLinkType>? { __data["type"] }
      }

      /// Media.StreamingEpisode
      ///
      /// Parent Type: `MediaStreamingEpisode`
      public struct StreamingEpisode: LaunchListAPI.SelectionSet {
        @_spi(Unsafe) public let __data: DataDict
        @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

        @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { LaunchListAPI.Objects.MediaStreamingEpisode }
        @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("title", String?.self),
          .field("thumbnail", String?.self),
          .field("site", String?.self),
          .field("url", String?.self),
        ] }
        @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          AnimeSelectedQuery.Data.Media.StreamingEpisode.self
        ] }

        /// Title of the episode
        public var title: String? { __data["title"] }
        /// Url of episode image thumbnail
        public var thumbnail: String? { __data["thumbnail"] }
        /// The site location of the streaming episodes
        public var site: String? { __data["site"] }
        /// The url of the episode
        public var url: String? { __data["url"] }
      }

      /// Media.CoverImage
      ///
      /// Parent Type: `MediaCoverImage`
      public struct CoverImage: LaunchListAPI.SelectionSet {
        @_spi(Unsafe) public let __data: DataDict
        @_spi(Unsafe) public init(_dataDict: DataDict) { __data = _dataDict }

        @_spi(Execution) public static var __parentType: any ApolloAPI.ParentType { LaunchListAPI.Objects.MediaCoverImage }
        @_spi(Execution) public static var __selections: [ApolloAPI.Selection] { [
          .field("__typename", String.self),
          .field("medium", String?.self),
          .field("large", String?.self),
          .field("extraLarge", String?.self),
        ] }
        @_spi(Execution) public static var __fulfilledFragments: [any ApolloAPI.SelectionSet.Type] { [
          AnimeSelectedQuery.Data.Media.CoverImage.self
        ] }

        /// The cover image url of the media at medium size
        public var medium: String? { __data["medium"] }
        /// The cover image url of the media at a large size
        public var large: String? { __data["large"] }
        /// The cover image url of the media at its largest size. If this size isn't available, large will be provided instead.
        public var extraLarge: String? { __data["extraLarge"] }
      }
    }
  }
}
