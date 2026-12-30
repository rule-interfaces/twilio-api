public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Bulkexports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportConfiguration: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var webhookMethod: String?
        public var resourceType: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            enabled: Bool? = nil,
            webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            webhookMethod: String? = nil,
            resourceType: String? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.enabled = enabled
            self.webhookUrl = webhookUrl
            self.webhookMethod = webhookMethod
            self.resourceType = resourceType
            self.url = url
        }
    }
}
