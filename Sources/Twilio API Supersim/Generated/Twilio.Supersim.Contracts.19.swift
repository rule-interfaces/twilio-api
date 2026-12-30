public import Coder
public import IETF_RFC_3986
public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct Fleets: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var fleets: Twilio.Supersim.Path.V1.Fleets { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.Fleets {
    public func list(
        networkAccessProfile: String? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.Fleets.Reply.List {
        try await self.contract.v1.fleets.list(
            TwilioSupersimContracts.API.V1.Fleets.Request.ListQuery(networkAccessProfile: networkAccessProfile, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        networkAccessProfile: String,
        uniqueName: String? = nil,
        dataEnabled: Bool? = nil,
        dataLimit: Int64? = nil,
        ipCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        ipCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Create.IpCommandsMethod? = nil,
        smsCommandsEnabled: Bool? = nil,
        smsCommandsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        smsCommandsMethod: TwilioSupersimContracts.API.V1.Fleets.Request.Create.SmsCommandsMethod? = nil
    ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.Fleet {
        try await self.contract.v1.fleets.create(
            TwilioSupersimContracts.API.V1.Fleets.Request.Create(
                networkAccessProfile: networkAccessProfile,
                uniqueName: uniqueName,
                dataEnabled: dataEnabled,
                dataLimit: dataLimit,
                ipCommandsUrl: ipCommandsUrl,
                ipCommandsMethod: ipCommandsMethod,
                smsCommandsEnabled: smsCommandsEnabled,
                smsCommandsUrl: smsCommandsUrl,
                smsCommandsMethod: smsCommandsMethod
            )
        )
    }
}
