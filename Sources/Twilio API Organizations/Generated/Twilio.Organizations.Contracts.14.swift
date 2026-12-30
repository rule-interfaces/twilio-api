public import Twilio_API_Organizations_Types

extension Twilio.Organizations.Path.V1 {
    public struct Token: Sendable {
        package let contract: TwilioOrganizationsContracts.API
    }
}

extension Twilio.Organizations.Path.V1 {
    public var token: Twilio.Organizations.Path.V1.Token { .init(contract: contract) }
}

extension Twilio.Organizations.Path.V1.Token {
    public func create(
        grantType: String,
        clientId: String,
        clientSecret: String? = nil,
        code: String? = nil,
        redirectUri: String? = nil,
        audience: String? = nil,
        refreshToken: String? = nil,
        scope: String? = nil
    ) async throws(Twilio.Organizations.Failure) -> Twilio.Organizations.Token {
        try await self.contract.v1.token.create(
            TwilioOrganizationsContracts.API.V1.Token.Request.Create(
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
