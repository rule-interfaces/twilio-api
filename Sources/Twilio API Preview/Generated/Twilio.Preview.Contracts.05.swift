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

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Extensions: Extensions.Interface, Sendable {
        public protocol Interface {
            func get(availableAddOnSid: String, sid: String) async throws(Twilio.Preview.Failure) -> Twilio.Preview.MarketplaceAvailableAddOnExtension
            func list(
                availableAddOnSid: String,
                _ query: TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Request.ListQuery
            ) async throws(Twilio.Preview.Failure) -> TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Reply.List
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions: HTTP.Interface {}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace/AvailableAddOns"
        \.availableAddOnSid
        "Extensions"
        \.sid
    }
}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "marketplace/AvailableAddOns"
        \.availableAddOnSid
        "Extensions"
        HTTP.Query.form(TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Request.ListQuery.self)
    }
}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions {
    public enum Request {}
}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Request {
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

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions {
    public enum Reply {}
}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var extensions: [Twilio.Preview.MarketplaceAvailableAddOnExtension]?
        public var meta: TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Reply.List.Meta?

        public init(extensions: [Twilio.Preview.MarketplaceAvailableAddOnExtension]? = nil, meta: TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Reply.List.Meta? = nil) {
            self.extensions = extensions
            self.meta = meta
        }
    }
}

extension TwilioPreviewContracts.API.Marketplace.AvailableAddOns.Extensions.Reply.List {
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
