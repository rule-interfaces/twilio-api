public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1.Export {
    public struct Jobs: Sendable {
        package let contract: TwilioBulkexportsContracts.API
        package let resourceType: String
    }
}

extension Twilio.Bulkexports.Path.V1.Export {
    public var jobs: Twilio.Bulkexports.Path.V1.Export.Jobs { .init(contract: contract, resourceType: resourceType) }
}

extension Twilio.Bulkexports.Path.V1.Export.Jobs {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Bulkexports.Failure) -> TwilioBulkexportsContracts.API.V1.Exports.Jobs.Reply.List {
        try await self.contract.v1.exports.jobs.list(
            resourceType: self.resourceType,
            TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }

    public func create(
        startDay: String,
        endDay: String,
        friendlyName: String,
        webhookUrl: String? = nil,
        webhookMethod: String? = nil,
        email: String? = nil
    ) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportCustomJob {
        try await self.contract.v1.exports.jobs.create(
            resourceType: self.resourceType,
            TwilioBulkexportsContracts.API.V1.Exports.Jobs.Request.Create(
                startDay: startDay,
                endDay: endDay,
                friendlyName: friendlyName,
                webhookUrl: webhookUrl,
                webhookMethod: webhookMethod,
                email: email
            )
        )
    }
}
