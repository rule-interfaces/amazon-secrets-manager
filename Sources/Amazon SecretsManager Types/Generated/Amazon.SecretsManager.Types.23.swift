import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SecretsManager {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RotationRules: Hashable, Sendable, JSON.Coded {
        @Named("AutomaticallyAfterDays")
        public var automaticallyAfterDays: Int64?
        @Named("Duration")
        public var duration: String?
        @Named("ScheduleExpression")
        public var scheduleExpression: String?

        public init(automaticallyAfterDays: Int64? = nil, duration: String? = nil, scheduleExpression: String? = nil) {
            self.automaticallyAfterDays = automaticallyAfterDays
            self.duration = duration
            self.scheduleExpression = scheduleExpression
        }
    }
}
