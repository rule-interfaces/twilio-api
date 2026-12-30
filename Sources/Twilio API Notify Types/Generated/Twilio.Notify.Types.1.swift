public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Notify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceBinding: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var credentialSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notificationProtocolVersion: String?
        public var endpoint: String?
        public var identity: String?
        public var bindingType: String?
        public var address: String?
        public var tags: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            credentialSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notificationProtocolVersion: String? = nil,
            endpoint: String? = nil,
            identity: String? = nil,
            bindingType: String? = nil,
            address: String? = nil,
            tags: [String]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.credentialSid = credentialSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.notificationProtocolVersion = notificationProtocolVersion
            self.endpoint = endpoint
            self.identity = identity
            self.bindingType = bindingType
            self.address = address
            self.tags = tags
            self.url = url
            self.links = links
        }
    }
}
