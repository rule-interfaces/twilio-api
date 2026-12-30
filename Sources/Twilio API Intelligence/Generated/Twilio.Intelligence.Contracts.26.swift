public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2.Operators {
    public struct Custom: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V2.Operators {
    public var custom: Twilio.Intelligence.Path.V2.Operators.Custom { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V2.Operators.Custom {
    public func list(
        availability: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery.Availability? = nil,
        languageCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List {
        try await self.contract.v2.operators.custom.list(
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery(availability: availability, languageCode: languageCode, pageSize: pageSize, page: page, pageToken: pageToken)
        ).body
    }

    public func create(friendlyName: String, operatorType: String, config: [String: String]) async throws(Twilio.Intelligence.Failure) -> Twilio.Intelligence.CustomOperator {
        try await self.contract.v2.operators.custom.create(
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Create(friendlyName: friendlyName, operatorType: operatorType, config: config)
        ).body
    }

    public func listReply(
        availability: TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery.Availability? = nil,
        languageCode: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Intelligence.Failure)
        -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.List>
    {
        try await self.contract.v2.operators.custom.list(
            TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.ListQuery(availability: availability, languageCode: languageCode, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func createReply(
        friendlyName: String,
        operatorType: String,
        config: [String: String]
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.Operators.Custom.Reply.CreateHeaders, Twilio.Intelligence.CustomOperator> {
        try await self.contract.v2.operators.custom.create(TwilioIntelligenceContracts.API.V2.Operators.Custom.Request.Create(friendlyName: friendlyName, operatorType: operatorType, config: config))
    }
}
