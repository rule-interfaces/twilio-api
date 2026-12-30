public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Twilio.Marketplace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModuleDataManagement: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var sid: String?
        public var description: JSON?
        public var support: JSON?
        public var policies: JSON?
        public var moduleInfo: JSON?
        public var documentation: JSON?
        public var configuration: JSON?
        public var pricing: JSON?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            sid: String? = nil,
            description: JSON? = nil,
            support: JSON? = nil,
            policies: JSON? = nil,
            moduleInfo: JSON? = nil,
            documentation: JSON? = nil,
            configuration: JSON? = nil,
            pricing: JSON? = nil
        ) {
            self.url = url
            self.sid = sid
            self.description = description
            self.support = support
            self.policies = policies
            self.moduleInfo = moduleInfo
            self.documentation = documentation
            self.configuration = configuration
            self.pricing = pricing
        }
    }
}
