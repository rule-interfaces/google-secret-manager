public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.SecretManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rotation: Hashable, Sendable, JSON.Coded {
        @Named("managedRotationStatus")
        public var managedRotationStatus: Google.SecretManager.ManagedRotationStatus?
        @Named("nextRotationTime")
        public var nextRotationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("rotationPeriod")
        public var rotationPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            managedRotationStatus: Google.SecretManager.ManagedRotationStatus? = nil,
            nextRotationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rotationPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.managedRotationStatus = managedRotationStatus
            self.nextRotationTime = nextRotationTime
            self.rotationPeriod = rotationPeriod
        }
    }
}
