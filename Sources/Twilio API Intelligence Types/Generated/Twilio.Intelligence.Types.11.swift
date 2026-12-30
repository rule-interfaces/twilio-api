public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorAttachments: Hashable, Sendable, JSON.Coded {
        public var serviceSid: String?
        public var operatorSids: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(serviceSid: String? = nil, operatorSids: [String]? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.serviceSid = serviceSid
            self.operatorSids = operatorSids
            self.url = url
        }
    }
}
