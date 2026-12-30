public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2 {
    public struct Job: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let jobSid: String
    }
}

extension Twilio.Lookups.Path.V2 {
    public func job(_ jobSid: String) -> Twilio.Lookups.Path.V2.Job { .init(contract: contract, jobSid: jobSid) }
}

extension Twilio.Lookups.Path.V2.Job {
    public func get() async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupJobResponse { try await self.contract.v2.jobs.get(jobSid: self.jobSid) }
}
