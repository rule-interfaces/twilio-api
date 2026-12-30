public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Templates: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2 {
    public var templates: Twilio.Verify.Path.V2.Templates { .init(contract: contract) }
}

extension Twilio.Verify.Path.V2.Templates {
    public func list(
        friendlyName: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Templates.Reply.List {
        try await self.contract.v2.templates.list(TwilioVerifyContracts.API.V2.Templates.Request.ListQuery(friendlyName: friendlyName, pageSize: pageSize, page: page, pageToken: pageToken))
    }
}
