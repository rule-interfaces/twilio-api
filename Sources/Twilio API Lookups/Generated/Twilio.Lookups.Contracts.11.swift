import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimits: RateLimits.Interface, Sendable {
        public protocol Interface {
            var fields: TwilioLookupsContracts.API.V2.RateLimits.Fields { get }
            func get(_ query: TwilioLookupsContracts.API.V2.RateLimits.Request.GetQuery) async throws(Twilio.Lookups.Failure) -> TwilioLookupsContracts.API.V2.RateLimits.Reply.Get
        }
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.RateLimits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/RateLimits"
        HTTP.Query.form(TwilioLookupsContracts.API.V2.RateLimits.Request.GetQuery.self)
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V2.RateLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("Fields")
        public var fields: [String]?

        public init(fields: [String]? = nil) {
            self.fields = fields
        }
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits {
    public enum Reply {}
}

extension TwilioLookupsContracts.API.V2.RateLimits.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var rateLimits: [Twilio.Lookups.RateLimitResponse]?

        public init(rateLimits: [Twilio.Lookups.RateLimitResponse]? = nil) {
            self.rateLimits = rateLimits
        }
    }
}
