import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardAction: Hashable, Sendable, JSON.Coded {
        public var type: Twilio.Content.CardAction.TypeValue
        public var title: String?
        public var url: String?
        public var phone: String?
        public var id: String?
        public var code: String?
        public var webviewSize: Twilio.Content.CardAction.WebviewSize?
        public var digitableLine: String?
        public var latitude: String?
        public var longitude: String?
        public var label: String?
        @Named("startTime")
        public var startTime: String?
        @Named("endTime")
        public var endTime: String?
        @Named("eventTitle")
        public var eventTitle: String?
        @Named("eventDescription")
        public var eventDescription: String?
        @Named("fallbackURL")
        public var fallbackUrl: String?

        public init(
            type: Twilio.Content.CardAction.TypeValue,
            title: String? = nil,
            url: String? = nil,
            phone: String? = nil,
            id: String? = nil,
            code: String? = nil,
            webviewSize: Twilio.Content.CardAction.WebviewSize? = nil,
            digitableLine: String? = nil,
            latitude: String? = nil,
            longitude: String? = nil,
            label: String? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            eventTitle: String? = nil,
            eventDescription: String? = nil,
            fallbackUrl: String? = nil
        ) {
            self.type = type
            self.title = title
            self.url = url
            self.phone = phone
            self.id = id
            self.code = code
            self.webviewSize = webviewSize
            self.digitableLine = digitableLine
            self.latitude = latitude
            self.longitude = longitude
            self.label = label
            self.startTime = startTime
            self.endTime = endTime
            self.eventTitle = eventTitle
            self.eventDescription = eventDescription
            self.fallbackUrl = fallbackUrl
        }
    }
}

extension Twilio.Content.CardAction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "URL": .url
            case "PHONE_NUMBER": .phoneNumber
            case "QUICK_REPLY": .quickReply
            case "COPY_CODE": .copyCode
            case "VOICE_CALL": .voiceCall
            case "PIX": .pix
            case "BOLETO": .boleto
            case "PAYMENT_LINK": .paymentLink
            case "REQUEST_LOCATION": .requestLocation
            case "VIEW_LOCATION": .viewLocation
            case "CALENDAR_EVENT": .calendarEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "URL"
        case .phoneNumber: "PHONE_NUMBER"
        case .quickReply: "QUICK_REPLY"
        case .copyCode: "COPY_CODE"
        case .voiceCall: "VOICE_CALL"
        case .pix: "PIX"
        case .boleto: "BOLETO"
        case .paymentLink: "PAYMENT_LINK"
        case .requestLocation: "REQUEST_LOCATION"
        case .viewLocation: "VIEW_LOCATION"
        case .calendarEvent: "CALENDAR_EVENT"
        case .other(let value): value
        }
    }
}

extension Twilio.Content.CardAction.WebviewSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TALL": .tall
            case "FULL": .full
            case "HALF": .half
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tall: "TALL"
        case .full: "FULL"
        case .half: "HALF"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Twilio.Content.CardAction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case phoneNumber
        case quickReply
        case copyCode
        case voiceCall
        case pix
        case boleto
        case paymentLink
        case requestLocation
        case viewLocation
        case calendarEvent
        case other(String)
    }
}

extension Twilio.Content.CardAction {
    public enum WebviewSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tall
        case full
        case half
        case none
        case other(String)
    }
}
