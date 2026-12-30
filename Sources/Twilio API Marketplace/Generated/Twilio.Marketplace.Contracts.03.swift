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
public import Twilio_API_Marketplace_Types

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            func list(
                installedAddOnSid: String,
                _ query: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request.ListQuery
            ) async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Reply.List
            func get(installedAddOnSid: String, sid: String) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOnExtension
            func update(
                installedAddOnSid: String,
                sid: String,
                _ request: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request.Update
            ) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOnExtension
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions: HTTP.Interface {}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/InstalledAddOns"
        \.installedAddOnSid
        "Extensions"
        HTTP.Query.form(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request.ListQuery.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/InstalledAddOns"
        \.installedAddOnSid
        "Extensions"
        \.sid
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/InstalledAddOns"
        \.installedAddOnSid
        "Extensions"
        \.sid
        HTTP.Body.form(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request.Update.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions {
    public enum Request {}
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request {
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

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Enabled")
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions {
    public enum Reply {}
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var extensions: [Twilio.Marketplace.InstalledAddOnExtension]?
        public var meta: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Reply.List.Meta?

        public init(extensions: [Twilio.Marketplace.InstalledAddOnExtension]? = nil, meta: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Reply.List.Meta? = nil) {
            self.extensions = extensions
            self.meta = meta
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions.Reply.List {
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
