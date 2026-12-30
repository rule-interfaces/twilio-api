public import HTTP
public import HTTP_Router_Reply
public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1.Export {
    public struct Day: Sendable {
        package let contract: TwilioBulkexportsContracts.API
        package let resourceType: String
        package let day: String
    }
}

extension Twilio.Bulkexports.Path.V1.Export {
    public func day(_ day: String) -> Twilio.Bulkexports.Path.V1.Export.Day { .init(contract: contract, resourceType: resourceType, day: day) }
}

extension Twilio.Bulkexports.Path.V1.Export.Day {
    public func get() async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportDayInstance? {
        try await self.contract.v1.exports.days.get(resourceType: self.resourceType, day: self.day).body
    }

    public func getReply() async throws(Twilio.Bulkexports.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Bulkexports.ExportDayInstance?> {
        try await self.contract.v1.exports.days.get(resourceType: self.resourceType, day: self.day)
    }
}
