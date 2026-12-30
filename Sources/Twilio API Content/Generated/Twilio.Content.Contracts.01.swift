public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Content_Types

extension TwilioContentContracts.API.V1.Content.ApprovalRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Whatsapp: Whatsapp.Interface, Sendable {
        public protocol Interface {
            func create(
                contentSid: String,
                _ request: TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request.Create
            ) async throws(Twilio.Content.Failure) -> Twilio.Content.ContentApprovalCreate
            func update(
                contentSid: String,
                _ request: TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request.Update
            ) async throws(Twilio.Content.Failure) -> Twilio.Content.ContentApprovalCreate
        }
    }
}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp: HTTP.Interface {}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Content"
        \.contentSid
        "ApprovalRequests/whatsapp"
        HTTP.Body.json(TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request.Create.self)
    }
}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/Content"
        \.contentSid
        "ApprovalRequests/whatsapp"
        HTTP.Body.json(TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request.Update.self)
    }
}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp {
    public enum Request {}
}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var category: String
        public var sendTtlSeconds: Int64?
        public var bidAmount: Int32?

        public init(name: String, category: String, sendTtlSeconds: Int64? = nil, bidAmount: Int32? = nil) {
            self.name = name
            self.category = category
            self.sendTtlSeconds = sendTtlSeconds
            self.bidAmount = bidAmount
        }
    }
}

extension TwilioContentContracts.API.V1.Content.ApprovalRequests.Whatsapp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bidAmount: Int32

        public init(bidAmount: Int32) {
            self.bidAmount = bidAmount
        }
    }
}
