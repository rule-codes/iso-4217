extension ISO.`4217` {
    @frozen public struct Code: Equatable, Hashable, Sendable {
        public let value: String

        public init(_ value: some StringProtocol) throws(Error) {
            let utf8 = value.utf8
            guard utf8.count == 3 else { throw Error.invalidLength(String(value)) }
            var uppercased = ""
            for byte in utf8 {
                switch byte {
                case UInt8(ascii: "A")...UInt8(ascii: "Z"): uppercased.unicodeScalars.append(Unicode.Scalar(byte))
                case UInt8(ascii: "a")...UInt8(ascii: "z"): uppercased.unicodeScalars.append(Unicode.Scalar(byte & 0xDF))
                default: throw Error.invalidCharacters(String(value))
                }
            }
            self.value = uppercased
        }

        internal init(unchecked value: String) {
            self.value = value
        }
    }
}

extension ISO.`4217`.Code {
    public var entry: Entry? { Self.table[self] }
}

extension ISO.`4217`.Code: CustomStringConvertible {
    public var description: String { value }
}

#if !hasFeature(Embedded)
    extension ISO.`4217`.Code: Codable {
        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }

        public init(from decoder: any Decoder) throws {
            let container = try decoder.singleValueContainer()
            try self.init(try container.decode(String.self))
        }
    }
#endif
