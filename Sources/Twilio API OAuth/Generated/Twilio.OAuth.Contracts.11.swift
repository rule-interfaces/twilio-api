public import Twilio_API_OAuth_Types

extension Twilio.OAuth.Path.V1 {
    public struct Token: Sendable {
        package let contract: TwilioOAuthContracts.API
    }
}

extension Twilio.OAuth.Path.V1 {
    public var token: Twilio.OAuth.Path.V1.Token { .init(contract: contract) }
}

extension Twilio.OAuth.Path.V1.Token {
    public func create(
        grantType: String,
        clientId: String,
        clientSecret: String? = nil,
        code: String? = nil,
        redirectUri: String? = nil,
        audience: String? = nil,
        refreshToken: String? = nil,
        scope: String? = nil
    ) async throws(Twilio.OAuth.Failure) -> Twilio.OAuth.V1Token {
        try await self.contract.v1.token.create(
            TwilioOAuthContracts.API.V1.Token.Request.Create(
                grantType: grantType,
                clientId: clientId,
                clientSecret: clientSecret,
                code: code,
                redirectUri: redirectUri,
                audience: audience,
                refreshToken: refreshToken,
                scope: scope
            )
        )
    }
}
