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

extension TwilioServerlessContracts.API.V1.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var versions: TwilioServerlessContracts.API.V1.Services.Assets.Versions { get }
            func list(
                serviceSid: String,
                _ query: TwilioServerlessContracts.API.V1.Services.Assets.Request.ListQuery
            ) async throws(Twilio.Serverless.Failure) -> TwilioServerlessContracts.API.V1.Services.Assets.Reply.List
            func create(serviceSid: String, _ request: TwilioServerlessContracts.API.V1.Services.Assets.Request.Create) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAsset
            func get(serviceSid: String, assetSid: String) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAsset
            func update(
                serviceSid: String,
                assetSid: String,
                _ request: TwilioServerlessContracts.API.V1.Services.Assets.Request.Update
            ) async throws(Twilio.Serverless.Failure) -> Twilio.Serverless.ServiceAsset
            func delete(serviceSid: String, assetSid: String) async throws(Twilio.Serverless.Failure)
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets: HTTP.Interface {}

extension TwilioServerlessContracts.API.V1.Services.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Assets"
        HTTP.Query.form(TwilioServerlessContracts.API.V1.Services.Assets.Request.ListQuery.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Assets"
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Assets.Request.Create.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Services"
        \.serviceSid
        "Assets"
        \.assetSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Services"
        \.serviceSid
        "Assets"
        \.assetSid
        HTTP.Body.form(TwilioServerlessContracts.API.V1.Services.Assets.Request.Update.self)
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Services"
        \.serviceSid
        "Assets"
        \.assetSid
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets {
    public enum Request {}
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Request {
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

extension TwilioServerlessContracts.API.V1.Services.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String

        public init(friendlyName: String) {
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets {
    public enum Reply {}
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var assets: [Twilio.Serverless.ServiceAsset]?
        public var meta: TwilioServerlessContracts.API.V1.Services.Assets.Reply.List.Meta?

        public init(assets: [Twilio.Serverless.ServiceAsset]? = nil, meta: TwilioServerlessContracts.API.V1.Services.Assets.Reply.List.Meta? = nil) {
            self.assets = assets
            self.meta = meta
        }
    }
}

extension TwilioServerlessContracts.API.V1.Services.Assets.Reply.List {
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
