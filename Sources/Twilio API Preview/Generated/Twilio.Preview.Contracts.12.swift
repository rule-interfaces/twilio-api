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
public import Twilio_API_Preview_Types

extension TwilioPreviewContracts.API.Wireless.Sims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(simSid: String, _ query: TwilioPreviewContracts.API.Wireless.Sims.Usage.Request.GetQuery) async throws(Twilio.Preview.Failure) -> Twilio.Preview.WirelessSimUsage
        }
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Usage: HTTP.Interface {}

extension TwilioPreviewContracts.API.Wireless.Sims.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "wireless/Sims"
        \.simSid
        "Usage"
        HTTP.Query.form(TwilioPreviewContracts.API.Wireless.Sims.Usage.Request.GetQuery.self)
    }
}

extension TwilioPreviewContracts.API.Wireless.Sims.Usage {
    public enum Request {}
}

extension TwilioPreviewContracts.API.Wireless.Sims.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("End")
        public var end: String?
        @Named("Start")
        public var start: String?

        public init(end: String? = nil, start: String? = nil) {
            self.end = end
            self.start = start
        }
    }
}
