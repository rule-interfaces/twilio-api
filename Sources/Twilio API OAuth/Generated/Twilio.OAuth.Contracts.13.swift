public import Twilio_API_OAuth_Types

extension Twilio.OAuth.Path.V2 {
    public struct Token: Sendable {
        package let contract: TwilioOAuthContracts.API
    }
}

extension Twilio.OAuth.Path.V2 {
    public var token: Twilio.OAuth.Path.V2.Token { .init(contract: contract) }
}

extension Twilio.OAuth.Path.V2.Token {
    public func create(
        grantType: String,
        accountSid: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        code: String? = nil,
        redirectUri: String? = nil,
        audience: String? = nil,
        refreshToken: String? = nil,
        scope: String? = nil,
        codeVerifier: String? = nil
    ) async throws(Twilio.OAuth.Failure) -> Twilio.OAuth.V2Oauth2TokenResponse {
        try await self.contract.v2.token.create(
            TwilioOAuthContracts.API.V2.Token.Request.CreateQuery(accountSid: accountSid),
            TwilioOAuthContracts.API.V2.Token.Request.Create(
                grantType: grantType,
                clientId: clientId,
                clientSecret: clientSecret,
                code: code,
                redirectUri: redirectUri,
                audience: audience,
                refreshToken: refreshToken,
                scope: scope,
                codeVerifier: codeVerifier
            )
        )
    }
}
