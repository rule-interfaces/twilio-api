public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallToActionAction: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Content.CallToActionAction.TypeValue
        public var title: String?
        public var url: String?
        public var phone: String?
        public var code: String?
        public var id: String?

        public init(type: Twilio.Content.CallToActionAction.TypeValue, title: String? = nil, url: String? = nil, phone: String? = nil, code: String? = nil, id: String? = nil) {
            self.type = type
            self.title = title
            self.url = url
            self.phone = phone
            self.code = code
            self.id = id
        }
    }
}

extension Twilio.Content.CallToActionAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "PHONE_NUMBER": .phoneNumber
            case "COPY_CODE": .copyCode
            case "VOICE_CALL": .voiceCall
            case "VOICE_CALL_REQUEST": .voiceCallRequest
            case "REQUEST_CONTACT_INFO": .requestContactInfo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .phoneNumber: "PHONE_NUMBER"
        case .copyCode: "COPY_CODE"
        case .voiceCall: "VOICE_CALL"
        case .voiceCallRequest: "VOICE_CALL_REQUEST"
        case .requestContactInfo: "REQUEST_CONTACT_INFO"
        case .other(let value): value
        }
    }
}

extension Twilio.Content.CallToActionAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case phoneNumber
        case copyCode
        case voiceCall
        case voiceCallRequest
        case requestContactInfo
        case other(String)
    }
}
