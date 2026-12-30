import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityResolutionSettings: Hashable, Sendable, JSON.Coded {
        @Named("identifierConfigs")
        public var identifierConfigs: [Twilio.Memory.IdentifierConfig]
        @Named("matchingRules")
        public var matchingRules: [String]
        public var version: Int64

        public init(identifierConfigs: [Twilio.Memory.IdentifierConfig], matchingRules: [String], version: Int64) {
            self.identifierConfigs = identifierConfigs
            self.matchingRules = matchingRules
            self.version = version
        }
    }
}
