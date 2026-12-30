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
public import Twilio_API_Frontline_Types

extension TwilioFrontlineContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func get(sid: String) async throws(Twilio.Frontline.Failure) -> Twilio.Frontline.User
            func update(sid: String, _ request: TwilioFrontlineContracts.API.V1.Users.Request.Update) async throws(Twilio.Frontline.Failure) -> Twilio.Frontline.User
        }
    }
}

extension TwilioFrontlineContracts.API.V1.Users: HTTP.Interface {}

extension TwilioFrontlineContracts.API.V1.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/Users"
        \.sid
    }
}

extension TwilioFrontlineContracts.API.V1.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/Users"
        \.sid
        HTTP.Body.form(TwilioFrontlineContracts.API.V1.Users.Request.Update.self)
    }
}

extension TwilioFrontlineContracts.API.V1.Users {
    public enum Request {}
}

extension TwilioFrontlineContracts.API.V1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        @Named("FriendlyName")
        public var friendlyName: String?
        @Named("Avatar")
        public var avatar: String?
        @Named("State")
        public var state: TwilioFrontlineContracts.API.V1.Users.Request.Update.State?
        @Named("IsAvailable")
        public var isAvailable: Bool?

        public init(friendlyName: String? = nil, avatar: String? = nil, state: TwilioFrontlineContracts.API.V1.Users.Request.Update.State? = nil, isAvailable: Bool? = nil) {
            self.friendlyName = friendlyName
            self.avatar = avatar
            self.state = state
            self.isAvailable = isAvailable
        }
    }
}

extension TwilioFrontlineContracts.API.V1.Users.Request.Update.State {
    public var description: String { rawValue }
}

extension TwilioFrontlineContracts.API.V1.Users.Request.Update {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case deactivated
    }
}
