import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Twilio_API_Accounts_Types

extension TwilioAccountsContracts.API.V1.ComplianceSignals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Check: Check.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Request.Create) async throws(Twilio.Accounts.Failure) -> Twilio.Accounts.ComplianceSignalsCheck
        }
    }
}

extension TwilioAccountsContracts.API.V1.ComplianceSignals.Check: HTTP.Interface {}

extension TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/ComplianceSignals/Check"
        HTTP.Body.json(TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Request.Create.self)
    }
}

extension TwilioAccountsContracts.API.V1.ComplianceSignals.Check {
    public enum Request {}
}

extension TwilioAccountsContracts.API.V1.ComplianceSignals.Check.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var signals: [String]
        public var to: String
        @Named("countryIsoCode")
        public var countryIsoCode: String
        public var body: String?
        @Named("useCase")
        public var useCase: String?
        public var channel: String?
        @Named("zipCode")
        public var zipCode: String?
        @Named("sendAt")
        public var sendAt: String?

        public init(signals: [String], to: String, countryIsoCode: String, body: String? = nil, useCase: String? = nil, channel: String? = nil, zipCode: String? = nil, sendAt: String? = nil) {
            self.signals = signals
            self.to = to
            self.countryIsoCode = countryIsoCode
            self.body = body
            self.useCase = useCase
            self.channel = channel
            self.zipCode = zipCode
            self.sendAt = sendAt
        }
    }
}
