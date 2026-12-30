public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Pricing_Types

extension TwilioPricingContracts.API.V1.Voice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Numbers: Numbers.Interface, Sendable {
        public protocol Interface {
            func get(number: String) async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V1VoiceNumber
        }
    }
}

extension TwilioPricingContracts.API.V1.Voice.Numbers: HTTP.Interface {}

extension TwilioPricingContracts.API.V1.Voice.Numbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Voice/Numbers"
        \.number
    }
}
