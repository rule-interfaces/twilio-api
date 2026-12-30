import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Conversations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2ConversationsV1Bridge: Hashable, Sendable, JSON.Coded {
        @Named("serviceId")
        public var serviceId: String

        public init(serviceId: String) {
            self.serviceId = serviceId
        }
    }
}
