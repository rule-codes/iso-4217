#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import ISO_4217
    import Testing

    extension Allocations {
        @Test
        func `code from text`() {
            Self.record("ISO.`4217`.Code.init(_:)", expected: 0) {
                do { Benchmark.consume(try ISO.`4217`.Code("eur")) } catch {}
            }
        }

        @Test
        func `code through Codable`() throws {
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let data = try encoder.encode(ISO.`4217`.Code.eur)
            Self.record("ISO.`4217`.Code.encode(to:)", expected: 4) {
                do { Benchmark.consume(try encoder.encode(ISO.`4217`.Code.eur)) } catch {}
            }
            Self.record("ISO.`4217`.Code.init(from:)", expected: 5) {
                do { Benchmark.consume(try decoder.decode(ISO.`4217`.Code.self, from: data)) } catch {}
            }
        }
    }
#endif
