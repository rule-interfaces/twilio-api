public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ConfigurationAddress: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var type: String?
        public var address: String?
        public var friendlyName: String?
        public var autoCreation: JSON?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var addressCountry: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            type: String? = nil,
            address: String? = nil,
            friendlyName: String? = nil,
            autoCreation: JSON? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            addressCountry: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.type = type
            self.address = address
            self.friendlyName = friendlyName
            self.autoCreation = autoCreation
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.addressCountry = addressCountry
        }
    }
}
