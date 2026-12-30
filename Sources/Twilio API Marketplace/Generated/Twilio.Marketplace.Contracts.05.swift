public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Marketplace_Types

extension TwilioMarketplaceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReferralConversion: ReferralConversion.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TwilioMarketplaceContracts.API.V1.ReferralConversion.Request.Create
            ) async throws(Twilio.Marketplace.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Marketplace.ReferralConversion>
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.ReferralConversion: HTTP.Interface {}

extension TwilioMarketplaceContracts.API.V1.ReferralConversion.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ReferralConversion"
        HTTP.Body.json(TwilioMarketplaceContracts.API.V1.ReferralConversion.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Marketplace.ReferralConversion.Codec>>, Twilio.Marketplace.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Marketplace.ReferralConversion.coder)), or: Twilio.Marketplace.Failure.refusal)
    }
}

extension TwilioMarketplaceContracts.API.V1.ReferralConversion {
    public enum Request {}
}

extension TwilioMarketplaceContracts.API.V1.ReferralConversion.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var referralAccountSid: String?

        public init(referralAccountSid: String? = nil) {
            self.referralAccountSid = referralAccountSid
        }
    }
}
