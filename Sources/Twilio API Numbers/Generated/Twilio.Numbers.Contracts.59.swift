public import Coder
public import Email
public import IETF_RFC_3986
public import JSON
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1 {
    public struct SenderIdRegistrations: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1 {
    public var senderIdRegistrations: Twilio.Numbers.Path.V1.SenderIdRegistrations { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.SenderIdRegistrations {
    public func create(
        regulationId: String,
        regulationVersion: Int64,
        friendlyName: String,
        data: JSON,
        statusNotificationEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
        statusCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        comments: String? = nil,
        themeSetId: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1CreateEmbeddedRegistrationResponse {
        try await self.contract.v1.senderIdRegistrations.create(
            TwilioNumbersContracts.API.V1.SenderIdRegistrations.Request.Create(
                regulationId: regulationId,
                regulationVersion: regulationVersion,
                friendlyName: friendlyName,
                data: data,
                statusNotificationEmail: statusNotificationEmail,
                statusCallbackUrl: statusCallbackUrl,
                comments: comments,
                themeSetId: themeSetId
            )
        )
    }
}
