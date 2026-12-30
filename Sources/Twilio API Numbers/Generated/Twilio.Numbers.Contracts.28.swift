public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bundles: Bundles.Interface, Sendable {
        public protocol Interface {
            var copies: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Copies { get }
            var evaluations: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Evaluations { get }
            var itemAssignments: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ItemAssignments { get }
            func list(
                _ query: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery
            ) async throws(Twilio.Numbers.Failure) -> TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Reply.List
            func create(_ request: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundle
            func createClone(
                bundleSid: String,
                _ request: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.CreateClone
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2BundleClone
            func replaceItems(
                bundleSid: String,
                _ request: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ReplaceItems
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundleReplaceItems
            func get(bundleSid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundle
            func update(
                bundleSid: String,
                _ request: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update
            ) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.V2RegulatoryComplianceBundle
            func delete(bundleSid: String) async throws(Twilio.Numbers.Failure)
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/RegulatoryCompliance/Bundles"
        HTTP.Query.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/RegulatoryCompliance/Bundles"
        HTTP.Body.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.CreateClone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        "Clones"
        HTTP.Body.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.CreateClone.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.ReplaceItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        "ReplaceItems"
        HTTP.Body.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ReplaceItems.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
        HTTP.Body.form(TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update.self)
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/RegulatoryCompliance/Bundles"
        \.bundleSid
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.Status?
        @Named("BundleSids")
        public var bundleSids: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("RegulationSid")
        public var regulationSid: String?
        @Named("IsoCountry")
        public var isoCountry: String?
        @Named("NumberType")
        public var numberType: String?
        @Named("EndUserType")
        public var endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.EndUserType?
        @Named("HasValidUntilDate")
        public var hasValidUntilDate: Bool?
        @Named("SortBy")
        public var sortBy: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortBy?
        @Named("SortDirection")
        public var sortDirection: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortDirection?
        @Named("ValidUntilDate")
        public var validUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ValidUntilDate<")
        public var validUntilDate2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ValidUntilDate>")
        public var validUntilDate3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            status: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.Status? = nil,
            bundleSids: String? = nil,
            friendlyName: String? = nil,
            regulationSid: String? = nil,
            isoCountry: String? = nil,
            numberType: String? = nil,
            endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.EndUserType? = nil,
            hasValidUntilDate: Bool? = nil,
            sortBy: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortBy? = nil,
            sortDirection: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortDirection? = nil,
            validUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntilDate2: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validUntilDate3: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.status = status
            self.bundleSids = bundleSids
            self.friendlyName = friendlyName
            self.regulationSid = regulationSid
            self.isoCountry = isoCountry
            self.numberType = numberType
            self.endUserType = endUserType
            self.hasValidUntilDate = hasValidUntilDate
            self.sortBy = sortBy
            self.sortDirection = sortDirection
            self.validUntilDate = validUntilDate
            self.validUntilDate2 = validUntilDate2
            self.validUntilDate3 = validUntilDate3
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Email")
        public var email: String
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("RegulationSid")
        public var regulationSid: String?
        @Named("IsoCountry")
        public var isoCountry: String?
        @Named("EndUserType")
        public var endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create.EndUserType?
        @Named("NumberType")
        public var numberType: String?
        @Named("IsTest")
        public var isTest: Bool?

        public init(
            friendlyName: String,
            email: String,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            regulationSid: String? = nil,
            isoCountry: String? = nil,
            endUserType: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create.EndUserType? = nil,
            numberType: String? = nil,
            isTest: Bool? = nil
        ) {
            self.friendlyName = friendlyName
            self.email = email
            self.statusCallback = statusCallback
            self.regulationSid = regulationSid
            self.isoCountry = isoCountry
            self.endUserType = endUserType
            self.numberType = numberType
            self.isTest = isTest
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateClone: Hashable, Sendable, Form.Coded {
        @Named("TargetAccountSid")
        public var targetAccountSid: String
        @Named("MoveToDraft")
        public var moveToDraft: Bool?
        @Named("FriendlyName")
        public var friendlyName: String?

        public init(targetAccountSid: String, moveToDraft: Bool? = nil, friendlyName: String? = nil) {
            self.targetAccountSid = targetAccountSid
            self.moveToDraft = moveToDraft
            self.friendlyName = friendlyName
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceItems: Hashable, Sendable, Form.Coded {
        @Named("FromBundleSid")
        public var fromBundleSid: String

        public init(fromBundleSid: String) {
            self.fromBundleSid = fromBundleSid
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("Status")
        public var status: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update.Status?
        @Named("StatusCallback")
        public var statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Email")
        public var email: String?

        public init(
            status: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update.Status? = nil,
            statusCallback: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            friendlyName: String? = nil,
            email: String? = nil
        ) {
            self.status = status
            self.statusCallback = statusCallback
            self.friendlyName = friendlyName
            self.email = email
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles {
    public enum Reply {}
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var results: [Twilio.Numbers.V2RegulatoryComplianceBundle]?
        public var meta: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Reply.List.Meta?

        public init(results: [Twilio.Numbers.V2RegulatoryComplianceBundle]? = nil, meta: TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Reply.List.Meta? = nil) {
            self.results = results
            self.meta = meta
        }
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.EndUserType {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortBy {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery.SortDirection {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case pendingReview = "pending-review"
        case inReview = "in-review"
        case twilioRejected = "twilio-rejected"
        case twilioApproved = "twilio-approved"
        case provisionallyApproved = "provisionally-approved"
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery {
    public enum EndUserType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case business
        case individual
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery {
    public enum SortBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case validUntil = "valid-until"
        case dateUpdated = "date-updated"
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.ListQuery {
    public enum SortDirection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc = "ASC"
        case desc = "DESC"
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Reply.List {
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

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create.EndUserType {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Create {
    public enum EndUserType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case individual
        case business
    }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update.Status {
    public var description: String { rawValue }
}

extension TwilioNumbersContracts.API.V2.RegulatoryCompliance.Bundles.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case pendingReview = "pending-review"
        case inReview = "in-review"
        case twilioRejected = "twilio-rejected"
        case twilioApproved = "twilio-approved"
        case provisionallyApproved = "provisionally-approved"
    }
}
