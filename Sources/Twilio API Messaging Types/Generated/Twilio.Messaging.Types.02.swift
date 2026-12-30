public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceDestinationAlphaSender: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var alphaSender: String?
        public var capabilities: [String]?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var isoCountryCode: String?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            alphaSender: String? = nil,
            capabilities: [String]? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            isoCountryCode: String? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.alphaSender = alphaSender
            self.capabilities = capabilities
            self.url = url
            self.isoCountryCode = isoCountryCode
        }
    }
}
