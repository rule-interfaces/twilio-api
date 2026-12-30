public import HTTP
public import HTTP_Router_Interface
public import Interface

extension TwilioFlexContracts.API.V1.Insights.QualityManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var answerSets: TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.AnswerSets { get }
            var commentTags: TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings.CommentTags { get }
        }
    }
}

extension TwilioFlexContracts.API.V1.Insights.QualityManagement.Settings: HTTP.Interface {}
