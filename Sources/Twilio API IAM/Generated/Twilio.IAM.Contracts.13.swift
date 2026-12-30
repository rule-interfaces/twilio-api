public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1 {
    public struct Token: Sendable {
        package let contract: TwilioIAMContracts.API
    }
}

extension Twilio.IAM.Path.V1 {
    public var token: Twilio.IAM.Path.V1.Token { .init(contract: contract) }
}

extension Twilio.IAM.Path.V1.Token {
    public func create(
        grantType: String,
        clientId: String,
        clientSecret: String? = nil,
        code: String? = nil,
        redirectUri: String? = nil,
        audience: String? = nil,
        refreshToken: String? = nil,
        scope: String? = nil
    ) async throws(Twilio.IAM.Failure) -> Twilio.IAM.Token {
        try await self.contract.v1.token.create(
            TwilioIAMContracts.API.V1.Token.Request.Create(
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
