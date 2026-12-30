public import Twilio_API_Bulkexports_Types

extension Twilio.Bulkexports.Path.V1.Exports {
    public struct Job: Sendable {
        package let contract: TwilioBulkexportsContracts.API
        package let jobSid: String
    }
}

extension Twilio.Bulkexports.Path.V1.Exports {
    public func job(_ jobSid: String) -> Twilio.Bulkexports.Path.V1.Exports.Job { .init(contract: contract, jobSid: jobSid) }
}

extension Twilio.Bulkexports.Path.V1.Exports.Job {
    public func get() async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportJob { try await self.contract.v1.exports.jobs.get(jobSid: self.jobSid) }

    public func delete() async throws(Twilio.Bulkexports.Failure) { try await self.contract.v1.exports.jobs.delete(jobSid: self.jobSid) }
}
