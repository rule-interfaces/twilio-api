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
public import Twilio_API_Voice_Types

extension TwilioVoiceContracts.API.V1.DialingPermissions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkCountryUpdates: BulkCountryUpdates.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Request.Create
            ) async throws(Twilio.Voice.Failure) -> Twilio.Voice.DialingPermissionsCountryBulkUpdate
        }
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates: HTTP.Interface {}

extension TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/DialingPermissions/BulkCountryUpdates"
        HTTP.Body.form(TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Request.Create.self)
    }
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates {
    public enum Request {}
}

extension TwilioVoiceContracts.API.V1.DialingPermissions.BulkCountryUpdates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("UpdateRequest")
        public var updateRequest: String

        public init(updateRequest: String) {
            self.updateRequest = updateRequest
        }
    }
}
