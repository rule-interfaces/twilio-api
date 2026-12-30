public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingWebhookConfiguration: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var portInTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var portOutTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var notificationsOf: [String]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            portInTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            portOutTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            notificationsOf: [String]? = nil
        ) {
            self.url = url
            self.portInTargetUrl = portInTargetUrl
            self.portOutTargetUrl = portOutTargetUrl
            self.notificationsOf = notificationsOf
        }
    }
}
