public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.IP.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2Service: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var accountSid: String?
        public var friendlyName: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultServiceRoleSid: String?
        public var defaultChannelRoleSid: String?
        public var defaultChannelCreatorRoleSid: String?
        public var readStatusEnabled: Bool?
        public var reachabilityEnabled: Bool?
        public var typingIndicatorTimeout: Int64?
        public var consumptionReportInterval: Int64?
        public var limits: JSON?
        public var preWebhookUrl: String?
        public var postWebhookUrl: String?
        public var webhookMethod: String?
        public var webhookFilters: [String]?
        public var preWebhookRetryCount: Int64?
        public var postWebhookRetryCount: Int64?
        public var notifications: JSON?
        public var media: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            sid: String? = nil,
            accountSid: String? = nil,
            friendlyName: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultServiceRoleSid: String? = nil,
            defaultChannelRoleSid: String? = nil,
            defaultChannelCreatorRoleSid: String? = nil,
            readStatusEnabled: Bool? = nil,
            reachabilityEnabled: Bool? = nil,
            typingIndicatorTimeout: Int64? = nil,
            consumptionReportInterval: Int64? = nil,
            limits: JSON? = nil,
            preWebhookUrl: String? = nil,
            postWebhookUrl: String? = nil,
            webhookMethod: String? = nil,
            webhookFilters: [String]? = nil,
            preWebhookRetryCount: Int64? = nil,
            postWebhookRetryCount: Int64? = nil,
            notifications: JSON? = nil,
            media: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.sid = sid
            self.accountSid = accountSid
            self.friendlyName = friendlyName
            self.dateCreated = dateCreated
            self.dateUpdated = dateUpdated
            self.defaultServiceRoleSid = defaultServiceRoleSid
            self.defaultChannelRoleSid = defaultChannelRoleSid
            self.defaultChannelCreatorRoleSid = defaultChannelCreatorRoleSid
            self.readStatusEnabled = readStatusEnabled
            self.reachabilityEnabled = reachabilityEnabled
            self.typingIndicatorTimeout = typingIndicatorTimeout
            self.consumptionReportInterval = consumptionReportInterval
            self.limits = limits
            self.preWebhookUrl = preWebhookUrl
            self.postWebhookUrl = postWebhookUrl
            self.webhookMethod = webhookMethod
            self.webhookFilters = webhookFilters
            self.preWebhookRetryCount = preWebhookRetryCount
            self.postWebhookRetryCount = postWebhookRetryCount
            self.notifications = notifications
            self.media = media
            self.url = url
            self.links = links
        }
    }
}
