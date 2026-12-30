public import Twilio_API_Wireless_Types

extension Twilio.Wireless.Path.V1 {
    public struct RatePlans: Sendable {
        package let contract: TwilioWirelessContracts.API
    }
}

extension Twilio.Wireless.Path.V1 {
    public var ratePlans: Twilio.Wireless.Path.V1.RatePlans { .init(contract: contract) }
}

extension Twilio.Wireless.Path.V1.RatePlans {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Wireless.Failure) -> TwilioWirelessContracts.API.V1.RatePlans.Reply.List {
        try await self.contract.v1.ratePlans.list(TwilioWirelessContracts.API.V1.RatePlans.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken))
    }

    public func create(
        uniqueName: String? = nil,
        friendlyName: String? = nil,
        dataEnabled: Bool? = nil,
        dataLimit: Int64? = nil,
        dataMetering: String? = nil,
        messagingEnabled: Bool? = nil,
        voiceEnabled: Bool? = nil,
        nationalRoamingEnabled: Bool? = nil,
        internationalRoaming: [String]? = nil,
        nationalRoamingDataLimit: Int64? = nil,
        internationalRoamingDataLimit: Int64? = nil,
        dataLimitStrategy: TwilioWirelessContracts.API.V1.RatePlans.Request.Create.DataLimitStrategy? = nil
    ) async throws(Twilio.Wireless.Failure) -> Twilio.Wireless.RatePlan {
        try await self.contract.v1.ratePlans.create(
            TwilioWirelessContracts.API.V1.RatePlans.Request.Create(
                uniqueName: uniqueName,
                friendlyName: friendlyName,
                dataEnabled: dataEnabled,
                dataLimit: dataLimit,
                dataMetering: dataMetering,
                messagingEnabled: messagingEnabled,
                voiceEnabled: voiceEnabled,
                nationalRoamingEnabled: nationalRoamingEnabled,
                internationalRoaming: internationalRoaming,
                nationalRoamingDataLimit: nationalRoamingDataLimit,
                internationalRoamingDataLimit: internationalRoamingDataLimit,
                dataLimitStrategy: dataLimitStrategy
            )
        )
    }
}
