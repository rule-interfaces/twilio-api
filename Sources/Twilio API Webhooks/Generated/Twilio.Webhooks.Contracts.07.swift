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
    public struct EdgeZones: EdgeZones.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.Request.ListQuery) async throws(Twilio.Webhooks.Failure) -> Twilio.Webhooks.EdgeZonesList
        }
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones: HTTP.Interface {}

extension TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Webhooks/EdgeZones"
        HTTP.Query.form(TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.Request.ListQuery.self)
    }
}

extension TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones {
    public enum Request {}
}

extension TwilioWebhooksContracts.API.V1.Webhooks.EdgeZones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int64?
        @Named("pageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
