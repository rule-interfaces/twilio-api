public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Conference {
    public struct Participant: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let conferenceSid: String
        package let participantSid: String
    }
}

extension Twilio.Insights.Path.V1.Conference {
    public func participant(_ participantSid: String) -> Twilio.Insights.Path.V1.Conference.Participant { .init(contract: contract, conferenceSid: conferenceSid, participantSid: participantSid) }
}

extension Twilio.Insights.Path.V1.Conference.Participant {
    public func get(events: String? = nil, metrics: String? = nil) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1ConferenceParticipant {
        try await self.contract.v1.conferences.participants.get(
            conferenceSid: self.conferenceSid,
            participantSid: self.participantSid,
            TwilioInsightsContracts.API.V1.Conferences.Participants.Request.GetQuery(events: events, metrics: metrics)
        )
    }
}
