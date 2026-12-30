public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordingAddOnResultPayloadData: Hashable, Sendable, JSON.Coded {
        public var redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.redirectTo = redirectTo
        }
    }
}
