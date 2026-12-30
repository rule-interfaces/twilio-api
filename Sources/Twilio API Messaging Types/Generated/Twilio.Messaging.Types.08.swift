public import JSON
public import JSON_Macros

extension Twilio.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ServiceUsAppToPersonUsecase: Hashable, Sendable, JSON.Coded {
        public var usAppToPersonUsecases: [JSON]?

        public init(usAppToPersonUsecases: [JSON]? = nil) {
            self.usAppToPersonUsecases = usAppToPersonUsecases
        }
    }
}
