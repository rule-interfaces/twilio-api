public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Studio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2FlowTestUser: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var testUsers: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sid: String? = nil, testUsers: [String]? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sid = sid
            self.testUsers = testUsers
            self.url = url
        }
    }
}
