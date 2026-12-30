public import JSON
public import JSON_Macros

extension Twilio.Supersim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimIpAddress: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String?
        public var ipAddressVersion: Twilio.Supersim.SimIpAddress.IpAddressVersion?

        public init(ipAddress: String? = nil, ipAddressVersion: Twilio.Supersim.SimIpAddress.IpAddressVersion? = nil) {
            self.ipAddress = ipAddress
            self.ipAddressVersion = ipAddressVersion
        }
    }
}

extension Twilio.Supersim.SimIpAddress.IpAddressVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IPv4": .ipv4
            case "IPv6": .ipv6
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ipv4: "IPv4"
        case .ipv6: "IPv6"
        case .other(let value): value
        }
    }
}

extension Twilio.Supersim.SimIpAddress {
    public enum IpAddressVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipv4
        case ipv6
        case other(String)
    }
}
