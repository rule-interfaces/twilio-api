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
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ItemAssignments: ItemAssignments.Interface, Sendable {
        public protocol Interface {
            func list(
                bundleSid: String,
                _ query: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request.ListQuery
            ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Reply.List
            func create(
                bundleSid: String,
                _ request: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request.Create
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment
            func get(bundleSid: String, sid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment
            func delete(bundleSid: String, sid: String) async throws(Twilio.Numbers.Failure)
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        "ItemAssignments"
        HTTP.Query.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        "ItemAssignments"
        HTTP.Body.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        "ItemAssignments"
        \.sid
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        "ItemAssignments"
        \.sid
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request {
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

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ObjectSid")
        public var objectSid: String

        public init(objectSid: String) {
            self.objectSid = objectSid
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment]?
        public var meta: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Reply.List.Meta?

        public init(
            results: [Twilio.Numbers.V2RegulatoryComplianceBundleItemAssignment]? = nil,
            meta: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Reply.List.Meta? = nil
        ) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments.Reply.List {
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
