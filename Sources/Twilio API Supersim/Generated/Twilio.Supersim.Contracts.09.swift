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
public import Twilio_API_Supersim_Types

extension TwilioSupersimContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NetworkAccessProfiles: NetworkAccessProfiles.Interface, Sendable {
        public protocol Interface {
            var networks: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Networks { get }
            func list(
                _ query: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.ListQuery
            ) async throws(Twilio.Supersim.Failure) -> TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Reply.List
            func create(_ request: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.Create) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfile
            func get(networkAccessProfileSid: String) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfile
            func update(
                networkAccessProfileSid: String,
                _ request: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.Update
            ) async throws(Twilio.Supersim.Failure) -> Twilio.Supersim.NetworkAccessProfile
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles: HTTP.Interface {}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/NetworkAccessProfiles"
        HTTP.Query.form(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.ListQuery.self)
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/NetworkAccessProfiles"
        HTTP.Body.form(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.Create.self)
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/NetworkAccessProfiles"
        \.networkAccessProfileSid
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/NetworkAccessProfiles"
        \.networkAccessProfileSid
        HTTP.Body.form(TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request.Update.self)
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles {
    public enum Request {}
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request {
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

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?
        @Named("Networks")
        public var networks: [String]?

        public init(uniqueName: String? = nil, networks: [String]? = nil) {
            self.uniqueName = uniqueName
            self.networks = networks
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("UniqueName")
        public var uniqueName: String?

        public init(uniqueName: String? = nil) {
            self.uniqueName = uniqueName
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles {
    public enum Reply {}
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var networkAccessProfiles: [Twilio.Supersim.NetworkAccessProfile]?
        public var meta: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Reply.List.Meta?

        public init(networkAccessProfiles: [Twilio.Supersim.NetworkAccessProfile]? = nil, meta: TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Reply.List.Meta? = nil) {
            self.networkAccessProfiles = networkAccessProfiles
            self.meta = meta
        }
    }
}

extension TwilioSupersimContracts.API.V1.NetworkAccessProfiles.Reply.List {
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
