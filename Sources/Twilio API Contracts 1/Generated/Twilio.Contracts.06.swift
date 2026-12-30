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
public import Twilio
public import Twilio_API_Types

extension TwilioContracts1.Accounts.AvailablePhoneNumbers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MachineToMachine: MachineToMachine.Interface, Sendable {
        public protocol Interface {
            func list(
                accountSid: String,
                countryCode: String,
                _ query: TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Request.ListQuery
            ) async throws(Twilio.Failure) -> TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Reply.List
        }
    }
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine: HTTP.Interface {}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2010-04-01/Accounts"
        \.accountSid
        "AvailablePhoneNumbers"
        \.countryCode
        "MachineToMachine.json"
        HTTP.Query.form(TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Request.ListQuery.self)
    }
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine {
    public enum Request {}
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("AreaCode")
        public var areaCode: Int64?
        @Named("Contains")
        public var contains: String?
        @Named("SmsEnabled")
        public var smsEnabled: Bool?
        @Named("MmsEnabled")
        public var mmsEnabled: Bool?
        @Named("VoiceEnabled")
        public var voiceEnabled: Bool?
        @Named("ExcludeAllAddressRequired")
        public var excludeAllAddressRequired: Bool?
        @Named("ExcludeLocalAddressRequired")
        public var excludeLocalAddressRequired: Bool?
        @Named("ExcludeForeignAddressRequired")
        public var excludeForeignAddressRequired: Bool?
        @Named("Beta")
        public var beta: Bool?
        @Named("NearNumber")
        public var nearNumber: String?
        @Named("NearLatLong")
        public var nearLatLong: String?
        @Named("Distance")
        public var distance: Int64?
        @Named("InPostalCode")
        public var inPostalCode: String?
        @Named("InRegion")
        public var inRegion: String?
        @Named("InRateCenter")
        public var inRateCenter: String?
        @Named("InLata")
        public var inLata: String?
        @Named("InLocality")
        public var inLocality: String?
        @Named("FaxEnabled")
        public var faxEnabled: Bool?
        @Named("PageSize")
        public var pageSize: Int64?
        @Named("Page")
        public var page: Int64?
        @Named("PageToken")
        public var pageToken: String?

        public init(
            areaCode: Int64? = nil,
            contains: String? = nil,
            smsEnabled: Bool? = nil,
            mmsEnabled: Bool? = nil,
            voiceEnabled: Bool? = nil,
            excludeAllAddressRequired: Bool? = nil,
            excludeLocalAddressRequired: Bool? = nil,
            excludeForeignAddressRequired: Bool? = nil,
            beta: Bool? = nil,
            nearNumber: String? = nil,
            nearLatLong: String? = nil,
            distance: Int64? = nil,
            inPostalCode: String? = nil,
            inRegion: String? = nil,
            inRateCenter: String? = nil,
            inLata: String? = nil,
            inLocality: String? = nil,
            faxEnabled: Bool? = nil,
            pageSize: Int64? = nil,
            page: Int64? = nil,
            pageToken: String? = nil
        ) {
            self.areaCode = areaCode
            self.contains = contains
            self.smsEnabled = smsEnabled
            self.mmsEnabled = mmsEnabled
            self.voiceEnabled = voiceEnabled
            self.excludeAllAddressRequired = excludeAllAddressRequired
            self.excludeLocalAddressRequired = excludeLocalAddressRequired
            self.excludeForeignAddressRequired = excludeForeignAddressRequired
            self.beta = beta
            self.nearNumber = nearNumber
            self.nearLatLong = nearLatLong
            self.distance = distance
            self.inPostalCode = inPostalCode
            self.inRegion = inRegion
            self.inRateCenter = inRateCenter
            self.inLata = inLata
            self.inLocality = inLocality
            self.faxEnabled = faxEnabled
            self.pageSize = pageSize
            self.page = page
            self.pageToken = pageToken
        }
    }
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine {
    public enum Reply {}
}

extension TwilioContracts1.Accounts.AvailablePhoneNumbers.MachineToMachine.Reply {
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
        public var availablePhoneNumbers: [Twilio.AvailablePhoneNumberMachineToMachine]?

        public init(
            end: Int64? = nil,
            firstPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            nextPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            previousPageUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            start: Int64? = nil,
            uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            availablePhoneNumbers: [Twilio.AvailablePhoneNumberMachineToMachine]? = nil
        ) {
            self.end = end
            self.firstPageUri = firstPageUri
            self.nextPageUri = nextPageUri
            self.page = page
            self.pageSize = pageSize
            self.previousPageUri = previousPageUri
            self.start = start
            self.uri = uri
            self.availablePhoneNumbers = availablePhoneNumbers
        }
    }
}
