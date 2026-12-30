public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InsightsSession: Hashable, Sendable, JSON.Coded {
        public var workspaceId: String?
        public var sessionExpiry: String?
        public var sessionId: String?
        public var baseUrl: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(workspaceId: String? = nil, sessionExpiry: String? = nil, sessionId: String? = nil, baseUrl: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.workspaceId = workspaceId
            self.sessionExpiry = sessionExpiry
            self.sessionId = sessionId
            self.baseUrl = baseUrl
            self.url = url
        }
    }
}
