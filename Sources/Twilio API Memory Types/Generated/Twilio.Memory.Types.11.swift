public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullTrait: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("traitGroup")
        public var traitGroup: String
        public var value: JSON?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: String?

        public init(name: String, traitGroup: String, value: JSON? = nil, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, source: String? = nil) {
            self.name = name
            self.traitGroup = traitGroup
            self.value = value
            self.timestamp = timestamp
            self.source = source
        }
    }
}
