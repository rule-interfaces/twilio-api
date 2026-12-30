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
public import Twilio_API_Trunking_Types

extension TwilioTrunkingContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trunks: Trunks.Interface, Sendable {
        public protocol Interface {
            var credentialLists: TwilioTrunkingContracts.API.V1.Trunks.CredentialLists { get }
            var ipAccessControlLists: TwilioTrunkingContracts.API.V1.Trunks.IpAccessControlLists { get }
            var originationUrls: TwilioTrunkingContracts.API.V1.Trunks.OriginationUrls { get }
            var phoneNumbers: TwilioTrunkingContracts.API.V1.Trunks.PhoneNumbers { get }
            var recording: TwilioTrunkingContracts.API.V1.Trunks.Recording { get }
            func list(_ query: TwilioTrunkingContracts.API.V1.Trunks.Request.ListQuery) async throws(Twilio.Trunking.Failure) -> TwilioTrunkingContracts.API.V1.Trunks.Reply.List
            func create(_ request: TwilioTrunkingContracts.API.V1.Trunks.Request.Create) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.Trunk
            func get(trunkSid: String) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.Trunk
            func update(trunkSid: String, _ request: TwilioTrunkingContracts.API.V1.Trunks.Request.Update) async throws(Twilio.Trunking.Failure) -> Twilio.Trunking.Trunk
            func delete(trunkSid: String) async throws(Twilio.Trunking.Failure)
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks: HTTP.Interface {}

extension TwilioTrunkingContracts.API.V1.Trunks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        HTTP.Query.form(TwilioTrunkingContracts.API.V1.Trunks.Request.ListQuery.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Trunks"
        HTTP.Body.form(TwilioTrunkingContracts.API.V1.Trunks.Request.Create.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Trunks"
        \.trunkSid
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Trunks"
        \.trunkSid
        HTTP.Body.form(TwilioTrunkingContracts.API.V1.Trunks.Request.Update.self)
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/Trunks"
        \.trunkSid
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks {
    public enum Request {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request {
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

extension TwilioTrunkingContracts.API.V1.Trunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("DomainName")
        public var domainName: String?
        @Named("DisasterRecoveryUrl")
        public var disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("DisasterRecoveryMethod")
        public var disasterRecoveryMethod: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.DisasterRecoveryMethod?
        @Named("TransferMode")
        public var transferMode: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferMode?
        @Named("Secure")
        public var secure: Bool?
        @Named("CnamLookupEnabled")
        public var cnamLookupEnabled: Bool?
        @Named("TransferCallerId")
        public var transferCallerId: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferCallerId?

        public init(
            friendlyName: String? = nil,
            domainName: String? = nil,
            disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            disasterRecoveryMethod: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.DisasterRecoveryMethod? = nil,
            transferMode: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferMode? = nil,
            secure: Bool? = nil,
            cnamLookupEnabled: Bool? = nil,
            transferCallerId: TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferCallerId? = nil
        ) {
            self.friendlyName = friendlyName
            self.domainName = domainName
            self.disasterRecoveryUrl = disasterRecoveryUrl
            self.disasterRecoveryMethod = disasterRecoveryMethod
            self.transferMode = transferMode
            self.secure = secure
            self.cnamLookupEnabled = cnamLookupEnabled
            self.transferCallerId = transferCallerId
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("DomainName")
        public var domainName: String?
        @Named("DisasterRecoveryUrl")
        public var disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("DisasterRecoveryMethod")
        public var disasterRecoveryMethod: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.DisasterRecoveryMethod?
        @Named("TransferMode")
        public var transferMode: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferMode?
        @Named("Secure")
        public var secure: Bool?
        @Named("CnamLookupEnabled")
        public var cnamLookupEnabled: Bool?
        @Named("TransferCallerId")
        public var transferCallerId: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferCallerId?

        public init(
            friendlyName: String? = nil,
            domainName: String? = nil,
            disasterRecoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            disasterRecoveryMethod: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.DisasterRecoveryMethod? = nil,
            transferMode: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferMode? = nil,
            secure: Bool? = nil,
            cnamLookupEnabled: Bool? = nil,
            transferCallerId: TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferCallerId? = nil
        ) {
            self.friendlyName = friendlyName
            self.domainName = domainName
            self.disasterRecoveryUrl = disasterRecoveryUrl
            self.disasterRecoveryMethod = disasterRecoveryMethod
            self.transferMode = transferMode
            self.secure = secure
            self.cnamLookupEnabled = cnamLookupEnabled
            self.transferCallerId = transferCallerId
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks {
    public enum Reply {}
}

extension TwilioTrunkingContracts.API.V1.Trunks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var trunks: [Twilio.Trunking.Trunk]?
        public var meta: TwilioTrunkingContracts.API.V1.Trunks.Reply.List.Meta?

        public init(trunks: [Twilio.Trunking.Trunk]? = nil, meta: TwilioTrunkingContracts.API.V1.Trunks.Reply.List.Meta? = nil) {
            self.trunks = trunks
            self.meta = meta
        }
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Reply.List {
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

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Create.DisasterRecoveryMethod {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferMode {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Create.TransferCallerId {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Create {
    public enum DisasterRecoveryMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Create {
    public enum TransferMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disableAll = "disable-all"
        case enableAll = "enable-all"
        case sipOnly = "sip-only"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Create {
    public enum TransferCallerId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fromTransferee = "from-transferee"
        case fromTransferor = "from-transferor"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Update.DisasterRecoveryMethod {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferMode {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Update.TransferCallerId {
    public var description: String { rawValue }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Update {
    public enum DisasterRecoveryMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case get = "GET"
        case post = "POST"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Update {
    public enum TransferMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case disableAll = "disable-all"
        case enableAll = "enable-all"
        case sipOnly = "sip-only"
    }
}

extension TwilioTrunkingContracts.API.V1.Trunks.Request.Update {
    public enum TransferCallerId: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fromTransferee = "from-transferee"
        case fromTransferor = "from-transferor"
    }
}
