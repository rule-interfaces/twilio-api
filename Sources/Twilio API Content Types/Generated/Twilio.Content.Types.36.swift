public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarouselAction: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Content.CarouselAction.TypeValue
        public var title: String
        public var url: String?
        public var phone: String?
        public var id: String?

        public init(type: Twilio.Content.CarouselAction.TypeValue, title: String, url: String? = nil, phone: String? = nil, id: String? = nil) {
            self.type = type
            self.title = title
            self.url = url
            self.phone = phone
            self.id = id
        }
    }
}

extension Twilio.Content.CarouselAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "PHONE_NUMBER": .phoneNumber
            case "QUICK_REPLY": .quickReply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .phoneNumber: "PHONE_NUMBER"
        case .quickReply: "QUICK_REPLY"
        case .other(let value): value
        }
    }
}

extension Twilio.Content.CarouselAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case phoneNumber
        case quickReply
        case other(String)
    }
}
