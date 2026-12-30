public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Taskrouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceEvent: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var actorSid: String?
        public var actorType: String?
        public var actorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var description: String?
        public var eventData: JSON?
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventDateMs: Int64?
        public var eventType: String?
        public var resourceSid: String?
        public var resourceType: String?
        public var resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sid: String?
        public var source: String?
        public var sourceIpAddress: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var workspaceSid: String?

        public init(
            accountSid: String? = nil,
            actorSid: String? = nil,
            actorType: String? = nil,
            actorUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            description: String? = nil,
            eventData: JSON? = nil,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventDateMs: Int64? = nil,
            eventType: String? = nil,
            resourceSid: String? = nil,
            resourceType: String? = nil,
            resourceUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sid: String? = nil,
            source: String? = nil,
            sourceIpAddress: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            workspaceSid: String? = nil
        ) {
            self.accountSid = accountSid
            self.actorSid = actorSid
            self.actorType = actorType
            self.actorUrl = actorUrl
            self.description = description
            self.eventData = eventData
            self.eventDate = eventDate
            self.eventDateMs = eventDateMs
            self.eventType = eventType
            self.resourceSid = resourceSid
            self.resourceType = resourceType
            self.resourceUrl = resourceUrl
            self.sid = sid
            self.source = source
            self.sourceIpAddress = sourceIpAddress
            self.url = url
            self.workspaceSid = workspaceSid
        }
    }
}
