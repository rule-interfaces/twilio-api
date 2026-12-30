public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V3 {
    public struct OperatorResults: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V3 {
    public var operatorResults: Twilio.Intelligence.Path.V3.OperatorResults { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V3.OperatorResults {
    public func list(
        conversationId: String? = nil,
        intelligenceConfigurationId: String? = nil,
        operatorId: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V3.OperatorResults.Reply.List {
        try await self.contract.v3.operatorResults.list(
            TwilioIntelligenceContracts.API.V3.OperatorResults.Request.ListQuery(
                conversationId: conversationId,
                intelligenceConfigurationId: intelligenceConfigurationId,
                operatorId: operatorId,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }
}
