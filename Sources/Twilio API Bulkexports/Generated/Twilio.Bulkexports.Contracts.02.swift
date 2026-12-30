public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import Twilio_API_Bulkexports_Types

extension TwilioBulkexportsContracts.API.V1.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get(resourceType: String) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportConfiguration
            func update(
                resourceType: String,
                _ request: TwilioBulkexportsContracts.API.V1.Exports.Configuration.Request.Update
            ) async throws(Twilio.Bulkexports.Failure) -> Twilio.Bulkexports.ExportConfiguration
        }
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Configuration: HTTP.Interface {}

extension TwilioBulkexportsContracts.API.V1.Exports.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/Exports/Jobs/{}")
        "v1/Exports"
        \.resourceType
        "Configuration"
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Configuration.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Exports"
        \.resourceType
        "Configuration"
        HTTP.Body.form(TwilioBulkexportsContracts.API.V1.Exports.Configuration.Request.Update.self)
    }
}

extension TwilioBulkexportsContracts.API.V1.Exports.Configuration {
    public enum Request {}
}

extension TwilioBulkexportsContracts.API.V1.Exports.Configuration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Enabled")
        public var enabled: Bool?
        @Named("WebhookUrl")
        public var webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("WebhookMethod")
        public var webhookMethod: String?

        public init(enabled: Bool? = nil, webhookUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, webhookMethod: String? = nil) {
            self.enabled = enabled
            self.webhookUrl = webhookUrl
            self.webhookMethod = webhookMethod
        }
    }
}
