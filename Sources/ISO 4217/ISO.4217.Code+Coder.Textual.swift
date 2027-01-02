#if Coder
    public import Coder

    extension ISO.`4217`.Code: Coder::Coder.Textual {

        public init(coded text: Swift::String) throws(Coder::Coder.Refusal) {
            do throws(ISO.`4217`.Code.Error) {
                try self.init(text)
            } catch {
                throw Coder::Coder.Refusal(expected: "ISO 4217 currency code", text: text, reason: error)
            }
        }

        public var coded: Swift::String { value }
    }
#endif
