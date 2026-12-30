public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Proxy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServicePhoneNumber: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var serviceSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var phoneNumber: String?
        public var friendlyName: String?
        public var isoCountry: String?
        public var capabilities: Twilio.Proxy.ServicePhoneNumber.Capabilities?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var isReserved: Bool?
        public var inUse: Int64?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            serviceSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            phoneNumber: String? = nil,
            friendlyName: String? = nil,
            isoCountry: String? = nil,
            capabilities: Twilio.Proxy.ServicePhoneNumber.Capabilities? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            isReserved: Bool? = nil,
            inUse: Int64? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.phoneNumber = phoneNumber
            self.friendlyName = friendlyName
            self.isoCountry = isoCountry
            self.capabilities = capabilities
            self.url = url
            self.isReserved = isReserved
            self.inUse = inUse
        }
    }
}

extension Twilio.Proxy.ServicePhoneNumber {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var fax: Bool?
        public var mms: Bool?
        public var sms: Bool?
        public var voice: Bool?

        public init(fax: Bool? = nil, mms: Bool? = nil, sms: Bool? = nil, voice: Bool? = nil) {
            self.fax = fax
            self.mms = mms
            self.sms = sms
            self.voice = voice
        }
    }
}
