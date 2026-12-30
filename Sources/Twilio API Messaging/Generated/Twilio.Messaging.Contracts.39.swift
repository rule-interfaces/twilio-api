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
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessageCostEstimate: MessageCostEstimate.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.MessageCostEstimateResponse
        }
    }
}

extension TwilioMessagingContracts.API.V3.MessageCostEstimate: HTTP.Interface {}

extension TwilioMessagingContracts.API.V3.MessageCostEstimate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v3/MessageCostEstimate"
        HTTP.Query.form(TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery.self)
    }
}

extension TwilioMessagingContracts.API.V3.MessageCostEstimate {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V3.MessageCostEstimate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var country: String
        @Named("lookbackWindow")
        public var lookbackWindow: TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery.LookbackWindow

        public init(country: String, lookbackWindow: TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery.LookbackWindow) {
            self.country = country
            self.lookbackWindow = lookbackWindow
        }
    }
}

extension TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery.LookbackWindow {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V3.MessageCostEstimate.Request.GetQuery {
    public enum LookbackWindow: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case l1d = "L1D"
        case l7d = "L7D"
        case l14d = "L14D"
        case l28d = "L28D"
    }
}
