public import Twilio_API_Preview_Types

extension Twilio.Preview.Path.HostedNumbers {
    public struct HostedNumberOrder: Sendable {
        package let contract: TwilioPreviewContracts.API
        package let sid: String
    }
}

extension Twilio.Preview.Path.HostedNumbers {
    public func hostedNumberOrder(_ sid: String) -> Twilio.Preview.Path.HostedNumbers.HostedNumberOrder { .init(contract: contract, sid: sid) }
}

extension Twilio.Preview.Path.HostedNumbers.HostedNumberOrder {
    public func get() async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersHostedNumberOrder { try await self.contract.hostedNumbers.hostedNumberOrders.get(sid: self.sid) }

    public func update(
        friendlyName: String? = nil,
        uniqueName: String? = nil,
        email: String? = nil,
        ccEmails: [String]? = nil,
        status: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.Status? = nil,
        verificationCode: String? = nil,
        verificationType: TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update.VerificationType? = nil,
        verificationDocumentSid: String? = nil,
        extension: String? = nil,
        callDelay: Int64? = nil
    ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.HostedNumbersHostedNumberOrder {
        try await self.contract.hostedNumbers.hostedNumberOrders.update(
            sid: self.sid,
            TwilioPreviewContracts.API.HostedNumbers.HostedNumberOrders.Request.Update(
                friendlyName: friendlyName,
                uniqueName: uniqueName,
                email: email,
                ccEmails: ccEmails,
                status: status,
                verificationCode: verificationCode,
                verificationType: verificationType,
                verificationDocumentSid: verificationDocumentSid,
                extension: `extension`,
                callDelay: callDelay
            )
        )
    }

    public func delete() async throws(Twilio.Preview.Failure) { try await self.contract.hostedNumbers.hostedNumberOrders.delete(sid: self.sid) }
}
