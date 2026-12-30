public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Interaction: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var channel: JSON?
        public var routing: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var links: JSON?
        public var interactionContextSid: String?
        public var webhookTtid: String?

        public init(
            sid: String? = nil,
            channel: JSON? = nil,
            routing: JSON? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            links: JSON? = nil,
            interactionContextSid: String? = nil,
            webhookTtid: String? = nil
        ) {
            self.sid = sid
            self.channel = channel
            self.routing = routing
            self.url = url
            self.links = links
            self.interactionContextSid = interactionContextSid
            self.webhookTtid = webhookTtid
        }
    }
}
