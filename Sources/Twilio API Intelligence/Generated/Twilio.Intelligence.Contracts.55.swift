public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3 {
    public struct RuleExecutions: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V3 {
    public var ruleExecutions: Twilio.Intelligence.Path.V3.RuleExecutions { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V3.RuleExecutions {
    public func create(intelligenceConfigurationId: String, ruleId: String, conversationId: String, rule: Twilio.Intelligence.RuleOverride? = nil) async throws(Twilio.Intelligence.Failure) {
        try await self.contract.v3.ruleExecutions.create(
            TwilioIntelligenceContracts.API.V3.RuleExecutions.Request.Create(intelligenceConfigurationId: intelligenceConfigurationId, ruleId: ruleId, conversationId: conversationId, rule: rule)
        )
    }
}
