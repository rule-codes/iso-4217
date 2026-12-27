import Foundation
import Testing

@testable import ISO_4217

enum `ISO.4217.Code Tests` {}

extension `ISO.4217.Code Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension `ISO.4217.Code Tests`.Test.Unit {
    @Test
    func `Reads any case and stores and prints uppercase`() throws {
        #expect(try ISO.`4217`.Code("eur").value == "EUR")
        #expect(try ISO.`4217`.Code("eur").description == "EUR")
        #expect(try ISO.`4217`.Code("EuR") == .eur)
    }

    @Test
    func `Every lowercase letter is read as its uppercase letter`() throws {
        for (lower, upper) in zip("abcdefghijklmnopqrstuvwxyz", "ABCDEFGHIJKLMNOPQRSTUVWXYZ") {
            #expect(try ISO.`4217`.Code("\(lower)\(lower)\(lower)").value == "\(upper)\(upper)\(upper)")
            #expect(try ISO.`4217`.Code("\(upper)\(upper)\(upper)").value == "\(upper)\(upper)\(upper)")
        }
    }

    @Test(arguments: ["@", "[", "`", "{"])
    func `Refuses the characters beside the letters`(character: String) {
        let text = "EU\(character)"
        #expect(throws: ISO.`4217`.Code.Error.invalidCharacters(text)) { try ISO.`4217`.Code(text) }
    }

    @Test
    func `Refuses a wrong length`() {
        #expect(throws: ISO.`4217`.Code.Error.invalidLength("EU")) { try ISO.`4217`.Code("EU") }
        #expect(throws: ISO.`4217`.Code.Error.invalidLength("EURO")) { try ISO.`4217`.Code("EURO") }
        #expect(throws: ISO.`4217`.Code.Error.invalidLength("")) { try ISO.`4217`.Code("") }
    }

    @Test
    func `Refuses anything but ASCII letters`() {
        #expect(throws: ISO.`4217`.Code.Error.invalidCharacters("E1R")) { try ISO.`4217`.Code("E1R") }
        #expect(throws: ISO.`4217`.Code.Error.invalidLength("€UR")) { try ISO.`4217`.Code("€UR") }
        #expect(throws: ISO.`4217`.Code.Error.invalidCharacters("E R")) { try ISO.`4217`.Code("E R") }
    }

    @Test
    func `A withdrawn code is a code with no entry`() throws {
        let guilder = try ISO.`4217`.Code("NLG")
        #expect(guilder.value == "NLG")
        #expect(guilder.entry == nil)
    }

    @Test
    func `Entries hold what list one publishes`() {
        #expect(ISO.`4217`.Code.eur.entry == .init(numeric: "978", minorUnits: 2, name: "Euro"))
        #expect(ISO.`4217`.Code.jpy.entry?.minorUnits == 0)
        #expect(ISO.`4217`.Code.kwd.entry?.minorUnits == 3)
        #expect(ISO.`4217`.Code.xau.entry?.minorUnits == nil)
        #expect(ISO.`4217`.Code.all.entry?.numeric == "008")
    }

    @Test
    func `Encodes as its stored string, and decoding validates`() throws {
        let data = try JSONEncoder().encode(ISO.`4217`.Code.usd)
        #expect(String(decoding: data, as: UTF8.self) == "\"USD\"")
        #expect(try JSONDecoder().decode(ISO.`4217`.Code.self, from: Data("\"usd\"".utf8)) == .usd)
        #expect(throws: (any Swift.Error).self) { try JSONDecoder().decode(ISO.`4217`.Code.self, from: Data("\"EURO\"".utf8)) }
    }
}
