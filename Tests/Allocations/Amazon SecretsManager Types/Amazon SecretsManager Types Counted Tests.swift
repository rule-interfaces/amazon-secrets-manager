#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SecretsManager_Types
    import Benchmark
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.SecretsManager.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SecretsManager.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.SecretsManager.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SecretsManager.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.SecretsManager.Failure.refusal
            let refused = Amazon.SecretsManager.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.SecretsManager.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.SecretsManager.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
