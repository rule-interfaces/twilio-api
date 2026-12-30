public import Twilio_API_IAM_Types

extension Twilio.IAM.Path.V1.Account {
    public struct OAuthApps: Sendable {
        package let contract: TwilioIAMContracts.API
    }
}

extension Twilio.IAM.Path.V1.Account {
    public var oAuthApps: Twilio.IAM.Path.V1.Account.OAuthApps { .init(contract: contract) }
}

extension Twilio.IAM.Path.V1.Account.OAuthApps {
    public func create(
        type: String? = nil,
        friendlyName: String? = nil,
        ownerSid: String? = nil,
        description: String? = nil,
        clientSid: String? = nil,
        tokenEndpointAuthMethod: String? = nil,
        policy: TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create.Policy? = nil,
        accessTokenTtl: Int64? = nil
    ) async throws(Twilio.IAM.Failure) -> Twilio.IAM.AccountVendorOauthAppCreateUpdateResponse {
        try await self.contract.v1.account.oAuthApps.create(
            TwilioIAMContracts.API.V1.Account.OAuthApps.Request.Create(
                type: type,
                friendlyName: friendlyName,
                ownerSid: ownerSid,
                description: description,
                clientSid: clientSid,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                policy: policy,
                accessTokenTtl: accessTokenTtl
            )
        )
    }
}
