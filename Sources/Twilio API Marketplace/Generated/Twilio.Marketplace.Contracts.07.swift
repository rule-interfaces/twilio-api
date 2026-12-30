import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Twilio_API_Marketplace_Types

extension TwilioMarketplaceContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Listing: Listing.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ModuleDataManagement
            func update(sid: String, _ request: TwilioMarketplaceContracts.API.V1.Listing.Request.Update) async throws(Twilio.Marketplace.Failure) -> Twilio.Marketplace.ModuleDataManagement
        }
    }
}

extension TwilioMarketplaceContracts.API.V1.Listing: HTTP.Interface {}

extension TwilioMarketplaceContracts.API.V1.Listing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Listing"
        \.sid
    }
}

extension TwilioMarketplaceContracts.API.V1.Listing.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Listing"
        \.sid
        HTTP.Body.form(TwilioMarketplaceContracts.API.V1.Listing.Request.Update.self)
    }
}

extension TwilioMarketplaceContracts.API.V1.Listing {
    public enum Request {}
}

extension TwilioMarketplaceContracts.API.V1.Listing.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("ModuleInfo")
        public var moduleInfo: String?
        @Named("Description")
        public var description: String?
        @Named("Documentation")
        public var documentation: String?
        @Named("Policies")
        public var policies: String?
        @Named("Support")
        public var support: String?
        @Named("Configuration")
        public var configuration: String?
        @Named("Pricing")
        public var pricing: String?

        public init(
            moduleInfo: String? = nil,
            description: String? = nil,
            documentation: String? = nil,
            policies: String? = nil,
            support: String? = nil,
            configuration: String? = nil,
            pricing: String? = nil
        ) {
            self.moduleInfo = moduleInfo
            self.description = description
            self.documentation = documentation
            self.policies = policies
            self.support = support
            self.configuration = configuration
            self.pricing = pricing
        }
    }
}
