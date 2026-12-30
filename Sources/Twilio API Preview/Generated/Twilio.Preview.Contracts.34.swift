public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.Wireless {
    public struct RatePlans: Sendable {
        package let contract: TwilioPreviewContracts.API
    }
}

extension Twilio.Preview.Path.Wireless {
    public var ratePlans: Twilio.Preview.Path.Wireless.RatePlans { .init(contract: contract) }
}

extension Twilio.Preview.Path.Wireless.RatePlans {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Wireless.RatePlans.Reply.List {
        try await self.contract.wireless.ratePlans.list(TwilioPreviewContracts.API.Wireless.RatePlans.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        uniqueName: String? = nil,
        friendlyName: String? = nil,
        dataEnabled: Bool? = nil,
        dataLimit: Int64? = nil,
        dataMetering: String? = nil,
        messagingEnabled: Bool? = nil,
        voiceEnabled: Bool? = nil,
        commandsEnabled: Bool? = nil,
        nationalRoamingEnabled: Bool? = nil,
        internationalRoaming: [String]? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessRatePlan {
        try await self.contract.wireless.ratePlans.create(
            TwilioPreviewContracts.API.Wireless.RatePlans.Request.Create(
                uniqueName: uniqueName,
                friendlyName: friendlyName,
                dataEnabled: dataEnabled,
                dataLimit: dataLimit,
                dataMetering: dataMetering,
                messagingEnabled: messagingEnabled,
                voiceEnabled: voiceEnabled,
                commandsEnabled: commandsEnabled,
                nationalRoamingEnabled: nationalRoamingEnabled,
                internationalRoaming: internationalRoaming
            )
        )
    }
}
