public import Coder
public import IETF_RFC_3986
public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless {
    public struct Commands: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.Wireless {
    public var commands: Twilio.Preview.Path.Wireless.Commands { .init(contract: contract) }
}

extension Twilio.Preview.Path.Wireless.Commands {
    public func list(
        device: String? = nil,
        sim: String? = nil,
        status: String? = nil,
        direction: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Wireless.Commands.Reply.List {
        try await self.contract.wireless.commands.list(
            TwilioPreviewContracts.API.Wireless.Commands.Request.ListQuery(device: device, sim: sim, status: status, direction: direction, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        command: String,
        device: String? = nil,
        sim: String? = nil,
        callbackMethod: String? = nil,
        callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        commandMode: String? = nil,
        includeSid: String? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessCommand {
        try await self.contract.wireless.commands.create(
            TwilioPreviewContracts.API.Wireless.Commands.Request.Create(
                command: command,
                device: device,
                sim: sim,
                callbackMethod: callbackMethod,
                callbackUrl: callbackUrl,
                commandMode: commandMode,
                includeSid: includeSid
            )
        )
    }
}
