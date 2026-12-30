public import Twilio_API_Lookups_Types

extension Twilio.Lookups.Path.V2.Job {
    public struct Stop: Sendable {
        package let contract: TwilioLookupsContracts.API
        package let jobSid: String
    }
}

extension Twilio.Lookups.Path.V2.Job {
    public var stop: Twilio.Lookups.Path.V2.Job.Stop { .init(contract: contract, jobSid: jobSid) }
}

extension Twilio.Lookups.Path.V2.Job.Stop {
    public func update() async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.LookupJobResponse { try await self.contract.v2.jobs.stop.update(jobSid: self.jobSid) }
}
