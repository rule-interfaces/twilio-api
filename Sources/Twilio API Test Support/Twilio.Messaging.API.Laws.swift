public import Twilio_API_Messaging

extension Twilio.Messaging.API {
    public enum Laws {}
}

extension Twilio.Messaging.API.Laws {
    public static func reads(_ call: Twilio.Messaging.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Messaging.API.router)
    }
}
