public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Operators {
    public struct PreBuilt: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V2.Operators {
    public var preBuilt: Twilio.Intelligence.Path.V2.Operators.PreBuilt { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V2.Operators.PreBuilt {
    public func list(
        availability: TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Request.ListQuery.Availability? = nil,
        languageCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Reply.List {
        try await self.contract.v2.operators.preBuilt.list(
            TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Request.ListQuery(availability: availability, languageCode: languageCode, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func listReply(
        availability: TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Request.ListQuery.Availability? = nil,
        languageCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Reply.List>
    {
        try await self.contract.v2.operators.preBuilt.list(
            TwilioIntelligenceContracts.API.V2.Operators.PreBuilt.Request.ListQuery(availability: availability, languageCode: languageCode, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
