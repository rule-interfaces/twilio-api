public import Twilio_API_Sync_Types

extension Twilio.Sync.Path.V1.Service.List {
    public struct Permissions: Sendable {
        package let contract: TwilioSyncContracts.API
        package let serviceSid: String
        package let listSid: String
    }
}

extension Twilio.Sync.Path.V1.Service.List {
    public var permissions: Twilio.Sync.Path.V1.Service.List.Permissions { .init(contract: contract, serviceSid: serviceSid, listSid: listSid) }
}

extension Twilio.Sync.Path.V1.Service.List.Permissions {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Sync.Failure) -> TwilioSyncContracts.API.V1.Services.Lists.Permissions.Reply.List {
        try await self.contract.v1.services.lists.permissions.list(
            serviceSid: self.serviceSid,
            listSid: self.listSid,
            TwilioSyncContracts.API.V1.Services.Lists.Permissions.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
