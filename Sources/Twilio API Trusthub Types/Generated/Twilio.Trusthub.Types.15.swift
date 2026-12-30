public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Trusthub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustProductChannelEndpointAssignment: Hashable, Sendable, JSON.Coded {
        public var sid: String?
        public var trustProductSid: String?
        public var accountSid: String?
        public var channelEndpointType: String?
        public var channelEndpointSid: String?
        public var dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            sid: String? = nil,
            trustProductSid: String? = nil,
            accountSid: String? = nil,
            channelEndpointType: String? = nil,
            channelEndpointSid: String? = nil,
            dateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.sid = sid
            self.trustProductSid = trustProductSid
            self.accountSid = accountSid
            self.channelEndpointType = channelEndpointType
            self.channelEndpointSid = channelEndpointSid
            self.dateCreated = dateCreated
            self.url = url
        }
    }
}
