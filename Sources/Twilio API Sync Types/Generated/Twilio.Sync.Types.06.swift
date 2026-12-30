public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Sync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceSyncListPermission: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var serviceSid: String?
        public var listSid: String?
        public var identity: String?
        public var read: Bool?
        public var write: Bool?
        public var manage: Bool?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            accountSid: String? = nil,
            serviceSid: String? = nil,
            listSid: String? = nil,
            identity: String? = nil,
            read: Bool? = nil,
            write: Bool? = nil,
            manage: Bool? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.accountSid = accountSid
            self.serviceSid = serviceSid
            self.listSid = listSid
            self.identity = identity
            self.read = read
            self.write = write
            self.manage = manage
            self.url = url
        }
    }
}
