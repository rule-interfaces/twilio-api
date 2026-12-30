public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Numbers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1PortingWebhookConfigurationFetch: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var portInTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var portOutTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var notificationsOf: [String]?
        public var portInTargetDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var portOutTargetDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            portInTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            portOutTargetUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            notificationsOf: [String]? = nil,
            portInTargetDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            portOutTargetDateCreated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.url = url
            self.portInTargetUrl = portInTargetUrl
            self.portOutTargetUrl = portOutTargetUrl
            self.notificationsOf = notificationsOf
            self.portInTargetDateCreated = portInTargetDateCreated
            self.portOutTargetDateCreated = portOutTargetDateCreated
        }
    }
}
