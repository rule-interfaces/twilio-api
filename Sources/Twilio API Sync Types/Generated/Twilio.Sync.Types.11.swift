public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Sync {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var uniqueName: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var webhooksFromRestEnabled: Bool?
        public var reachabilityWebhooksEnabled: Bool?
        public var aclEnabled: Bool?
        public var reachabilityDebouncingEnabled: Bool?
        public var reachabilityDebouncingWindow: Int64?
        public var links: JSON?

        public init(
            sid: String? = nil,
            uniqueName: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhooksFromRestEnabled: Bool? = nil,
            reachabilityWebhooksEnabled: Bool? = nil,
            aclEnabled: Bool? = nil,
            reachabilityDebouncingEnabled: Bool? = nil,
            reachabilityDebouncingWindow: Int64? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.uniqueName = uniqueName
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.url = url
            self.webhookUrl = webhookUrl
            self.webhooksFromRestEnabled = webhooksFromRestEnabled
            self.reachabilityWebhooksEnabled = reachabilityWebhooksEnabled
            self.aclEnabled = aclEnabled
            self.reachabilityDebouncingEnabled = reachabilityDebouncingEnabled
            self.reachabilityDebouncingWindow = reachabilityDebouncingWindow
            self.links = links
        }
    }
}
