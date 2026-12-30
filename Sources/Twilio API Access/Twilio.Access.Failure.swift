public import IETF_RFC_9110
public import Twilio

extension Twilio.Access {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: Int64?, reason: String?)
        case unreachable
        case unreadable
    }
}
