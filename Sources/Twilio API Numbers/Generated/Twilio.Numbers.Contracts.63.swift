public import Coder
public import IETF_RFC_3986
public import Twilio_API_Numbers_Types

extension Twilio.Numbers.Path.V1.CallerIds {
    public struct VoiceVerifications: Sendable {
        package let contract: TwilioNumbersContracts.API
    }
}

extension Twilio.Numbers.Path.V1.CallerIds {
    public var voiceVerifications: Twilio.Numbers.Path.V1.CallerIds.VoiceVerifications { .init(contract: contract) }
}

extension Twilio.Numbers.Path.V1.CallerIds.VoiceVerifications {
    public func create(
        phoneNumber: String,
        friendlyName: String? = nil,
        customCode: String? = nil,
        callDelay: String? = nil,
        statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        statusCallbackMethod: TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create.StatusCallbackMethod? = nil,
        extension: String? = nil,
        customSuccessMessage: String? = nil
    ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V1VoiceVerification {
        try await self.contract.v1.callerIds.voiceVerifications.create(
            TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications.Request.Create(
                phoneNumber: phoneNumber,
                friendlyName: friendlyName,
                customCode: customCode,
                callDelay: callDelay,
                statusCallback: statusCallback,
                statusCallbackMethod: statusCallbackMethod,
                extension: `extension`,
                customSuccessMessage: customSuccessMessage
            )
        )
    }
}
