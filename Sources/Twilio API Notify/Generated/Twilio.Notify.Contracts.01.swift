public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
public import Twilio_API_Notify_Types

extension TwilioNotifyContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bindings: Bindings.Interface, Sendable {
        public protocol Interface {
            func get(serviceSid: String, sid: String) async throws(Twilio.Notify.Failure) -> Twilio.Notify.ServiceBinding
            func delete(serviceSid: String, sid: String) async throws(Twilio.Notify.Failure)
            func list(
                serviceSid: String,
                _ query: TwilioNotifyContracts.API.V1.Services.Bindings.Request.ListQuery
            ) async throws(Twilio.Notify.Failure) -> TwilioNotifyContracts.API.V1.Services.Bindings.Reply.List
            func create(serviceSid: String, _ request: TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create) async throws(Twilio.Notify.Failure) -> Twilio.Notify.ServiceBinding
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings: HTTP.Interface {}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Bindings"
        \.sid
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Bindings"
        \.sid
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Bindings"
        HTTP.Query.form(TwilioNotifyContracts.API.V1.Services.Bindings.Request.ListQuery.self)
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Bindings"
        HTTP.Body.form(TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create.self)
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings {
    public enum Request {}
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("Identity")
        public var identity: [String]?
        @Named("Tag")
        public var tag: [String]?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            identity: [String]? = nil,
            tag: [String]? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.identity = identity
            self.tag = tag
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Identity")
        public var identity: String
        @Named("BindingType")
        public var bindingType: TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create.BindingType
        @Named("Address")
        public var address: String
        @Named("Tag")
        public var tag: [String]?
        @Named("NotificationProtocolVersion")
        public var notificationProtocolVersion: String?
        @Named("CredentialSid")
        public var credentialSid: String?
        @Named("Endpoint")
        public var endpoint: String?

        public init(
            identity: String,
            bindingType: TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create.BindingType,
            address: String,
            tag: [String]? = nil,
            notificationProtocolVersion: String? = nil,
            credentialSid: String? = nil,
            endpoint: String? = nil
        ) {
            self.identity = identity
            self.bindingType = bindingType
            self.address = address
            self.tag = tag
            self.notificationProtocolVersion = notificationProtocolVersion
            self.credentialSid = credentialSid
            self.endpoint = endpoint
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings {
    public enum Reply {}
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var bindings: [Twilio.Notify.ServiceBinding]?
        public var meta: TwilioNotifyContracts.API.V1.Services.Bindings.Reply.List.Meta?

        public init(bindings: [Twilio.Notify.ServiceBinding]? = nil, meta: TwilioNotifyContracts.API.V1.Services.Bindings.Reply.List.Meta? = nil) {
            self.bindings = bindings
            self.meta = meta
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var key: String?
        public var nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            firstPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            key: String? = nil,
            nextPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.firstPageUrl = firstPageUrl
            self.key = key
            self.nextPageUrl = nextPageUrl
            self.page = page
            self.pageSize = pageSize
            self.previousPageUrl = previousPageUrl
            self.url = url
        }
    }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create.BindingType {
    public var description: String { rawValue }
}

extension TwilioNotifyContracts.API.V1.Services.Bindings.Request.Create {
    public enum BindingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apn
        case gcm
        case sms
        case fcm
        case facebookMessenger = "facebook-messenger"
        case alexa
    }
}
