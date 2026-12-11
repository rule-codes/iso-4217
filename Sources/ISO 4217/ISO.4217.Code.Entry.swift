extension ISO.`4217`.Code {
    @frozen public struct Entry: Sendable, Equatable, Hashable {
        public let numeric: String
        public let minorUnits: Int?
        public let name: String

        package init(numeric: String, minorUnits: Int?, name: String) {
            self.numeric = numeric
            self.minorUnits = minorUnits
            self.name = name
        }
    }
}
