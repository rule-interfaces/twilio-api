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
public import Twilio_API_Marketplace_Types

extension TwilioMarketplaceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Listings: Listings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Twilio.Marketplace.Failure) -> TwilioMarketplaceContracts.API.V1.Listings.Reply.Get
            func create(_ request: TwilioMarketplaceContracts.API.V1.Listings.Request.Create) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ModuleDataManagement
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.Listings: HTTP.Interface {}

extension TwilioMarketplaceContracts.API.V1.Listings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Listings"
    }
}

extension TwilioMarketplaceContracts.API.V1.Listings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Listings"
        HTTP.Body.form(TwilioMarketplaceContracts.API.V1.Listings.Request.Create.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.Listings {
    public enum Request {}
}

extension TwilioMarketplaceContracts.API.V1.Listings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("ModuleInfo")
        public var moduleInfo: String?
        @Named("Configuration")
        public var configuration: String?

        public init(moduleInfo: String? = nil, configuration: String? = nil) {
            self.moduleInfo = moduleInfo
            self.configuration = configuration
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.Listings {
    public enum Reply {}
}

extension TwilioMarketplaceContracts.API.V1.Listings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var listings: [JSON]?

        public init(listings: [JSON]? = nil) {
            self.listings = listings
        }
    }
}
