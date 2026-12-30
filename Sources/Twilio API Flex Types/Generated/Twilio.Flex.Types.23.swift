public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Flex {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1InteractionChannelInvite: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var interactionSid: String?
        public var channelSid: String?
        public var routing: JSON?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(sid: String? = nil, interactionSid: String? = nil, channelSid: String? = nil, routing: JSON? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.sid = sid
            self.interactionSid = interactionSid
            self.channelSid = channelSid
            self.routing = routing
            self.url = url
        }
    }
}
