public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Verify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccessToken: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var entityIdentity: String?
        public var factorType: String?
        public var factorFriendlyName: String?
        public var token: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var ttl: Int64?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            entityIdentity: String? = nil,
            factorType: String? = nil,
            factorFriendlyName: String? = nil,
            token: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            ttl: Int64? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.entityIdentity = entityIdentity
            self.factorType = factorType
            self.factorFriendlyName = factorFriendlyName
            self.token = token
            self.url = url
            self.ttl = ttl
            self.dateCreated = dateCreated
        }
    }
}
