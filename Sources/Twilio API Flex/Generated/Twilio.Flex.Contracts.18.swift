public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QualityManagement: QualityManagement.Interface, Sendable {
        public protocol Interface {
            var assessments: TwilioFlexContracts.API.V1.Insights.QualityManagement.Assessments { get }
            var questionnaires: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questionnaires { get }
            var categories: TwilioFlexContracts.API.V1.Insights.QualityManagement.Categories { get }
            var questions: TwilioFlexContracts.API.V1.Insights.QualityManagement.Questions { get }
            var settings: TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings { get }
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement: HTTP.Interface {}
