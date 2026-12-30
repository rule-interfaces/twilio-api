public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Marketplace_Types

extension Twilio.Marketplace.Path.V1 {
    public struct ReferralConversion: Sendable {
        package let contract: TwilioMarketplaceContracts.API
    }
}

extension Twilio.Marketplace.Path.V1 {
    public var referralConversion: Twilio.Marketplace.Path.V1.ReferralConversion { .init(contract: contract) }
}

extension Twilio.Marketplace.Path.V1.ReferralConversion {
    public func create(referralAccountSid: String? = nil) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ReferralConversion {
        try await self.contract.v1.referralConversion.create(TwilioMarketplaceContracts.API.V1.ReferralConversion.Request.Create(referralAccountSid: referralAccountSid)).body
    }

    public func createReply(referralAccountSid: String? = nil) async throws(Twilio.Marketplace.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Marketplace.ReferralConversion> {
        try await self.contract.v1.referralConversion.create(TwilioMarketplaceContracts.API.V1.ReferralConversion.Request.Create(referralAccountSid: referralAccountSid))
    }
}
