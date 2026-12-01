extension ISO.`4217`.Code {
    public enum Error: Swift::Error, Sendable, Equatable {
        case invalidLength(String)
        case invalidCharacters(String)
    }
}
