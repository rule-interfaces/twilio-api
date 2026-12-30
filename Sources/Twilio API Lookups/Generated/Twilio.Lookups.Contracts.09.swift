public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Lookups_Types

extension TwilioLookupsContracts.API.V2.RateLimits.Fields {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bucket: Bucket.Interface, Sendable {
        public protocol Interface {
            func get(field: String, bucket: String) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.RateLimitResponse
            func update(
                field: String,
                bucket: String,
                _ request: TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Request.Update
            ) async throws(Twilio.Lookups.Failure) -> Twilio.Lookups.RateLimitResponse
            func delete(field: String, bucket: String) async throws(Twilio.Lookups.Failure)
        }
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket: HTTP.Interface {}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/RateLimits/Fields"
        \.field
        "Bucket"
        \.bucket
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/RateLimits/Fields"
        \.field
        "Bucket"
        \.bucket
        HTTP.Body.json(TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Request.Update.self)
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/RateLimits/Fields"
        \.field
        "Bucket"
        \.bucket
    }
}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket {
    public enum Request {}
}

extension TwilioLookupsContracts.API.V2.RateLimits.Fields.Bucket.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var limit: Int32?
        public var ttl: Int32?

        public init(limit: Int32? = nil, ttl: Int32? = nil) {
            self.limit = limit
            self.ttl = ttl
        }
    }
}
