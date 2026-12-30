public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Intelligence_Types

extension Twilio.Intelligence.Path.V2 {
    public struct OperatorTypes: Sendable {
        package let contract: TwilioIntelligenceContracts.API
    }
}

extension Twilio.Intelligence.Path.V2 {
    public var operatorTypes: Twilio.Intelligence.Path.V2.OperatorTypes { .init(contract: contract) }
}

extension Twilio.Intelligence.Path.V2.OperatorTypes {
    public func list(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        languageCode: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> TwilioIntelligenceContracts.API.V2.OperatorTypes.Reply.List {
        try await self.contract.v2.operatorTypes.list(
            TwilioIntelligenceContracts.API.V2.OperatorTypes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken, languageCode: languageCode)
        ).body
    }

    public func listReply(
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil,
        languageCode: String? = nil
    ) async throws(Twilio.Intelligence.Failure) -> HTTP.Reply.Message<TwilioIntelligenceContracts.API.V2.OperatorTypes.Reply.ListHeaders, TwilioIntelligenceContracts.API.V2.OperatorTypes.Reply.List> {
        try await self.contract.v2.operatorTypes.list(
            TwilioIntelligenceContracts.API.V2.OperatorTypes.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken, languageCode: languageCode)
        )
    }
}
