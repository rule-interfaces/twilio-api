public import Coder
public import IETF_RFC_3339
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.Porting {
    public struct PortIn: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.Porting {
    public var portIn: Twilio.Numbers.Path.V1.Porting.PortIn { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.Porting.PortIn {
    public func create(
        accountSid: String,
        documents: [String],
        losingCarrierInformation: Twilio.Numbers.V1PortingLosingCarrierInformation,
        phoneNumbers: [TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create.PhoneNumbers]? = nil,
        notificationEmails: [String]? = nil,
        targetPortInDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        targetPortInTimeRangeStart: String? = nil,
        targetPortInTimeRangeEnd: String? = nil,
        bundleSid: String? = nil,
        portabilityAdvanceCarrier: String? = nil,
        autoCancelApprovalNumbers: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1PortingPortIn {
        try await self.contract.v1.porting.portIn.create(
            TwilioNumbersContracts.API.V1.Porting.PortIn.Request.Create(
                accountSid: accountSid,
                documents: documents,
                losingCarrierInformation: losingCarrierInformation,
                phoneNumbers: phoneNumbers,
                notificationEmails: notificationEmails,
                targetPortInDate: targetPortInDate,
                targetPortInTimeRangeStart: targetPortInTimeRangeStart,
                targetPortInTimeRangeEnd: targetPortInTimeRangeEnd,
                bundleSid: bundleSid,
                portabilityAdvanceCarrier: portabilityAdvanceCarrier,
                autoCancelApprovalNumbers: autoCancelApprovalNumbers
            )
        )
    }
}
