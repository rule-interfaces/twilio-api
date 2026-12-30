public import Twilio_API_IP_Messaging

extension Twilio.IP.Messaging.API {
    public enum Laws {}
}

extension Twilio.IP.Messaging.API.Laws {
    public static func reads(_ call: Twilio.IP.Messaging.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.IP.Messaging.API.router)
    }
}
