public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Service {
    public struct RateLimits: Sendable {
        package let contract: TwilioVerifyContracts.API
        package let serviceSid: String
    }
}

extension Twilio.Verify.Path.V2.Service {
    public var rateLimits: Twilio.Verify.Path.V2.Service.RateLimits { .init(contract: contract, serviceSid: serviceSid) }
}

extension Twilio.Verify.Path.V2.Service.RateLimits {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Services.RateLimits.Reply.List {
        try await self.contract.v2.services.rateLimits.list(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.RateLimits.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(uniqueName: String, description: String? = nil) async throws(Twilio.Verify.Failure) -> Twilio.Verify.ServiceRateLimit {
        try await self.contract.v2.services.rateLimits.create(
            serviceSid: self.serviceSid,
            TwilioVerifyContracts.API.V2.Services.RateLimits.Request.Create(uniqueName: uniqueName, description: description)
        )
    }
}
