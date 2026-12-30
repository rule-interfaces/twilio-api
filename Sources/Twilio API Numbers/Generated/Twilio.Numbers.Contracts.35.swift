import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Numbers_Types

extension TwilioNumbersContracts.API.V2.ShortCodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            func list(_ query: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.ListQuery) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.ShortCodeApplicationResponsePage
            func create(_ request: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.CreateShortCodeApplicationResponse
            func get(sid: String) async throws(Twilio.Numbers.Failure) -> Twilio.Numbers.ShortCodeApplication
        }
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications: HTTP.Interface {}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ShortCodes/Applications"
        HTTP.Query.form(TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.ListQuery.self)
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/ShortCodes/Applications"
        HTTP.Body.json(TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.self)
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/ShortCodes/Applications"
        \.sid
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications {
    public enum Request {}
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("AccountSid")
        public var accountSid: String?
        @Named("IsoCountry")
        public var isoCountry: String?
        @Named("Status")
        public var status: String?
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Sid")
        public var sid: String?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?

        public init(accountSid: String? = nil, isoCountry: String? = nil, status: String? = nil, friendlyName: String? = nil, sid: String? = nil, pageSize: Int64? = nil, page: Int64? = nil) {
            self.accountSid = accountSid
            self.isoCountry = isoCountry
            self.status = status
            self.friendlyName = friendlyName
            self.sid = sid
            self.pageSize = pageSize
            self.page = page
        }
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String
        public var isoCountry: String
        public var businessInformation: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.BusinessInformation
        public var setup: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.Setup

        public init(
            friendlyName: String,
            isoCountry: String,
            businessInformation: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.BusinessInformation,
            setup: TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create.Setup
        ) {
            self.friendlyName = friendlyName
            self.isoCountry = isoCountry
            self.businessInformation = businessInformation
            self.setup = setup
        }
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessInformation: Hashable, Sendable, JSON.Coded {
        public var customerFacingProfile: String

        public init(customerFacingProfile: String) {
            self.customerFacingProfile = customerFacingProfile
        }
    }
}

extension TwilioNumbersContracts.API.V2.ShortCodes.Applications.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Setup: Hashable, Sendable, JSON.Coded {
        public var chargesApply: Bool

        public init(chargesApply: Bool) {
            self.chargesApply = chargesApply
        }
    }
}
