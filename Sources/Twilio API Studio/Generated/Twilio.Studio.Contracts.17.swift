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
    public struct TestUsers: TestUsers.Interface, Sendable {
        public protocol Interface {
            func get(flowSid: String) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowTestUser
            func update(flowSid: String, _ request: TwilioStudioContracts.API.V2.Flows.TestUsers.Request.Update) async throws(Twilio.Studio.Failure) -> Twilio.Studio.V2FlowTestUser
        }
    }
}

extension TwilioStudioContracts.API.V2.Flows.TestUsers: HTTP.Interface {}

extension TwilioStudioContracts.API.V2.Flows.TestUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/Flows"
        \.flowSid
        "TestUsers"
    }
}

extension TwilioStudioContracts.API.V2.Flows.TestUsers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/Flows"
        \.flowSid
        "TestUsers"
        HTTP.Body.form(TwilioStudioContracts.API.V2.Flows.TestUsers.Request.Update.self)
    }
}

extension TwilioStudioContracts.API.V2.Flows.TestUsers {
    public enum Request {}
}

extension TwilioStudioContracts.API.V2.Flows.TestUsers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("TestUsers")
        public var testUsers: [String]

        public init(testUsers: [String]) {
            self.testUsers = testUsers
        }
    }
}
