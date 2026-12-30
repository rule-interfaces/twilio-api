public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trusthub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComplianceInquiry: Hashable, Sendable, JSON.Coded {
        public var inquiryId: String?
        public var inquirySessionToken: String?
        public var customerId: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(inquiryId: String? = nil, inquirySessionToken: String? = nil, customerId: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.inquiryId = inquiryId
            self.inquirySessionToken = inquirySessionToken
            self.customerId = customerId
            self.url = url
        }
    }
}
