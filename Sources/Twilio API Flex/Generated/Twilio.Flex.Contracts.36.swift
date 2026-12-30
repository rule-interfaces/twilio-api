import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Flex_Types

extension TwilioFlexContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebChats: WebChats.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: TwilioFlexContracts.API.V2.WebChats.Request.CreateHeaders,
                _ request: TwilioFlexContracts.API.V2.WebChats.Request.Create
            ) async throws(Twilio.Flex.Failure) -> Twilio.Flex.V2WebChannel
        }
    }
}

extension TwilioFlexContracts.API.V2.WebChats: HTTP.Interface {}

extension TwilioFlexContracts.API.V2.WebChats.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/WebChats"
        HTTP.Header.record(TwilioFlexContracts.API.V2.WebChats.Request.CreateHeaders.self)
        HTTP.Body.form(TwilioFlexContracts.API.V2.WebChats.Request.Create.self)
    }
}

extension TwilioFlexContracts.API.V2.WebChats {
    public enum Request {}
}

extension TwilioFlexContracts.API.V2.WebChats.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var uiVersion: String?

        public init(uiVersion: String? = nil) {
            self.uiVersion = uiVersion
        }
    }
}

extension TwilioFlexContracts.API.V2.WebChats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("AddressSid")
        public var addressSid: String
        @Named("ChatFriendlyName")
        public var chatFriendlyName: String?
        @Named("CustomerFriendlyName")
        public var customerFriendlyName: String?
        @Named("PreEngagementData")
        public var preEngagementData: String?
        @Named("Identity")
        public var identity: String?

        public init(addressSid: String, chatFriendlyName: String? = nil, customerFriendlyName: String? = nil, preEngagementData: String? = nil, identity: String? = nil) {
            self.addressSid = addressSid
            self.chatFriendlyName = chatFriendlyName
            self.customerFriendlyName = customerFriendlyName
            self.preEngagementData = preEngagementData
            self.identity = identity
        }
    }
}

extension TwilioFlexContracts.API.V2.WebChats.Request.CreateHeaders {
    public static var names: [String] { ["Ui-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(uiVersion: values.uiVersion)
    }

    public var values: Values { .init(uiVersion: uiVersion) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension TwilioFlexContracts.API.V2.WebChats.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Ui-Version")
        public var uiVersion: String?

        public init(uiVersion: String? = nil) {
            self.uiVersion = uiVersion
        }
    }
}
