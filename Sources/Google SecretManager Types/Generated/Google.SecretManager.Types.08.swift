public import Coder
import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretPayload: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("dataCrc32c")
        public var dataCrc32c: Coder::Coder.Text<Int64>?

        public init(data: IETF.RFC.`4648`.Base64.Bytes? = nil, dataCrc32c: Coder::Coder.Text<Int64>? = nil) {
            self.data = data
            self.dataCrc32c = dataCrc32c
        }
    }
}

extension Google.SecretManager.SecretPayload: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "data": data.map { _ in "hidden" } as Any,
                "dataCrc32c": dataCrc32c.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
