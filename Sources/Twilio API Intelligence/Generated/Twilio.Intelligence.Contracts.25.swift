public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct Operators: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V2 {
    public var operators: Twilio.Intelligence.Path.V2.Operators { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V2.Operators {
    public func list(
        availability: TwilioIntelligenceContracts.API.V2.Operators.Request.ListQuery.Availability? = nil,
        languageCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Operators.Reply.List {
        try await self.contract.v2.operators.list(
            TwilioIntelligenceContracts.API.V2.Operators.Request.ListQuery(availability: availability, languageCode: languageCode, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func listReply(
        availability: TwilioIntelligenceContracts.API.V2.Operators.Request.ListQuery.Availability? = nil,
        languageCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Operators.Reply.List> {
        try await self.contract.v2.operators.list(
            TwilioIntelligenceContracts.API.V2.Operators.Request.ListQuery(availability: availability, languageCode: languageCode, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
