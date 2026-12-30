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
public import Twilio_API_Studio_Types

extension TwilioStudioContracts.API.V2.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: TwilioStudioContracts.API.V2.Flows.Validate.Request.Create) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowValidate
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Validate: HTTP.Interface {}

extension TwilioStudioContracts.API.V2.Flows.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Flows/Validate"
        HTTP.Body.form(TwilioStudioContracts.API.V2.Flows.Validate.Request.Create.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.Validate {
    public enum Request {}
}

extension TwilioStudioContracts.API.V2.Flows.Validate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String
        @Named("Status")
        public var status: TwilioStudioContracts.API.V2.Flows.Validate.Request.Create.Status
        @Named("Definition")
        public var definition: [String: String]
        @Named("CommitMessage")
        public var commitMessage: String?

        public init(friendlyName: String, status: TwilioStudioContracts.API.V2.Flows.Validate.Request.Create.Status, definition: [String: String], commitMessage: String? = nil) {
            self.friendlyName = friendlyName
            self.status = status
            self.definition = definition
            self.commitMessage = commitMessage
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.Validate.Request.Create.Status {
    public var description: String { rawValue }
}

extension TwilioStudioContracts.API.V2.Flows.Validate.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case draft
        case published
    }
}
