import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Memory_Types

extension TwilioMemoryContracts.API.V1.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func get(
                operationId: String
            ) async throws(Twilio.Memory.Failure) -> HTTP.Reply.Message<TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply.GetHeaders, Twilio.Memory.OperationStatus>
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Operations: HTTP.Interface {}

extension TwilioMemoryContracts.API.V1.ControlPlane.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ControlPlane/Operations"
        \.operationId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply.GetHeaders>, HTTP.Reply.JSON<Twilio.Memory.OperationStatus.Codec>>,
            Twilio.Memory.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply.GetHeaders.self), HTTP.Reply.JSON(Twilio.Memory.OperationStatus.coder)),
            or: Twilio.Memory.Failure.refusal
        )
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Operations {
    public enum Reply {}
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var operationId: String?
        public var retryAfter: Int64?

        public init(operationId: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.retryAfter = retryAfter
        }
    }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply.GetHeaders {
    public static var names: [String] { ["Operation-Id", "Retry-After"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(operationId: values.operationId, retryAfter: values.retryAfter)
    }

    public var values: Values { .init(operationId: operationId, retryAfter: retryAfter) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioMemoryContracts.API.V1.ControlPlane.Operations.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Operation-Id")
        public var operationId: String?
        @Named("Retry-After")
        public var retryAfter: Int64?

        public init(operationId: String? = nil, retryAfter: Int64? = nil) {
            self.operationId = operationId
            self.retryAfter = retryAfter
        }
    }
}
