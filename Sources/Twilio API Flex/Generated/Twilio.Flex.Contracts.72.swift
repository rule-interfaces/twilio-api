public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights {
    public struct UserRoles: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights {
    public var userRoles: Twilio.Flex.Path.V1.Insights.UserRoles { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.UserRoles {
    public func get() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsUserRoles { try await self.contract.v1.insights.userRoles.get() }
}
