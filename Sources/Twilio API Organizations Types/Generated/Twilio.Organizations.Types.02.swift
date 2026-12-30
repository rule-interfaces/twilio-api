import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Organizations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimName: Hashable, Sendable, JSON.Coded {
        @Named("givenName")
        public var givenName: String?
        @Named("familyName")
        public var familyName: String?

        public init(givenName: String? = nil, familyName: String? = nil) {
            self.givenName = givenName
            self.familyName = familyName
        }
    }
}
