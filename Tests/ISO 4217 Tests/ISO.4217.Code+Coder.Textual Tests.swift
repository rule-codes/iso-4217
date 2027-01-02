#if Coder
    import Coder
    import ISO_4217
    import Testing

    @Suite struct `ISO.4217.Code+Coder.Textual Tests` {

        @Test func `a currency code is coded as its text`() throws {
            #expect(try ISO.`4217`.Code(coded: "EUR").coded == "EUR")
        }

        @Test func `a text that is not a currency code is refused in exact words`() {
            #expect(throws: Coder::Coder.Refusal(expected: "ISO 4217 currency code", found: #""US1" (invalidCharacters("US1"))"#)) { try ISO.`4217`.Code(coded: "US1") }
        }
    }
#endif
