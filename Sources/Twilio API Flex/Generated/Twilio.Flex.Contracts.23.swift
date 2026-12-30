public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            var qualityManagement: TwilioFlexContracts.API.V1.Insights.QualityManagement { get }
            var conversations: TwilioFlexContracts.API.V1.Insights.Conversations { get }
            var segments: TwilioFlexContracts.API.V1.Insights.Segments { get }
            var session: TwilioFlexContracts.API.V1.Insights.Session { get }
            var userRoles: TwilioFlexContracts.API.V1.Insights.UserRoles { get }
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights: HTTP.Interface {}
