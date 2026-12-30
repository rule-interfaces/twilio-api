public import Twilio_API_Access

extension Twilio {
    public enum Sync {}
}

extension Twilio.Sync {
    public typealias Failure = Twilio.Access.Failure
}
