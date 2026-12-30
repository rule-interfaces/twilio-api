public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Lookups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LastSimSwapInfo: Hashable, Sendable, JSON.Coded {
        public var lastSimSwapDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var swappedPeriod: String?
        public var swappedInPeriod: Bool?

        public init(lastSimSwapDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, swappedPeriod: String? = nil, swappedInPeriod: Bool? = nil) {
            self.lastSimSwapDate = lastSimSwapDate
            self.swappedPeriod = swappedPeriod
            self.swappedInPeriod = swappedInPeriod
        }
    }
}
