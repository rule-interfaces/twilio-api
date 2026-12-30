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
public import Twilio_API_Serverless_Types

extension TwilioServerlessContracts.API.V1.Services.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                serviceSid: String,
                assetSid: String,
                _ query: TwilioServerlessContracts.API.V1.Services.Assets.Versions.Request.ListQuery
            ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Assets.Versions.Reply.List
            func get(serviceSid: String, assetSid: String, sid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAssetVersion
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Assets"
        \.assetSid
        "Versions"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Assets.Versions.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Assets"
        \.assetSid
        "Versions"
        \.sid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var assetVersions: [Twilio.Serverless.ServiceAssetVersion]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Assets.Versions.Reply.List.Meta?

        public init(assetVersions: [Twilio.Serverless.ServiceAssetVersion]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Assets.Versions.Reply.List.Meta? = nil) {
            self.assetVersions = assetVersions
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Versions.Reply.List {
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
