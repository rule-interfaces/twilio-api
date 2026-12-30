public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Serverless {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceFunction: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var friendlyName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            friendlyName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.links = links
        }
    }
}
