public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Conversations_Types

extension TwilioConversationsContracts2.V2.ControlPlane {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Twilio.Conversations.Failure) -> TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations: HTTP.Interface {}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ControlPlane/Operations"
        \.id
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations {
    public enum Reply {}
}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("operationId")
        public var operationId: String
        public var status: TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get.Status
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("statusUrl")
        public var statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get.Error?
        public var related: [String: String]?

        public init(
            operationId: String,
            status: TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            statusUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get.Error? = nil,
            related: [String: String]? = nil
        ) {
            self.operationId = operationId
            self.status = status
            self.createdAt = createdAt
            self.statusUrl = statusUrl
            self.completedAt = completedAt
            self.error = error
            self.related = related
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case other(String)
    }
}

extension TwilioConversationsContracts2.V2.ControlPlane.Operations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var type: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var title: String?
        public var status: Int64?
        public var detail: String?
        public var instance: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(type: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, title: String? = nil, status: Int64? = nil, detail: String? = nil, instance: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.type = type
            self.title = title
            self.status = status
            self.detail = detail
            self.instance = instance
        }
    }
}
