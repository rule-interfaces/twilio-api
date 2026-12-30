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

extension TwilioVoiceContracts.API.V1.ConnectionPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func list(
                connectionPolicySid: String,
                _ query: TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.ListQuery
            ) async throws(Twilio.Voice.Failure) -> TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Reply.List
            func create(
                connectionPolicySid: String,
                _ request: TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.Create
            ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicyTarget
            func get(connectionPolicySid: String, sid: String) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicyTarget
            func update(
                connectionPolicySid: String,
                sid: String,
                _ request: TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.Update
            ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.ConnectionPolicyTarget
            func delete(connectionPolicySid: String, sid: String) async throws(Twilio.Voice.Failure)
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ConnectionPolicies"
        \.connectionPolicySid
        "Targets"
        HTTP.Query.form(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.ListQuery.self)
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ConnectionPolicies"
        \.connectionPolicySid
        "Targets"
        HTTP.Body.form(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.Create.self)
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/ConnectionPolicies"
        \.connectionPolicySid
        "Targets"
        \.sid
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ConnectionPolicies"
        \.connectionPolicySid
        "Targets"
        \.sid
        HTTP.Body.form(TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request.Update.self)
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/ConnectionPolicies"
        \.connectionPolicySid
        "Targets"
        \.sid
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request {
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

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("Target")
        public var target: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Priority")
        public var priority: Int64?
        @Named("Weight")
        public var weight: Int64?
        @Named("Enabled")
        public var enabled: Bool?

        public init(target: Coder::Coder.Text<IETF.RFC.`3986`.URI>, friendlyName: String? = nil, priority: Int64? = nil, weight: Int64? = nil, enabled: Bool? = nil) {
            self.target = target
            self.friendlyName = friendlyName
            self.priority = priority
            self.weight = weight
            self.enabled = enabled
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Target")
        public var target: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("Priority")
        public var priority: Int64?
        @Named("Weight")
        public var weight: Int64?
        @Named("Enabled")
        public var enabled: Bool?

        public init(friendlyName: String? = nil, target: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, priority: Int64? = nil, weight: Int64? = nil, enabled: Bool? = nil) {
            self.friendlyName = friendlyName
            self.target = target
            self.priority = priority
            self.weight = weight
            self.enabled = enabled
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets {
    public enum Reply {}
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var targets: [Twilio.Voice.ConnectionPolicyTarget]?
        public var meta: TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Reply.List.Meta?

        public init(targets: [Twilio.Voice.ConnectionPolicyTarget]? = nil, meta: TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Reply.List.Meta? = nil) {
            self.targets = targets
            self.meta = meta
        }
    }
}

extension TwilioVoiceContracts.API.V1.ConnectionPolicies.Targets.Reply.List {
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
