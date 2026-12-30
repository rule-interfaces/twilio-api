import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimUser: Hashable, Sendable, JSON.Coded {
        @Named("userName")
        public var userName: String
        public var id: String?
        @Named("externalId")
        public var externalId: String?
        @Named("displayName")
        public var displayName: String?
        public var name: Twilio.Organizations.ScimName?
        public var emails: [Twilio.Organizations.ScimEmailAddress]?
        public var active: Bool?
        public var locale: String?
        public var timezone: String?
        public var schemas: [String]?
        public var meta: Twilio.Organizations.ScimMeta?

        public init(
            userName: String,
            id: String? = nil,
            externalId: String? = nil,
            displayName: String? = nil,
            name: Twilio.Organizations.ScimName? = nil,
            emails: [Twilio.Organizations.ScimEmailAddress]? = nil,
            active: Bool? = nil,
            locale: String? = nil,
            timezone: String? = nil,
            schemas: [String]? = nil,
            meta: Twilio.Organizations.ScimMeta? = nil
        ) {
            self.userName = userName
            self.id = id
            self.externalId = externalId
            self.displayName = displayName
            self.name = name
            self.emails = emails
            self.active = active
            self.locale = locale
            self.timezone = timezone
            self.schemas = schemas
            self.meta = meta
        }
    }
}
