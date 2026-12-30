public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_OAuth_Types

extension Twilio.OAuth.Path.V1 {
    public struct Authorize: Sendable {
        package let contract: TwilioOAuthContracts.API
    }
}

extension Twilio.OAuth.Path.V1 {
    public var authorize: Twilio.OAuth.Path.V1.Authorize { .init(contract: contract) }
}

extension Twilio.OAuth.Path.V1.Authorize {
    public func get(
        responseType: String? = nil,
        clientId: String? = nil,
        redirectUri: String? = nil,
        scope: String? = nil,
        state: String? = nil
    ) async throws(Twilio.OAuth.Failure) -> Twilio.OAuth.V1Authorize? {
        try await self.contract.v1.authorize.get(
            TwilioOAuthContracts.API.V1.Authorize.Request.GetQuery(responseType: responseType, clientId: clientId, redirectUri: redirectUri, scope: scope, state: state)
        ).body
    }

    public func getReply(
        responseType: String? = nil,
        clientId: String? = nil,
        redirectUri: String? = nil,
        scope: String? = nil,
        state: String? = nil
    ) async throws(Twilio.OAuth.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.OAuth.V1Authorize?> {
        try await self.contract.v1.authorize.get(
            TwilioOAuthContracts.API.V1.Authorize.Request.GetQuery(responseType: responseType, clientId: clientId, redirectUri: redirectUri, scope: scope, state: state)
        )
    }
}
