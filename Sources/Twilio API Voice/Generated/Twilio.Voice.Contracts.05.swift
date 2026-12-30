public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectionPolicies: ConnectionPolicies.Interface, Sendable {
        public protocol Interface {
            var targets: TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets { get }
            func list(_ query: TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.ListQuery) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.ConnectionPolicies.Reply.List
            func create(_ request: TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.Create) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicy
            func get(connectionPolicySid: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicy
            func update(connectionPolicySid: String, _ request: TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.Update) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicy
            func delete(connectionPolicySid: String) async throws(Twilio.Voice.Failure)
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ConnectionPolicies"
        HTTP.Query.form(TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.ListQuery.self)
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ConnectionPolicies"
        HTTP.Body.form(TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.Create.self)
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ConnectionPolicies"
        \.connectionPolicySid
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ConnectionPolicies"
        \.connectionPolicySid
        HTTP.Body.form(TwilioVoiceContracts.API.V1.ConnectionPolicies.Request.Update.self)
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ConnectionPolicies"
        \.connectionPolicySid
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(pageSize: Int64? = nil, page: Int64? = nil, pageToken: String? = nil) {
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(friendlyName: String? = nil) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies {
    public enum Reply {}
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var connectionPolicies: [Twilio.Voice.ConnectionPolicy]?
        public var meta: TwilioVoiceContracts.API.V1.ConnectionPolicies.Reply.List.Meta?

        public init(connectionPolicies: [Twilio.Voice.ConnectionPolicy]? = nil, meta: TwilioVoiceContracts.API.V1.ConnectionPolicies.Reply.List.Meta? = nil) {
            self.connectionPolicies = connectionPolicies
            self.meta = meta
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Reply.List {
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
