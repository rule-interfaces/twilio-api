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

extension TwilioMarketplaceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InstalledAddOns: InstalledAddOns.Interface, Sendable {
        public protocol Interface {
            var extensions: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Extensions { get }
            func list(
                _ query: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.ListQuery
            ) async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.InstalledAddOns.Reply.List
            func create(_ request: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Create) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOn
            func usage(
                installedAddOnSid: String,
                _ request: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage
            ) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOnUsage
            func get(installedAddOnSid: String) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOn
            func update(
                installedAddOnSid: String,
                _ request: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Update
            ) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.InstalledAddOn
            func delete(installedAddOnSid: String) async throws(Twilio.Marketplace.Failure)
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns: HTTP.Interface {}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/InstalledAddOns"
        HTTP.Query.form(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.ListQuery.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/InstalledAddOns"
        HTTP.Body.form(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Create.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Usage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/InstalledAddOns"
        \.installedAddOnSid
        "Usage"
        HTTP.Body.json(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/InstalledAddOns"
        \.installedAddOnSid
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/InstalledAddOns"
        \.installedAddOnSid
        HTTP.Body.form(TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Update.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/InstalledAddOns"
        \.installedAddOnSid
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns {
    public enum Request {}
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request {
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

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request {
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

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var billableItems: [TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage.BillableItems]
        public var totalSubmitted: Double?

        public init(billableItems: [TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage.BillableItems], totalSubmitted: Double? = nil) {
            self.billableItems = billableItems
            self.totalSubmitted = totalSubmitted
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request {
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

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns {
    public enum Reply {}
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var installedAddOns: [Twilio.Marketplace.InstalledAddOn]?
        public var meta: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Reply.List.Meta?

        public init(installedAddOns: [Twilio.Marketplace.InstalledAddOn]? = nil, meta: TwilioMarketplaceContracts.API.V1.InstalledAddOns.Reply.List.Meta? = nil) {
            self.installedAddOns = installedAddOns
            self.meta = meta
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Reply.List {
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

extension TwilioMarketplaceContracts.API.V1.InstalledAddOns.Request.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableItems: Hashable, Sendable, JSON.Coded {
        public var quantity: Double
        public var sid: String
        public var submitted: Bool?

        public init(quantity: Double, sid: String, submitted: Bool? = nil) {
            self.quantity = quantity
            self.sid = sid
            self.submitted = submitted
        }
    }
}
