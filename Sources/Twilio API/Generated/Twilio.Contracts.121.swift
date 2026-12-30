public import HTTP
public import HTTP_Router_Reply
public import Twilio
import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Recording.AddOnResult.Payload {
    public struct Data: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let recordingSid: String
        package let addOnResultSid: String
        package let payloadSid: String
    }
}

extension Twilio.Path.Account.Recording.AddOnResult.Payload {
    public var data: Twilio.Path.Account.Recording.AddOnResult.Payload.Data {
        .init(contract: contract, accountSid: accountSid, recordingSid: recordingSid, addOnResultSid: addOnResultSid, payloadSid: payloadSid)
    }
}

extension Twilio.Path.Account.Recording.AddOnResult.Payload.Data {
    public func get() async throws(Twilio.Failure) -> Twilio.RecordingAddOnResultPayloadData? {
        try await self.contract.accounts.recordings.addOnResults.payloads.data.get(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            addOnResultSid: self.addOnResultSid,
            payloadSid: self.payloadSid
        ).body
    }

    public func getReply() async throws(Twilio.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.RecordingAddOnResultPayloadData?> {
        try await self.contract.accounts.recordings.addOnResults.payloads.data.get(
            accountSid: self.accountSid,
            recordingSid: self.recordingSid,
            addOnResultSid: self.addOnResultSid,
            payloadSid: self.payloadSid
        )
    }
}
