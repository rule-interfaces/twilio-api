public import Twilio_API_Monitor

extension Twilio.Monitor.API {
    public enum Laws {}
}

extension Twilio.Monitor.API.Laws {
    public static func reads(_ call: Twilio.Monitor.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Monitor.API.router)
    }
}
