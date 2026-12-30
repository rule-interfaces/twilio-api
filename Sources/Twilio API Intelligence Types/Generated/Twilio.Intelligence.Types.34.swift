import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.Intelligence {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SystemMetaData: Hashable, Sendable, JSON.Coded {
        @Named("latencyMs")
        public var latencyMs: Int64
        @Named("inputCharacters")
        public var inputCharacters: Int64
        @Named("outputCharacters")
        public var outputCharacters: Int64
        @Named("inputTruncated")
        public var inputTruncated: Bool
        @Named("resolvedModel")
        public var resolvedModel: String?

        public init(latencyMs: Int64, inputCharacters: Int64, outputCharacters: Int64, inputTruncated: Bool, resolvedModel: String? = nil) {
            self.latencyMs = latencyMs
            self.inputCharacters = inputCharacters
            self.outputCharacters = outputCharacters
            self.inputTruncated = inputTruncated
            self.resolvedModel = resolvedModel
        }
    }
}
