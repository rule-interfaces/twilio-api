import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Pricing_Types

extension TwilioPricingContracts.API.V2.Trunking {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Numbers: Numbers.Interface, Sendable {
        public protocol Interface {
            func get(destinationNumber: String, _ query: TwilioPricingContracts.API.V2.Trunking.Numbers.Request.GetQuery) async throws(Twilio.Pricing.Failure) -> Twilio.Pricing.V2TrunkingNumber
        }
    }
}

extension TwilioPricingContracts.API.V2.Trunking.Numbers: HTTP.Interface {}

extension TwilioPricingContracts.API.V2.Trunking.Numbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Trunking/Numbers"
        \.destinationNumber
        HTTP.Query.form(TwilioPricingContracts.API.V2.Trunking.Numbers.Request.GetQuery.self)
    }
}

extension TwilioPricingContracts.API.V2.Trunking.Numbers {
    public enum Request {}
}

extension TwilioPricingContracts.API.V2.Trunking.Numbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("OriginationNumber")
        public var originationNumber: String?

        public init(originationNumber: String? = nil) {
            self.originationNumber = originationNumber
        }
    }
}
