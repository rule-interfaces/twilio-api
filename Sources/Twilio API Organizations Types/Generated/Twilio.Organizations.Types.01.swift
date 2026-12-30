import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimUserPage: Hashable, Sendable, JSON.Coded {
        @Named("Resources")
        public var resources: [Twilio.Organizations.ScimUser]?
        @Named("totalResults")
        public var totalResults: Int32?
        public var schemas: [String]?

        public init(resources: [Twilio.Organizations.ScimUser]? = nil, totalResults: Int32? = nil, schemas: [String]? = nil) {
            self.resources = resources
            self.totalResults = totalResults
            self.schemas = schemas
        }
    }
}
