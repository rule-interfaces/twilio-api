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
public import Twilio_API_Insights_Types

extension TwilioInsightsContracts.API.V1.Voice {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(_ query: TwilioInsightsContracts.API.V1.Voice.Settings.Request.GetQuery) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1AccountSettings
            func update(_ request: TwilioInsightsContracts.API.V1.Voice.Settings.Request.Update) async throws(Twilio.Insights.Failure) -> Twilio.Insights.V1AccountSettings
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Settings: HTTP.Interface {}

extension TwilioInsightsContracts.API.V1.Voice.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Voice/Settings"
        HTTP.Query.form(TwilioInsightsContracts.API.V1.Voice.Settings.Request.GetQuery.self)
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Voice/Settings"
        HTTP.Body.form(TwilioInsightsContracts.API.V1.Voice.Settings.Request.Update.self)
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Settings {
    public enum Request {}
}

extension TwilioInsightsContracts.API.V1.Voice.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("SubaccountSid")
        public var subaccountSid: String?

        public init(subaccountSid: String? = nil) {
            self.subaccountSid = subaccountSid
        }
    }
}

extension TwilioInsightsContracts.API.V1.Voice.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("AdvancedFeatures")
        public var advancedFeatures: Bool?
        @Named("VoiceTrace")
        public var voiceTrace: Bool?
        @Named("SubaccountSid")
        public var subaccountSid: String?

        public init(advancedFeatures: Bool? = nil, voiceTrace: Bool? = nil, subaccountSid: String? = nil) {
            self.advancedFeatures = advancedFeatures
            self.voiceTrace = voiceTrace
            self.subaccountSid = subaccountSid
        }
    }
}
