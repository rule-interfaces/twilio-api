public import Twilio_API_Insights_Types

extension Twilio.Insights.Path.V1 {
    public struct Conferences: Sendable {
        package let contract: TwilioInsightsContracts.API
    }
}

extension Twilio.Insights.Path.V1 {
    public var conferences: Twilio.Insights.Path.V1.Conferences { .init(contract: contract) }
}

extension Twilio.Insights.Path.V1.Conferences {
    public func list(
        conferenceSid: String? = nil,
        friendlyName: String? = nil,
        status: String? = nil,
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        mixerRegion: String? = nil,
        tags: String? = nil,
        subaccount: String? = nil,
        detectedIssues: String? = nil,
        endReason: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Insights.Failure) -> TwilioInsightsContracts.API.V1.Conferences.Reply.List {
        try await self.contract.v1.conferences.list(
            TwilioInsightsContracts.API.V1.Conferences.Request.ListQuery(
                conferenceSid: conferenceSid,
                friendlyName: friendlyName,
                status: status,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                mixerRegion: mixerRegion,
                tags: tags,
                subaccount: subaccount,
                detectedIssues: detectedIssues,
                endReason: endReason,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
