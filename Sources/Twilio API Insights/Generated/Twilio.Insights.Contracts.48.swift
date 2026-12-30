public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1 {
    public struct Conference: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let conferenceSid: String
    }
}

extension Twilio.Insights.Path.V1 {
    public func conference(_ conferenceSid: String) -> Twilio.Insights.Path.V1.Conference { .init(contract: contract, conferenceSid: conferenceSid) }
}

extension Twilio.Insights.Path.V1.Conference {
    public func get() async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1Conference { try await self.contract.v1.conferences.get(conferenceSid: self.conferenceSid) }
}
