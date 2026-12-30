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
public import Twilio_API_Webhooks_Types

extension TwilioWebhooksContracts.API.V1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.OperationsList
            func get(operationId: String) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.Operation
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/Operations"
        HTTP.Query.form(TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/Operations"
        \.operationId
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?
        public var status: TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery.Status?
        @Named("resourceId")
        public var resourceId: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil, status: TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery.Status? = nil, resourceId: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.status = status
            self.resourceId = resourceId
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.Operations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending = "PENDING"
        case running = "RUNNING"
        case completed = "COMPLETED"
        case cancelled = "CANCELLED"
        case failed = "FAILED"
    }
}
