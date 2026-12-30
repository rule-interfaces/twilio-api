public import Coder
public import IETF_RFC_3986
public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct IpCommands: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var ipCommands: Twilio.Supersim.Path.V1.IpCommands { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.IpCommands {
    public func list(
        sim: String? = nil,
        simIccid: String? = nil,
        status: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Status? = nil,
        direction: TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery.Direction? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.IpCommands.Reply.List {
        try await self.contract.v1.ipCommands.list(
            TwilioSupersimContracts.API.V1.IpCommands.Request.ListQuery(sim: sim, simIccid: simIccid, status: status, direction: direction, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        sim: String,
        payload: String,
        devicePort: Int64,
        payloadType: TwilioSupersimContracts.API.V1.IpCommands.Request.Create.PayloadType? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        callbackMethod: TwilioSupersimContracts.API.V1.IpCommands.Request.Create.CallbackMethod? = nil
    ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.IpCommand {
        try await self.contract.v1.ipCommands.create(
            TwilioSupersimContracts.API.V1.IpCommands.Request.Create(
                sim: sim,
                payload: payload,
                devicePort: devicePort,
                payloadType: payloadType,
                callbackUrl: callbackUrl,
                callbackMethod: callbackMethod
            )
        )
    }
}
