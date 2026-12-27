#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Secret_Manager
    import HTTP
    import HTTP_Router
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Failures and the refusal coder`() {
            let refusal = Google.SecretManager.Failure.Refusal()
            let refused = HTTP.Router.Response(status: .notFound, headers: [], content: nil)
            Self.record("Google.SecretManager.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Google.SecretManager.Failure.unreachable(Google.SecretManager.Failure.unreadable))
            }
            Self.record("Google.SecretManager.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Google.SecretManager.Failure.unreadable(HTTP.Router.Error.mismatch))
            }
            Self.record("Google.SecretManager.Failure.Refusal.parse(_:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    Benchmark.consume(try refusal.parse(&response))
                } catch {}
            }
            Self.record("Google.SecretManager.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = refused
                do throws(HTTP.Router.Error) {
                    try refusal.serialize(.refused(.notFound, nil), into: &response)
                } catch {}
                Benchmark.consume(response)
            }
        }
    }
#endif
