public import JSON
public import JSON_Macros
public import Twilio

extension Twilio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallEvent: Hashable, Sendable, JSON.Coded {
        public var request: JSON?
        public var response: JSON?

        public init(request: JSON? = nil, response: JSON? = nil) {
            self.request = request
            self.response = response
        }
    }
}
