public import Coder
public import IETF_RFC_3986
public import Twilio
public import Twilio_API_Contracts_2
public import Twilio_API_Types

extension Twilio.Path.Account.Queue {
    public struct Member: Sendable {
        package let contract: TwilioContracts.API
        package let accountSid: String
        package let queueSid: String
        package let callSid: String
    }
}

extension Twilio.Path.Account.Queue {
    public func member(_ callSid: String) -> Twilio.Path.Account.Queue.Member { .init(contract: contract, accountSid: accountSid, queueSid: queueSid, callSid: callSid) }
}

extension Twilio.Path.Account.Queue.Member {
    public func get() async throws(Twilio.Failure) -> Twilio.QueueMember {
        try await self.contract.accounts.queues.members.get(accountSid: self.accountSid, queueSid: self.queueSid, callSid: self.callSid)
    }

    public func update(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: TwilioContracts2.Accounts.Queues.Members.Request.Update.Method? = nil) async throws(Twilio.Failure) -> Twilio.QueueMember {
        try await self.contract.accounts.queues.members.update(
            accountSid: self.accountSid,
            queueSid: self.queueSid,
            callSid: self.callSid,
            TwilioContracts2.Accounts.Queues.Members.Request.Update(url: url, method: method)
        )
    }
}
