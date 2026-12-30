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
public import Twilio_API_Trunking_Types

extension TwilioTrunkingContracts.API.V1.Trunks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CredentialLists: CredentialLists.Interface, Sendable {
        public protocol Interface {
            func get(trunkSid: String, sid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkCredentialList
            func delete(trunkSid: String, sid: String) async throws(Twilio.Trunking.Failure)
            func list(
                trunkSid: String,
                _ query: TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request.ListQuery
            ) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Reply.List
            func create(trunkSid: String, _ request: TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request.Create) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.TrunkCredentialList
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists: HTTP.Interface {}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        \.trunkSid
        "CredentialLists"
        \.sid
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Trunks"
        \.trunkSid
        "CredentialLists"
        \.sid
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        \.trunkSid
        "CredentialLists"
        HTTP.Query.form(TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request.ListQuery.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Trunks"
        \.trunkSid
        "CredentialLists"
        HTTP.Body.form(TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request.Create.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists {
    public enum Request {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request {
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

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CredentialListSid")
        public var credentialListSid: String

        public init(credentialListSid: String) {
            self.credentialListSid = credentialListSid
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists {
    public enum Reply {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var credentialLists: [Twilio.Trunking.TrunkCredentialList]?
        public var meta: TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Reply.List.Meta?

        public init(credentialLists: [Twilio.Trunking.TrunkCredentialList]? = nil, meta: TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Reply.List.Meta? = nil) {
            self.credentialLists = credentialLists
            self.meta = meta
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.CredentialLists.Reply.List {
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
