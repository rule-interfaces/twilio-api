public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Proxy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSessionParticipant: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var sessionSid: String?
        public var serviceSid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var identifier: String?
        public var proxyIdentifier: String?
        public var proxyIdentifierSid: String?
        public var dateDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            sessionSid: String? = nil,
            serviceSid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            identifier: String? = nil,
            proxyIdentifier: String? = nil,
            proxyIdentifierSid: String? = nil,
            dateDeleted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.sessionSid = sessionSid
            self.serviceSid = serviceSid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.identifier = identifier
            self.proxyIdentifier = proxyIdentifier
            self.proxyIdentifierSid = proxyIdentifierSid
            self.dateDeleted = dateDeleted
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}
