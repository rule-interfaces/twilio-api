public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.V1 {
    public struct Authorize: Sendable {
        package let contract: TwilioOrganizationsContracts.API
    }
}

extension Twilio.Organizations.Path.V1 {
    public var authorize: Twilio.Organizations.Path.V1.Authorize { .init(contract: contract) }
}

extension Twilio.Organizations.Path.V1.Authorize {
    public func get(
        responseType: String? = nil,
        clientId: String? = nil,
        redirectUri: String? = nil,
        scope: String? = nil,
        state: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.Authorize? {
        try await self.contract.v1.authorize.get(
            TwilioOrganizationsContracts.API.V1.Authorize.Request.GetQuery(responseType: responseType, clientId: clientId, redirectUri: redirectUri, scope: scope, state: state)
        ).body
    }

    public func getReply(
        responseType: String? = nil,
        clientId: String? = nil,
        redirectUri: String? = nil,
        scope: String? = nil,
        state: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Organizations.Authorize?> {
        try await self.contract.v1.authorize.get(
            TwilioOrganizationsContracts.API.V1.Authorize.Request.GetQuery(responseType: responseType, clientId: clientId, redirectUri: redirectUri, scope: scope, state: state)
        )
    }
}
