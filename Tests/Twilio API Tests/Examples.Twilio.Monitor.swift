import Twilio_API_Monitor

extension Examples {
    static let monitor: [String: Reading] = [
        "monitor_v1 monitor.v1.alert-instance": reading(Twilio.Monitor.V1AlertInstance.self),
        "monitor_v1 monitor.v1.alert": reading(Twilio.Monitor.V1Alert.self),
        "monitor_v1 monitor.v1.event": reading(Twilio.Monitor.V1Event.self),
    ]
}
