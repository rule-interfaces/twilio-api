public import Coder
public import IETF_RFC_3339
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2.Attempts {
    public struct Summary: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2.Attempts {
    public var summary: Twilio.Verify.Path.V2.Attempts.Summary { .init(contract: contract) }
}

extension Twilio.Verify.Path.V2.Attempts.Summary {
    public func get(
        verifyServiceSid: String? = nil,
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        country: String? = nil,
        channel: TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery.Channel? = nil,
        destinationPrefix: String? = nil
    ) async throws(Twilio.Verify.Failure) -> Twilio.Verify.VerificationAttemptsSummary {
        try await self.contract.v2.attempts.summary.get(
            TwilioVerifyContracts.API.V2.Attempts.Summary.Request.GetQuery(
                verifyServiceSid: verifyServiceSid,
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                country: country,
                channel: channel,
                destinationPrefix: destinationPrefix
            )
        )
    }
}
