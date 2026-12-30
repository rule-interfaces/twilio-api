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
    public struct AvailablePhoneNumbers: AvailablePhoneNumbers.Interface, Sendable {
        public protocol Interface {
            var local: TwilioContracts1.Accounts.AvailablePhoneNumbers.Local { get }
            var machineToMachine: TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine { get }
            var mobile: TwilioContracts1.Accounts.AvailablePhoneNumbers.Mobile { get }
            var national: TwilioContracts1.Accounts.AvailablePhoneNumbers.National { get }
            var sharedCost: TwilioContracts1.Accounts.AvailablePhoneNumbers.SharedCost { get }
            var tollFree: TwilioContracts1.Accounts.AvailablePhoneNumbers.TollFree { get }
            var voip: TwilioContracts1.Accounts.AvailablePhoneNumbers.Voip { get }
            func get(accountSid: String, countryCode: String) async throws(Twilio.Failure) -> Twilio.AvailablePhoneNumberCountry
            func list(
                accountSid: String,
                _ query: TwilioContracts1.Accounts.AvailablePhoneNumbers.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.AvailablePhoneNumbers.Reply.List
        }
    }
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers: HTTP.Interface {}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "AvailablePhoneNumbers.json"
        HTTP.Query.form(TwilioContracts1.Accounts.AvailablePhoneNumbers.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "AvailablePhoneNumbers"
        HTTP.Segment.Value<String>(ending: ".json")
    }
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers {
    public enum Request {}
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.Request {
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

extension TwilioContracts1.Accounts.AvailablePhoneNumbers {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var countries: [Twilio.AvailablePhoneNumberCountry]?
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(countries: [Twilio.AvailablePhoneNumberCountry]? = nil, uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.countries = countries
            self.uri = uri
        }
    }
}
