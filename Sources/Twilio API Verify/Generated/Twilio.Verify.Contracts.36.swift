public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct AccessTokens: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var accessTokens: Twilio.Verify.Path.V2.Service.AccessTokens { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.AccessTokens {
    public func create(identity: String, factorFriendlyName: String? = nil, ttl: Int64? = nil) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceAccessToken {
        try await self.contract.v2.services.accessTokens.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create(identity: identity, factorFriendlyName: factorFriendlyName, ttl: ttl)
        ).body
    }

    public func createReply(
        identity: String,
        factorFriendlyName: String? = nil,
        ttl: Int64? = nil
    ) async throws(Twilio.Verify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Verify.ServiceAccessToken> {
        try await self.contract.v2.services.accessTokens.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.AccessTokens.Request.Create(identity: identity, factorFriendlyName: factorFriendlyName, ttl: ttl)
        )
    }
}
