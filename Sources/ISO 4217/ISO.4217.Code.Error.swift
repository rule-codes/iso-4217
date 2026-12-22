extension ISO.`4217`.Code {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidLength(String)
        case invalidCharacters(String)
    }
}

extension ISO.`4217`.Code.Error: Swift.Hashable {}
