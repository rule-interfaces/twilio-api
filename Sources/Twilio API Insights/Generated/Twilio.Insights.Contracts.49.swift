public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1.Conference {
    public struct Participants: Sendable {
        package let contract: TwilioInsightsContracts.API
        package let conferenceSid: String
    }
}

extension Twilio.Insights.Path.V1.Conference {
    public var participants: Twilio.Insights.Path.V1.Conference.Participants { .init(contract: contract, conferenceSid: conferenceSid) }
}

extension Twilio.Insights.Path.V1.Conference.Participants {
    public func list(
        participantSid: String? = nil,
        label: String? = nil,
        events: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Conferences.Participants.Reply.List {
        try await self.contract.v1.conferences.participants.list(
            conferenceSid: self.conferenceSid,
            TwilioInsightsContracts.API.V1.Conferences.Participants.Request.ListQuery(
                participantSid: participantSid,
                label: label,
                events: events,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
