public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Events {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionSubscribedEvent: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var type: String?
        public var schemaVersion: Int64?
        public var subscriptionSid: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(accountSid: String? = nil, type: String? = nil, schemaVersion: Int64? = nil, subscriptionSid: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.accountSid = accountSid
            self.type = type
            self.schemaVersion = schemaVersion
            self.subscriptionSid = subscriptionSid
            self.url = url
        }
    }
}
