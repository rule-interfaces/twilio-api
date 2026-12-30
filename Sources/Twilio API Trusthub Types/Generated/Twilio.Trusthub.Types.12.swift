public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trusthub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policies: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var friendlyName: String?
        public var requirements: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sid: String? = nil, friendlyName: String? = nil, requirements: JSON? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sid = sid
            self.friendlyName = friendlyName
            self.requirements = requirements
            self.url = url
        }
    }
}
