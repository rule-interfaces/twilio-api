public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trusthub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerProfileProvisionalCopy: Hashable, Sendable, JSON.Coded {
        public var customerProfileSid: String?
        public var accountSid: String?
        public var policySid: String?
        public var friendlyName: String?
        public var status: String?
        public var email: String?
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            customerProfileSid: String? = nil,
            accountSid: String? = nil,
            policySid: String? = nil,
            friendlyName: String? = nil,
            status: String? = nil,
            email: String? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.customerProfileSid = customerProfileSid
            self.accountSid = accountSid
            self.policySid = policySid
            self.friendlyName = friendlyName
            self.status = status
            self.email = email
            self.statusCallback = statusCallback
            self.validUntil = validUntil
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
        }
    }
}
