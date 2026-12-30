public import Coder
public import IETF_RFC_3339
public import Twilio_API_Verify_Types

extension Twilio.Verify.Path.V2 {
    public struct Attempts: Sendable {
        package let contract: TwilioVerifyContracts.API
    }
}

extension Twilio.Verify.Path.V2 {
    public var attempts: Twilio.Verify.Path.V2.Attempts { .init(contract: contract) }
}

extension Twilio.Verify.Path.V2.Attempts {
    public func list(
        dateCreatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateCreatedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        channelDataTo: String? = nil,
        country: String? = nil,
        channel: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Channel? = nil,
        verifyServiceSid: String? = nil,
        verificationSid: String? = nil,
        status: TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery.Status? = nil,
        pageSize: Int64? = nil,
        page: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.Verify.Failure) -> TwilioVerifyContracts.API.V2.Attempts.Reply.List {
        try await self.contract.v2.attempts.list(
            TwilioVerifyContracts.API.V2.Attempts.Request.ListQuery(
                dateCreatedAfter: dateCreatedAfter,
                dateCreatedBefore: dateCreatedBefore,
                channelDataTo: channelDataTo,
                country: country,
                channel: channel,
                verifyServiceSid: verifyServiceSid,
                verificationSid: verificationSid,
                status: status,
                pageSize: pageSize,
                page: page,
                pageToken: pageToken
            )
        )
    }
}
