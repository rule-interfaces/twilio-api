public import Coder
public import IETF_RFC_3986
public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct Commands: Sendable {
        package let contract: TwilioWirelessContracts.API
    }
}

extension Twilio.Wireless.Path.V1 {
    public var commands: Twilio.Wireless.Path.V1.Commands { .init(contract: contract) }
}

extension Twilio.Wireless.Path.V1.Commands {
    public func list(
        sim: String? = nil,
        status: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Status? = nil,
        direction: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Direction? = nil,
        transport: TwilioWirelessContracts.API.V1.Commands.Request.ListQuery.Transport? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.Commands.Reply.List {
        try await self.contract.v1.commands.list(
            TwilioWirelessContracts.API.V1.Commands.Request.ListQuery(sim: sim, status: status, direction: direction, transport: transport, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        command: String,
        sim: String? = nil,
        callbackMethod: TwilioWirelessContracts.API.V1.Commands.Request.Create.CallbackMethod? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        commandMode: TwilioWirelessContracts.API.V1.Commands.Request.Create.CommandMode? = nil,
        includeSid: String? = nil,
        deliveryReceiptRequested: Bool? = nil
    ) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.Command {
        try await self.contract.v1.commands.create(
            TwilioWirelessContracts.API.V1.Commands.Request.Create(
                command: command,
                sim: sim,
                callbackMethod: callbackMethod,
                callbackUrl: callbackUrl,
                commandMode: commandMode,
                includeSid: includeSid,
                deliveryReceiptRequested: deliveryReceiptRequested
            )
        )
    }
}
