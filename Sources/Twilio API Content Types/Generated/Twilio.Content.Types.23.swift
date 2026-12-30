public import JSON
public import JSON_Macros

extension Twilio.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsappFlows: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var buttonText: String
        public var flowId: String
        public var subtitle: String?
        public var mediaUrl: String?
        public var flowToken: String?
        public var flowFirstPageId: String?
        public var isFlowFirstPageEndpoint: Bool?

        public init(
            body: String,
            buttonText: String,
            flowId: String,
            subtitle: String? = nil,
            mediaUrl: String? = nil,
            flowToken: String? = nil,
            flowFirstPageId: String? = nil,
            isFlowFirstPageEndpoint: Bool? = nil
        ) {
            self.body = body
            self.buttonText = buttonText
            self.flowId = flowId
            self.subtitle = subtitle
            self.mediaUrl = mediaUrl
            self.flowToken = flowToken
            self.flowFirstPageId = flowFirstPageId
            self.isFlowFirstPageEndpoint = isFlowFirstPageEndpoint
        }
    }
}
