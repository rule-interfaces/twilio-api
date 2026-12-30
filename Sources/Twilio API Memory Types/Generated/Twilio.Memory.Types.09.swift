public import JSON
public import JSON_Macros

extension Twilio.Memory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileData: Hashable, Sendable, JSON.Coded {
        public var traits: [String: [String: JSON]]?

        public init(traits: [String: [String: JSON]]? = nil) {
            self.traits = traits
        }
    }
}
