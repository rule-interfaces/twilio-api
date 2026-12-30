public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioLookupsContracts.API.V2.Batch.Query.Request.Create) async throws(Twilio.Lookups.Failure) -> TwilioLookupsContracts.API.V2.Batch.Query.Reply.Create
        }
    }
}

extension TwilioLookupsContracts.API.V2.Batch.Query: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.Batch.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/batch/query"
        HTTP.Body.json(TwilioLookupsContracts.API.V2.Batch.Query.Request.Create.self)
    }
}

extension TwilioLookupsContracts.API.V2.Batch.Query {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V2.Batch.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var phoneNumbers: [Twilio.Lookups.LookupBatchRequest]?

        public init(phoneNumbers: [Twilio.Lookups.LookupBatchRequest]? = nil) {
            self.phoneNumbers = phoneNumbers
        }
    }
}

extension TwilioLookupsContracts.API.V2.Batch.Query {
    public enum Reply {}
}

extension TwilioLookupsContracts.API.V2.Batch.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var phoneNumbers: [Twilio.Lookups.LookupBatchResponse]?

        public init(phoneNumbers: [Twilio.Lookups.LookupBatchResponse]? = nil) {
            self.phoneNumbers = phoneNumbers
        }
    }
}
