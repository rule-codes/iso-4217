extension ISO.`4217`.Code {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalidLength(String)
        case invalidCharacters(String)
    }
}
