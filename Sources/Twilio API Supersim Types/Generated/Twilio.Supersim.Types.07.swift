public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Network: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var friendlyName: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var isoCountry: String?
        public var identifiers: [JSON]?

        public init(sid: String? = nil, friendlyName: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, isoCountry: String? = nil, identifiers: [JSON]? = nil) {
            self.sid = sid
            self.friendlyName = friendlyName
            self.url = url
            self.isoCountry = isoCountry
            self.identifiers = identifiers
        }
    }
}
