// @generated
// This file was automatically generated and should not be edited.

import ApolloAPI

public protocol SelectionSet: ApolloAPI.SelectionSet & ApolloAPI.RootSelectionSet
where Schema == LaunchListAPI.SchemaMetadata {}

public protocol InlineFragment: ApolloAPI.SelectionSet & ApolloAPI.InlineFragment
where Schema == LaunchListAPI.SchemaMetadata {}

public protocol MutableSelectionSet: ApolloAPI.MutableRootSelectionSet
where Schema == LaunchListAPI.SchemaMetadata {}

public protocol MutableInlineFragment: ApolloAPI.MutableSelectionSet & ApolloAPI.InlineFragment
where Schema == LaunchListAPI.SchemaMetadata {}

public enum SchemaMetadata: ApolloAPI.SchemaMetadata {
  public static let configuration: any ApolloAPI.SchemaConfiguration.Type = SchemaConfiguration.self

  @_spi(Execution) public static func objectType(forTypename typename: String) -> ApolloAPI.Object? {
    switch typename {
    case "Media": return LaunchListAPI.Objects.Media
    case "MediaCoverImage": return LaunchListAPI.Objects.MediaCoverImage
    case "MediaExternalLink": return LaunchListAPI.Objects.MediaExternalLink
    case "MediaStreamingEpisode": return LaunchListAPI.Objects.MediaStreamingEpisode
    case "MediaTitle": return LaunchListAPI.Objects.MediaTitle
    case "Page": return LaunchListAPI.Objects.Page
    case "Query": return LaunchListAPI.Objects.Query
    default: return nil
    }
  }
}

public enum Objects {}
public enum Interfaces {}
public enum Unions {}
