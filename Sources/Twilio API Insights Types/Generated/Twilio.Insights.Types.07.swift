public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Insights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Call: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(sid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, links: JSON? = nil) {
            self.sid = sid
            self.url = url
            self.links = links
        }
    }
}
