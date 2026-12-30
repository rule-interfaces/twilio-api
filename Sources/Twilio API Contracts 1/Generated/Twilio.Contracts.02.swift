public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Addresses: Addresses.Interface, Sendable {
        public protocol Interface {
            var dependentPhoneNumbers: TwilioContracts1.Accounts.Addresses.DependentPhoneNumbers { get }
            func get(accountSid: String, addressSid: String) async throws(Twilio.Failure) -> Twilio.Address
            func update(accountSid: String, addressSid: String, _ request: TwilioContracts1.Accounts.Addresses.Request.Update) async throws(Twilio.Failure) -> Twilio.Address
            func delete(accountSid: String, addressSid: String) async throws(Twilio.Failure)
            func list(accountSid: String, _ query: TwilioContracts1.Accounts.Addresses.Request.ListQuery) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.Addresses.Reply.List
            func create(accountSid: String, _ request: TwilioContracts1.Accounts.Addresses.Request.Create) async throws(Twilio.Failure) -> Twilio.Address
        }
    }
}

extension TwilioContracts1.Accounts.Addresses: HTTP.Interface {}

extension TwilioContracts1.Accounts.Addresses.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Addresses.json"
        HTTP.Query.form(TwilioContracts1.Accounts.Addresses.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.Addresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Addresses.json"
        HTTP.Body.form(TwilioContracts1.Accounts.Addresses.Request.Create.self)
    }
}

extension TwilioContracts1.Accounts.Addresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "Addresses"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Addresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2010-04-01/Accounts"
        \.accountSid
        "Addresses"
        HTTP.Segment.Value<String>(ending: ".json")
        HTTP.Body.form(TwilioContracts1.Accounts.Addresses.Request.Update.self)
    }
}

extension TwilioContracts1.Accounts.Addresses.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "2010-04-01/Accounts"
        \.accountSid
        "Addresses"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.Addresses {
    public enum Request {}
}

extension TwilioContracts1.Accounts.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("CustomerName")
        public var customerName: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("EmergencyEnabled")
        public var emergencyEnabled: Bool?
        @Named("IsoCountry")
        public var isoCountry: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            customerName: String? = nil,
            friendlyName: String? = nil,
            emergencyEnabled: Bool? = nil,
            isoCountry: String? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.customerName = customerName
            self.friendlyName = friendlyName
            self.emergencyEnabled = emergencyEnabled
            self.isoCountry = isoCountry
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("CustomerName")
        public var customerName: String
        @Named("Street")
        public var street: String
        @Named("City")
        public var city: String
        @Named("Region")
        public var region: String
        @Named("PostalCode")
        public var postalCode: String
        @Named("IsoCountry")
        public var isoCountry: String
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("EmergencyEnabled")
        public var emergencyEnabled: Bool?
        @Named("AutoCorrectAddress")
        public var autoCorrectAddress: Bool?
        @Named("StreetSecondary")
        public var streetSecondary: String?

        public init(
            customerName: String,
            street: String,
            city: String,
            region: String,
            postalCode: String,
            isoCountry: String,
            friendlyName: String? = nil,
            emergencyEnabled: Bool? = nil,
            autoCorrectAddress: Bool? = nil,
            streetSecondary: String? = nil
        ) {
            self.customerName = customerName
            self.street = street
            self.city = city
            self.region = region
            self.postalCode = postalCode
            self.isoCountry = isoCountry
            self.friendlyName = friendlyName
            self.emergencyEnabled = emergencyEnabled
            self.autoCorrectAddress = autoCorrectAddress
            self.streetSecondary = streetSecondary
        }
    }
}

extension TwilioContracts1.Accounts.Addresses.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("CustomerName")
        public var customerName: String?
        @Named("Street")
        public var street: String?
        @Named("City")
        public var city: String?
        @Named("Region")
        public var region: String?
        @Named("PostalCode")
        public var postalCode: String?
        @Named("EmergencyEnabled")
        public var emergencyEnabled: Bool?
        @Named("AutoCorrectAddress")
        public var autoCorrectAddress: Bool?
        @Named("StreetSecondary")
        public var streetSecondary: String?

        public init(
            friendlyName: String? = nil,
            customerName: String? = nil,
            street: String? = nil,
            city: String? = nil,
            region: String? = nil,
            postalCode: String? = nil,
            emergencyEnabled: Bool? = nil,
            autoCorrectAddress: Bool? = nil,
            streetSecondary: String? = nil
        ) {
            self.friendlyName = friendlyName
            self.customerName = customerName
            self.street = street
            self.city = city
            self.region = region
            self.postalCode = postalCode
            self.emergencyEnabled = emergencyEnabled
            self.autoCorrectAddress = autoCorrectAddress
            self.streetSecondary = streetSecondary
        }
    }
}

extension TwilioContracts1.Accounts.Addresses {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.Addresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var end: Int64?
        public var firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var page: Int64?
        public var pageSize: Int64?
        public var previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var start: Int64?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var addresses: [Twilio.Address]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            addresses: [Twilio.Address]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.addresses = addresses
        }
    }
}
