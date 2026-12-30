public import Coder
public import IETF_RFC_3986
public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct SmsCommands: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var smsCommands: Twilio.Supersim.Path.V1.SmsCommands { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.SmsCommands {
    public func list(
        sim: String? = nil,
        status: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Status? = nil,
        direction: TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery.Direction? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.SmsCommands.Reply.List {
        try await self.contract.v1.smsCommands.list(
            TwilioSupersimContracts.API.V1.SmsCommands.Request.ListQuery(sim: sim, status: status, direction: direction, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        sim: String,
        payload: String,
        callbackMethod: TwilioSupersimContracts.API.V1.SmsCommands.Request.Create.CallbackMethod? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.SmsCommand {
        try await self.contract.v1.smsCommands.create(TwilioSupersimContracts.API.V1.SmsCommands.Request.Create(sim: sim, payload: payload, callbackMethod: callbackMethod, callbackUrl: callbackUrl))
    }
}
