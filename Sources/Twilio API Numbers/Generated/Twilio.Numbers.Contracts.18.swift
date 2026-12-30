public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioNumbersContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CallerIds: CallerIds.Interface, Sendable {
        public protocol Interface {
            var smsVerifications: TwilioNumbersContracts.API.V1.CallerIds.SmsVerifications { get }
            var smsVerificationChecks: TwilioNumbersContracts.API.V1.CallerIds.SmsVerificationChecks { get }
            var voiceVerifications: TwilioNumbersContracts.API.V1.CallerIds.VoiceVerifications { get }
        }
    }
}

extension TwilioNumbersContracts.API.V1.CallerIds: HTTP.Interface {}
