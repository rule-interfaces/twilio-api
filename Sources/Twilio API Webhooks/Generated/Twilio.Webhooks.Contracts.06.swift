public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Webhooks_Types

extension TwilioWebhooksContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tests: Tests.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.TestResult
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Tests: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.Tests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Webhooks/Tests"
        HTTP.Body.json(TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Tests {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("settingId")
        public var settingId: String
        public var method: TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, settingId: String, method: TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create.Method? = nil) {
            self.url = url
            self.settingId = settingId
            self.method = method
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .other(let value): value
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Tests.Request.Create {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case other(String)
    }
}
