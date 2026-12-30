public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1Usecase: Hashable, Sendable, JSON.Coded {
        public var usecases: [JSON]?

        public init(usecases: [JSON]? = nil) {
            self.usecases = usecases
        }
    }
}
