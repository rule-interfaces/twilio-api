public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Twilio_API_Messaging_Types

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vettings: Vettings.Interface, Sendable {
        public protocol Interface {
            func list(
                brandRegistrationSid: String,
                _ query: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery
            ) async throws(Twilio.Messaging.Failure) -> TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Reply.List
            func create(
                brandRegistrationSid: String,
                _ request: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create
            ) async throws(Twilio.Messaging.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Twilio.Messaging.V1BrandRegistrationsBrandVetting>
            func get(brandRegistrationSid: String, brandVettingSid: String) async throws(Twilio.Messaging.Failure) -> Twilio.Messaging.V1BrandRegistrationsBrandVetting
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings: HTTP.Interface {}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/a2p/BrandRegistrations"
        \.brandRegistrationSid
        "Vettings"
        HTTP.Query.form(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery.self)
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/a2p/BrandRegistrations"
        \.brandRegistrationSid
        "Vettings"
        HTTP.Body.form(TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Twilio.Messaging.V1BrandRegistrationsBrandVetting.Codec>>, Twilio.Messaging.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Twilio.Messaging.V1BrandRegistrationsBrandVetting.coder)), or: Twilio.Messaging.Failure.refusal)
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/a2p/BrandRegistrations"
        \.brandRegistrationSid
        "Vettings"
        \.brandVettingSid
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings {
    public enum Request {}
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("VettingProvider")
        public var vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery.VettingProvider?

        public init(vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery.VettingProvider? = nil) {
            self.vettingProvider = vettingProvider
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("VettingProvider")
        public var vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create.VettingProvider
        @Named("VettingId")
        public var vettingId: String?

        public init(vettingProvider: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create.VettingProvider, vettingId: String? = nil) {
            self.vettingProvider = vettingProvider
            self.vettingId = vettingId
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings {
    public enum Reply {}
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Twilio.Messaging.V1BrandRegistrationsBrandVetting]?
        public var meta: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Reply.List.Meta?

        public init(data: [Twilio.Messaging.V1BrandRegistrationsBrandVetting]? = nil, meta: TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Reply.List.Meta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery.VettingProvider {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.ListQuery {
    public enum VettingProvider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case campaignVerify = "campaign-verify"
        case aegis
    }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Reply.List {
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

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create.VettingProvider {
    public var description: String { rawValue }
}

extension TwilioMessagingContracts.API.V1.A2p.BrandRegistrations.Vettings.Request.Create {
    public enum VettingProvider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case campaignVerify = "campaign-verify"
        case aegis
    }
}
