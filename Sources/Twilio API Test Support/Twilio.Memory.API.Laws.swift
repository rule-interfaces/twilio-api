public import Twilio_API_Memory

extension Twilio.Memory.API {
    public enum Laws {}
}

extension Twilio.Memory.API.Laws {
    public static func reads(_ call: Twilio.Memory.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Twilio.Memory.API.router)
    }
}
