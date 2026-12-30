public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_API_Messaging_Types

extension Twilio.Messaging.Path.V1 {
    public struct Deactivations: Sendable {
        package let contract: TwilioMessagingContracts.API
    }
}

extension Twilio.Messaging.Path.V1 {
    public var deactivations: Twilio.Messaging.Path.V1.Deactivations { .init(contract: contract) }
}

extension Twilio.Messaging.Path.V1.Deactivations {
    public func get(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1Deactivation? {
        try await self.contract.v1.deactivations.get(TwilioMessagingContracts.API.V1.Deactivations.Request.GetQuery(date: date)).body
    }

    public func getReply(date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1Deactivation?> {
        try await self.contract.v1.deactivations.get(TwilioMessagingContracts.API.V1.Deactivations.Request.GetQuery(date: date))
    }
}
