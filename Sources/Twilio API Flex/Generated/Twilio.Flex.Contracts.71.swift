public import Twilio_API_Flex_Types

extension Twilio.Flex.Path.V1.Insights {
    public struct Session: Sendable {
        package let contract: TwilioFlexContracts.API
    }
}

extension Twilio.Flex.Path.V1.Insights {
    public var session: Twilio.Flex.Path.V1.Insights.Session { .init(contract: contract) }
}

extension Twilio.Flex.Path.V1.Insights.Session {
    public func create() async throws(Twilio.Flex.Failure) -> Twilio.Flex.V1InsightsSession { try await self.contract.v1.insights.session.create() }
}
