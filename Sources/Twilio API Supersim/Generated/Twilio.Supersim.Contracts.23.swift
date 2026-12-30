public import Twilio_API_Supersim_Types

extension Twilio.Supersim.Path.V1 {
    public struct SettingsUpdates: Sendable {
        package let contract: TwilioSupersimContracts.API
    }
}

extension Twilio.Supersim.Path.V1 {
    public var settingsUpdates: Twilio.Supersim.Path.V1.SettingsUpdates { .init(contract: contract) }
}

extension Twilio.Supersim.Path.V1.SettingsUpdates {
    public func list(
        sim: String? = nil,
        status: TwilioSupersimContracts.API.V1.SettingsUpdates.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.SettingsUpdates.Reply.List {
        try await self.contract.v1.settingsUpdates.list(
            TwilioSupersimContracts.API.V1.SettingsUpdates.Request.ListQuery(sim: sim, status: status, pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
