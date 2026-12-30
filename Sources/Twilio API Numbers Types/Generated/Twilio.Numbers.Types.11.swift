public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1SigningRequestConfiguration: Hashable, Sendable, JSON.Coded {
        public var logoSid: String?
        public var friendlyName: String?
        public var product: String?
        public var country: String?
        public var emailSubject: String?
        public var emailMessage: String?
        public var urlRedirection: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            logoSid: String? = nil,
            friendlyName: String? = nil,
            product: String? = nil,
            country: String? = nil,
            emailSubject: String? = nil,
            emailMessage: String? = nil,
            urlRedirection: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.logoSid = logoSid
            self.friendlyName = friendlyName
            self.product = product
            self.country = country
            self.emailSubject = emailSubject
            self.emailMessage = emailMessage
            self.urlRedirection = urlRedirection
            self.url = url
        }
    }
}
