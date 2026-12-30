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
public import Twilio_API_Preview_Types

extension TwilioPreviewContracts.API.Marketplace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InstalledAddOns: InstalledAddOns.Interface, Sendable {
        public protocol Interface {
            var extensions: TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Extensions { get }
            func list(
                _ query: TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.ListQuery
            ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Reply.List
            func create(_ request: TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.Create) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOn
            func get(installedAddOnSid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOn
            func update(
                installedAddOnSid: String,
                _ request: TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.Update
            ) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceInstalledAddOn
            func delete(installedAddOnSid: String) async throws(Twilio.Preview.Failure)
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns: HTTP.Interface {}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace/InstalledAddOns"
        HTTP.Query.form(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "marketplace/InstalledAddOns"
        HTTP.Body.form(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.Create.self)
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace/InstalledAddOns"
        \.installedAddOnSid
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "marketplace/InstalledAddOns"
        \.installedAddOnSid
        HTTP.Body.form(TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request.Update.self)
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "marketplace/InstalledAddOns"
        \.installedAddOnSid
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns {
    public enum Request {}
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request {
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

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("AvailableAddOnSid")
        public var availableAddOnSid: String
        @Named("AcceptTermsOfService")
        public var acceptTermsOfService: Bool
        @Named("Configuration")
        public var configuration: [String: String]?
        @Named("UniqueName")
        public var uniqueName: String?

        public init(availableAddOnSid: String, acceptTermsOfService: Bool, configuration: [String: String]? = nil, uniqueName: String? = nil) {
            self.availableAddOnSid = availableAddOnSid
            self.acceptTermsOfService = acceptTermsOfService
            self.configuration = configuration
            self.uniqueName = uniqueName
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Configuration")
        public var configuration: [String: String]?
        @Named("UniqueName")
        public var uniqueName: String?

        public init(configuration: [String: String]? = nil, uniqueName: String? = nil) {
            self.configuration = configuration
            self.uniqueName = uniqueName
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var installedAddOns: [Twilio.Preview.MarketplaceInstalledAddOn]?
        public var meta: TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Reply.List.Meta?

        public init(installedAddOns: [Twilio.Preview.MarketplaceInstalledAddOn]? = nil, meta: TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Reply.List.Meta? = nil) {
            self.installedAddOns = installedAddOns
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace.InstalledAddOns.Reply.List {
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
