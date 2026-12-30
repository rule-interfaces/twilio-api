public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Monitor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Event: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var actorSid: String?
        public var actorType: String?
        public var description: String?
        public var eventData: JSON?
        public var eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventType: String?
        public var resourceSid: String?
        public var resourceType: String?
        public var sid: String?
        public var source: String?
        public var sourceIpAddress: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?

        public init(
            accountSid: String? = nil,
            actorSid: String? = nil,
            actorType: String? = nil,
            description: String? = nil,
            eventData: JSON? = nil,
            eventDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventType: String? = nil,
            resourceSid: String? = nil,
            resourceType: String? = nil,
            sid: String? = nil,
            source: String? = nil,
            sourceIpAddress: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil
        ) {
            self.accountSid = accountSid
            self.actorSid = actorSid
            self.actorType = actorType
            self.description = description
            self.eventData = eventData
            self.eventDate = eventDate
            self.eventType = eventType
            self.resourceSid = resourceSid
            self.resourceType = resourceType
            self.sid = sid
            self.source = source
            self.sourceIpAddress = sourceIpAddress
            self.url = url
            self.links = links
        }
    }
}
