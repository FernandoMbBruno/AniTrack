import Foundation
import Apollo

class Network {

    static let shared = Network()

    let apollo: ApolloClient

    init() {
        apollo = ApolloClient(url: URL(string: "https://graphql.anilist.co")!)
    }
}
