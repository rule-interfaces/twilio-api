import Coder_Macros
public import JSON
public import JSON_Macros
public import Twilio

extension Twilio.Access.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: JSON?
        public var message: String?
        public var detail: String?
        public var title: String?

        public init(code: JSON? = nil, message: String? = nil, detail: String? = nil, title: String? = nil) {
            self.code = code
            self.message = message
            self.detail = detail
            self.title = title
        }
    }
}

extension Twilio.Access.Failure.Explanation {
    public var number: Int64? {
        guard let code else { return nil }
        do throws(JSON.Error) {
            return code.isString ? Int64(try String.coder.parse(json: code)) : try Int64.coder.parse(json: code)
        } catch {
            return nil
        }
    }

    public var reason: String? { message ?? detail ?? title }
}
