import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Intelligence_Types

extension TwilioIntelligenceContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RuleExecutions: RuleExecutions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioIntelligenceContracts.API.V3.RuleExecutions.Request.Create) async throws(Twilio.Intelligence.Failure)
        }
    }
}

extension TwilioIntelligenceContracts.API.V3.RuleExecutions: HTTP.Interface {}

extension TwilioIntelligenceContracts.API.V3.RuleExecutions.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v3/RuleExecutions"
        HTTP.Body.json(TwilioIntelligenceContracts.API.V3.RuleExecutions.Request.Create.self)
    }
}

extension TwilioIntelligenceContracts.API.V3.RuleExecutions {
    public enum Request {}
}

extension TwilioIntelligenceContracts.API.V3.RuleExecutions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("intelligenceConfigurationId")
        public var intelligenceConfigurationId: String
        @Named("ruleId")
        public var ruleId: String
        @Named("conversationId")
        public var conversationId: String
        public var rule: Twilio.Intelligence.RuleOverride?

        public init(intelligenceConfigurationId: String, ruleId: String, conversationId: String, rule: Twilio.Intelligence.RuleOverride? = nil) {
            self.intelligenceConfigurationId = intelligenceConfigurationId
            self.ruleId = ruleId
            self.conversationId = conversationId
            self.rule = rule
        }
    }
}
