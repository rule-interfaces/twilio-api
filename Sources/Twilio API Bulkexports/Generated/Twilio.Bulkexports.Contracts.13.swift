public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1.Export {
    public struct Days: Sendable {
        package let contract: TwilioBulkexportsContracts.API
        package let resourceType: String
    }
}

extension Twilio.Bulkexports.Path.V1.Export {
    public var days: Twilio.Bulkexports.Path.V1.Export.Days { .init(contract: contract, resourceType: resourceType) }
}

extension Twilio.Bulkexports.Path.V1.Export.Days {
    public func list(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) async throws(Twilio.Bulkexports.Failure) -> TwilioBulkexportsContracts.API.V1.Exports.Days.Reply.List {
        try await self.contract.v1.exports.days.list(
            resourceType: self.resourceType,
            TwilioBulkexportsContracts.API.V1.Exports.Days.Request.ListQuery(pageSize: pageSize, page: page, pageToken: pageToken)
        )
    }
}
