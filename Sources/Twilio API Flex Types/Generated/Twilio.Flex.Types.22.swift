public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsUserRoles: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(roles: [String]? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.roles = roles
            self.url = url
        }
    }
}
